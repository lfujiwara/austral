# v108 | Cartucho em ABS na QIDI Q2

[3MF fatiado para Q2 com bico de 0,4 mm](cartucho-q2-abs.3mf) e [geometria sem perfil](geometria.3mf). Duas camas da [v107](../v107-polaridade/troca.scad) e duas presilhas da [v105](../v105-presilhas/presilha.scad). A base fica fora da bandeja.

![Bandeja do arquivo fatiado](refill.png)

| Estimativa do QIDI Studio 02.07.02.73 | Tempo total | ABS |
|---|---:|---:|
| v107 original | 26 min 59 s | 7,68 g |
| Apenas aproximar as peças | 26 min 54 s | 7,68 g |
| Perfil final com limpeza na retração | 19 min 57 s | 7,98 g |
| v108 com limpeza na retração desativada | 19 min 44 s | 7,98 g |

A v108 mantém camada de 0,28 mm, primeira camada de 0,20 mm, duas paredes, 15% de preenchimento, limite de 17 mm³/s e borda externa de 2,5 mm, sem suporte. Usa Arachne, paredes nominais de 0,55 mm, primeira linha de 0,55 mm, topo de 0,54 mm e preenchimento a 0°. Pequenos perímetros a 75%. Aceleração da primeira camada de 1.000 mm/s², parede externa de 8.000 mm/s² e topo e deslocamentos curtos de 5.000 mm/s². Retração a partir de 4 mm de deslocamento, elevação de 0,2 mm e limpeza na retração desligada. Pode aumentar fios entre peças e marcas de superfície.

O G-code preserva os oito sinais nas camadas de 0,48 e 0,76 mm. A seção central das oito garras tem pelo menos duas passadas nas camadas verificadas de 1 a 9,9 mm. O arquivo fatiado passou pelas verificações de integridade ZIP e MD5 do G-code. Falta imprimir para conferir acabamento, retenção e tempo real.

## Orientação das presilhas

[Comparação do par](orientacao/comparepar.png) e [comparação na bandeja completa](orientacao/compare.png), com o mesmo perfil e as mesmas malhas. O QIDI Studio estimou 19 min 44 s em pé, 18 min 56 s de costas e 19 min 16 s de lado no cartucho. De lado, o fatiador apontou regiões sem apoio. Em pé, cada camada acompanha o U da presilha. De costas, os braços sobem em camadas e a flexão pode separar essas camadas na raiz. O ensaio de flexão ainda está pendente. A bandeja principal mantém as presilhas em pé.

Arquivos de teste com a abertura para cima, [par de costas](orientacao/par-costas-q2.3mf) e [cartucho com as presilhas de costas](orientacao/cartucho-costas-q2.3mf).
