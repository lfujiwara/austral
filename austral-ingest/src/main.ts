import 'reflect-metadata'
import { Module } from '@nestjs/common'
import { NestFactory } from '@nestjs/core'
import { FastifyAdapter } from '@nestjs/platform-fastify'
import type { NestFastifyApplication } from '@nestjs/platform-fastify'
import { config } from './config.js'
import { IngestController, requestTimestamps } from './ingest-controller.js'
import { MqttIngest } from './mqtt-ingest.js'
import { ReadingStore } from './reading-store.js'
import { maxPayloadBytes } from './telemetry.js'

@Module({
  controllers: [IngestController],
  providers: [ReadingStore, MqttIngest]
})
class IngestModule {}

const adapter = new FastifyAdapter({ bodyLimit: maxPayloadBytes })
adapter.getInstance().addHook('onRequest', (request, _reply, done) => {
  requestTimestamps.set(request, Date.now())
  done()
})

const app = await NestFactory.create<NestFastifyApplication>(IngestModule, adapter)
app.enableShutdownHooks()
await app.listen(config.port, config.host)
