# Pocket v116 e Compacta v118 com seis AA longitudinais

As duas caixas acomodam seis AA deitadas em duas fileiras de três, ponta a ponta. A Pocket parte do [cartucho v115](../v115-cartucho-6aa/README.md), commit `a1137d5`. A Compacta parte da [v117](../v117-6s/README.md), commit `f7c3ede`. As bases anteriores estão preservadas. A tampa inferior dá acesso às pilhas. Um suporte separado posiciona o ESP32, o LM2596 e quatro saídas de sonda acima das pilhas.

| Variante | Como as pilhas entram | Dimensões externas com a marca |
|---|---|---:|
| Pocket v116 | O cartucho de 167,70 × 36,70 × 16,12 mm sai pela abertura inferior. | 174 × 53,66 × 43,60 mm |
| Compacta v118 | As pilhas entram pelos canais integrados na carcaça, com divisória rígida entre as fileiras. | 174 × 48,66 × 43,60 mm |

[Montagem Pocket](pocket-montagem.png) · [Pocket fechada](pocket-fechada.png) · [Montagem Compacta](compacta-montagem.png) · [Compacta fechada](compacta-fechada.png)

## Sede lateral do rabicho

![Sede chanfrada, ponte de mola e tampinha de retenção](sede-rabicho.png)

1. Acesse a ponta interna pela face de serviço inferior. Posicione o rabicho em U na entrada chanfrada e deslize o metal para a sede, de baixo para cima e transversalmente ao eixo das pilhas.
2. Aparafuse a tampinha de retenção com dois pontos M2. O ressalto da tampinha fecha a saída do metal e deixa as duas molas livres para comprimir contra as pilhas. Os pilotos medem Ø1,85 mm no CAD.
3. Na outra ponta, os dois contatos frontais ficam em recessos separados. As saídas positiva e negativa sobem ao compartimento da eletrônica. A Pocket tem passagens alinhadas para uma interface removível de dois polos. Os contatos comerciais dessa interface precisam ser definidos no protótipo.

Vistas pela ponta frontal, as pontas livres das duas fileiras têm sinais opostos. O rabicho une o positivo de uma fileira ao negativo da outra no fundo. Dentro de cada fileira os polos opostos fazem contato diretamente. O trecho de ponte entre os contatos fica alojado atrás da parede. Os fios frontais seguem por passagens independentes até o nível da eletrônica.

A distância útil entre o plano dos terminais e o assento das molas é 154,80 mm. Uma fileira de três AA de 50,70 mm deixa 2,70 mm para a mola comprimida. Três AA de 49,20 mm deixam 7,20 mm. Essas medidas orientam o protótipo da mola. A mola longa desta arquitetura exige um formador próprio para produção repetível.

## Conferência

O CAD verificou as pilhas de referência de Ø14,80 × 50,70 mm, a montagem nominal, a entrada do rabicho e a retirada da tampinha nas duas variantes, além da remoção do cartucho Pocket. As retiradas foram amostradas de 0,50 em 0,50 mm. Sem a tampinha, a trajetória ficou livre. Com a tampinha instalada, o modelo bloqueou o retorno do metal antes de 0,20 mm de movimento.

Os volumes de referência do ESP32, regulador, caminhos de fios e sondas passaram na conferência de interferência nominal. A placa de interface da Pocket, a fixação das placas reais, os terminais, a força das molas, a rigidez, o encaixe impresso e a continuidade sob carga aguardam teste físico. Os apoios das placas são referências de montagem. A alimentação deve permanecer desconectada durante a troca de pilhas.

## Impressão

| Variante | Peças | PLA a 0,28 mm | Tempo estimado total | Alternativa a 0,24 mm |
|---|---:|---:|---:|---:|
| [Pocket](pocket/bandeja-q2-pla.3mf) | 7 | 166,66 g | 3 h 16 min 25 s | 165,83 g em 3 h 31 min 58 s |
| [Compacta](compacta/bandeja-q2-pla.3mf) | 5 | 153,65 g | 2 h 57 min 51 s | 154,78 g em 3 h 14 min 57 s |

QIDI Q2, bico de 0,4 mm a 220 °C, mesa a 60 °C, câmara sem aquecimento, primeira camada de 0,16 mm, paredes externa e interna a 100 e 160 mm/s. O fatiador gerou suportes em árvore a partir da mesa, sem brim. O perfil de PLA sinalizou a temperatura de mesa acima da transição vítrea informada no perfil. Conferidos a integridade dos 3MF, os nomes das peças na mesa e os MD5 do G-code.

[Prévia da Pocket](pocket/bandeja.png) · [Prévia da Compacta](compacta/bandeja.png) · [OpenSCAD](conjunto.scad)

No OpenSCAD, os modos 0 a 19 usam a Compacta e os modos 20 a 39 usam a Pocket. Os modos de geometria de impressão são 0 a 3 e 11 na Compacta e 20 a 25 e 31 na Pocket. Os STL nas duas subpastas já estão orientados para impressão.
