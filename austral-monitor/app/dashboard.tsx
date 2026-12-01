import type { DashboardData } from '../lib/telemetry'
import './dashboard.css'

type NumericSeries = DashboardData['temperature'][number]
type DoorSeries = DashboardData['door'][number]
type TimeRange = Pick<DashboardData, 'from' | 'to'>

const periods = [
  { value: '1h', label: '1 h', name: 'Última hora' },
  { value: '6h', label: '6 h', name: 'Últimas 6 horas' },
  { value: '24h', label: '24 h', name: 'Últimas 24 horas' },
] satisfies { value: DashboardData['period']; label: string; name: string }[]

const timeZone = 'America/Sao_Paulo'
const clock = new Intl.DateTimeFormat('pt-BR', { timeStyle: 'short', timeZone })
const date = new Intl.DateTimeFormat('pt-BR', { day: '2-digit', month: '2-digit', timeZone })
const measuredAt = new Intl.DateTimeFormat('pt-BR', {
  dateStyle: 'short',
  timeStyle: 'medium',
  timeZone,
})
const number = new Intl.NumberFormat('pt-BR', { maximumFractionDigits: 1 })
const positions = [0, 0.25, 0.5, 0.75, 1]
const unitSettings = {
  temperature: { unit: '°C', factor: 1, missing: 'Sem leitura' },
  distance: { unit: 'cm', factor: 100, missing: 'Sem eco' },
}

function seriesClass(index: number) {
  return 'series-' + (index % 4)
}

function plotX(time: number, { from, to }: TimeRange) {
  return (1000 * (time - from) / Math.max(to - from, 1)).toFixed(2)
}

function doorState(open: boolean) {
  return open ? 'Aberta' : 'Fechada'
}

function TimeLabel({ time, compact = false }: { time: number; compact?: boolean }) {
  return (
    <time dateTime={new Date(time).toISOString()}>
      {compact ? clock.format(time) : measuredAt.format(time)}
    </time>
  )
}

function Controls({ data }: { data: DashboardData }) {
  return (
    <form className="telemetry-controls" action="/" method="get">
      <label className="telemetry-device">
        Dispositivo
        <select name="device" defaultValue={data.device ?? ''} disabled={data.devices.length === 0}>
          {data.devices.length === 0 && <option value="">Nenhum dispositivo</option>}
          {data.devices.map((device) => <option key={device} value={device}>{device}</option>)}
        </select>
      </label>
      <fieldset className="telemetry-period">
        <legend>Período</legend>
        <div className="telemetry-options">
          {periods.map(({ value, label, name }) => (
            <label key={value}>
              <input type="radio" name="period" value={value} defaultChecked={data.period === value} aria-label={name} />
              <span>{label}</span>
            </label>
          ))}
        </div>
      </fieldset>
      <button className="telemetry-submit" type="submit">
        <svg viewBox="0 0 20 20" aria-hidden="true">
          <path d="M16.5 9a6.5 6.5 0 1 0-1.9 5.6M16.5 4.5V9H12" />
        </svg>
        Atualizar
      </button>
    </form>
  )
}

function LatestGroup({ title, readings, range }: {
  title: string
  readings: { id: string; label: string; time: number; value: string; unit?: string }[]
  range: TimeRange
}) {
  return (
    <section className="telemetry-latest-group">
      <h3>{title}</h3>
      {readings.length === 0 ? <p className="telemetry-empty-inline">Sem leituras registradas.</p> : (
        <dl className="telemetry-readings">
          {readings.map(({ id, label, time, value, unit }, index) => (
            <div className={'telemetry-reading ' + seriesClass(index)} key={id}>
              <dt><span className="telemetry-key" aria-hidden="true" />{label}</dt>
              <dd className="telemetry-value">{value}{unit && <span> {unit}</span>}</dd>
              <dd className="telemetry-measured">
                <TimeLabel time={time} />
                {time < range.from && <span> · fora do período</span>}
              </dd>
            </div>
          ))}
        </dl>
      )}
    </section>
  )
}

function latestNumeric(series: NumericSeries[], kind: keyof typeof unitSettings) {
  const { unit, factor, missing } = unitSettings[kind]
  return series.map(({ id, label, latest }) => ({
    id,
    label,
    time: latest.time,
    value: latest.value === null ? missing : number.format(latest.value * factor),
    unit: latest.value === null ? undefined : unit,
  }))
}

function TimeAxis({ range }: { range: TimeRange }) {
  const spansDates = date.format(range.from) !== date.format(range.to)
  return (
    <div className="telemetry-time-axis">
      {positions.map((position) => {
        const time = range.from + position * (range.to - range.from)
        return (
          <span key={position} style={{ left: (100 * position) + '%' }}>
            {spansDates && <span className="telemetry-axis-date">{date.format(time)}</span>}
            <TimeLabel time={time} compact />
          </span>
        )
      })}
    </div>
  )
}

