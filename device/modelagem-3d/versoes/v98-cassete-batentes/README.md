# Cassete AA 2×2 v98 com batentes e pernas reforçadas

A v98 integra as pernas flexíveis de 49,04 mm à base e à tampa de pressão. Em cada um dos quatro encaixes rabo de andorinha, a perna entra de fora e encontra uma parede de fundo de 1,70 mm. O ressalto arredondado de cada flanco entra no rebaixo da guia para reter a perna. Os alojamentos cresceram dos dois lados para acomodar as travas e manter material ao redor do rasgo.

As pernas mantêm os chanfros de entrada. O corpo cresceu de 4,24 para 5,40 mm de largura. Junto à ponta arredondada da fenda, a espessura geométrica de cada flanco passou de 1,02 para 1,45 mm. A peça é impressa deitada. O conjunto montado mede 33,25 × 43,00 × 58,98 mm.

O CAD conferiu as três malhas fechadas e o espaço para quatro corpos AA de Ø14,50 mm. A simulação geométrica conferiu a inserção com flexão prescrita, o assentamento e o bloqueio ao tentar passar 0,5 mm do batente nos encaixes dianteiros e traseiros. A resistência à retirada em linha reta aparece no modelo como interferência dos ressaltos. A força de encaixe, a fadiga e o contato elétrico precisam de teste físico.

A bandeja reúne base, tampa, duas pernas e os [dois gabaritos v12](../gabarito-duplo-aa-v12/README.md). O perfil da QIDI Q2 usa PLA, bico de 0,4 mm, camada de 0,24 mm, quatro paredes e 12% de preenchimento. Paredes externa e interna a 65 e 100 mm/s, sem suportes e sem brim. O G-code estima 23,91 g e 52 min 40 s. A mesma bandeja a 0,20 mm estima 23,25 g e 58 min 16 s. As seis peças e a integridade do G-code foram conferidas.

[Conjunto montado](montado.jpg) · [Prévia da bandeja](bandeja.jpg) · [Bandeja editável](bandeja-editavel.3mf) · [Bandeja fatiada](cassete-v98-e-gabaritos-v12-pla-q2.gcode.3mf) · [OpenSCAD](cassete.scad) · [Base](base.stl) · [Tampa](tampa.stl) · [Perna](perna.stl)

O [arquivo enviado à QIDI Q2](Cassete-v98-Gabaritos-v12-PLA-Branco-S4.gcode.3mf) seleciona o PLA branco no slot físico 4. A cópia lida da impressora corresponde ao SHA-256 do arquivo enviado. O G-code mantém bico a 220 °C, mesa a 60 °C e câmara desligada durante a impressão.
