# Compacta v95 com tampa única

Uma tampa cobre as quatro pilhas AA e o compartimento do ESP32. Pressione as duas abas da seção das pilhas e levante a tampa. Na seção eletrônica, as antigas travas funcionam como guias, com folga para deslizar na abertura. A parte sólida da tampa cobre a região dos fios das pilhas.

A tampa de 57,6 × 101 × 22,55 mm inclui as guias inferiores. O conjunto mede 62 mm de altura com a bandeja inferior de 15 mm. A malha de triângulos passantes usa passo de 7,6 mm na tampa, nas laterais da carcaça e na bandeja. A traseira e o fundo da carcaça mantêm a malha existente. A identificação V95 fica em relevo na face interna da tampa para permitir que a face externa apoie na mesa.

O CAD confirmou uma única malha fechada para a tampa, assentamento na carcaça e folga sobre o volume de referência do ESP32. A simulação pressionou as abas em 1,45 mm por lado e confirmou a retirada sem interferência ao longo de 18 mm, amostrada a cada 0,5 mm. A tampa sem pressão apresenta retenção durante o levantamento. Força, folga percebida e substituição das pilhas à mão aguardam teste físico.

## Fatiamento

Estimativas em PLA na QIDI Q2 com bico de 0,4 mm e camada de 0,32 mm. A tampa imprime com a face externa para baixo. A versão sem suportes foi a mais rápida no fatiador e gerou a estimativa abaixo. Com suportes orgânicos automáticos, a tampa avulsa estima 15,72 g e 37 min 16 s.

| Peças | Massa estimada | Tempo estimado |
| --- | ---: | ---: |
| Tampa avulsa, sem suportes | 15,44 g | 36 min 19 s |
| Conjunto de 13 peças | 66,57 g | 2 h 37 min 23 s |
| Bandeja inferior avulsa | 13,58 g | 32 min 37 s |
| Conjunto e bandeja, em duas impressões | 80,15 g | 3 h 10 min |

Os picos programados de parede externa e interna da tampa avulsa são 150,4 e 136,7 mm/s. A qualidade das abas impressas sem suporte aguarda prova física.

[Prévia aberta e fechada](previa.jpg) · [Vista 3D](vista-3d.html) · [Tampa na mesa](tampa-na-mesa.jpg)

O [OpenSCAD](compacta.scad) exporta a [carcaça](carcaca.stl), a [bandeja](bandeja.stl) e a [tampa única](tampa-unica.stl) nos modos 0, 1 e 3. O modo 2 exporta a tampa na orientação de montagem. As demais peças usam os arquivos das versões anteriores.
