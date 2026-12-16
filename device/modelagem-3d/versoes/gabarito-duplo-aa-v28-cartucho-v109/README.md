# Gabarito v28 para os contatos do cartucho 2 × 2 v109

Cada gabarito tem um cone para a mola negativa e uma espiral plana para o contato positivo, ambos para arame de Ø0,30 mm. Os centros ficam a 16,30 mm, conforme as posições das pilhas no [CAD do cartucho v109](../v109-camada/troca.scad). Use a peça de um ponto no berço AC e a de dois pontos no DB. Os sentidos de enrolamento são espelhados. Cada gabarito mede 36 × 16 × 9,27 mm.

O cone guia quatro voltas e usa os raios de 3,13 e 1,64 mm e a altura livre de 6,20 mm como referência do [estudo de contatos v104](../v104-base-aberta/README.md). A espiral plana cabe no envelope nominal de Ø4,50 mm, dentro dos 5,10 mm da região estreita do alojamento positivo da v109. Os dois centros têm furo passante de Ø2,00 mm, com entrada chanfrada.

![Cone, espiral e marcas dos gabaritos](gabaritos.png)

## Como soltar o arame

1. Passe a ponta pelo furo central e segure a sobra pela face de baixo. Use uma sobra reta para a ponta poder retornar pelo furo.
2. Acomode o arame no rasgo que liga o furo ao sulco e enrole da ponta do cone para a base ou do centro da espiral para fora.
3. Solte a sobra por baixo. Apoie o arame pelo rebaixo na extremidade do sulco e levante a peça na vertical. Os sulcos ficam abertos nessa direção.

A conferência em CAD usou malhas fechadas, calibre de Ø1,96 mm nos quatro furos e arame virtual de Ø0,30 mm ao longo dos dois perfis durante a retirada vertical. As passagens permanecem abertas no G-code. Falta verificar a folga impressa, o retorno elástico, a retirada com arame real e o assentamento no cartucho.

## Arquivos de impressão

![Prévia gerada pelo QIDI Studio para a bandeja de duas peças](bandeja.png)

[3MF fatiado](gabaritos-v28-q2-pla.3mf) · [STL AC](gabarito-ac.stl) · [STL DB](gabarito-db.stl) · [OpenSCAD](gabarito.scad)

Duas peças em PLA genérico para QIDI Q2. Bico de 0,4 mm a 220 °C, mesa a 60 °C, sem aquecimento de câmara, suportes ou brim. Camada de 0,20 mm e paredes externa e interna configuradas a 45 e 75 mm/s. O 3MF estima 3,49 g e 22 min 23 s no total, com 12 min 23 s de percurso. A alternativa a 0,16 mm estima 3,60 g e 24 min 37 s no total. As duas mantêm os furos abertos no fatiamento. O QIDI Studio sinalizou a temperatura da mesa acima da temperatura de transição vítrea do perfil de PLA. A bandeja ficou no repositório.
