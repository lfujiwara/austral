# Compacta V115 com painel TopOpt

A [V115](compacta.scad) conserva as dimensões da [V114](../v114-passagens/README.md), 57,6 × 103,8 × 62 mm sem as buchas salientes. A tampa, o piso da carcaça e o fundo da bandeja usam a projeção do [painel calculado](topopt.stl). O CAD acrescenta molduras e nervuras para unir os apoios e proteger os recortes. Nas paredes verticais, janelas com lados inclinados substituem os triângulos pequenos. A abertura maior expõe a eletrônica e permite que itens pequenos saiam da bandeja.

![Compacta V115 montada](montagem.jpg)

## Ensaio

O [problema do TopOpt](panel.yaml) usa o ensaio de fechamento da V98 como referência. O domínio retangular de 57,6 × 101 × 1,6 mm tem quatro apoios fixos de 3,2 × 12 mm e carga central de 10 N para baixo em 14 × 14 mm. O modelo usa PLA isotrópico, módulo de 3.500 MPa, coeficiente de Poisson de 0,35 e densidade de 1,24 g/cm³. O alvo é 18% do volume livre. A discretização de 0,8 mm dá duas células na espessura.

O TopOpt 0.5.1 atingiu o limite de 32 iterações. O centro permaneceu conectado aos apoios. O painel isolado passou de 11,52 g para 2,56 g no cálculo. Essa massa e a rigidez calculada de 12,46 N/mm valem apenas para o modelo de referência. A geometria final tem três espessuras diferentes e recortes próprios. O método de GPU não executou a verificação de flambagem. A resistência da caixa, a fadiga das travas, o impacto e a adesão entre camadas ainda precisam de verificação.

Os modos 0, 1 e 3 do OpenSCAD exportam carcaça, bandeja e tampa para impressão. Cada uma das três malhas é um sólido fechado. A conferência no CAD incluiu o movimento das quatro AA, do berço com placa, do ESP32, do regulador, da portinhola e da tampa. Os gabaritos dos cabos e conectores da V114 passaram pelos recortes. A simulação não verifica fixação física, molas ou continuidade elétrica.

## Estimativas do QIDI Studio

![Duas mesas da V115](mesas.jpg)

Mesmas posições e perfis da V114 na Q2 com PLA, bico de 0,4 mm, primeira camada de 0,16 mm, demais camadas de 0,28 mm, duas paredes, três camadas inferiores, quatro superiores e preenchimento de 15%. As velocidades externas e internas têm limites de 280 e 320 mm/s, sujeitas à vazão. A etapa 1 inclui a carcaça, o guia, a portinhola e a placa traseira. A etapa 2 inclui a tampa, a bandeja e as quatro metades das buchas duplas.

| Versão e vazão | Etapa 1 | Etapa 2 | Soma | PLA |
| --- | ---: | ---: | ---: | ---: |
| V114 a 20 mm³/s | 1h31min15s | 56min01s | 2h27min16s | 85,92 g |
| V115 a 20 mm³/s | 1h23min34s | 39min14s | 2h02min48s | 71,57 g |
| V114 a 24 mm³/s | 1h27min56s | 54min07s | 2h22min03s | 85,92 g |
| V115 a 24 mm³/s | 1h20min44s | 37min30s | 1h58min14s | 71,57 g |

A troca manual de mesa fica fora da soma. O QIDI Studio estimou 46,86 g na primeira etapa e 24,71 g na segunda. O G-code dos dois perfis deixou livres os três gabaritos de passagem no piso. Os quatro 3MF passaram na conferência de integridade, MD5 do G-code, quantidade e posição dos objetos. As vazões ainda precisam de teste com o filamento real.
