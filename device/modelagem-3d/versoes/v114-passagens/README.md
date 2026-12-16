# Compacta V114 com acesso à bandeja inferior

A [V114](compacta.scad) abre três passagens no piso da carcaça da [V113](../v113-triangulos-reforcados/README.md). As aberturas substituem parte da malha triangular. Um contorno contínuo evita deixar pontas de triângulos junto aos cabos. Os cantos têm raio de 1,4 mm. As travas, as bases dos apoios, a portinhola e as buchas duplas mantêm a geometria anterior. As peças maiores recebem a marca V114. Os modos 0, 1 e 3 exportam a carcaça, a bandeja e a tampa na orientação de impressão.

![Passagens e referências de montagem](acesso.jpg)

| Acesso | Centro no piso em mm | Abertura | Gabarito que atravessou no CAD |
| --- | --- | --- | --- |
| Lateral esquerda | X 6, Y 32,5 | 6,4 × 14 mm | 5,6 × 12 mm |
| Lateral direita | X 51,6, Y 32,5 | 6,4 × 14 mm | 5,6 × 12 mm |
| Sob o ESP32 | X 28,8, Y 83,5 | 20 × 12 mm | 18 × 10 mm |

As medidas usam a origem da carcaça no CAD. Os gabaritos retangulares atravessaram perpendicularmente ao piso. O tamanho indicado representa a seção testada, sem trava ou saliência adicional.

## Ordem de montagem

1. Deixe a bandeja e a tampa fora da caixa. Passe o conector central antes de instalar o ESP32. A placa ocupa o espaço acima do recorte. O trajeto inferior admite um cabo de referência de Ø2,4 mm entre a lateral esquerda e o espaço sob a placa.
2. Encaixe o ESP32 por cima. Una a placa de contatos traseira ao berço fora da caixa. Baixe os dois juntos pelas guias. Os recortes laterais ficam ao lado do berço.
3. Acomode os fios nos dois rasgos da divisória e posicione o regulador. Os rasgos admitem dois cabos de referência de Ø2,4 mm. As quatro entradas laterais aceitam gabaritos de Ø3,5 mm nos canais das buchas.
4. Com a alimentação desconectada, confira a polaridade, a isolação e a continuidade dos contatos antes de colocar as pilhas. Deixe folga nos fios ao fechar a bandeja. As quatro AA entram pelo próprio eixo, pela frente. A portinhola fecha com as presilhas recolhidas.

![Vista externa da Compacta V114](montagem.jpg)

## Alcance da verificação

O CAD conferiu os volumes da carcaça, tampa, bandeja, berço, placa traseira e portinhola. As trajetórias axiais das quatro pilhas de Ø14,5 × 50,5 mm ficaram livres. A placa de referência do ESP32 mede 53,1 × 28,4 × 9,8 mm. O regulador usa um modelo com placa e componentes dentro de 43 × 21 × 12,6 mm. Os movimentos do ESP32, do berço com a placa traseira, da portinhola e da tampa foram amostrados a cada 0,5 mm, com as presilhas recolhidas nos fechos. O regulador desce deslocado 0,35 mm para a frente da posição final.

As quatro posições em cada placa de contatos admitiram um gabarito axial de Ø0,3 mm. A simulação não inclui as molas reais nem o circuito de alimentação. Ela não comprova continuidade, pressão de contato, raio de curvatura dos fios, fixação do regulador, funcionamento elétrico ou resistência física. A placa de 70 × 50 mm do projeto de fenolite não faz parte desta montagem.

## Impressão

![Posições nas duas mesas da Q2](mesas.jpg)

A mesa 1 contém carcaça, guia AA, portinhola e placa traseira. A mesa 2 contém a tampa superior única, a bandeja e quatro metades das buchas duplas. O conjunto sem as buchas salientes mede 57,6 × 103,8 × 62 mm.

O QIDI Studio usa PLA, bico de 0,4 mm, primeira camada de 0,16 mm, demais camadas de 0,28 mm, duas paredes, três camadas inferiores, quatro superiores e 15% de preenchimento. Os perfis rápidos limitam as paredes externas e internas a 280 e 320 mm/s. A vazão limita a velocidade efetiva. Os totais excluem a troca manual da mesa.

| Revisão e vazão | Corpo e pilhas | Tampa, bandeja e buchas | Total estimado | PLA |
| --- | ---: | ---: | ---: | ---: |
| V113 a 20 mm³/s | 1h31min27s | 56min11s | 2h27min38s | 85,89 g |
| V114 a 20 mm³/s | 1h31min15s | 56min01s | 2h27min16s | 85,92 g |
| V114 a 22 mm³/s | 1h29min24s | 54min57s | 2h24min21s | 85,92 g |
| V114 a 24 mm³/s | 1h27min56s | 54min07s | 2h22min03s | 85,92 g |
| V114 de referência a 14 mm³/s | 1h58min44s | 1h14min19s | 3h13min03s | 85,21 g |

Com as buchas na segunda etapa nas duas revisões, a diferença a 20 mm³/s foi de 22 segundos. A carcaça perdeu cerca de 330 mm³ de volume sólido no CAD. O fatiador estima 0,03 g a mais na mesa completa.

Nos perfis de 20 e 24 mm³/s, a projeção das extrusões das peças deixou livres as três seções de passagem, os 463 centros de aberturas horizontais e os oito pontos de passagem de arame nas placas. O percurso da primeira camada cobriu os 590 pontos médios amostrados entre furos. Os arquivos 3MF passaram na verificação de integridade, contagem e posição dos objetos e MD5 do G-code.
