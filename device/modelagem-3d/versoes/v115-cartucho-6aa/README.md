# v115 | Cartucho de troca rápida para seis AA em série

![Cartucho e base](kit.png)

Duas camas de três AA costas com costas, duas presilhas de 5,6 mm e uma base conectora exclusiva da v115. A base tem seis contatos, duas travas laterais e guias assimétricas. O cartucho é projetado para troca com reinício. As camas têm doze sinais gravados.

## Ligação em série

Com a extremidade aberta voltada para quem monta, identifique o lado da guia mais longa da base. A partir dessa guia, a cama A–B–C apresenta −, +, −. A cama oposta F–E–D apresenta +, −, + na mesma ordem. Cada sinal indica o polo que fica voltado para a base.

| Local | Ligações |
|---|---|
| Lado fechado do cartucho | A+ a B−, C+ a D−, E+ a F− |
| Base conectora | B+ a C−, D+ a E− |
| Saída para a alimentação | A− como negativo e F+ como positivo |

![Três pontes de contato](apoio.png)

O cartucho solto forma três pares 2S. As duas pontes externas da base completam a série 6S quando o cartucho encaixa. Use fio isolado nas pontes, com isolamento também nas passagens externas do cartucho. Deixe exposta apenas a área necessária para cada contato. O modelo da base mostra os seis rabichos independentes. Faça as duas pontes externas com fio ou bornes, sem PCB.

![Seis contatos da base](base.png)

O script [contacts.py](contacts.py) gera os STL de referência para os laços e molas. Eles representam arame, para visualização e conferência de folga. O desenho usa Ø0,30 mm como referência de protótipo. A pressão, a corrente admissível e a fixação dos rabichos dependem de ensaio físico. Confirme polaridade, continuidade, isolamento e tensão de entrada admissível do aparelho antes de conectá-lo.

## Impressão

![Bandeja de reposição](cartucho-tray.png)
![Bandeja completa](kit-tray.png)

| Bandeja | Tempo estimado | PETG estimado |
|---|---:|---:|
| [Duas camas e duas presilhas](cartucho-q2-petg.3mf) | 17 min 48 s | 7,21 g |
| [Cartucho e base](kit-q2-petg.3mf) | 29 min | 13,73 g |

QIDI Q2, bico de 0,4 mm, camada de 0,28 mm, PETG, sem suportes. O fatiado usa slot físico 2, bico a 250 °C, mesa a 80 °C, câmara desligada, um perímetro e elevação de 0,1 mm. A geometria sem perfil está disponível para o [cartucho](cartucho.3mf) e para o [kit](kit.3mf).

| Peça | Dimensões em mm |
|---|---:|
| Cama | 15,80 × 49,70 × 58,90 |
| Cartucho com presilhas | 31,60 × 57,30 × 58,90 |
| Base | 41,10 × 54,50 × 34,30 |
| Conjunto encaixado | 41,10 × 57,30 × 69,80 |

As dimensões excluem os trechos externos dos fios.

## Conferência

O CAD não indicou colisão no encaixe nominal com as seis AA, nos seis contatos da base ou nas pontes do cartucho. Testes geométricos de deslocamento reto encontraram batentes nas seis posições. A base bloqueou três rotações incorretas e liberou a saída reta com a flexão das travas imposta. O fatiador preservou os doze símbolos. Falta checar a retirada manual das AA centrais, a rigidez do cartucho carregado, a retenção sob sacudida e a continuidade sob carga.
