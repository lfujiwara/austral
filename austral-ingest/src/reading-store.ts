import { Injectable, Logger } from '@nestjs/common'
import type { OnApplicationShutdown, OnModuleInit } from '@nestjs/common'
import pg from 'pg'
import { databaseUrl } from './database.js'
import type { Reading } from './telemetry.js'

@Injectable()
export class ReadingStore implements OnModuleInit, OnApplicationShutdown {
  private readonly logger = new Logger(ReadingStore.name)
  private readonly pool = new pg.Pool({
    connectionString: databaseUrl(),
    min: 1,
    connectionTimeoutMillis: 3000,
    statement_timeout: 5000
  })

  constructor () {
    this.pool.on('error', (error) => this.logger.error(error.message))
  }

  async onModuleInit () {
    const result = await this.pool.query(`
      SELECT 1 FROM timescaledb_information.hypertables
      WHERE hypertable_schema = 'public' AND hypertable_name = 'telemetry_readings'
    `)
    if (!result.rowCount) throw new Error('Missing telemetry hypertable. Run npm run db:migrate')
  }

  async save (deviceId: string, reading: Reading, timestamp: number) {
    await this.pool.query({
      name: 'insert-telemetry-reading',
      text: `
        INSERT INTO public.telemetry_readings (device_id, data_type_id, data, received_at)
        VALUES ($1, $2, $3::jsonb, $4::timestamptz)
      `,
      values: [deviceId, reading.data_type_id, JSON.stringify(reading.data), new Date(timestamp).toISOString()]
    })
  }

  async onApplicationShutdown () {
    await this.pool.end()
  }
}
