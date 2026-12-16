# Compacta v107 com hexágonos arredondados

A v107 parte da v105 em `6fd41b7` e agrupa seis triângulos vizinhos em um hexágono nas áreas livres da carcaça, da tampa e da bandeja. Os grupos completos viraram 457 hexágonos. Os 1.001 triângulos restantes ocupam as bordas e as áreas estreitas. A portinhola conserva o desenho dos canais dos fios.

![Comparação na mesma escala](comparacao.jpg)

Cada hexágono tem boca nominal de 4,55 × 5,00 mm. O perfil periódico arredonda os seis vértices com curvatura contínua. A transição G2 usa os mesmos parâmetros dos triângulos. Nas paredes laterais, o avanço e o recuo medem 0,20 mm. Na tampa e nos fundos, o avanço na espessura mede 0,48 mm e o recuo lateral mede 0,27 mm. O STL aproxima o perfil matemático com segmentos.

[OpenSCAD](compacta.scad) · [Vistas da caixa montada](montagem.jpg)

As seções do CAD conferiram 1.458 aberturas passantes. As quatro peças são sólidos fechados e as interfaces conferidas na posição montada não se intersectam. A caixa mede 57,6 × 103,8 × 62 mm com a portinhola. O G-code deixou livres os centros das 778 aberturas da tampa e dos dois fundos.

## Fatiamento

A mesa tem 14 peças nas mesmas posições do arranjo compacto da v105. O perfil usa PLA na QIDI Q2, bico de 0,4 mm, primeira camada de 0,16 mm e demais camadas de 0,28 mm. Os limites configurados são 280 mm/s nas paredes externas e 320 mm/s nas internas. O perfil usa suporte manual em árvore e dispensa brim.

| Revisão | Aberturas | PLA estimado | Tempo total estimado |
| --- | ---: | ---: | ---: |
| v105 | 3.743 | 84,48 g | 3 h 38 min 30 s |
| v107 | 1.458 | 81,62 g | 3 h 27 min 20 s |

![Mesa com as 14 peças](mesa.jpg)

Resistência, limpeza e acabamento aguardam teste físico.
