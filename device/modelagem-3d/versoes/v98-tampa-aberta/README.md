# Compacta v98 com tampa aberta

A grelha tem aberturas grandes e nervuras contínuas. Ela preserva a moldura, os encaixes, os rasgos de cabos e a cobertura sobre os rabichos. O tampo de 1,28 mm mantém a altura total de 62 mm com a bandeja identificada da v98. O CAD conferiu a malha fechada, o curso de abertura e a folga para os dois cabos de referência de Ø2,4 mm e o regulador ilustrado. A fixação do regulador e a resistência da peça impressa aguardam prova física.

A [vista 3D](montagem.html) separa a vista geral, a passagem de cabos e o corte dedicado ao regulador. Os movimentos de montagem e desmontagem da v98 passaram pela conferência em 2.379 posições.

## Comparação de impressão

Foram testadas nervuras longitudinais, grelha transversal e nervuras diagonais. O teste usou a mesma posição na mesa, a face externa para baixo e o mesmo perfil PLA da QIDI Q2, com bico de 0,4 mm, camada de 0,32 mm e sem suportes para as tampas avulsas. Os estudos de manufatura por extrusão e otimização topológica orientaram a comparação de orientação, espessura mínima e necessidade de suporte. [Restrições de manufatura na otimização topológica](https://www.mdpi.com/2411-9660/7/1/8) · [Otimização topológica para extrusão de polímeros](https://pmc.ncbi.nlm.nih.gov/articles/PMC10133987/)

| Tampa avulsa | Tempo estimado | PLA estimado |
| --- | ---: | ---: |
| v97, malha fina | 35 min 46 s | 16,31 g |
| Nervuras longitudinais, tampo de 1,6 mm | 25 min 33 s | 11,26 g |
| Grelha transversal, tampo de 1,6 mm | 25 min 26 s | 11,18 g |
| Nervuras diagonais, tampo de 1,6 mm | 25 min 53 s | 11,38 g |
| **Grelha transversal, tampo de 1,28 mm** | **24 min 49 s** | **10,84 g** |
| TopOpt adaptado para impressão plana | 26 min 49 s | 11,98 g |

A grelha de 1,28 mm foi a mais rápida. O G-code da tampa avulsa chega a 150,4 mm/s nas paredes externas e 126,0 mm/s nas internas. O conjunto completo tem 14 peças em uma mesa e estima 78,69 g e 2 h 58 min 55 s. A prévia da bandeja usa as malhas e as posições de impressão do 3MF fatiado.

## TopOpt com 10 N

O modelo aplica 10 N para baixo em uma área central de 14 × 14 mm. Quatro regiões fixas representam o apoio da tampa na moldura. O domínio é o tampo plano de 57,6 × 101 × 1,6 mm, com as interfaces sólidas congeladas. O cálculo usa PLA isotrópico, com E de 3.500 MPa, coeficiente de Poisson de 0,35 e voxels de 0,533 mm.

O solver chegou ao limite de 38 iterações. O painel calculado ficou com 5,65 g, redução de 50,9% em relação ao envelope sólido. O caminho entre o centro e os apoios ficou conectado. A rigidez calculada nesse modelo foi de 36,1 N/mm. A tampa derivada para impressão usa o contorno projetado do TopOpt sobre o tampo de 1,28 mm, com os encaixes exatos. A rigidez do painel do solver vale para a geometria simulada antes dessa adaptação. Resistência e comportamento do PLA impresso aguardam ensaio.

[Identificação das peças](identificacao.jpg) · [Bandeja inferior](bandeja.stl) · [Comparação visual](comparacao.jpg) · [Bandeja fatiada](bandeja-fatiada.jpg) · [OpenSCAD](compacta.scad) · [Tampa vencedora](tampa-unica.stl) · [Carcaça](carcaca.stl)
