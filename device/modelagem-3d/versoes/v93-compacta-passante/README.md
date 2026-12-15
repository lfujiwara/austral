# Compacta v93 com malha triangular passante

As laterais e a bandeja usam triângulos pequenos, alternados e de cantos arredondados. Os fundos e a traseira têm aberturas passantes. A carcaça mantém a malha original do fundo e da traseira. As tampas mantêm o padrão da v87 e recebem a identificação V93.

A bandeja ocupa 57,6 × 101 mm e acrescenta 15 mm à caixa, que mede 62 mm de altura montada. Os ganchos entram 3,15 mm na carcaça. Para abrir, pressione as duas abas para dentro e puxe a bandeja para baixo. O CAD confirmou malhas fechadas, retenção com as abas soltas e liberação sem interferência nas oito posições amostradas com as abas pressionadas. Força, retenção sob carga e durabilidade aguardam teste físico.

## Fatiamento

Estimativas em PLA na QIDI Q2, com bico de 0,4 mm e camada de 0,32 mm. Os totais somam duas impressões.

| Variante | Massa | Tempo total |
| --- | ---: | ---: |
| v92 com rebaixos fechados | 96,67 g | 3 h 15 min 57 s |
| Estudo com triângulos grandes | 87,81 g | 3 h 13 min 05 s |
| v93 com triângulos pequenos no perfil de comparação | 84,91 g | 3 h 17 min 52 s |
| v93 com perfil mais rápido | 85,02 g | 3 h 16 min 40 s |

No perfil mais rápido, os deslocamentos curtos usam até 6.500 mm/s². A bandeja avulsa usa linhas externas de 0,46 mm e internas de 0,54 mm. Ela estima 11,84 g e 26 min 03 s, sem suportes. O conjunto estima 73,18 g e 2 h 50 min 37 s, com suportes. Picos de paredes externas e internas no G-code de 179,1 e 148,4 mm/s no conjunto e 111,8 e 133,1 mm/s na bandeja.

[Prévia](previa.jpg) · [Abertura](abertura.jpg) · [Vista 3D](vista-3d.html) · [Bandeja avulsa](bandeja-impressao.jpg)

O [OpenSCAD](compacta.scad) exporta a [carcaça](carcaca.stl), a [bandeja](bandeja.stl) e as [tampas AA](tampa-aa.stl) e [ESP32](tampa-esp.stl) nos modos 0, 1, 3 e 4. A bandeja impressa mede 18,15 mm incluindo os ganchos ocultos.
