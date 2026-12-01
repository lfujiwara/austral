import Dashboard from './dashboard'
import { loadDashboard } from '../lib/telemetry'

type SearchParams = Promise<Record<string, string | string[] | undefined>>

export default async function Page ({ searchParams }: { searchParams: SearchParams }) {
  const { device, period } = await searchParams
  try {
    return <Dashboard data={await loadDashboard(device, period)} />
  } catch {
    const retry = new URLSearchParams()
    if (typeof device === 'string') retry.set('device', device)
    if (typeof period === 'string') retry.set('period', period)
    return (
      <main className="monitor-error">
        <h1>Não foi possível carregar as leituras</h1>
        <p>Confira a conexão do painel com o TimescaleDB.</p>
        <a href={`/?${retry}`}>Tentar novamente</a>
      </main>
    )
  }
}
