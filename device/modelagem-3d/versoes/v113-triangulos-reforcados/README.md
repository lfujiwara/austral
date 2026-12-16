# Compacta V113 em duas etapas

A [V113](compacta.scad) usa triângulos arredondados de 3,96 × 3,66 mm no passo de 6,92 mm da [V112](../v112-triangulos-amplos/README.md). Mantém as espessuras, os encaixes e as [buchas duplas da V109](../v109-buchas-duplas/README.md). A portinhola conserva os relevos na região de contato. Os modos 0, 1 e 3 exportam a carcaça, a bandeja e a tampa superior na orientação de impressão. A caixa com portinhola mede 57,6 × 103,8 × 62 mm sem as buchas salientes.

![Montagem da V113](montagem.jpg)

A distância mínima amostrada entre recortes no centro da bandeja a 0,001 mm da face foi de 0,375 mm na V109, 0,242 mm na V112 e 0,882 mm na V113. A meia espessura, os valores foram 0,764 mm, 0,740 mm e 1,380 mm. São medidas de geometria. A resistência precisa de ensaio físico.

## Duas mesas na QIDI Q2

![Disposição das dez peças](mesas.jpg)

A primeira etapa inclui a carcaça, o guia AA, a portinhola e a placa traseira. A segunda inclui a tampa que cobre as pilhas e o ESP32, a bandeja inferior e as quatro meias-buchas duplas da V109. O QIDI Studio estimou os totais em PLA com bico de 0,4 mm. A soma inclui a preparação estimada de cada arquivo. Exclui a troca manual de mesa.

| Perfil | Corpo e pilhas | Tampa e bandeja | Total | PLA |
| --- | ---: | ---: | ---: | ---: |
| Referência, 0,28 mm e 14 mm³/s | 1h58min57s | 1h14min17s | 3h13min14s | 85,17 g |
| Rápida, 0,28 mm e 20 mm³/s | 1h31min27s | 56min11s | 2h27min38s | 85,89 g |
| Rápida, 0,28 mm e 22 mm³/s | 1h29min36s | 55min04s | 2h24min40s | 85,89 g |
| Rápida, 0,28 mm e 24 mm³/s | 1h28min10s | 54min13s | 2h22min23s | 85,89 g |

Os perfis rápidos de 0,28 mm usam primeira camada de 0,16 mm com linha de 0,60 mm, duas paredes, quatro camadas superiores, três inferiores e 15% de preenchimento. As linhas externa e interna medem 0,54 e 0,60 mm. Os limites são 280 e 320 mm/s, sujeitos à vazão. A aceleração das paredes é de 19.000 mm/s². O salto do bico é de 0,12 mm e a retração começa em deslocamentos de 12 mm. O suporte manual em árvore continua ativo na primeira mesa.

## Montagem de referência

O CAD verificou a entrada das quatro AA de Ø14,5 × 50,5 mm pela frente, com a portinhola removida. O berço e a placa de contatos entram juntos pelo topo. A placa do ESP32 mede 53,1 × 28,4 × 9,8 mm no modelo. O regulador de referência ocupa um envelope de 43 × 21 × 12,6 mm. Dois gabaritos de Ø2,4 mm atravessam a divisória sem tocar na tampa. A passagem de Ø0,3 mm nas quatro posições de cada placa de contatos ficou livre. A simulação não testa pressão de contato, continuidade, retenção do regulador ou funcionamento elétrico.

A versão anterior das mesas colocava as buchas na primeira etapa. A 20 mm³/s, a soma era de 2h27min33s. A nova distribuição acrescenta 5 s. O QIDI Studio gerou os dois arquivos sem avisos. As posições, a quantidade de objetos e o MD5 do G-code foram conferidos.
