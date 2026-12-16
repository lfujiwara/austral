# Estudo v109 de buchas duplas

A carcaça [v108](../v108-mini-hexagonos/README.md), commit `eafd462`, tem duas saídas de termômetro por lateral, com centros a 39 mm. Cada metade dupla usa duas meias-buchas A da [v63](../v63-compacta-buchas-press-fit/README.md) unidas por uma ponte externa de 1,10 × 2,20 mm. Duas peças espelhadas fecham ao redor dos dois cabos. São quatro peças para os dois pares da caixa.

![Montagem e vistas das duas metades](montagem.jpg)

Cada meia-bucha dupla mede 7,80 × 54,40 × 7,63 mm na orientação de impressão. As nervuras e o canal nominal de 3,70 mm da bucha A mantêm as medidas de referência. O CAD conferiu a folga da ponte em relação à carcaça, nas duas laterais, e a passagem de quatro cabos de referência de 3,5 mm. Pressão de encaixe, tolerância ao espaçamento simultâneo e durabilidade da ponte aguardam prova física.

O [OpenSCAD](buchas.scad) exporta uma meia-bucha dupla no modo 0, quatro duplas no modo 1 e oito meias-buchas avulsas no modo 2. O [script de limpeza](limpar-malha.py) remove facetas degeneradas e duplicadas da exportação STL. O [STL da meia-bucha dupla](meia-bucha-dupla.stl) ficou fechado após a limpeza.

## Fatiamento

O teste das buchas manteve a posição dos oito encaixes na mesa e variou apenas a presença da ponte. O perfil usa PLA, QIDI Q2, bico de 0,4 mm, primeira camada de 0,16 mm e demais camadas de 0,28 mm, sem brim. O perfil configura 280 mm/s nas paredes externas e 320 mm/s nas internas.

| Buchas para os quatro termômetros | Peças | PLA estimado | Tempo total |
| --- | ---: | ---: | ---: |
| Meias-buchas avulsas | 8 | 2,98 g | 7 min 56 s |
| Meias-buchas duplas | 4 | 3,22 g | 8 min 40 s |

A ponte aumenta o tempo isolado em 44 s e o consumo em 0,24 g. As duas metades reduzem o número de peças manuseadas. A montagem física precisa validar se vale a pena encaixar as duas saídas ao mesmo tempo.

![Comparação das duas bandejas de buchas](comparacao.jpg)

Na mesa completa, a substituição das oito meias-buchas por quatro duplas reduz o total de 14 para 10 peças. Com o perfil e as outras seis peças da v108 nas mesmas posições, a estimativa passou de 3 h 31 min 28 s para 3 h 32 min 27 s. O consumo passou de 85,15 g para 85,39 g.
