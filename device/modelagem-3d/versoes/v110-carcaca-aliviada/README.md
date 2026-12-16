# Compacta v110 com alívio interno na carcaça

A v110 parte da [v108](../v108-mini-hexagonos/README.md), commit `eafd462`. O alívio remove material pelo interior das paredes laterais e do fundo da carcaça. A traseira, a divisória e as regiões dos apoios, travas e sondas conservam o reforço. As oito meias-buchas continuam avulsas.

![Material retirado e carcaça após o alívio](alivio.jpg)

Os [parâmetros do OpenSCAD](compacta.scad) permitem duas espessuras mínimas na região aliviada. O modo 0 exporta a carcaça de 1,04 mm nas laterais e 1,12 mm no fundo. O modo 5 exporta a carcaça de 1,30 mm nas laterais e 1,40 mm no fundo. O CAD calculou a retirada de 3,32 cm³ e 2,06 cm³, respectivamente, considerando a diferença geométrica em relação à v108. Os modos 1 e 3 exportam bandeja inferior e tampa para impressão com a marca V110.

As seções externas conferidas preservaram os contornos e a contagem de triângulos e mini-hexágonos da v108. O modelo mantém a curva da boca de fora. As bocas internas nos limites do alívio podem ficar parcialmente cortadas pela transição de espessura. As duas malhas da carcaça são sólidos fechados. As interfaces com tampa, portinhola e bandeja conferidas na posição montada ficaram sem interseção.

[Vista externa montada](montagem.jpg)

## Fatiamento

A comparação usa 14 peças nas mesmas posições da v108. O perfil usa PLA, QIDI Q2, bico de 0,4 mm, primeira camada de 0,16 mm e demais camadas de 0,28 mm. Os limites configurados são 280 mm/s nas paredes externas e 320 mm/s nas internas. Há suporte manual em árvore e a mesa dispensa brim.

| Carcaça | Perfil | PLA estimado | Tempo total estimado |
| --- | --- | ---: | ---: |
| v108 | Referência, 14 mm³/s | 85,15 g | 3 h 31 min 28 s |
| v110, laterais de 1,30 mm | Referência, 14 mm³/s | 82,13 g | 3 h 26 min 35 s |
| v110, laterais de 1,04 mm | Referência, 14 mm³/s | 80,71 g | 3 h 21 min 27 s |
| v110, laterais de 1,04 mm | 20 mm³/s, retração a partir de 9 mm e salto de 0,20 mm | 80,71 g | 3 h 02 min 43 s |
| v110, laterais de 1,04 mm | 22 mm³/s, retração a partir de 10 mm e salto de 0,12 mm | 80,71 g | 2 h 58 min 32 s |

Os três perfis da carcaça de 1,04 mm deixaram livres os centros das 3.182 aberturas horizontais amostradas no G-code. A projeção exclui suportes removíveis. As vazões maiores, a folga do bico nos deslocamentos, a fabricação das bordas e a rigidez das paredes finas aguardam teste físico.

![Mesmas 14 posições usadas nos perfis da carcaça de 1,04 mm](mesa.jpg)
