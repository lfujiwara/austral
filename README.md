# Austral

[Conheça a Austral](https://lfujiwara.github.io/austral/)

A Austral propõe uma plataforma de IoT AI-native para a cadeia de frio. A ideia é combinar temperatura e consumo de energia de freezers e refrigeradores para ajudar mercados, bares e restaurantes a reduzir perdas de produtos e gastos com energia.

No fluxo proposto, o dono recebe avisos pelo WhatsApp com a causa provável do problema e o valor do estoque em risco. Na mesma conversa, pode consultar o equipamento e chamar uma empresa de manutenção.

O técnico teria acesso a gráficos, ao modelo do equipamento e ao histórico de reparos. Empresas parceiras poderiam acompanhar chamados pelo navegador ou integrar seus sistemas pelas APIs da Austral.

Projeto para a trilha Logística & automação do Hack Brasil 2026.

## O que você pode rodar

- [Dispositivo](device/README.md) com firmware ESP32 e ambiente virtual.
- [Austral Ingest](austral-ingest/README.md) para receber temperatura, estado da porta e distância por ultrassom via HTTP e MQTT e gravar no TimescaleDB.
- [Austral Monitor](austral-monitor/README.md) para consultar as últimas leituras e o histórico por dispositivo.

## Início rápido

Use Node.js 24 e Docker Compose. Na raiz do repositório, rode o bloco abaixo em Bash. Se já tiver um volume do TimescaleDB, defina `AUSTRAL_DB_PASSWORD` com a senha da primeira execução antes de rodar o bloco.

```bash
export AUSTRAL_DB_PASSWORD="${AUSTRAL_DB_PASSWORD:-$(openssl rand -hex 24)}"
(
  set -eu
  unset AUSTRAL_MQTT_URL
  export AUSTRAL_INGEST_DATABASE_URL="postgresql://austral:$AUSTRAL_DB_PASSWORD@127.0.0.1:${AUSTRAL_DB_PORT:-5433}/austral"
  export AUSTRAL_MONITOR_DATABASE_URL="$AUSTRAL_INGEST_DATABASE_URL"
  export AUSTRAL_INGEST_HOST=127.0.0.1 AUSTRAL_INGEST_PORT=3000
  INGEST_TOKEN="$(openssl rand -hex 24)"
  export AUSTRAL_DEVICE_TOKENS="freezer-demo:$INGEST_TOKEN"

  docker compose -f austral-ingest/compose.yaml up -d --wait
  npm --prefix austral-ingest ci
  npm --prefix austral-ingest run build
  npm --prefix austral-ingest run db:migrate
  npm --prefix austral-monitor ci
  npm --prefix austral-monitor run build

  node austral-ingest/dist/main.js &
  ingest_pid=$!
  trap 'kill "$ingest_pid" 2>/dev/null || true' EXIT

  curl --fail --silent --show-error --retry 10 --retry-delay 1 --retry-connrefused \
    -o /dev/null -w 'HTTP %{http_code}\n' \
    -H "Authorization: Bearer $INGEST_TOKEN" \
    -H 'Content-Type: application/json' \
    -d '{"data_type_id":"sensor/air_temperature","data":-18.4}' \
    http://127.0.0.1:3000/ingest

  npm --prefix austral-monitor start
)
```

A ingestão responde `HTTP 204`. Abra [o painel local](http://127.0.0.1:3100), selecione `freezer-demo` e confira a leitura de `-18,4 °C` em **Últimas leituras**. Use Ctrl+C para parar os serviços Node. O banco continua rodando e mantém as leituras no volume.
