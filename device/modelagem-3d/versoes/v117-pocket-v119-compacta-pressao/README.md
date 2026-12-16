# Pocket v117 e Compacta v119 com encaixe sob pressão

As duas versões partem das [caixas longitudinais](../v116-pocket-v118-compacta-longitudinais/README.md) do commit `43b3a72`. Mantêm duas fileiras de três AA, a eletrônica acima das pilhas, o rabicho interno com duas molas e os dois terminais separados na frente.

## Pressão nas pilhas

Cada AA entra por um chanfro e abre a própria garra. O trecho mais justo mede **14,21 mm** no CAD em repouso, com a divisória central fazendo o batente oposto. A AA de referência de **Ø14,80 mm** exige abrir cerca de **0,59 mm** nesse trecho. A abertura com a flexão de projeto chega a **14,96 mm**.

A divisória passou de 1,30 para 1,60 mm. Os recortes para os dedos ficaram entre as garras, para cada pilha apoiar contra uma parte contínua da divisória. A tampa inferior passou de 2,35 para 3,15 mm. A Pocket ganhou um cartucho de **39,10 mm** de largura, duas nervuras na tampa do cartucho e quatro guias externas com **0,15 mm de folga nominal por lado**. Batentes limitam o deslocamento longitudinal e vertical.

![Encaixe das pilhas na Compacta v119](compacta-garras.png)

[Encaixe da Pocket](pocket-garras.png) · [Cama da Pocket](pocket-cama.png) · [Cama da Compacta](compacta-cama.png) · [Pocket fechada](pocket-fechada.png) · [Compacta fechada](compacta-fechada.png)

## Fixação dos terminais

As duas lâminas frontais têm rasgos independentes com chanfro de entrada. O CAD usa lâminas de referência de **1,00 × 4,90 mm** com rasgos de **1,17 × 5,10 mm**. Dois parafusos M2 prendem a trava frontal. Os apoios da trava têm interferência vertical de projeto de **0,10 mm** para comprimir a borda inferior das lâminas. Os terminais da frente servem de batente para as duas fileiras, pressionadas pelas molas da ponta interna.

![Trava dos dois terminais frontais](trava-frontal.png)

## Conferência

O CAD confirmou as seis passagens em repouso em cada variante e o percurso das AA com a deflexão prevista das garras, amostrado a cada 0,50 mm. Conferiu ainda os percursos do rabicho, das duas travas, das lâminas e do cartucho Pocket. A interferência da trava frontal some na posição flexionada de referência. O fatiamento manteve as zonas de flexão e os rasgos frontais livres de suportes nas trajetórias amostradas. A força de inserção, o retorno das garras, a fixação das lâminas reais e a continuidade sob movimento aguardam teste físico.

## Bandejas

| Variante | Dimensões externas | PETG a 0,28 mm | Estimativa total | Alternativa a 0,24 mm |
|---|---|---:|---:|---:|
| [Pocket v117](pocket/bandeja-q2-petg.3mf), 8 peças | 174 × 53,66 × 44,40 mm | 177,27 g | 4 h 14 min 14 s | 176,20 g em 4 h 28 min 58 s |
| [Compacta v119](compacta/bandeja-q2-petg.3mf), 6 peças | 174 × 48,66 × 44,40 mm | 157,12 g | 3 h 45 min 40 s | 157,97 g em 4 h 01 min 49 s |

QIDI Q2 com PETG Basic, bico de 0,4 mm a 250 °C, mesa a 80 °C, câmara sem aquecimento, paredes externa e interna a 80 e 125 mm/s, suportes em árvore a partir da mesa e sem brim. O fatiador sinalizou a temperatura da mesa acima da transição vítrea registrada no perfil. Os 3MFs passaram na verificação de integridade. Os STL nas subpastas estão orientados para impressão.

[Prévia da Pocket](pocket/bandeja.png) · [Prévia da Compacta](compacta/bandeja.png) · [OpenSCAD](conjunto.scad)
