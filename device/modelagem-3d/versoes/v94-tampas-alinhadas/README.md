# Compacta v94 com tampas alinhadas

A [v86](../v86-compacta-guarda-fio/README.md) elevou a cobertura das pilhas em 4 mm para acomodar e proteger os fios e conectores. A tampa da eletrônica manteve a altura anterior até a v93.

A v94 eleva em 4 mm o teto da tampa do ESP32. Os encaixes continuam na altura original. As duas tampas chegam a 47 mm a partir da base da carcaça. O conjunto permanece com 62 mm de altura com a bandeja inferior de 15 mm. As tampas têm marca V94 em relevo e a carcaça tem a mesma marca em recorte passante.

O CAD confirmou uma malha conectada, ganho de 4 mm nos 110 pontos amostrados sob o teto sólido e ausência de novas interseções com a carcaça ou com a outra tampa. A faixa dos encaixes conserva a mesma geometria. A compatibilidade com a placa e os conectores físicos depende das medidas dos componentes.

## Fatiamento

Estimativas na QIDI Q2 em PLA, com bico de 0,4 mm, camada de 0,32 mm e suportes orgânicos.

| Peças | Massa estimada | Tempo estimado |
| --- | ---: | ---: |
| Tampa do ESP32 avulsa | 9,34 g | 29 min 25 s |
| Conjunto de 14 peças | 71,54 g | 2 h 56 min 56 s |
| Conjunto e bandeja inferior v93, em duas impressões | 83,38 g | 3 h 22 min 59 s |

O G-code da tampa avulsa chega a 166,5 mm/s na parede externa e 148,0 mm/s na interna. No conjunto de 14 peças, os picos são 179,1 e 148,4 mm/s. A impressão e o encaixe físico ainda aguardam teste.

[Comparação](comparacao.jpg) · [Vista 3D](vista-3d.html) · [Tampa avulsa](tampa-avulsa.jpg)

O [OpenSCAD](compacta.scad) exporta [carcaça](carcaca.stl), [tampa AA](tampa-aa.stl) e [tampa do ESP32](tampa-esp.stl) nos modos 0, 3 e 4. A [bandeja inferior](../v93-compacta-passante/bandeja.stl) é a da v93.
