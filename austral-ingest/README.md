# Austral Ingest

Serviço NestJS que recebe temperatura, estado da porta e distância por ultrassom. O TimescaleDB guarda o dispositivo, o tipo da leitura e o valor em JSONB. A tabela `telemetry_readings` usa `received_at`, o horário de recebimento, para particionar os dados. O índice atende consultas por dispositivo, tipo e período.

## Tipos

| `data_type_id` | `data` |
| --- | --- |
| `sensor/air_temperature`, `sensor/product_temperature`, `sensor/ambient_temperature`, `sensor/temperature_ntc` | Número em °C ou `null` se a sonda não responder. |
| `sensor/door_contact` | Booleano. `true` indica porta aberta. `false` indica porta fechada. |
| `sensor/door_open` | Estado de porta aberta que o firmware estima pelo ultrassom. |
| `sensor/door_distance` | Distância em metros ou `null` quando não há eco. |
| `sensor/ultrasonic_distance` | Objeto com `sensor_id` e `distance_m`. Sem eco, `distance_m` é `null`. |

Cadastre novos IDs e validadores em [`src/telemetry.ts`](src/telemetry.ts). Para receber texto do ESPHome, informe também o tópico e o decodificador.

## Execução local

O serviço requer Node.js 24 ou mais novo e um banco com TimescaleDB 2.13 ou mais novo. O Compose sobe o banco local com volume persistente.

```sh
cd austral-ingest
npm ci
npm run build
export AUSTRAL_DB_PASSWORD="$(openssl rand -hex 24)"
docker compose up -d --wait
export AUSTRAL_INGEST_DATABASE_URL="postgresql://austral:$AUSTRAL_DB_PASSWORD@127.0.0.1:${AUSTRAL_DB_PORT:-5433}/austral"
npm run db:migrate
export INGEST_TOKEN="$(openssl rand -hex 24)"
export AUSTRAL_DEVICE_TOKENS="austral-device:$INGEST_TOKEN"
npm start
```

A migração cria a extensão, a tabela e o índice. Se já tiver um banco TimescaleDB, use uma conta com permissão para criar a tabela e o índice. Ao reutilizar o volume do Compose, use a senha da primeira execução.

## HTTP

Cada `POST /ingest` recebe uma leitura em JSON. Use o token do dispositivo em `INGEST_TOKEN`.
O firmware da branch `platform` usa outro formato HTTP, com lotes em `entries`. Use o formato abaixo para enviar ao Austral Ingest.

```sh
curl -i http://127.0.0.1:3000/ingest \
  -H "Authorization: Bearer $INGEST_TOKEN" \
  -H 'Content-Type: application/json' \
  -d '{"data_type_id":"sensor/door_contact","data":false}'
```

| Código | Quando ocorre |
| --- | --- |
| `204` | TimescaleDB concluiu a gravação. |
| `400` | O corpo contém JSON malformado ou está vazio. |
| `401` | O token está ausente ou inválido. |
| `413` | O corpo excede 4 KiB. |
| `422` | O ID é desconhecido ou o valor é inválido. |
| `503` | O banco não confirmou a gravação. |

## MQTT

Defina `AUSTRAL_MQTT_URL` para conectar ao broker. Configure o broker para que cada placa publique só no próprio prefixo.

| Tópico | Exemplo de payload |
| --- | --- |
| `austral/<dispositivo>/telemetry` | `{"data_type_id":"sensor/air_temperature","data":-18.4}` |
| `austral/<dispositivo>/sensor/air_temperature/state` | `-18.4` ou `nan`, no formato ESPHome |
| `austral/<dispositivo>/sensor/product_temperature/state` | `-18.4` ou `nan` |
| `austral/<dispositivo>/sensor/ambient_temperature/state` | `21.0` ou `nan` |
| `austral/<dispositivo>/sensor/temperature_ntc/state` | `-18.4` ou `nan` |
| `austral/<dispositivo>/binary_sensor/door_contact/state` | `ON` ou `OFF`, no formato ESPHome |
| `austral/<dispositivo>/binary_sensor/door_open/state` | `ON` ou `OFF`, no firmware que infere o estado |
| `austral/<dispositivo>/sensor/door_distance/state` | `0.314` m ou `nan` |

O assinante ignora mensagens inválidas e mensagens retidas que o broker envia ao assinar. A sessão é persistente e a assinatura pede QoS 1. Para publicações QoS 1, o assinante confirma uma leitura válida após gravar. O broker pode reenviar essas leituras e gerar duplicatas. As publicações ESPHome da `main` usam QoS 0. A confirmação que a placa recebe indica a chegada ao broker.

## Protótipo com três ultrassônicos

O adaptador USB converte centímetros em metros e envia cada leitura ao `POST /ingest` com o GPIO do sensor. Instale `pyserial` e defina `INGEST_TOKEN` e `SERIAL_PORT`. Com a porta serial livre, rode na pasta do pacote.

```sh
python3 tools/ingest_serial.py --port "$SERIAL_PORT"
```

Sem `--port`, o adaptador lê pela entrada padrão. Use `INGEST_URL` para trocar o endpoint padrão `http://127.0.0.1:3000/ingest`.

Veja a [montagem de bancada e o modelo de detecção de passagem](passagem-ultrassom.md).

## Configuração

| Variável | Uso |
| --- | --- |
| `AUSTRAL_DEVICE_TOKENS` | Pares `id:token` separados por vírgula. Habilita o recebimento HTTP. |
| `AUSTRAL_INGEST_HOST` | Endereço HTTP. Padrão `127.0.0.1`. |
| `AUSTRAL_INGEST_PORT` | Porta HTTP. Padrão `3000`. |
| `AUSTRAL_INGEST_DATABASE_URL` | URL de conexão com o banco TimescaleDB. Obrigatória. |
| `AUSTRAL_MQTT_URL` | Endereço `mqtt://` ou `mqtts://`. Habilita a assinatura MQTT. |
| `AUSTRAL_MQTT_CLIENT_ID` | ID da sessão MQTT. Padrão `austral-ingest`. Use o mesmo ID após reiniciar para retomar a sessão. |
| `AUSTRAL_MQTT_USERNAME`, `AUSTRAL_MQTT_PASSWORD` | Credenciais opcionais do assinante. |
| `AUSTRAL_MQTT_CA_FILE` | Arquivo da CA para um broker que usa certificado privado. |

HTTP e MQTT usam o mesmo pool de conexões e executam um `INSERT` parametrizado por leitura.
