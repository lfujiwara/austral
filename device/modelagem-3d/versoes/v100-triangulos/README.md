# Compacta v100 com triângulos menores

A v100 reduz em 30% a largura e a altura das aberturas triangulares da [v99](../v99-cantos/README.md), commit `1f3a75c`. O parâmetro `window_scale` aplica a mesma escala aos cantos, com raio final de 0,455 mm. O passo de 5,32 mm, a grelha da tampa e os encaixes permanecem iguais.

![Comparação da lateral direita](comparacao.jpg)

As seções dos STL confirmam a mudança nas laterais da carcaça e nas quatro paredes e no fundo da bandeja. Os triângulos pequenos passaram de 2,792 × 2,592 mm para 1,955 × 1,815 mm. Os dois maiores passaram de 4,747 × 5,450 mm para 3,323 × 3,815 mm.

O conjunto mede 57,6 × 101 × 62 mm. Cada STL forma um sólido fechado. A carcaça não intercepta a bandeja nem a tampa na posição montada. O encaixe físico e a limpeza aguardam teste.

[OpenSCAD](compacta.scad) · [Carcaça](carcaca.stl) · [Bandeja](bandeja.stl) · [Tampa](tampa-unica.stl) · [Montagem e marcas](detalhes.jpg)

## Fatiamento

A mesma mesa de 14 peças usa PLA na QIDI Q2, bico de 0,4 mm, camada de 0,32 mm, suportes manuais em árvore e sem brim. O perfil define 280 mm/s nas paredes externas e 320 mm/s nas internas. O G-code estima o consumo e o tempo total.

| Revisão | PLA | Tempo |
| --- | ---: | ---: |
| v99 | 79,44 g | 2 h 59 min 58 s |
| v100 | 81,56 g | 3 h 01 min 21 s |

![Posições no 3MF fatiado](mesa.jpg)
