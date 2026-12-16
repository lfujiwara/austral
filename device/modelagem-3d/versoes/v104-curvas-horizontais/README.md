# Compacta v104 com curvas G2 no topo e nos fundos

A v104 parte da v103, commit `b0ec694`. As bordas horizontais da v103 tinham 0,20 mm de transição na espessura e usavam camadas de 0,32 mm. A v104 amplia a transição para 0,48 mm nas duas faces da tampa, do fundo da bandeja e do fundo interno da carcaça. O recuo lateral da curva passa de 0,20 para 0,27 mm por face.

![Vistas ampliadas do topo e dos fundos](curvas.jpg)

A curva Bézier de grau cinco tem tangência e curvatura normal nula nas junções com a face e com a parede do furo. A continuidade pertence ao perfil matemático. O STL aproxima a curva em segmentos. O corte esquemático mostra a relação entre o perfil da borda e as camadas.

![Corte esquemático da borda e das camadas](secao.jpg)

O passo da malha segue em 3,46 mm na horizontal e 3 mm entre fileiras. A tampa reserva 41 posições que coincidiam com nervuras internas. Nas seções da malha, a passagem mínima dos triângulos pequenos nas faces horizontais mede cerca de 1,42 × 1,28 mm. A boca nominal mede 1,955 × 1,815 mm.

| Área | Aberturas com a transição ampliada |
| --- | ---: |
| Tampa | 667 |
| Fundo da bandeja | 881 |
| Fundo interno da carcaça | 725 |
| **Total** | **2.273** |

[OpenSCAD](compacta.scad) · [Curvas paramétricas](curves.scad) · [Vistas montadas](montagem.jpg)

## Verificação

As quatro peças são sólidos fechados. O conjunto mede 57,6 × 103,8 × 62 mm com a portinhola. A carcaça, a tampa, a bandeja e a portinhola encaixam na posição montada sem interseção nas interfaces conferidas. A projeção das trajetórias de extrusão deixou livres os centros dos 2.273 furos horizontais.

O fatiamento de 14 peças usa PLA, QIDI Q2, bico de 0,4 mm, suporte manual em árvore e sem brim. A primeira camada e as demais usam 0,16 mm. Os limites configurados são 280 mm/s na parede externa e 320 mm/s na interna. A transição de 0,48 mm equivale a três alturas de camada.

| Revisão | Camada | PLA estimado | Tempo total estimado |
| --- | ---: | ---: | ---: |
| v103 | 0,32 mm | 83,25 g | 3 h 16 min 03 s |
| v104 | 0,16 mm | 86,68 g | 5 h 05 min 17 s |

![Mesa com as 14 peças](mesa.jpg)

O acabamento, a limpeza e o encaixe físico aguardam teste.
