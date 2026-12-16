# Pocket v120 e Compacta v122 leves

A revisão parte dos contatos e bandejas do commit `231c0d3`. As quatro sedes, os rasgos, as tampinhas encaixadas, as chaves e a geometria das garras das pilhas continuam na posição anterior. As duas disposições da eletrônica usam as mesmas sedes.

As chapas receberam aberturas triangulares arredondadas, com nervuras diagonais entre os vãos. Na Compacta, os apoios laterais das garras passaram a ficar concentrados nos pontos de pressão das pilhas. A tampa inferior passou de 3,15 para 1,73 mm. A tampa da eletrônica perdeu espessura e ganhou vazados, mantendo os apoios dos parafusos. O piso do compartimento lateral passou de 4,10 para 1,74 mm no painel e manteve pés junto aos parafusos.

## STLs

O [visor de STL](visor-stl.html) usa as malhas das bandejas e suas posições de fatiamento. As peças individuais estão nas pastas [Compacta](stl/compacta/) e [Pocket](stl/pocket/). O [CAD dos berços e tampas](conjunto.scad) e o [CAD do compartimento lateral](lateral.scad) usam o mesmo [padrão de aberturas](vazados.scad).

| Disposição | STL na mesa | 3MF fatiado |
|---|---|---|
| Compacta acima | [6 peças](mesas/compacta-em-cima-unica.stl) | [Bandeja única](fatiamento/compacta-em-cima-unica.3mf) |
| Compacta lateral | [Cama](mesas/compacta-ao-lado-pack.stl) · [Eletrônica](mesas/compacta-ao-lado-eletronica.stl) | [Cama](fatiamento/compacta-ao-lado-pack.3mf) · [Eletrônica](fatiamento/compacta-ao-lado-eletronica.3mf) |
| Pocket acima | [8 peças](mesas/pocket-em-cima-unica.stl) | [Bandeja única](fatiamento/pocket-em-cima-unica.3mf) |
| Pocket lateral | [Cama e cartucho](mesas/pocket-ao-lado-pack.stl) · [Eletrônica](mesas/pocket-ao-lado-eletronica.stl) | [Cama e cartucho](fatiamento/pocket-ao-lado-pack.3mf) · [Eletrônica](fatiamento/pocket-ao-lado-eletronica.3mf) |

## Fatiamento

| Configuração | PETG anterior | PETG leve | Tempo leve | Redução de tempo |
|---|---:|---:|---:|---:|
| Compacta acima | 158,52 g | 108,26 g | 3 h 05 min 03 s | 51 min 25 s |
| Compacta lateral | 184,00 g | 121,43 g | 3 h 36 min 39 s | 52 min 32 s |
| Pocket acima | 178,46 g | 130,25 g | 3 h 41 min 15 s | 45 min 22 s |
| Pocket lateral | 206,55 g | 144,26 g | 4 h 12 min 30 s | 48 min 07 s |

Estimativas do QIDI Studio para Q2, PETG Basic, bico de 0,4 mm, camada de 0,28 mm, três paredes, 250 °C no bico, 80 °C na mesa, paredes a 105 e 165 mm/s e limite de 15 mm³/s. O mesmo arranjo com suporte em árvore gerou conflito entre trajetórias. O suporte em coluna eliminou o conflito. As configurações laterais somam a preparação das duas bandejas.

Conferidos os sólidos dos STL, o percurso dos rabichos e das travas, a retirada do cartucho Pocket e os vãos dos fios e das chaves no G-code amostrado. O QIDI Studio manteve o aviso de temperatura da mesa do perfil de PETG. Rigidez, encaixe e continuidade físicas aguardam teste.
