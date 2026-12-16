# v114 | Cartucho AA com janela central

![Camas e conjunto](conjunto.png)

Imprima duas camas e duas presilhas de 5,6 mm, todas da v114. As presilhas antigas de 16,4 mm não cabem nos novos degraus. Alinhe as costas vazias e encaixe uma presilha em cada recorte lateral. Uma fica próxima da ponta aberta e a outra próxima da ponta com apoio. Carregue as AA de acordo com as oito marcações. O cartucho mede 31,6 × 41 × 58,9 mm. Cada presilha mede 4,24 × 8,71 × 5,6 mm.

![Passagem de fios](ponta.png)

A parede do apoio tem 1,30 mm fora do canal. A nervura central acomoda os rabichos. A base v106 e o [esquema elétrico](../v106-polos-livres/README.md) continuam separados. A ponte externa na base completa a série 4S.

## Fatiamento

![Bandeja comum aos dois perfis](refill.png)

Estimativas do QIDI Studio para uma bandeja com duas camas e duas presilhas em pé, sem base, pilhas ou gabarito. Os testes isolados usam a v109 como referência. Os ganhos não se somam diretamente.

| Teste | Tempo | ABS |
|---|---:|---:|
| v109 original | 18 min 21 s | 6,79 g |
| Janela e apoio reduzido, presilhas longas | 14 min 10 s | 5,05 g |
| Perfil rápido na geometria v109 | 13 min 08 s | 5,99 g |
| Presilhas curtas e degraus na v109 | 17 min 01 s | 6,32 g |
| Apoio com nervura e divisórias menores na v109 | 15 min 46 s | 5,77 g |
| v114 com o perfil v109 | 12 min 32 s | 4,35 g |
| [v114 com elevação de 0,10 mm](q2-abs-937.3mf) | 9 min 37 s | 3,98 g |
| [v114 sem elevação](q2-abs-910.3mf) | 9 min 10 s | 3,98 g |

[Geometria sem perfil](geometria.3mf), [camas paramétricas](troca.scad) e [presilha paramétrica](presilha.scad).

QIDI Q2, ABS, bico de 0,4 mm, camada de 0,28 mm, um perímetro, 15% em linhas, superfícies concêntricas, borda de 1,8 mm, sem suporte. Vazão limitada a 17 mm³/s. Primeira camada a 65 mm/s. Pico programado de 178,4 mm/s nas paredes externas no perfil de 9 min 10 s. Aceleração das paredes de 20.000 mm/s² e dos deslocamentos de 9.000 mm/s². A retração começa em deslocamentos de 7 mm.

## Conferência

No CAD, as camas são sólidos separados e não invadem as quatro AA na posição nominal. A entrada lateral foi simulada com abertura imposta de 2,6 mm nas garras. As presilhas passam com abertura imposta de 0,5 mm por braço e os degraus bloqueiam o deslocamento axial de 0,7 mm. A folga mínima entre presilha e AA é 0,40 mm. A base bloqueou as três rotações incorretas. Os oito canais passaram no calibre virtual de 1,2 mm.

Os dois arquivos fatiados têm a mesma prévia. O ZIP e o MD5 do G-code passaram na conferência. O percurso mantém os oito sinais, duas passadas na seção central das oito garras e duas nos braços das presilhas após a primeira camada.

Primeiro teste sugerido com elevação de 0,10 mm. Observar adesão, arrasto do bico e vibração. Verificar torção da janela, retenção das presilhas menores, saída oblíqua das pilhas, contato e isolamento. Nenhuma força ou duração foi medida fisicamente.
