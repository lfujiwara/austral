# Austral Monitor

Painel Next.js para acompanhar temperatura, estado da porta e distância por ultrassom por dispositivo. As distâncias aparecem em centímetros. Sem eco, o painel mostra uma lacuna. O contato magnético e o estado inferido pelo ultrassom aparecem em séries separadas.

## Rodar localmente

Use Node.js 24 e um TimescaleDB com a [migração do Austral Ingest](../austral-ingest/README.md) aplicada. Em um terminal, defina `AUSTRAL_MONITOR_DATABASE_URL` com a URL do banco. O painel usa essa variável no servidor.

```sh
cd austral-monitor
npm ci
npm run build
npm start
```

Abra `http://127.0.0.1:3100`. Escolha o dispositivo e o período. Use **Atualizar** para buscar as leituras novas.

Use uma conta com permissão de conexão ao banco, acesso ao schema `public` e `SELECT` em `public.telemetry_readings`. As consultas rodam em sessões de leitura. Os scripts do painel escutam na interface local.

## Como o gráfico usa as leituras

Os horários vêm de `received_at` no TimescaleDB. Em cada intervalo, os gráficos numéricos usam a última leitura válida e a última falha de leitura, quando houver. A janela de 1 hora usa intervalos de 15 segundos. As janelas de 6 e 24 horas usam intervalos de 1 e 5 minutos. O gráfico da porta indica as mudanças e o estado conhecido no começo da janela.
