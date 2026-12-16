# Pocket V136

Revisão da Pocket V132, com as quatro saídas de sondas da V135 e altura, guias e fixação de referência adaptadas da Flat V138. Corpo único e tampa comum. Envelope nominal: 174 × 106,4 × 32,2 mm, sem cabos ou conectores.

- Quatro saídas circulares individuais, em dois pares, com números 1 a 4 gravados na tampa.
- Insert de saída com duas chaves e insert de ponte com uma chave. A saída fica na extremidade do ESP32. A folga longitudinal nominal das chaves é 0,3 mm.
- Quatro linguetas na tampa e dois rebaixos externos de 12 × 2,8 mm para ajudar a removê-la. A versão está gravada 0,9 mm na tampa e marcada no corpo e no fundo.
- Divisória vazada, seis guias de cabo de Ø2,6 mm e duas passagens de Ø3,2 mm. Quatro pinos cônicos indicam uma possível fixação do ESP32.
- As aberturas triangulares laterais e do fundo foram aprofundadas para atravessar as paredes. Na V132 foram encontradas películas de material em amostras da lateral e do fundo. Isso pode explicar parte dos triângulos fechados observados, mas não confirma a causa de todos os defeitos da impressão.

## Arquivos

[Conjunto editável](conjunto.scad), [corpo](corpo.stl), [tampa](tampa.stl), [insert de saída](insert-saida.stl), [insert de ponte](insert-ponte.stl) e [bandeja fatiada para QIDI Q2](bandeja-q2-petg.3mf). As prévias mostram o [conjunto](explodida.jpg), as [chaves](chaves.jpg), a [retirada da tampa](retirada.jpg) e a [bandeja](mesa-q2.jpg). As cores dos inserts nas prévias servem apenas para identificá-los.

## Irregularidades na lateral

A foto da peça impressa mostra acúmulos e deformações locais na trama. A correção da película de material descrita acima trata de outro defeito e não comprova a solução dessas marcas. A causa das irregularidades fotografadas ainda não foi isolada; não há correção física validada para elas nesta revisão.

## Verificação

O CAD verificou interferências nominais entre corpo, tampa, inserts, pilhas e referências de cabos e eletrônica. A entrada dos inserts foi amostrada em passos de 1 mm; os encaixes trocados, inclusive girados 180 graus, apresentaram interferência. A retirada da tampa foi amostrada com flexão de 0,55 mm nas linguetas. Essas verificações não medem força nem garantem montagem física.

As posições dos quatro furos da placa ESP32 são provisórias. O modelo da placa usa furos de referência nessas posições; é necessário conferir a placa real. Os quatro cabos de sonda são apenas trechos de referência próximos às saídas: o trajeto completo, os conectores e a montagem real ainda não foram validados.

## Fatiamento preparado

Uma unidade de cada peça, PETG, bico de 0,4 mm, camada de 0,28 mm e primeira camada de 0,16 mm. Bico a 250 °C, mesa a 80 °C, três paredes, preenchimento em grade de 15%, sem brim. Velocidades configuradas: parede externa 100 mm/s, interna 160 mm/s, preenchimento 200 mm/s. Suportes normais automáticos no corpo e inserts; tampa sem suporte automático. Estimativa: **138,84 g e 4 h 30 min 17 s**. Para comparação, o fatiamento com suportes em árvore estimou 152,25 g e 5 h 03 min 31 s. São estimativas, não medições de impressão. Nenhum arquivo foi enviado à impressora nesta revisão.
