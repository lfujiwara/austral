# Compacta V113 em duas etapas

A [V113](compacta.scad) usa triângulos arredondados de 3,96 × 3,66 mm no passo de 6,92 mm da [V112](../v112-triangulos-amplos/README.md). Mantém as espessuras, os encaixes e as [buchas duplas da V109](../v109-buchas-duplas/README.md). A portinhola conserva os relevos na região de contato. Os modos 0, 1 e 3 exportam a carcaça, a bandeja e a tampa superior na orientação de impressão. A caixa com portinhola mede 57,6 × 103,8 × 62 mm sem as buchas salientes.

![Montagem da V113](montagem.jpg)

A distância mínima amostrada entre recortes no centro da bandeja a 0,001 mm da face foi de 0,375 mm na V109, 0,242 mm na V112 e 0,882 mm na V113. A meia espessura, os valores foram 0,764 mm, 0,740 mm e 1,380 mm. São medidas de geometria. A resistência precisa de ensaio físico.

## Duas mesas na QIDI Q2

![Disposição das dez peças](mesas.jpg)

A primeira etapa inclui a carcaça, o guia AA, a portinhola, a placa traseira e quatro meias-buchas duplas. A segunda inclui a tampa que cobre as pilhas e o ESP32 e a bandeja inferior. O QIDI Studio estimou os totais em PLA com bico de 0,4 mm. A soma inclui a preparação estimada de cada arquivo. Exclui a troca manual de mesa.

| Perfil | Corpo e pilhas | Tampa e bandeja | Total | PLA |
| --- | ---: | ---: | ---: | ---: |
| V109 de referência, 0,28 mm e 14 mm³/s | 2h16min07s | 1h18min57s | 3h35min04s | 85,39 g |
| V113 de referência, 0,28 mm e 14 mm³/s | 2h06min02s | 1h07min11s | 3h13min13s | 85,16 g |
| V113 rápida, 0,28 mm e 20 mm³/s | 1h36min57s | 50min36s | 2h27min33s | 85,90 g |
| V113 rápida, 0,28 mm e 22 mm³/s | 1h34min58s | 49min38s | 2h24min36s | 85,90 g |
| V113 rápida, 0,28 mm e 24 mm³/s | 1h33min28s | 48min55s | 2h22min23s | 85,90 g |
| V113 experimental, 0,32 mm e 22 mm³/s | 1h36min42s | 53min02s | 2h29min44s | 83,11 g |

Os perfis rápidos de 0,28 mm usam primeira camada de 0,16 mm com linha de 0,60 mm, duas paredes, quatro camadas superiores, três inferiores e 15% de preenchimento. As linhas externa e interna medem 0,54 e 0,60 mm. Os limites são 280 e 320 mm/s, sujeitos à vazão. A aceleração das paredes é de 19.000 mm/s². O salto do bico é de 0,12 mm e a retração começa em deslocamentos de 12 mm. O suporte manual em árvore continua ativo na primeira mesa.

O ensaio de 0,32 mm excede o máximo de 0,28 mm declarado no perfil da máquina. Usa linhas de 0,48 e 0,54 mm e aceleração externa de 12.000 mm/s². A comparação com os perfis rápidos inclui essas diferenças.

## Verificações

As três peças novas são sólidos fechados. O CAD não encontrou sobreposição entre a carcaça e a tampa, a portinhola ou a bandeja nas posições montadas. As nervuras de pressão das buchas mantêm cerca de 0,219 mm³ de interferência por metade, como na V111.

Nos perfis rápidos de 20 e 24 mm³/s, a projeção do G-code deixou livres os 494 centros horizontais. A distância dos 642 pontos médios amostrados entre furos ao percurso da primeira camada ficou dentro da metade da largura de extrusão local. Os 3MF passaram na verificação do conteúdo, do MD5 do G-code e das posições das dez peças. As vazões, a adesão entre camadas, os encaixes e a resistência aguardam teste físico.
