# Comparação de fatiamento da prova v84

A mesma bandeja v84 contém cinco peças: carcaça, armação do cartucho, placa traseira e dois gabaritos. Ela não é a caixa completa: faltam tampas, buchas, componentes elétricos, pilhas, contatos e fixadores. A geometria e a disposição da bandeja não foram alteradas.

Na QIDI Q2 com PLA genérico, bico de 0,4 mm e suportes automáticos, o perfil original de camada 0,24 mm, paredes configuradas em 45 e 100 mm/s, estimou 46,72 g e 2 h 53 min 21 s. O perfil rápido de 0,28 mm estimou 45,07 g e 2 h 09 min 47 s. O perfil rápido de 0,32 mm estimou 45,30 g e 2 h 00 min 08 s. Ambos configuram velocidades de parede externa e interna em 280 e 320 mm/s; o limite de vazão reduz as velocidades efetivas. O G-code tem picos de extrusão de 138,9 e 121,9 mm/s na versão 0,28 mm, e 124,5 e 105,6 mm/s na 0,32 mm. As diferenças de tempo combinam camada, velocidade e demais parâmetros do perfil.

Os dois 3MF passaram no fatiamento e contêm cinco objetos. O acabamento do grid de 0,5 mm de profundidade, as fendas, as molas, o gabarito, a remoção dos suportes e os encaixes não foram testados fisicamente. A 0,32 mm, a quantidade de camadas no detalhe reduz a margem para definir os sulcos. A configuração não comprova que o cartucho seja funcional.

A solução elétrica desta revisão deve usar fios e componentes disponíveis, sem fabricação de PCB. Os envelopes de PCB v84 são apenas um estudo anterior; os contatos removíveis, a ligação 4S, a passagem dos fios e o isolamento ainda precisam de projeto e teste. A possibilidade de usar conectores Wago ou protoboard não foi validada no espaço da caixa.

[Prévia da bandeja](bandeja.png) · [3MF a 0,28 mm](poc-028.3mf) · [3MF a 0,32 mm](poc-032.3mf) · [Geometria e limites da v84](../v84-cartucho-v80/README.md)
