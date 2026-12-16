# Estudo v81 de fixação e interface elétrica

Esta revisão parte da v75 desta branch, commit b551785. A armação foi alongada 3 mm na frente para reservar espaço atrás do suporte de referência. Uma ponte removível com dois furos de 2,3 mm prende o envelope do suporte por cima. As pilhas e o suporte mostrados nos renders são referências simplificadas, não malhas do produto comercial.

O modelo reserva duas placas de 19 × 12 × 1,6 mm e dois pinos de mola. A distância nominal entre as faces das placas é 4 mm. A [ficha Harwin](https://cdn.harwin.com/pdfs/Harwin_Product_Catalog_page_288.pdf) informa 4 mm como altura de trabalho do pino P70-5100045. O modelo abre dois furos de 2,1 mm na placa traseira da armação para fios e coloca trechos ilustrativos de fios, mas não define o percurso integral nem a saída dos cabos do suporte comercial. As placas verdes são envelopes com furos, não PCBs com trilhas e pads fabricáveis. Os discos representam contatos; não são peças selecionadas ou conectadas. A retenção das placas e o isolamento dos fios não foram verificados.

## Verificações

O CAD encontrou uma armação conectada. Na posição examinada, a ponte não intersecta o envelope retangular do suporte, as pilhas de referência, a armação, a carcaça ou a tampa AA v64. Uma translação vertical de 0,2 mm do envelope do suporte encontrou a ponte. A ponte percorreu o trajeto contra a carcaça em passos de 0,5 mm sem interseção. Os trechos retilíneos de fio não intersectam a armação nem o envelope do suporte. Isso não valida o suporte físico, os parafusos, a curvatura do chicote, o acionamento da trava, a placa, o isolamento ou a continuidade elétrica.

A placa de contatos v80 solicitada em outra sessão foi examinada no commit 72c354a. Ela mede 34,4 × 33,45 × 4,73 mm e foi criada para quatro contatos individuais. O espaço entre a face traseira do envelope do suporte comercial e a parede da armação é 3,1 mm; a v80 é mais espessa. O suporte comercial já integra as conexões 4S e fornece dois fios. A v80 não foi montada sobre os contatos do suporte porque sua compatibilidade e isolamento não foram estabelecidos. A v79 mais recente do outro ramo também fecha o USB-C e usa placas individuais; esta carcaça parte da v75 anterior e não incorpora essa revisão.

## Fatiamento das três peças de estudo

QIDI Q2, ABS genérico, bico de 0,4 mm, camada de 0,28 mm, suportes automáticos e velocidade configurada de paredes de 200 mm/s. A carcaça foi fatiada sozinha: 23,12 g e 1 h 31 min 08 s. A armação foi fatiada sozinha: 11,63 g e 36 min 10 s. A ponte foi fatiada sozinha: 0,90 g e 3 min 18 s. Soma: 35,65 g e 2 h 10 min 36 s. Exclui tampas, buchas, suporte AA, células, PCBs, contatos e fixadores. São estimativas individuais, não uma bandeja conjunta.

Armação com puxador e ganchos: 35,05 × 70,5 × 34,5 mm. Ponte: 6,2 × 66,2 × 5,8 mm. Carcaça sem tampas: 57,6 × 101 × 40 mm. Não houve teste físico nem envio à impressora. A revisão não está pronta para uso.
