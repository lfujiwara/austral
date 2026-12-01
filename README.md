# Austral

[Conheça a Austral](https://lfujiwara.github.io/austral/)

A Austral é uma plataforma de IoT AI-native para a cadeia de frio. Combina temperatura e consumo de energia de freezers e refrigeradores para ajudar mercados, bares e restaurantes a reduzir perdas de produtos e gastos com energia.

O dono recebe avisos pelo WhatsApp com a causa provável do problema e o valor do estoque em risco. Na mesma conversa, pode consultar o equipamento e chamar uma empresa de manutenção.

O técnico recebe um laudo com gráficos, modelo do equipamento e histórico de reparos. Empresas parceiras acompanham os chamados pelo webapp ou integram seus sistemas pelas APIs da Austral.

Projeto para a trilha Logística & automação do Hack Brasil 2026.

O firmware do dispositivo e o ambiente de desenvolvimento ficam em [`device/`](device/README.md).
O [Austral Ingest](austral-ingest/README.md) recebe leituras por HTTP e MQTT e grava no TimescaleDB.
O [Austral Monitor](austral-monitor/README.md) mostra o histórico dessas leituras por dispositivo.
