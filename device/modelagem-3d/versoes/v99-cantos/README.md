# Compacta v99 com cantos arredondados

Base usada na revisão, [v98](../v98-tampa-aberta/README.md) em `e55f9ac`. O parâmetro `corner` do [OpenSCAD](compacta.scad) define o raio de 0,65 mm nos triângulos das laterais da carcaça e nas paredes e no fundo da bandeja. A malha anterior usava 0,294 mm. O passo continua em 5,32 mm.

A lateral direita tinha dois recortes altos com pontas vivas herdados da v81. Eles receberam o mesmo raio. A malha pequena agora deixa espaço ao redor desses recortes para evitar a união dos furos. A grelha da tampa e as aberturas orgânicas da carcaça permanecem como na v98.

[Carcaça](carcaca.stl) · [Bandeja](bandeja.stl) · [Tampa em posição de impressão](tampa-unica.stl)

![Detalhes da v99](detalhes.jpg)

## Conferência

O conjunto mede 57,6 × 101 × 62 mm. Cada STL forma um sólido fechado. A carcaça não intercepta a tampa nem a bandeja na posição montada. Faltam testar a montagem física e a limpeza.

O fatiamento das 14 peças manteve a disposição e o perfil da QIDI Q2, com PLA, bico de 0,4 mm, camada de 0,32 mm, suportes em árvore manuais e sem brim. O perfil define 280 mm/s nas paredes externas e 320 mm/s nas internas. As estimativas usam o consumo de filamento e o tempo total do G-code.

| Revisão | PLA | Tempo |
| --- | ---: | ---: |
| v98 | 78,69 g | 2 h 58 min 55 s |
| v99 | 79,44 g | 2 h 59 min 58 s |

![Posições das peças no 3MF fatiado](mesa.jpg)