function PlotGrid({ rows }: { rows: number[] }) {
  return (
    <g className="telemetry-gridlines" aria-hidden="true">
      {positions.map((position) => <path key={position} d={`M${position * 1000} 0 V100`} />)}
      {rows.map((y) => <path key={y} d={`M0 ${y} H1000`} />)}
    </g>
  )
}

function numericScale(series: NumericSeries[], factor: number) {
  let low = Infinity
  let high = -Infinity
  for (const { points } of series) {
    for (const { value } of points) {
      if (value === null) continue
      low = Math.min(low, value * factor)
      high = Math.max(high, value * factor)
    }
  }
  if (low > high) return null

  const roughStep = Math.max((high - low) / 3, 0.1)
  const magnitude = 10 ** Math.floor(Math.log10(roughStep))
  const multiple = [1, 2, 5, 10].find((candidate) => candidate * magnitude >= roughStep) ?? 10
  const step = multiple * magnitude
  const bottom = Math.floor(low / step + 1e-9)
  const top = Math.max(Math.ceil(high / step - 1e-9), bottom + 1)
  return {
    ticks: Array.from({ length: top - bottom + 1 }, (_, index) => (top - index) * step),
    y: (value: number) => 100 * (top - value / step) / (top - bottom),
  }
}

function numericPath({ points, factor, range, y }: {
  points: NumericSeries['points']
  factor: number
  range: TimeRange
  y: (value: number) => number
}) {
  const commands: string[] = []
  const isolated: { x: string; y: string }[] = []
  let preceding = false
  for (const [index, point] of points.entries()) {
    if (point.value === null) {
      preceding = false
      continue
    }

    const x = plotX(point.time, range)
    const height = y(point.value * factor).toFixed(2)
    const following = points[index + 1]?.value
    if (!preceding && (following === null || following === undefined)) {
      isolated.push({ x, y: height })
    } else {
      commands.push(`${preceding ? 'L' : 'M'}${x} ${height}`)
    }
    preceding = true
  }

  return { line: commands.join(' '), isolated }
}

function NumericChart({ series, kind, range }: {
  series: NumericSeries[]
  kind: keyof typeof unitSettings
  range: TimeRange
}) {
  const { unit, factor, missing } = unitSettings[kind]
  const scale = numericScale(series, factor)
  const missingSeries = series
    .map(({ id, label, points }, index) => ({
      id, label, index, points: points.filter((point) => point.value === null),
    }))
    .filter(({ points }) => points.length > 0)
  if (!scale && missingSeries.length === 0) return <EmptyHistory />

  return (
    <div className="telemetry-chart">
      {series.length > 1 && (
        <ul className="telemetry-legend">
          {series.map(({ id, label }, index) => (
            <li className={seriesClass(index)} key={id}>
              <span className="telemetry-key" aria-hidden="true" />{label}
            </li>
          ))}
        </ul>
      )}
      {scale && (
        <div className="telemetry-plot-row">
          <div className="telemetry-y-axis" aria-hidden="true">
            {scale.ticks.map((tick) => (
              <span key={tick} style={{ top: scale.y(tick) + '%' }}>{number.format(tick)}</span>
            ))}
          </div>
          <svg className="telemetry-plot" viewBox="0 0 1000 100" preserveAspectRatio="none" role="img">
            <title>{`${kind === 'temperature' ? 'Temperatura' : 'Distância ultrassônica'} ao longo do período, em ${unit}`}</title>
            <desc>
              {series.map(({ label, points }) => {
                let min = Infinity
                let max = -Infinity
                for (const { value } of points) {
                  if (value === null) continue
                  min = Math.min(min, value * factor)
                  max = Math.max(max, value * factor)
                }
                return min <= max
                  ? `${label}: de ${number.format(min)} a ${number.format(max)} ${unit}.`
                  : `${label}: sem valores no período.`
              }).join(' ')}
            </desc>
            <PlotGrid rows={scale.ticks.map(scale.y)} />
            {series.map(({ id, points }, index) => {
              const { line, isolated } = numericPath({ points, factor, range, y: scale.y })
              return (
                <g className={seriesClass(index)} key={id}>
                  {line && <path className="telemetry-trace" d={line} />}
                  {isolated.map(({ x, y }, pointIndex) => (
                    <path className="telemetry-point" key={pointIndex} d={`M${x} ${y} h0.01`} />
                  ))}
                </g>
              )
            })}
          </svg>
        </div>
      )}
      {missingSeries.length > 0 && (
        <div className="telemetry-missing">
          <p>{missing}</p>
          <div className="telemetry-missing-tracks">
            {missingSeries.map(({ id, label, index, points }) => (
              <div key={id} className={'telemetry-missing-track ' + seriesClass(index)}>
                <span>{label}</span>
                <svg
                  viewBox="0 0 1000 10"
                  preserveAspectRatio="none"
                  role="img"
                  aria-label={`${label}: ${points.length} ${points.length === 1 ? 'registro' : 'registros'}. ${missing}.`}
                >
                  <path
                    className="telemetry-missing-mark"
                    d={points.map(({ time }) => `M${plotX(time, range)} 2 V8`).join(' ')}
                  />
                </svg>
              </div>
            ))}
          </div>
        </div>
      )}
      <TimeAxis range={range} />
    </div>
  )
}

