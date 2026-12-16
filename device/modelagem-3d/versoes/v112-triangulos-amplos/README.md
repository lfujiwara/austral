# Compacta V112 com triângulos maiores

A [V112](compacta.scad) dobra o passo da malha da [V111](../v111-duas-etapas/README.md) e usa bocas de 4,65 × 4,30 mm. Os modos 0, 1 e 3 exportam carcaça, bandeja e tampa única. As dimensões externas sem as buchas são 57,6 × 103,8 × 62 mm.

![Vista externa](montagem.jpg)

O QIDI Studio estimou os tempos das duas mesas em PLA na Q2 com bico de 0,4 mm e camada de 0,28 mm. O perfil de referência mantém as duas paredes e as velocidades de 280 e 320 mm/s como limites externos e internos. O perfil rápido aumenta a aceleração externa para 16.000 mm/s², usa linhas de 0,50 e 0,58 mm e salto de 0,12 mm.

| Perfil | Corpo e pilhas | Tampa e bandeja | Total | PLA |
| --- | ---: | ---: | ---: | ---: |
| Referência, 14 mm³/s | 2h01min03s | 59min29s | 3h00min32s | 81,20 g |
| Rápido, 22 mm³/s | 1h37min34s | 48min10s | 2h25min44s | 81,50 g |

![Posições nas duas etapas](mesas.jpg)

O CAD confirmou três sólidos fechados e ausência de interseção entre carcaça, tampa, bandeja e portinhola nas posições verificadas. O G-code rápido deixou livres os centros das 494 aberturas horizontais. A separação mínima amostrada na região central da bandeja, a 0,001 mm da face, caiu de 0,375 mm na V109 para 0,242 mm. Essa redução motivou a revisão seguinte. A resistência e o encaixe físico aguardam teste.
