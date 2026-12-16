# Compacta v111 com paredes mais finas

A geometria parte da [v110](../v110-carcaca-aliviada/README.md), commit `8c7dcf4`. Nas áreas aliviadas da carcaça, a lateral cai de 1,04 para 0,84 mm e o fundo interno vai de 1,12 para 0,98 mm. O teste mantém triângulos, mini-hexágonos, a traseira, os reforços junto aos encaixes e as oito meias-buchas avulsas.

![Comparação das duas espessuras](espessuras.jpg)

O fundo aliviado deixa 0,02 mm entre as duas transições G2 de 0,48 mm. A geometria da carcaça, a parte inferior e a tampa foram exportadas pelo [OpenSCAD](compacta.scad) nos modos 0, 1 e 3. As malhas ficaram fechadas. As seções externas conferidas mantiveram as contagens de aberturas. As interfaces com tampa, bandeja e portinhola ficaram sem interseção na posição montada.

O conjunto mantém 57,6 × 103,8 × 62 mm com a portinhola. A resistência da carcaça fina, o encaixe e a limpeza aguardam teste físico.

## Fatiamento comparativo

A comparação mantém as mesmas 14 peças e posições na QIDI Q2, com PLA, bico de 0,4 mm, primeira camada de 0,16 mm e demais camadas de 0,28 mm. Em cada par, todas as configurações de impressão são iguais entre revisões.

| Carcaça | Perfil | PLA estimado | Tempo total estimado |
| --- | --- | ---: | ---: |
| v110 | 14 mm³/s | 80,71 g | 3 h 21 min 27 s |
| v111 | 14 mm³/s | 80,22 g | 3 h 21 min 36 s |
| v110 | 20 mm³/s | 80,71 g | 3 h 02 min 43 s |
| v111 | 20 mm³/s | 80,22 g | 3 h 03 min 11 s |

A carcaça v111 economizou 0,49 g de PLA e ficou 9 s e 28 s mais lenta nos respectivos perfis. A redução de tempo nas paredes internas foi compensada por mais deslocamentos e tempo em contornos com balanço. As estimativas do perfil de 20 mm³/s pressupõem calibração da vazão.

Os centros das 3.182 aberturas horizontais ficaram livres na projeção do G-code dos dois perfis. A cobertura estimada nos 2.634 pontos amostrados entre aberturas foi igual à da v110. A projeção encontrou extrusão em 1.565 de 1.632 pontos da primeira camada do fundo e em todos os 1.002 pontos das laterais. O método verifica trajetórias no fatiamento. A rigidez da parede mais fina ainda precisa de teste. A v110 continua como referência para menor tempo.

![Mesa de impressão da v111](mesa.jpg)
