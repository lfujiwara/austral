export function databaseUrl () {
  const value = process.env.AUSTRAL_INGEST_DATABASE_URL
  if (!value) throw new Error('Set AUSTRAL_INGEST_DATABASE_URL')
  return value
}
