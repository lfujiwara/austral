import { createHash } from 'node:crypto'
import { readFileSync } from 'node:fs'
import { deviceIdPattern } from './telemetry.js'

export const config = {
  host: process.env.AUSTRAL_INGEST_HOST || '127.0.0.1',
  port: Number(process.env.AUSTRAL_INGEST_PORT ?? '3000'),
  deviceTokens: readTokens(process.env.AUSTRAL_DEVICE_TOKENS),
  mqtt: readMqtt(process.env.AUSTRAL_MQTT_URL)
}

if (!Number.isInteger(config.port) || config.port < 1 || config.port > 65535) {
  throw new Error('Invalid AUSTRAL_INGEST_PORT')
}

if (!config.deviceTokens.size && !config.mqtt) {
  throw new Error('Set AUSTRAL_DEVICE_TOKENS for HTTP ingestion or AUSTRAL_MQTT_URL for MQTT ingestion')
}

export function digest (token: string) {
  return createHash('sha256').update(token).digest('hex')
}

function readTokens (text: string | undefined) {
  const devices = new Map<string, string>()
  if (!text) return devices
  for (const entry of text.split(',')) {
    const [deviceId, token, extra] = entry.split(':')
    if (!deviceIdPattern.test(deviceId) || !token || !/^[\w.~+/-]{16,}={0,2}$/.test(token) || extra !== undefined) {
      throw new Error('Invalid AUSTRAL_DEVICE_TOKENS entry')
    }
    const key = digest(token)
    if (devices.has(key)) throw new Error('Duplicate token in AUSTRAL_DEVICE_TOKENS')
    devices.set(key, deviceId)
  }
  return devices
}

function readMqtt (address: string | undefined) {
  if (!address) return
  const url = URL.parse(address)
  if (!url || !['mqtt:', 'mqtts:'].includes(url.protocol) || !url.hostname || url.username || url.password) {
    throw new Error('Use mqtt:// or mqtts:// in AUSTRAL_MQTT_URL and pass credentials separately')
  }
  const caFile = process.env.AUSTRAL_MQTT_CA_FILE
  return {
    url: url.href,
    clientId: process.env.AUSTRAL_MQTT_CLIENT_ID || 'austral-ingest',
    username: process.env.AUSTRAL_MQTT_USERNAME,
    password: process.env.AUSTRAL_MQTT_PASSWORD,
    ca: caFile ? readFileSync(caFile) : undefined
  }
}