function DoorChart({ series, range }: { series: DoorSeries[]; range: TimeRange }) {
  if (series.length === 0) return <EmptyHistory />

  return (
    <div className="telemetry-chart">
      {series.map(({ id, label, points }, index) => {
        const [first, ...changes] = points
        const last = points.at(-1)
        if (!first || !last) {
          return (
            <p className="telemetry-door-empty" key={id}>
              <strong>{label}</strong> · Sem estados no período.
            </p>
          )
        }

        const stateY = (open: boolean) => open ? 0 : 100
        const line = [
          `M${plotX(first.time, range)} ${stateY(first.open)}`,
          ...changes.map(({ time, open }) => `H${plotX(time, range)} V${stateY(open)}`),
          'H1000',
        ].join(' ')
        const transitions = changes.filter(({ open }, changeIndex) => open !== points[changeIndex]?.open).length
        return (
          <div className={'telemetry-door-lane ' + seriesClass(index)} key={id}>
            <h4><span className="telemetry-key" aria-hidden="true" />{label}</h4>
            <div className="telemetry-plot-row">
              <div className="telemetry-y-axis" aria-hidden="true">
                <span>Aberta</span><span>Fechada</span>
              </div>
              <svg className="telemetry-plot" viewBox="0 0 1000 100" preserveAspectRatio="none" role="img">
                <title>{label}</title>
                <desc>
                  {first.time > range.from && `Sem estado até ${measuredAt.format(first.time)}. `}
                  Primeiro estado conhecido {doorState(first.open).toLowerCase()}.
                  {transitions === 1 ? ' 1 mudança de estado.' : ` ${transitions} mudanças de estado.`}
                  {' '}Último estado {doorState(last.open).toLowerCase()}.
                </desc>
                <PlotGrid rows={[0, 100]} />
                <path className="telemetry-trace" d={line} />
                <path className="telemetry-point" d={`M${plotX(last.time, range)} ${stateY(last.open)} h0.01`} />
              </svg>
            </div>
          </div>
        )
      })}
      {series.some(({ points }) => points.length > 0) && <TimeAxis range={range} />}
    </div>
  )
}

function EmptyHistory() {
  return <p className="telemetry-empty-inline">Sem registros neste período.</p>
}

export default function Dashboard({ data }: { data: DashboardData }) {
  return (
    <div className="telemetry-dashboard">
      <header className="telemetry-header">
        <div className="telemetry-wrap telemetry-header-inner">
          <div className="telemetry-brand">
            <span className="telemetry-wordmark">austral<span aria-hidden="true">.</span></span>
            <h1>Telemetria</h1>
          </div>
          <Controls key={JSON.stringify([data.device, data.period])} data={data} />
        </div>
      </header>
      <main className="telemetry-wrap telemetry-main">
        {data.device === null ? (
          <section className="telemetry-empty-device">
            <h2>Nenhum dispositivo com leituras</h2>
            <p>Quando um dispositivo registrar a primeira leitura, atualize o painel.</p>
          </section>
        ) : (
          <>
            <section className="telemetry-latest" aria-labelledby="telemetry-latest-title">
              <div className="telemetry-section-head">
                <h2 id="telemetry-latest-title">Últimas leituras</h2>
                <p>Horário de Brasília</p>
              </div>
              <div className="telemetry-latest-grid">
                <LatestGroup title="Temperatura" readings={latestNumeric(data.temperature, 'temperature')} range={data} />
                <LatestGroup title="Porta" range={data} readings={data.door.map(({ id, label, latest }) => ({
                  id, label, time: latest.time, value: doorState(latest.open),
                }))} />
                <LatestGroup title="Ultrassom" readings={latestNumeric(data.distance, 'distance')} range={data} />
              </div>
            </section>
            <section className="telemetry-history" aria-labelledby="telemetry-history-title">
              <div className="telemetry-section-head">
                <h2 id="telemetry-history-title">Histórico</h2>
                <p><TimeLabel time={data.from} /> a <TimeLabel time={data.to} /></p>
              </div>
              <div className="telemetry-history-body">
                <section>
                  <h3>Temperatura <span>°C</span></h3>
                  <NumericChart series={data.temperature} kind="temperature" range={data} />
                </section>
                <section>
                  <h3>Porta</h3>
                  <DoorChart series={data.door} range={data} />
                </section>
                <section>
                  <h3>Distância ultrassônica <span>cm</span></h3>
                  <NumericChart series={data.distance} kind="distance" range={data} />
                </section>
              </div>
            </section>
          </>
        )}
      </main>
    </div>
  )
}
