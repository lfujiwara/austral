# Estudo v91 de retenção das pilhas no cartucho

A v91 deriva da v90 desta branch, commit `9e202c1`. A v90 deixou as laterais das pilhas sem retenção transversal adequada. A v91 incorpora dois quadros transversais à armação, cada um com quatro passagens de Ø14,8 mm. Com a placa traseira instalada, os quadros impedem a saída lateral das pilhas de referência e as placas limitam a saída longitudinal. Para carregar ou trocar uma pilha, retire a placa traseira e deslize a pilha pelo eixo. A placa traseira possui furo central para parafuso; o parafuso, o aperto e a retenção real não foram testados.

A borda inferior nominal de cada passagem tem cerca de 0,75 mm de espessura radial. A resistência desses trechos, a qualidade do furo e as folgas dimensionais precisam de ensaio impresso. A v91 substitui a v90 como estudo ativo de retenção; as revisões anteriores continuam arquivadas.

## Verificações de CAD

A armação gerou uma malha conectada. Nas quatro posições, cilindros de referência Ø14,5 × 50,5 mm não intersectaram a armação quando assentados, passaram longitudinalmente com a placa traseira removida em passos de 0,5 mm e encontraram material ao serem deslocados 0,3 mm em cada uma das quatro direções laterais. Cada cilindro encontrou a placa traseira ao mover-se axialmente de 1,5 ou 2 mm na amostragem; na direção da frente encontrou a armação após 1,5 mm. São testes geométricos com cilindros rígidos, sem botão positivo, mola ou deformação.

Um calibre de fio Ø1,3 mm não intersectou os canais da armação. Para a retirada da carcaça, os trechos das linguetas foram deslocados rigidamente 0,5 mm e percorreram a abertura em passos de 0,5 mm sem interseção. A placa traseira percorreu o mesmo caminho sem interseção. O quadro foi reposicionado para não intersectar a tampa AA de referência v64 em posição assentada; não foi verificado o movimento de fechamento nem a tampa real impressa. A carcaça recebeu um aumento de 1,2 mm no topo e 0,2 mm na base da abertura frontal. Não foram verificados os demais componentes ou a força das travas.

## Fatiamento

A bandeja de prova tem carcaça, armação com aros, placa traseira e gabarito duplo AA v10 com régua. Na QIDI Q2, em PLA genérico, bico 0,4 mm, camada 0,28 mm e suportes automáticos, o fatiamento estima 46,75 g e 2 h 18 min 10 s. Os picos de extrusão em paredes externa e interna são 138,9 e 121,9 mm/s. A v90 com a mesma lista de quatro peças estimava 43,25 g e 2 h 07 min 53 s. A bandeja não inclui tampas, buchas, células, molas, fios, conectores ou parafusos. O 3MF foi verificado quanto à integridade e contém quatro objetos.

O cartucho sem conexões mede 35,9 × 62,26 × 35,2 mm. A carcaça sem tampa mede 57,6 × 101 × 40 mm. Medidas em CAD; massa e tempo são estimativas do fatiamento. A pressão dos contatos, os rabichos, o circuito 4S, a ligação removível, o isolamento, o encaixe real das AA, a resistência dos aros e a retenção precisam de teste físico. A geometria não demonstra ausência de risco de queda na peça física. Nada foi enviado à impressora.
