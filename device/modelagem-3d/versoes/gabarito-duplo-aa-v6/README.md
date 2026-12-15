# Gabarito duplo AA v6 com canais nas duas faces

Os rasgos alinhados com os formadores se comunicam por um canal em cima e outro na face que encosta na mesa da impressora. Na régua, encaixe o arame na canaleta aberta, apoie a ponta no batente do zero e use os traços de 2 em 2 mm como referência de corte até 5 cm.

O gabarito mede 92,6 × 14 × 9,65 mm. O CAD confirmou passagem de uma seção de 0,30 mm nos três canais. O G-code mantém a abertura do canal inferior nas primeiras camadas, fecha o teto por cima e conserva os 26 traços em duas camadas. O encaixe do arame e o corte aguardam teste físico.

Uma peça em PLA na QIDI Q2 estima 2,66 g e 7 min 14 s com camada de 0,28 mm, bico de 0,4 mm, duas paredes e 10% de preenchimento. O G-code atinge 151,7 mm/s na parede externa e 152,1 mm/s na interna. O perfil de 0,32 mm ganha 1 s e usa 2,84 g. A 0,28 mm com 100% de preenchimento, o fatiador estima 3,48 g e 7 min 45 s. Render e fatiamento em `outputs/gabarito-duplo-aa-v6/`.

[STL](gabarito-duplo-v6.stl) · [OpenSCAD](gabarito-duplo-v6.scad)
