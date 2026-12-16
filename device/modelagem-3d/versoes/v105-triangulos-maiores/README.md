# Compacta v105 com triângulos maiores

A v105 parte da [v104](../v104-curvas-horizontais/README.md), commit `acbbd28`. O parâmetro `opening_size` aumentou em 4% a largura e a altura das bocas. Os centros e o passo da malha mantêm os 3.743 triângulos passantes. A boca nominal passou de 1,955 × 1,815 mm para 2,033 × 1,888 mm.

![Comparação na mesma escala](comparacao.jpg)

As curvas mantêm as transições G2 da v104. Nas faces horizontais, a menor faixa de material entre bocas vizinhas caiu de aproximadamente 0,39 para 0,33 mm. Nas laterais, caiu de 0,43 para 0,36 mm. Esses valores usam a distância mínima calculada entre os contornos amostrados de furos vizinhos. A espessura total dos painéis e as dimensões do conjunto, 57,6 × 103,8 × 62 mm com portinhola, permanecem iguais.

O CAD confirmou quatro sólidos fechados e zero interseção entre as peças nas interfaces de montagem conferidas. No G-code, os centros dos 2.273 furos horizontais ficaram livres. A projeção da primeira camada confirmou extrusão nos 1.061 pontos amostrados entre furos vizinhos dessas faces. A resistência das ligações finas e o acabamento aguardam teste físico.

[OpenSCAD](compacta.scad) · [Montagem](montagem.jpg) · [Curvas](curvas.jpg)

## Fatiamento

A mesa de 14 peças usa o perfil de PLA da v104 na QIDI Q2 com bico de 0,4 mm, primeira camada de 0,16 mm, demais camadas de 0,24 mm, suporte manual em árvore e sem brim. O perfil configura 280 mm/s nas paredes externas e 320 mm/s nas internas.

| Revisão | PLA estimado | Tempo total estimado |
| --- | ---: | ---: |
| v104 | 86,65 g | 3 h 57 min 15 s |
| v105 | 85,86 g | 3 h 55 min 27 s |

![Mesa com as 14 peças](mesa.jpg)

## Perfil de 0,28 mm

O perfil de 0,28 mm usa primeira camada de 0,16 mm e mantém as mesmas 14 peças, posições e suportes. O QIDI Studio estima **84,48 g de PLA e 3 h 39 min 06 s**, uma economia de 16 min 21 s frente ao perfil de 0,24 mm da v105.

O G-code deixou livres os centros dos 2.273 furos horizontais. Na primeira camada, houve extrusão nos 1.061 pontos amostrados entre os furos. O acabamento das curvas e a resistência aguardam teste físico. [Prévia da mesa a 0,28 mm](mesa-028.jpg)

## Disposição mais compacta na mesa

As 14 peças já encostam no plano da mesa. O teste moveu as peças apenas em X e Y e usou o mesmo perfil de 0,28 mm. A área ocupada pelas peças passou de cerca de 222 × 216 mm para 147 × 214 mm na disposição validada, com pelo menos 12 mm entre os retângulos de contorno das peças.

| Disposição | PLA estimado | Tempo total |
| --- | ---: | ---: |
| Original | 84,48 g | 3 h 39 min 06 s |
| Compacta | 84,48 g | 3 h 38 min 30 s |

O tempo de deslocamentos informado pelo fatiador caiu cerca de 38 segundos. O G-code manteve livres os centros dos 2.273 furos horizontais e manteve extrusão nos 1.061 pontos amostrados entre os furos na primeira camada. Um arranjo mais apertado, com folga mínima de 8 mm entre retângulos, apresentou conflito de percursos entre a tampa e a carcaça.

![Comparação das posições na mesa](mesa-compacta.jpg)
