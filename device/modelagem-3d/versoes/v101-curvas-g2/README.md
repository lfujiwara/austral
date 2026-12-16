# Compacta v101 com curvas G2 nos triângulos

A revisão parte da [v100](../v100-triangulos/README.md), commit `68033ee`. A carcaça tem 160 triângulos pequenos e dois grandes. A bandeja tem 84 nas paredes e 180 no fundo. Os 426 recortes usam o mesmo perfil de transição. A grelha da tampa e as interfaces de encaixe mantêm a geometria anterior.

![Comparação das laterais](comparacao.jpg)

## Geometria

[OpenSCAD](compacta.scad) usa as [curvas paramétricas](curves.scad) com BOSL2. O contorno é uma curva periódica de duas harmônicas, sem segmentos retos. A borda percorre 0,20 mm em cada face. Uma Bézier de grau cinco com três pontos de controle colineares em cada extremidade dá tangência e curvatura normal nula nas junções com a face e a parede do furo.

A continuidade G2 descreve o perfil matemático. O STL aproxima o contorno com 48 amostras nos furos pequenos e 72 nos grandes. Cada borda usa seis intervalos. O corte ultrapassa a face em 0,00004 mm para evitar faces coincidentes.

| Abertura | Boca nominal | Passagem interna |
| --- | ---: | ---: |
| Pequena | 1,955 × 1,815 mm | 1,555 × 1,415 mm |
| Grande | 3,323 × 3,815 mm | 2,923 × 3,415 mm |

As seções dos STL confirmaram as aberturas nas duas faces e a redução na passagem interna. A [carcaça](carcaca.stl), a [bandeja](bandeja.stl) e a [tampa](tampa-unica.stl) formam três sólidos fechados. A carcaça não intercepta as outras duas peças na posição montada. O conjunto mede 57,6 × 101 × 62 mm.

[Montagem e identificação](detalhes.jpg) · [Mesa de 14 peças](mesa.jpg)

## Fatiamento

A QIDI Q2 usa PLA, bico de 0,4 mm, camada de 0,32 mm, suportes manuais em árvore e sem brim. O perfil define 280 mm/s nas paredes externas e 320 mm/s nas internas. A posição das peças é a mesma nas duas estimativas de G-code.

| Revisão | PLA | Tempo total |
| --- | ---: | ---: |
| v100 | 81,56 g | 3 h 01 min 21 s |
| v101 | 82,47 g | 3 h 01 min 54 s |

A camada de 0,32 mm supera a extensão de 0,20 mm da curva. A impressão pode perder parte da suavidade. Acabamento, limpeza e encaixes aguardam teste físico.
