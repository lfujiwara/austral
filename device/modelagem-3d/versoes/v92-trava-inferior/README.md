# Compacta v92 com trava inferior

A bandeja se prende à carcaça por duas abas flexíveis, uma em cada lateral. Para abrir, aperte as duas abas para dentro e puxe a bandeja para baixo. Para fechar, empurre a bandeja por baixo até os ganchos entrarem nos alojamentos.

| Medida | Dimensões |
| --- | --- |
| Vão adicionado sob a carcaça | 57,6 × 101 × 15 mm |
| Altura útil central | 13,4 mm |
| Altura total do conjunto | 62 mm |
| Penetração dos ganchos na carcaça | 3,15 mm |
| Curso nominal de liberação das abas | 1,1 mm |

A bandeja tem 18,15 mm de altura no STL, contando os ganchos que ficam ocultos dentro da carcaça. O CAD confirmou retenção com as abas soltas e liberação sem interseção nas oito posições amostradas entre 0 e 4,5 mm de descida com as abas pressionadas. As quatro peças novas têm malhas fechadas. O esforço de abertura, a retenção sob carga e a durabilidade aguardam teste físico.

As laterais e a traseira usam triângulos arredondados de 0,48 mm de profundidade. O fundo da carcaça e o da bandeja usam rebaixos de 0,32 mm. Os triângulos das tampas mantêm a geometria da v87. As tampas recebem V92 em relevo.

## Fatiamento na QIDI Q2

Estimativas em PLA, bico de 0,4 mm e camada de 0,32 mm. A bandeja do conjunto mantém 14 peças e usa suportes. O compartimento avulso foi fatiado sem suportes.

| Peças | Estimativa de tempo | Estimativa de PLA |
| --- | ---: | ---: |
| Conjunto com seis rebaixos em cada fundo | 2 h 50 min 56 s | 78,33 g |
| Compartimento com seis rebaixos no fundo | 25 min 01 s | 18,34 g |
| Total em duas impressões | 3 h 15 min 57 s | 96,67 g |

No mesmo perfil, a grade com seis rebaixos em cada fundo economizou 51 s nas duas impressões em relação à grade com oito. Os picos programados de parede externa e interna são 179,1 e 148,4 mm/s no conjunto e 124,5 e 113,1 mm/s no compartimento. As estimativas e o encaixe ainda dependem de prova física.

[Abertura](abertura.jpg) · [Fundos e traseira](rebaixos.jpg) · [Vista 3D](vista-3d.html) · [Vista da bandeja avulsa](bandeja-impressao.jpg)

O [OpenSCAD](compacta.scad) exporta [carcaça](carcaca.stl), [bandeja](bandeja.stl), [tampa AA](tampa-aa.stl) e [tampa ESP32](tampa-esp.stl) pelos modos 0, 1, 3 e 4. O modo 2 mostra a bandeja na posição montada. Os parâmetros `deflection` e `drop` controlam a prévia do movimento. As demais peças usam os arquivos da [v87](../v87-compacta-vazados/README.md).
