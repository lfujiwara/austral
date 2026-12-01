import 'server-only'
import pg from 'pg'

export type Period = '1h' | '6h' | '24h'
type NumericPoint = { time: number, value: number | null }
type DoorPoint = { time: number, open: boolean }
type Series<Point> = { id: string, label: string, points: Point[], latest: Point }

export type DashboardData = {
  devices: string[]
  device: string | null
  period: Period
  from: number
  to: number
  temperature: Series<NumericPoint>[]
  distance: Series<NumericPoint>[]
  door: Series<DoorPoint>[]
}

const periods = {
  '1h': { hours: 1, bucket: '15 seconds' },
  '6h': { hours: 6, bucket: '1 minute' },
  '24h': { hours: 24, bucket: '5 minutes' }
}

const temperatureNames = new Map([
  ['sensor/air_temperature', 'Ar do equipamento'],
  ['sensor/product_temperature', 'Produto'],
  ['sensor/ambient_temperature', 'Ambiente'],
  ['sensor/temperature_ntc', 'Sonda NTC']
])
const doorNames = new Map([
  ['sensor/door_contact', 'Contato magnético'],
  ['sensor/door_open', 'Inferida pelo ultrassom']
])
const distanceNames = new Map([
  ['sensor/door_distance', 'Distância da porta'],
  ['sensor/ultrasonic_distance', 'Ultrassom']
])
const numericIds = [...temperatureNames.keys(), ...distanceNames.keys()]
const doorIds = [...doorNames.keys()]
const readingIds = [...numericIds, ...doorIds]
const multichannelId = 'sensor/ultrasonic_distance'
const scalarIds = readingIds.filter(id => id !== multichannelId)

type Reading = {
  received_at: Date
  data_type_id: string
  channel: string
  data: unknown
}

let pool: pg.Pool | undefined

function database () {
  if (!pool) {
    const connectionString = process.env.AUSTRAL_MONITOR_DATABASE_URL
    if (!connectionString) throw new Error('Set AUSTRAL_MONITOR_DATABASE_URL')
    pool = new pg.Pool({
      connectionString,
      options: '-c default_transaction_read_only=on',
      max: 4,
      connectionTimeoutMillis: 2500,
      statement_timeout: 5000
    })
    pool.on('error', () => console.error('Austral Monitor lost a database connection'))
  }
  return pool
}

function seriesKey (row: Reading) {
  return row.channel ? `${row.data_type_id}/${row.channel}` : row.data_type_id
}

function numericPoint (row: Reading): NumericPoint {
  const value = row.channel && typeof row.data === 'object' && row.data !== null && 'distance_m' in row.data
    ? row.data.distance_m
    : row.data
  return { time: row.received_at.getTime(), value: typeof value === 'number' && Number.isFinite(value) ? value : null }
}

