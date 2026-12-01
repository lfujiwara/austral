# Detecção de passagem por ultrassom

## Montagem de bancada

Três HC-SR04 ficam em linha, com 30 cm entre os centros. A ordem física define os sentidos `1_to_3` e `3_to_1`.

| Sensor | Posição | TRIG | ECHO | `sensor_id` no Ingest |
| --- | --- | --- | --- | --- |
| 1 | 0 cm | GPIO33 | GPIO34 | `gpio34` |
| 2 | 30 cm | GPIO26 | GPIO35 | `gpio35` |
| 3 | 60 cm | GPIO13 | GPIO32 | `gpio32` |

Os sensores usam uma fonte de 5 V e compartilham o GND com o ESP32. Cada ECHO tem seu próprio divisor. Um resistor de 1 kΩ liga ECHO ao GPIO. Outro, de 2 kΩ, liga o GPIO ao GND.

Os disparos ocorreram em sequência. As capturas de bancada registraram aproximações na ordem 1, 2, 3 e na ordem inversa. Também houve leituras próximas isoladas antes da passagem e tentativas sem eco. Essas observações descrevem o sinal de bancada. A precisão de direção e contagem continua sem validação.

## Leituras que o Ingest recebe

O [adaptador serial](tools/ingest_serial.py) envia uma leitura por tentativa. Ele converte centímetros em metros e representa ausência de eco como `null`. O Ingest associa o dispositivo pelo token no HTTP ou pelo tópico no MQTT. O armazenamento registra o horário de recebimento.

```json
{"data_type_id":"sensor/ultrasonic_distance","data":{"sensor_id":"gpio35","distance_m":0.419}}
```

## Modelo proposto para o servidor

O servidor mantém uma máquina de estados por dispositivo. Para ordenar as medições, o modelo prevê um campo adicional com o tempo registrado pelo ESP no momento da leitura. O adaptador atual envia o GPIO e a distância.

1. Um sensor gera uma aproximação quando a distância cruza 0,80 m para baixo. Uma tentativa sem eco conta como longe.
2. A primeira aproximação no sensor 1 ou no sensor 3 abre uma janela de 2 segundos. Leituras repetidas do mesmo sensor não avançam a sequência.
3. Se o sensor 2 e depois a extremidade oposta registrarem aproximação dentro da janela, o servidor emite um evento. O tempo do evento vem da leitura que fechou a sequência. Uma sequência incompleta expira.
4. Após emitir, o servidor espera os três sensores ficarem livres antes de iniciar outra sequência.

O limiar e a janela são parâmetros iniciais de bancada. O formato abaixo exemplifica o evento que a regra produziria para uma passagem concluída.

```json
{"device_id":"esp-01","type":"passage","direction":"1_to_3","time_ms":4952}
```
