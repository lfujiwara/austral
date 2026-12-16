# v117 | Cartucho 6S com camas simétricas

![Camas e presilhas](camas.png)

As janelas, os reforços e as canaletas são espelhados, e as duas presilhas de 9,2 mm ficam na mesma altura. Os grampos das AA mantêm 9,5 mm de largura e a pilha central ganha grampos dos dois lados. As marcações seguem a polaridade de cada cama. A diferença geométrica entre as pontas das camas fica restrita ao recorte da chave da base, que impede encaixar o cartucho invertido. A [base joint v115](../v115-cartucho-6aa/base.stl) permanece compatível.

## Montagem elétrica

A partir do lado com a guia mais longa da base, a cama A–B–C apresenta −, +, − na face que encaixa. A cama oposta F–E–D apresenta +, −, + na mesma ordem.

![Canaletas no fundo e rabicho transversal](apoio.png)

| Local | Ligações |
|---|---|
| Dentro de cada cama | A+ a B− e E+ a F− |
| Rabicho que cruza a emenda | C+ a D− |
| Base joint | B+ a C− e D+ a E− |
| Saída | A− e F+ |

![Pontes na base joint](joint.png)

Passe os rabichos pelos furos no lado fechado de cada cama. Use isolamento nos trechos externos e prenda os fios nas canaletas. As passagens espelhadas existem nos dois lados. Use somente as que correspondem às ligações da tabela. Monte primeiro as pilhas do meio ao experimentar a inserção dos grampos. Na ponta aberta, os seis polos tocam os contatos da base. A ligação 6S se completa na base joint.

O CAD conferiu o assentamento das seis AA, o encaixe das presilhas, as três pontes do cartucho, as duas da base e o bloqueio das três orientações erradas. A comparação espelhada das camas encontrou diferenças apenas na região de encaixe da chave. O G-code preservou os doze sinais. Falta medir a pressão, validar a retenção e testar o esforço para tirar as pilhas centrais.

## Impressão

![Bandeja do cartucho](cartucho-tray.png)
![Bandeja do kit](kit-tray.png)

| Bandeja | PETG estimado | Tempo estimado |
|---|---:|---:|
| [Camas e duas presilhas](cartucho-q2-petg.3mf) | 13,12 g | 23 min 28 s |
| [Cartucho com base joint](kit-q2-petg.3mf) | 21,65 g | 40 min 56 s |

Cartucho de 31,60 × 57,30 × 60,30 mm. Conjunto com base de 41,10 × 57,30 × 71,20 mm. QIDI Q2, PETG, bico de 0,4 mm, camada de 0,28 mm, dois perímetros, sem suporte. Bico a 250 °C, mesa a 80 °C e elevação de 0,1 mm. Também estão disponíveis o [cartucho sem perfil](cartucho.3mf) e o [kit sem perfil](kit.3mf).
