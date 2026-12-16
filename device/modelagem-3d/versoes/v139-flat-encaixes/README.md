# Flat V139

Revisão da Flat V138 com as correções de encaixes, saídas, marcação e triângulos também aplicadas à Pocket V136. Envelope nominal: 174 × 98,4 × 32,2 mm, sem cabos ou conectores. Mantém a altura adicional de 10 mm, divisória, seis guias de cabo e quatro pinos cônicos de referência para o ESP32.

São quatro saídas circulares de sondas, em dois pares, numeradas de 1 a 4 na tampa. O insert de saída tem duas chaves e fica do lado do ESP32; o de ponte tem uma chave. A tampa tem quatro linguetas, dois rebaixos para retirada e a versão gravada 0,9 mm. O corpo e o fundo também têm a versão. As aberturas triangulares laterais e inferiores foram corrigidas para atravessar o material: a Flat V138 tinha película residual em amostras da mesma região identificada na Pocket V132.

[Conjunto editável](conjunto.scad), [corpo](corpo.stl), [tampa](tampa.stl), [insert de saída](insert-saida.stl), [insert de ponte](insert-ponte.stl) e [bandeja fatiada para QIDI Q2](bandeja-q2-petg.3mf). Prévias: [conjunto](explodida.jpg), [chaves](chaves.jpg), [retirada](retirada.jpg) e [bandeja](mesa-q2.jpg).

O CAD verificou a montagem nominal, a entrada dos inserts e a retirada da tampa com flexão simulada. Não há medição física de força, retenção ou facilidade de remoção. Os furos da placa ESP32 são provisórios e devem ser conferidos na placa real. Os quatro cabos de sonda são trechos de referência, sem trajeto completo ou conectores reais validados.

## Irregularidades na lateral

A foto da peça impressa mostra acúmulos e deformações locais na trama. A correção da película de material trata de outro defeito e não comprova a solução dessas marcas. A causa ainda não foi isolada; não há correção física validada para elas nesta revisão.

## Fatiamento preparado

Uma unidade de cada peça, PETG, bico de 0,4 mm, camada de 0,28 mm e primeira camada de 0,16 mm. Bico a 250 °C, mesa a 80 °C, três paredes, preenchimento em grade de 15%, sem brim. Velocidades configuradas: parede externa 100 mm/s, interna 160 mm/s e preenchimento 200 mm/s. Suportes normais automáticos no corpo e inserts; tampa sem suporte automático. Estimativa: **131,24 g e 4 h 12 min 51 s**. Com suportes em árvore, 144,13 g e 4 h 45 min 16 s. São estimativas, não medições físicas. Nenhum arquivo foi enviado à impressora nesta revisão.
