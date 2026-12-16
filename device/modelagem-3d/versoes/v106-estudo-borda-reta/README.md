# Estudo v106 da borda reta

O ensaio parte da [v105](../v105-triangulos-maiores/README.md), commit `837f4d4`. O [OpenSCAD](compacta.scad) mantém a posição, o contorno da boca e a identificação física da v105. O recorte reto leva o contorno da boca até a outra face. Isso amplia a passagem interna e reduz a quantidade de material entre furos. O relevo que guia os fios fica fora da comparação.

![Comparação das bordas na mesma escala](comparacao.jpg)

As duas mesas usam as mesmas 14 peças nas mesmas posições e o mesmo perfil QIDI Q2. O perfil usa PLA, bico de 0,4 mm, camadas de 0,24 mm, primeira camada de 0,16 mm, suporte manual em árvore e sem brim. As velocidades configuradas das paredes externa e interna são 280 e 320 mm/s.

| Geometria | PLA estimado | Tempo total | Pontos entre furos com extrusão na primeira camada |
| --- | ---: | ---: | ---: |
| v105 com transição G2 | 85,86 g | 3 h 55 min 27 s | 1.061 de 1.061 |
| Estudo v106 com borda reta | 77,32 g | 3 h 50 min 55 s | 916 de 1.061 |

A economia estimada foi de 4 min 32 s e 8,54 g. As quatro malhas ficaram fechadas e passaram na conferência da posição montada. As contagens nas seções comparadas permaneceram iguais. O CAD registrou seis ciclos topológicos adicionais na carcaça com o corte reto, apesar da contagem igual nessas seções.

O G-code deixou livres os centros dos 2.273 furos horizontais. Na primeira camada, a projeção das trajetórias deixou sem extrusão 133 dos 422 pontos amostrados entre furos no fundo da bandeja e 12 dos 339 no fundo da carcaça. Os 300 pontos amostrados na tampa receberam extrusão. A análise digital indica risco de perda de continuidade nas regiões finas. O ensaio físico está pendente.

[Prévia da mesa do estudo](mesa.jpg)
