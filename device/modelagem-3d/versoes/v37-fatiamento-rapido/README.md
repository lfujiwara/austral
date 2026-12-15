# Bandejas rápidas da v37

O rolo azul é ABS Premium. Na Q2, o nome ABS Rapido foi selecionado porque era a opção disponível na interface. Para o rolo atual, use o [fatiamento em ABS Premium](#abs-premium-na-q2), baseado no perfil Generic ABS da Q2. Os números com o perfil ABS Rapido ficam como referência histórica.

A horizontal mantém o favo rebaixado, o quadro de quatro AA em série e a tampa da eletrônica com porcas cativas M3. A compacta usa quatro AA em série no arranjo 2×2 e duas tampas por encaixe. Ambas mantêm as quatro saídas com meias buchas e a canaleta inferior. A horizontal usa o cursor AA de 55° já conferido em CAD para o quadro v28.

| Modelo e dimensões com buchas | Peças | Perfil anterior | Perfil rápido | ABS Rapido |
| --- | ---: | ---: | ---: | ---: |
| Horizontal · 165,3 × 126,7 × 78,2 mm | 25 | 7 h 19 min 47 s | 5 h 24 min 33 s | 170,04 g |
| Compacta 2×2 · 75,3 × 69,7 × 58,4 mm | 15 | 2 h 17 min 29 s | 1 h 44 min 46 s | 68,77 g |

A comparação usa os mesmos arranjos de peças na Q2. O perfil anterior estimava 167,78 g e 67,57 g, respectivamente.

| Bandeja | ABS a 0,28 mm anterior | ABS Rapido Arachne a 0,28 mm | ABS Rapido Arachne a 0,32 mm | ABS Rapido com linhas mais largas a 0,32 mm |
| --- | ---: | ---: | ---: | ---: |
| Horizontal 1 | 5:14:15 | 4:07:23 | 3:49:19 | 3:42:08 |
| Horizontal 2 | 2:05:32 | 1:48:06 | 1:45:31 | 1:42:25 |
| Compacta | 2:17:29 | 1:55:50 | 1:48:16 | 1:44:46 |

## Projetos geométricos 3MF

- [Horizontal 1](horizontal-1.3mf) contém o corpo e a canaleta.
- [Horizontal 2](horizontal-2.3mf) contém as duas tampas, o quadro AA, oito cursores, oito meias buchas e quatro clipes de chicote.
- [Compacta](compacta.3mf) contém o corpo, a canaleta, as duas tampas, duas placas de contato 4S, o berço superior e oito meias buchas.

O perfil selecionado usa bico de 0,4 mm, duas paredes, primeira camada de 0,20 mm, Arachne, câmara a 45 °C, suporte automático e limite de vazão de 24,5 mm³/s do perfil ABS Rapido usado no teste. Larguras de linha de 0,48 mm na parede externa, 0,58 mm na interna, 0,60 mm no preenchimento e 0,52 mm na superfície superior.

O QIDI Studio confirmou 2, 23 e 15 objetos dentro da área de impressão. Os três 3MFs fatiados e os dois pacotes de STL binário estão em `outputs/caixa-v37-rapida/entrega/` no checkout de trabalho. A montagem física, a impressão dos encaixes com linhas mais largas e o acabamento aguardam teste.

[Modelos montados e passagem das sondas](Modelos-montados.jpg) · [Prévia das três bandejas](Bandejas-Q2.jpg).

## Comparação dos materiais

O QIDI Studio fatiou as mesmas três bandejas com os perfis Generic PLA e Generic PETG da Q2. O perfil genérico de PLA representa o PLA Premium branco até medir a vazão do rolo. O perfil genérico de PETG representa o PETG preto. Usei os limites dos perfis do fatiador, de 14 mm³/s para PLA e 12 mm³/s para PETG. Os dois usam bico de 0,4 mm e câmara sem aquecimento.

| Material | Horizontal 1 | Horizontal 2 | Horizontal completa | Compacta 2×2 |
| --- | ---: | ---: | ---: | ---: |
| ABS Premium, perfil Generic ABS | 4 h 12 min 27 s · 128,45 g | 1 h 47 min 36 s · 39,98 g | 6 h 00 min 03 s · 168,43 g | 2 h 00 min 21 s · 68,11 g |
| PLA | 4 h 38 min 33 s · 151,30 g | 1 h 54 min 34 s · 47,58 g | 6 h 33 min 07 s · 198,88 g | 2 h 14 min 41 s · 80,35 g |
| PETG | 5 h 01 min 50 s · 156,86 g | 2 h 00 min 12 s · 48,82 g | 7 h 02 min 02 s · 205,68 g | 2 h 26 min 36 s · 83,18 g |

O menor tempo de PLA saiu a 0,32 mm com linhas padrão no corpo e na canaleta da horizontal e na bandeja compacta. Na bandeja de tampas e acessórios da horizontal, o PLA ganhou com linhas mais largas. Para o PETG, o menor tempo nas três bandejas saiu a 0,32 mm com linhas mais largas. Veja as [medições por bandeja e perfil](comparacao-materiais.csv).

Os seis 3MFs fatiados foram conferidos. Cada pacote ZIP contém os três arquivos de um material e fica em `outputs/caixa-v37-materiais/entrega/` no checkout local. O G-code de PLA e PETG deixa a seleção do rolo para o mapeamento da Q2. Os valores são estimativas do fatiador. O aquecimento real e o encaixe das peças com os novos materiais precisam de ensaio físico.

## ABS Premium na Q2

O fatiamento saiu do perfil Generic ABS da Q2, com limite de 17 mm³/s, bico a 250 °C e câmara a 45 °C. A geometria e as posições são as mesmas. O melhor tempo nas três bandejas saiu a 0,32 mm com linhas mais largas. O perfil anterior ABS Rapido usava 24,5 mm³/s e bico a 260 °C após a primeira camada.

Os novos 3MFs ficam no pacote `V37-Q2-ABS-Premium-3MF.zip` em `outputs/caixa-v37-materiais/entrega/`. O QIDI Studio conferiu os objetos e a integridade dos arquivos. O G-code deixa a seleção do rolo para o mapeamento da Q2. A vazão e o encaixe destes lotes aguardam teste físico.

[Prévia revisada das três bandejas em ABS Premium](Bandejas-ABS-Premium-Q2.jpg).

## Tempo da canaleta inferior na Compacta

Na mesma bandeja e com o perfil ABS Premium a 0,32 mm, o QIDI Studio estimou 1 h 50 min 21 s e 68,11 g com a canaleta. Ao retirar apenas a canaleta da bandeja, a estimativa passou a 1 h 25 min 32 s e 51,73 g, uma diferença de 24 min 49 s e 16,38 g. É uma comparação de fatiamento. A canaleta original aloja as quatro buchas e guia os cabos das sondas.