export async function loadDashboard (requestedDevice: unknown, requestedPeriod: unknown): Promise<DashboardData> {
  const period = requestedPeriod === '6h' || requestedPeriod === '24h' ? requestedPeriod : '1h'
  const to = Date.now()
  const from = to - periods[period].hours * 3_600_000
  const db = database()
  const { rows: known } = await db.query<{ device_id: string }>(`
    SELECT DISTINCT device_id FROM public.telemetry_readings
    WHERE data_type_id = ANY($1::text[])
    ORDER BY device_id
  `, [readingIds])
  const devices = known.map(({ device_id }) => device_id)
  const device = typeof requestedDevice === 'string' && devices.includes(requestedDevice)
    ? requestedDevice
    : devices[0] ?? null
  const dashboard: DashboardData = { devices, device, period, from, to, temperature: [], distance: [], door: [] }
  if (!device) return dashboard

  const end = new Date(to)
  const start = new Date(from)
  const [latest, samples, doorBefore, doorChanges] = await Promise.all([
    db.query<Reading>(`
      SELECT scalar.received_at, types.id AS data_type_id, '' AS channel, scalar.data
      FROM unnest($2::text[]) AS types(id)
      CROSS JOIN LATERAL (
        SELECT received_at, data FROM public.telemetry_readings
        WHERE device_id = $1 AND data_type_id = types.id AND received_at <= $3
        ORDER BY received_at DESC
        LIMIT 1
      ) scalar
      UNION ALL
      (
        SELECT DISTINCT ON (channel)
          received_at, data_type_id, data->>'sensor_id' AS channel, data
        FROM public.telemetry_readings
        WHERE device_id = $1 AND data_type_id = $4 AND received_at <= $3
        ORDER BY channel, received_at DESC
      )
    `, [device, scalarIds, end, multichannelId]),
    db.query<Reading>(`
      SELECT received_at, data_type_id, channel, data
      FROM (
        SELECT DISTINCT ON (data_type_id, channel, bucket, no_reading)
          received_at, data_type_id, COALESCE(data->>'sensor_id', '') AS channel, data,
          time_bucket($5::interval, received_at) AS bucket,
          COALESCE(data = 'null'::jsonb OR data->'distance_m' = 'null'::jsonb, false) AS no_reading
        FROM public.telemetry_readings
        WHERE device_id = $1 AND data_type_id = ANY($2::text[]) AND received_at BETWEEN $3 AND $4
        ORDER BY data_type_id, channel, bucket, no_reading, received_at DESC
      ) samples
      ORDER BY received_at, no_reading
    `, [device, numericIds, start, end, periods[period].bucket]),
    db.query<Reading>(`
      SELECT DISTINCT ON (data_type_id) received_at, data_type_id, '' AS channel, data
      FROM public.telemetry_readings
      WHERE device_id = $1 AND data_type_id = ANY($2::text[]) AND received_at < $3
      ORDER BY data_type_id, received_at DESC
    `, [device, doorIds, start]),
    db.query<Reading>(`
      SELECT received_at, data_type_id, '' AS channel, data
      FROM (
        SELECT received_at, data_type_id, data,
          lag(data) OVER (PARTITION BY data_type_id ORDER BY received_at) AS previous
        FROM public.telemetry_readings
        WHERE device_id = $1 AND data_type_id = ANY($2::text[]) AND received_at BETWEEN $3 AND $4
      ) readings
      WHERE data IS DISTINCT FROM previous
      ORDER BY received_at
    `, [device, doorIds, start, end])
  ])

  const numericSeries = new Map<string, Series<NumericPoint>>()
  const doorSeries = new Map<string, Series<DoorPoint>>()
  for (const row of latest.rows) {
    const id = seriesKey(row)
    const temperature = temperatureNames.get(row.data_type_id)
    const distance = distanceNames.get(row.data_type_id)
    const door = doorNames.get(row.data_type_id)
    if (temperature || distance) {
      const label = row.channel ? `${distance} · ${row.channel.toUpperCase()}` : temperature ?? distance ?? id
      const series = { id, label, points: [], latest: numericPoint(row) }
      numericSeries.set(id, series)
      if (temperature) dashboard.temperature.push(series)
      else dashboard.distance.push(series)
    } else if (door && typeof row.data === 'boolean') {
      const series = { id, label: door, points: [], latest: { time: row.received_at.getTime(), open: row.data } }
      doorSeries.set(id, series)
      dashboard.door.push(series)
    }
  }

  for (const row of samples.rows) numericSeries.get(seriesKey(row))?.points.push(numericPoint(row))
  for (const row of doorBefore.rows) {
    if (typeof row.data === 'boolean') doorSeries.get(row.data_type_id)?.points.push({ time: from, open: row.data })
  }
  for (const row of doorChanges.rows) {
    const points = doorSeries.get(row.data_type_id)?.points
    if (points && typeof row.data === 'boolean' && points.at(-1)?.open !== row.data) {
      points.push({ time: row.received_at.getTime(), open: row.data })
    }
  }
  return dashboard
}
