import { Injectable, Logger } from '@nestjs/common'
import type { OnApplicationBootstrap, OnModuleDestroy } from '@nestjs/common'
import { connect } from 'mqtt'
import type { MqttClient } from 'mqtt'
import { config } from './config.js'
import { ReadingStore } from './reading-store.js'
import { mqttTopics, parseMqttReading } from './telemetry.js'

@Injectable()
export class MqttIngest implements OnApplicationBootstrap, OnModuleDestroy {
  private readonly logger = new Logger(MqttIngest.name)
  private client?: MqttClient

  constructor (private readonly store: ReadingStore) {}

  onApplicationBootstrap () {
    if (!config.mqtt) return
    const { url, clientId, username, password, ca } = config.mqtt
    const client = this.client = connect(url, { clientId, username, password, ca, clean: false, resubscribe: false })
    client.on('error', (error) => this.logger.error(error.message))
    client.on('connect', () => {
      client.subscribe(mqttTopics, { qos: 1 }, (error, grants) => {
        if (error) {
          this.logger.error(error.message)
        } else if (!grants || grants.length !== mqttTopics.length || grants.some(({ qos }) => qos === 128)) {
          this.logger.error('MQTT broker rejected telemetry subscriptions')
        } else {
          this.logger.log('MQTT telemetry subscriptions active')
        }
      })
    })
    client.handleMessage = async (packet, done) => {
      const timestamp = Date.now()
      const stream = client.stream
      try {
        const parsed = packet.retain ? undefined : parseMqttReading(packet.topic, packet.payload)
        if (parsed) await this.store.save(parsed.deviceId, parsed.reading, timestamp)
      } catch (error) {
        const failure = error instanceof Error ? error : new Error('MQTT storage error')
        this.logger.error(failure.message)
        stream.destroy()
        done(failure)
        return
      }
      done()
    }
  }

  async onModuleDestroy () {
    await this.client?.endAsync(true)
  }
}
