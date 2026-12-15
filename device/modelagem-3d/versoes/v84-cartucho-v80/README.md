# Estudo v84 do cartucho com placas v80

A revisão usa a carcaça v73 sem USB da Compacta v79 e adapta a malha da placa v80, a partir de `origin/anderson` nos commits `e071878` e `72c354a`. A placa dianteira integra a armação. A traseira é separada e tem um furo central para fixação. Com a traseira removida, as quatro pilhas de referência entram axialmente. Duas linguetas laterais têm ganchos para reter o cartucho. A frente da carcaça foi aberta e duas nervuras laterais receberam alívio para a retirada.

Dois canais longitudinais de Ø1,8 mm passam na divisória. No CAD, um calibre de Ø1,3 mm seguiu pelos canais e pelas curvas de saída sem intersectar a armação, a placa traseira, as pilhas de referência ou o envelope da placa de saída. Esse calibre é uma referência geométrica, não um circuito. Os centros de 8 mm da interface e o envelope de duas placas de 19 × 12 × 1,6 mm foram modelados; os pinos e pads no render são referências. Não existem PCBs fabricáveis, trilhas, roteamento 4S completo, molas de contato instaladas ou conexão comprovada. As curvas nos envelopes das placas não foram verificadas para fabricação de PCB.

O espaçamento dos centros das pilhas de cada fileira é 15,9 mm, igual ao do gabarito duplo AA v2. A bandeja inclui um exemplar desse gabarito para formar mola negativa e contato positivo de arame de 0,3 mm. Inclui também uma adaptação do gabarito de saída v83, com pinos de Ø1,3 mm a 16,6 mm para os furos de fixação dos envelopes de PCB. O CAD não encontrou colisão entre esse gabarito e o envelope de PCB com furos de Ø1,7 mm. O gabarito de saída serve ao estudo de posicionamento e formação de laços, não fabrica os pinos de mola comerciais. O enrolamento, a fixação do fio, a pressão, o isolamento e a continuidade não foram testados.

## Verificações geométricas

As quatro pilhas cilíndricas de referência de Ø14,2 × 50,2 mm percorreram a retirada axial com a placa traseira fora em passos de 0,5 mm, sem interseção com a armação. A placa traseira, o envelope móvel e a armação com os trechos das linguetas deslocados rigidamente 0,5 mm percorreram a abertura da carcaça nas posições amostradas. O teste não simula flexão elástica nem confirma força da trava. A armação é conectada. A caixa, as placas, o calibre e as pilhas de referência não apresentaram as interseções examinadas. A frente da placa conserva o campo v80 com duas novas passagens no centro. A integridade do 3MF foi verificada.

Não foram verificados retenção do parafuso traseiro, parafusos da interface, acoplamento dos pinos, contato com os polos AA reais, compressão das molas, cruzamentos do 4S, polaridade, isolamento, placa eletrônica, buchas, tampas e acabamento impresso. Não houve teste físico ou envio à impressora. Não é um cartucho funcional concluído.

## Bandeja de estudo

A bandeja tem cinco peças: carcaça, armação, placa traseira, gabarito duplo AA v2 e gabarito de saída adaptado. Na QIDI Q2, PLA genérico, bico 0,4 mm, camada 0,24 mm, paredes externa e interna configuradas a 45 e 100 mm/s e suportes automáticos, o G-code estima 46,72 g e 2 h 53 min 21 s. O render da bandeja representa os cinco objetos; os suportes aparecem apenas no fatiamento. As tampas, buchas, pilhas, metal, PCB, pinos e parafusos não estão incluídos.

O cartucho de referência montado sem PCB mede 35,9 × 62,26 × 33,45 mm. A carcaça sem tampa mede 57,6 × 101 × 40 mm. O gabarito duplo mede 36,9 × 14 × 9,65 mm; o gabarito de saída, 60 × 32 × 8 mm. Os valores são dimensões CAD.
