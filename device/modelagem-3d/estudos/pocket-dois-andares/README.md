# Estudo para a Pocket de dois andares

Anderson confirmou seis pilhas AA, três por andar. A V164 está reservada no remoto para a nova revisão, que ainda não foi entregue.

O histórico registra uma [Pocket V134 experimental](../../versoes/v134-pocket-buchas/integrado.scad), com cartucho V123 de duas camas e tampa de rabichos da V122. A integração da base, a fiação completa e o fatiamento permaneciam pendentes. Ela é a referência Pocket de dois andares mais recente identificada nesta investigação; não é um modelo pronto para imprimir. A carcaça experimental mede aproximadamente 224 × 119 × 57,7 mm, sem frente da gaveta e tampa. Não há massa nem tempo estimados para esse estudo.

O primeiro estudo hexagonal abaixo usou por engano a carcaça Compacta/Bulky V134. Ele permanece somente como registro do experimento e não representa a Pocket.

[Fonte do estudo](estudo.scad) · [Frente](frente.png) · [Traseira](tras.png) · [Aberta](interior.png) · [Fundo](fundo.png) · [Referência do cartucho e da carcaça](../../versoes/v134-pocket-buchas/detalhes.png)

Vistas da carcaça experimental da Pocket V134, sem tampa, cartucho ou eletrônica: [frente](pocket-v134-frente.png), [traseira](pocket-v134-tras.png), [interior](pocket-v134-interior.png) e [fundo](pocket-v134-fundo.png).

[Vista interna da tampa experimental](pocket-v134-tampa-interna.png), sem buchas. Ela mostra a trama e as linguetas; pertence ao estudo V134, não à V164 concluída.

## Comparativo de polygon maxxing na tampa

Após a correção de Anderson, o padrão anterior de triângulos não é a referência escolhida. O [estudo paramétrico](polygon-tampa-estudo.scad) compara [círculos](tampa-circles.png), [triângulos](tampa-triangles.png) e [hexágonos](tampa-hexagons.png), na mesma tampa e orientação, com passo de 5,65 mm e afastamento nominal mínimo de 1,2 mm entre círculos vizinhos. Não são modelos finais nem incluem as demais peças.

| Tampa isolada | PETG estimado | Tempo total estimado |
|---|---:|---:|
| Referência V134 anterior | 58,90 g | 2 h 48 min 45 s |
| Círculos | 46,20 g | 3 h 12 min 02 s |
| Triângulos alternados | 51,81 g | 4 h 03 min 15 s |
| Hexágonos | 50,92 g | 3 h 14 min 51 s |

Os triângulos foram corrigidos para uma malha encaixada, com aberturas alternadas para cima e para baixo e nervura nominal de 1,2 mm. O valor anterior da malha triangular isolada não se aplica à geometria corrigida.

## Ensaio de posição do cartucho

O [estudo de encaixe](encaixe-v123-estudo.scad) posiciona as camas, a tampa dos rabichos, a base e seis cilindros AA de referência na carcaça experimental. Na primeira posição testada, a base intersectou duas guias. Com o conjunto deslocado 3 mm para fora, a interseção estática com a carcaça ficou vazia. As camas, a tampa e as pilhas foram deslocadas em nove posições entre 0 e 75 mm para fora e não intersectaram a carcaça nessas amostras. A base permaneceu fixa nessa verificação.

Durante a retirada, foram encontradas interseções das camas com a base fixa nas posições de 2 e 4 mm. É necessário verificar se a flexão das travas elimina essas interseções e confirmar como a base fica presa na nova posição. O ensaio não representa os fios completos, as presilhas de união ou a frente da gaveta. Não demonstra montagem funcional. Para os modos com arames, gere os arquivos locais em `contatos/` usando `versoes/v123-sem-parafusos/contacts.py`.

Em um segundo ensaio, as duas travas foram deslocadas rigidamente 1,5 mm para fora como aproximação da abertura, sem simular deformação. Nas posições amostradas de 0 a 6 mm de retirada, não houve volume de interseção com as camas, a tampa ou os cilindros AA. Isso não comprova que as travas reais alcancem a posição ou resistam à flexão.

As vistas do cartucho de referência mostram a base, a tampa de rabichos, as camas e seis cilindros AA em dois andares: [frente](cartucho-frente.png), [traseira](cartucho-tras.png) e [lateral](cartucho-lado.png). Elas não mostram arames, presilhas ou carcaça e não representam a V164 concluída.

QIDI Q2, bico 0,4 mm, PETG, camada de 0,28 mm, três paredes, preenchimento de 10%, suportes automáticos, paredes externa e interna a 100 e 160 mm/s, limite de 15 mm³/s. As três malhas alternativas ficaram fechadas e com um componente cada; o fatiamento terminou. A referência anterior foi mais rápida, mas seu padrão foi rejeitado. Entre as três novas, círculos tiveram menor tempo e massa estimados. Encaixe, interfaces e resistência ainda precisam de verificação, e não houve teste físico. Os valores não incluem carcaça, cartucho, tampa dos rabichos nem demais peças.

As imagens são prévias do estudo da carcaça; não mostram as pilhas, os fios ou os demais componentes. O CAD inicial revelou faces degeneradas na malha da carcaça e apoios internos parcialmente expostos nas aberturas. A comparação de padrões, a verificação completa das travas, a rota dos fios e das sondas e a montagem da eletrônica e do cartucho continuam pendentes. Não há fatiamento nem teste físico da V164. Não use o estudo para fabricação.

A referência V134 mede aproximadamente 213,2 × 70,1 × 60,3 mm com buchas. Seu fatiamento histórico estima 148,25 g e 4 h 22 min 34 s em PETG; esses valores não se aplicam à V164.
