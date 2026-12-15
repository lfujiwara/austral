# Compacta v46 com guias finas e canaletas abertas

As quatro AA compartilham o mesmo compartimento. As guias nas pontas têm 3,6 mm de comprimento. A tampa tem uma face de 2,4 mm e duas nervuras que sustentam os contatos e alojam as pontes. No CAD, a guia perdeu 41% do volume e a tampa perdeu 24% frente à v45.

![Guias curtas e fios nas canaletas da tampa](apoios.jpg)

## Montagem dos fios

1. Prepare os contatos com os fios ainda fora da caixa. Na face interna da tampa, deite cada ponte na canaleta aberta de 2,8 mm. Acomode o fio no fundo do rebaixo e assente os contatos nas sedes. Deixe o isolamento abaixo da superfície de apoio das pilhas.
2. Na placa traseira, encaixe lateralmente os fios nas quatro fendas abertas para as bordas. Passe os dois fios de saída por uma das janelas da divisória. Deixe folga para montar a placa sem tracionar os terminais.
3. Use a polaridade e a ligação em série da v44. Confira a polaridade, a continuidade e a pressão dos contatos com as pilhas montadas. [Esquema de ligação](../v44-tampa-aa/README.md#ligação-das-quatro-aa-em-série)

Aperte as duas abas, retire a tampa e vire a abertura sobre a mão para a troca das pilhas.

## Gabarito para as molas dos contatos negativos

[STL para imprimir](gabarito-mola.stl) · [OpenSCAD editável](gabarito-mola.scad) · [Render](gabarito-mola.jpg)

O gabarito cônico da revisão 2 tem um sulco helicoidal de quatro voltas, um rebaixo ligado ao furo de entrada na base e outro rebaixo que abre o sulco na ponta. O cone vai de Ø6,4 mm na base a Ø3,2 mm na ponta.

Imprima com a base na mesa, sem suportes. O gabarito mede 20 × 14 × 9,65 mm. Na QIDI Q2, o fatiamento em ABS com bico de 0,4 mm e camada de 0,16 mm estima 0,80 g e 5 min 05 s.

1. Passe uma ponta do fio de aço para mola de Ø0,3 mm pelo furo da base. Apoie o fio no rebaixo e segure a ponta por baixo.
2. Pressione o fio contra o sulco e siga as quatro voltas até o rebaixo da ponta.
3. Solte a ponta presa e desenrosque a mola em direção à ponta do cone. Deixe a ponta da base longa o suficiente para ligar ao contato e dobre a ponta livre para dentro da última volta.
4. Faça uma mola de prova. Meça o diâmetro depois de soltar o fio e confira o assentamento, a pressão com a pilha instalada e a continuidade antes de repetir para os quatro negativos.

### Versão de bancada

[STL de bancada](gabarito-mola-bancada.stl) · [Render](gabarito-mola-bancada.jpg) · [OpenSCAD no modo 1](gabarito-mola.scad)

A base de 6 mm tem uma área para prender com grampo e dois furos passantes de Ø4,5 mm para parafusos M4. Passe o fio pelo rebaixo até sair pelo canal na frente. Segure a ponta que saiu enquanto enrola o fio pelo sulco, da base à ponta do cone.

A peça mede 58 × 28 × 12,65 mm. Na QIDI Q2, a bandeja com seis unidades em PLA, bico de 0,4 mm, camada de 0,16 mm e quatro perímetros estima 41,81 g e 1 h 43 min 09 s sem suportes. O perfil usa 45 mm/s na parede externa e 100 mm/s na interna. Falta testar o enrolamento com a peça impressa.

## Arquivos e verificação

O pacote STL contém as 14 peças em posição de impressão. Para editar o SCAD, extraia as referências v43 e v45 ao lado da fonte. Os modos 0 a 3 geram corpo, cobertura, guia e tampa. O modo 5 gera a placa traseira. Os modos 4 e 6 são gabaritos dos fios. [STLs v46](v46.zip) · [OpenSCAD](compact.scad) · [Referência v43](../v42-v43-malha-ossea/v43-compacta.zip) · [Referência v45](../v45-compartimento-aa/v45.zip)

O conjunto com buchas e abas mede 59,9 × 103,8 × 42,2 mm. O CAD confirmou os quatro trajetos de saída com gabaritos de Ø15 mm, o curso da tampa e a passagem de gabaritos de fio de Ø2 mm nas canaletas, nas fendas e em cada janela da divisória. A troca das pilhas, o encaixe dos fios e a continuidade elétrica aguardam ensaio físico.

Na Q2, a bandeja com bico de 0,4 mm, camada de 0,28 mm e suportes estima 42,40 g de ABS Rapido e 2 h 08 min 09 s. A v45, fatiada com o mesmo perfil, estimava 45,46 g e 2 h 12 min 20 s.

![Bandeja de impressão](bandeja.jpg)
