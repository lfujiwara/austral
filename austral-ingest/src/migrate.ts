import { readFile } from 'node:fs/promises'
import pg from 'pg'
import { databaseUrl } from './database.js'

const sql = await readFile(new URL('../db/schema.sql', import.meta.url), 'utf8')
const client = new pg.Client({ connectionString: databaseUrl(), connectionTimeoutMillis: 3000 })

try {
  await client.connect()
  await client.query(sql)
} finally {
  await client.end()
}
