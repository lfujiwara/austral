import { Body, Controller, Headers, HttpCode, Logger, Post, Req, ServiceUnavailableException, UnauthorizedException, UnprocessableEntityException } from '@nestjs/common'
import { config, digest } from './config.js'
import { ReadingStore } from './reading-store.js'
import { parseReading } from './telemetry.js'

export const requestTimestamps = new WeakMap<object, number>()

@Controller()
export class IngestController {
  private readonly logger = new Logger(IngestController.name)

  constructor (private readonly store: ReadingStore) {}

  @Post('ingest')
  @HttpCode(204)
  async receive (@Req() request: object, @Headers('authorization') authorization: string | undefined, @Body() body: unknown) {
    const token = /^Bearer ([^\s]+)$/i.exec(authorization ?? '')?.[1]
    const deviceId = token && config.deviceTokens.get(digest(token))
    if (!deviceId) throw new UnauthorizedException()

    const result = parseReading(body)
    if (result.kind !== 'reading') throw new UnprocessableEntityException({ error: result.kind })
    try {
      await this.store.save(deviceId, result.reading, requestTimestamps.get(request) ?? Date.now())
    } catch (error) {
      this.logger.error(error instanceof Error ? error.message : 'Telemetry write failed')
      throw new ServiceUnavailableException({ error: 'storage_unavailable' })
    }
  }
}
