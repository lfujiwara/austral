# Estudos de paredes planas

Os modelos de estudo partem da Pocket V160 e da Flat V161. Os rebaixos rasos das faces foram removidos. A região em volta de cada bucha e as interfaces continuam protegidas. Os estudos não têm número de revisão nem marca geométrica e não são peças para impressão. [Comparação Pocket](comparacao-pocket.png) · [Comparação Flat](comparacao-flat.png).

| Padrão | Pocket: bandeja principal | Flat: bandeja principal |
|---|---:|---:|
| Círculos | 130,78 g · 5 h 46 min 25 s | 127,12 g · 5 h 33 min 26 s |
| Triângulos | 131,89 g · 6 h 35 min 11 s | 128,62 g · 6 h 15 min 57 s |
| Hexágonos | 134,57 g · 5 h 31 min 04 s | 130,44 g · 5 h 18 min 42 s |

As seis bandejas incluem carcaça, tampa e duas tampinhas. QIDI Q2, PETG, bico de 0,4 mm, camada de 0,28 mm, três paredes, grade de 10% e suportes automáticos. Paredes externa e interna a 100 e 160 mm/s, limite de 15 mm³/s. As buchas não estão incluídas nos valores da tabela. Os três estudos omitem igualmente as marcas de versão; não são a geometria final numerada. Hexágonos tiveram o menor tempo nas duas variantes.

CAD e STL: as seis carcaças e seis tampas são malhas fechadas, com um componente cada. Raios nas faces frontal e traseira amostradas não encontraram rebaixos entre o plano exterior e a profundidade da parede. Essa amostragem não cobre cada ponto e não valida encaixes. As V162 e V163 receberam verificações adicionais de montagem. Fatiamento: as seis bandejas foram processadas sem aviso no QIDI Studio. Teste físico: não realizado para nenhum dos três padrões.

Para reproduzir um estudo, use `pocket.scad` ou `flat.scad`, `-D pattern=\"circulos\"`, `-D pattern=\"triangulos\"` ou `-D pattern=\"hexagonos\"`; os modos 20 e 27 geram carcaça e tampa de impressão. Faça a verificação CAD antes de qualquer uso físico.
