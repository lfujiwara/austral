type JsonValue = null | boolean | number | string | JsonValue[] | { [key: string]: JsonValue }

export type Reading = {
  data_type_id: string
  data: JsonValue
}

type DataType = {
  accepts: (value: unknown) => value is JsonValue
  mqtt?: { suffix: string, decode: (payload: string) => unknown }
}

function temperature (id: string): DataType {
  return {
    accepts: (value): value is number | null => value === null || (typeof value === 'number' && Number.isFinite(value)),
    mqtt: {
      suffix: `${id}/state`,
      decode: (text) => text === 'nan' ? null : /^-?\d+\.\d$/.test(text) ? Number(text) : undefined
    }
  }
}

function doorState (name: string): DataType {
  return {
    accepts: (value): value is boolean => typeof value === 'boolean',
    mqtt: {
      suffix: `binary_sensor/${name}/state`,
      decode: (text) => text === 'ON' ? true : text === 'OFF' ? false : undefined
    }
  }
}

function isDistance (value: unknown): value is number | null {
  return value === null || (typeof value === 'number' && Number.isFinite(value) && value >= 0)
}

const dataTypes = new Map<string, DataType>([
  ['sensor/air_temperature', temperature('sensor/air_temperature')],
  ['sensor/product_temperature', temperature('sensor/product_temperature')],
  ['sensor/ambient_temperature', temperature('sensor/ambient_temperature')],
  ['sensor/temperature_ntc', temperature('sensor/temperature_ntc')],
  ['sensor/door_contact', doorState('door_contact')],
  ['sensor/door_open', doorState('door_open')],
  ['sensor/door_distance', {
    accepts: isDistance,
    mqtt: {
      suffix: 'sensor/door_distance/state',
      decode: (text) => text === 'nan' ? null : /^\d+\.\d{3}$/.test(text) ? Number(text) : undefined
    }
  }],
  ['sensor/ultrasonic_distance', {
    accepts: (value): value is { sensor_id: string, distance_m: number | null } =>
      typeof value === 'object' && value !== null && !Array.isArray(value) &&
      'sensor_id' in value && typeof value.sensor_id === 'string' && deviceIdPattern.test(value.sensor_id) &&
      'distance_m' in value && isDistance(value.distance_m) && Object.keys(value).length === 2
  }]
])

type ParseResult = { kind: 'reading', reading: Reading } | { kind: 'invalid_data' | 'unknown_data_type' }

export function parseReading (input: unknown): ParseResult {
  if (typeof input !== 'object' || input === null || !('data_type_id' in input) || typeof input.data_type_id !== 'string') {
    return { kind: 'unknown_data_type' }
  }
  const type = dataTypes.get(input.data_type_id)
  if (!type) return { kind: 'unknown_data_type' }
  if (!('data' in input) || !type.accepts(input.data)) return { kind: 'invalid_data' }
  return { kind: 'reading', reading: { data_type_id: input.data_type_id, data: input.data } }
}

const legacyTopics = new Map<string, { id: string, decode: (payload: string) => unknown }>()
for (const [id, { mqtt }] of dataTypes) {
  if (mqtt) legacyTopics.set(mqtt.suffix, { id, decode: mqtt.decode })
}

export const mqttTopics = ['austral/+/telemetry', ...Array.from(legacyTopics.keys(), (suffix) => `austral/+/${suffix}`)]
export const deviceIdPattern = /^[a-z0-9_-]{1,64}$/
export const maxPayloadBytes = 4096

function parseEspHomeReading (suffix: string, text: string) {
  const type = legacyTopics.get(suffix)
  if (!type) return
  const result = parseReading({ data_type_id: type.id, data: type.decode(text) })
  if (result.kind === 'reading') return result.reading
}

export function parseMqttReading (topic: string, payload: Buffer | string) {
  const [prefix, deviceId, ...path] = topic.split('/')
  if (prefix !== 'austral' || !deviceId || !deviceIdPattern.test(deviceId)) return
  if (Buffer.byteLength(payload) > maxPayloadBytes) return
  const suffix = path.join('/')
  const text = payload.toString('utf8')
  if (suffix !== 'telemetry') {
    const reading = parseEspHomeReading(suffix, text)
    if (reading) return { deviceId, reading }
    return
  }
  try {
    const result = parseReading(JSON.parse(text))
    if (result.kind === 'reading') return { deviceId, reading: result.reading }
  } catch {
    return
  }
}
