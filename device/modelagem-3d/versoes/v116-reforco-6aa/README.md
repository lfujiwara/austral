# v116 | Camas reforçadas e rabichos embutidos

![Camas reforçadas](camas.png)

Os grampos que seguram as AA passaram de 7 para 9,5 mm e ganharam uma raiz mais espessa. As presilhas que unem as camas passaram de 5,6 para 9,2 mm. A espessura estrutural das costas passou de 0,75 para 1,12 mm, com alívio de 0,75 mm nas regiões de assentamento das pilhas. As janelas ficaram menores, com faixas transversais maiores.

![Rabichos e canaletas](apoio.png)

Insira cada ponta reta do rabicho pelo lado das pilhas através do furo de 1,45 mm. A mola ou o laço fica assentado no lado interno. Acomode os trechos isolados nas canaletas externas de 1,9 mm de largura, com aprox. 1,07 mm abaixo da face. Use fita isolante adequada para prender e cobrir os trechos externos. Faça a ponte transversal depois de unir as camas. A retenção dos rabichos ainda precisa ser ensaiada.

Mantenha as ligações e a [base 6S da v115](../v115-cartucho-6aa/README.md). A v116 usa as novas camas e presilhas em conjunto. O script [contacts.py](contacts.py) gera as geometrias de referência do arame.

![Cartucho reforçado na base 6S](kit.png)

O CAD conferiu as seis pilhas assentadas, as três rotas no cartucho, os seis contatos da base, o encaixe estático das presilhas e as três rotações proibidas da base. A folga nominal mínima entre presilha e pilha é de aproximadamente 0,12 mm. A rapidez da montagem, a retenção sob puxão e o ganho de rigidez precisam de teste físico.

## Impressão

![Bandeja de reposição](cartucho-tray.png)
![Bandeja com base](kit-tray.png)

| Bandeja | Medidas montadas | PETG estimado | Tempo estimado |
|---|---:|---:|---:|
| [Camas e duas presilhas](cartucho-q2-petg.3mf) | 31,60 × 57,30 × 60,30 mm | 11,96 g | 21 min 46 s |
| [Cartucho com base](kit-q2-petg.3mf) | 41,10 × 57,30 × 71,20 mm | 20,50 g | 38 min 36 s |

QIDI Q2, PETG, bico de 0,4 mm, camada de 0,28 mm, dois perímetros, sem suporte. Bico a 250 °C e mesa a 80 °C. Elevação de 0,1 mm nos deslocamentos. Doze sinais de polaridade conferidos no percurso. Arquivos sem perfil disponíveis para o [cartucho](cartucho.3mf) e o [kit](kit.3mf).
