# Compacta v44 com troca pela extremidade

Aperte as duas abas laranja para dentro e puxe a tampa. Vire a abertura sobre a mão. A guia fica no corpo e separa as quatro AA. A cobertura superior continua fechada.

![Troca das pilhas](troca.jpg)

## Ligação das quatro AA em série

A face da tampa tem duas canaletas de 2,5 mm de largura e 1,5 mm de profundidade. Cada ponte usa um fio isolado. Prenda cada fio pelos dois pares de furos de 1,6 mm com laços isolantes. Deixe os nós fora das sedes dos contatos. A imagem mostra o percurso dos fios, sem os laços nem os terminais metálicos.

![Face externa com as duas pontes](pontes.jpg)

Vista pela abertura, com a cobertura para cima, os polos voltados para a tampa são os seguintes.

| Nível | Esquerda | Direita |
| --- | --- | --- |
| Superior | 4 positivo | 3 negativo |
| Inferior | 1 negativo | 2 positivo |

Na tampa, una 1− a 2+ e 3− a 4+. Na placa fixa, una 2− a 3+. A saída fica atrás em 1+ e 4−. A ligação difere da montagem antiga com saída dianteira. Use molas nos negativos e contatos fixos nos positivos. Confira o curso das molas, o isolamento, a continuidade e a polaridade antes de conectar a eletrônica.

## Arquivos e verificação

O [pacote STL](v44.zip) tem 14 peças orientadas para impressão. Para editar, extraia [a v43](../v42-v43-malha-ossea/v43-compacta.zip) ao lado de [compact.scad](compact.scad). Os modos 0 a 3 geram corpo, cobertura, guia e tampa nas coordenadas de montagem. O modo 4 mostra apenas os fios. A tampa do ESP, a placa traseira e as oito meias buchas mantêm a geometria anterior.

O conjunto com buchas e abas mede 59,9 × 103,8 × 42,2 mm. Os quatro canais de 15,2 mm passaram com cilindros de 15 mm ao longo da saída. As malhas fecharam sem colisões na montagem. A simulação geométrica de retirada usou deslocamento lateral de 2,1 mm por aba e passos de 0,1 mm. Os dois trajetos de fio passaram com diâmetro de 1,1 mm.

O G-code da Q2 estima 52,56 g de ABS Rapido e 2 h 26 min 55 s com suportes, camada de 0,28 mm e bico de 0,4 mm. Faltam testar a queda por gravidade, a força e a durabilidade das travas, o ajuste das molas e a ligação elétrica.

![Bandeja de 14 peças](bandeja.jpg)
