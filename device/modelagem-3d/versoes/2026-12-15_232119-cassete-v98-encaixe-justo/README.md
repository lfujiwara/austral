# Pernas v98 com encaixe mais justo

**Reprovado em bancada.** Sob tração, a ponta fendida se fecha e o poste sai na vertical. Os quatro comprimentos usam essa ponta. A [v101](../v101-cassete-trava-t/README.md) requer base e tampa próprias.

Cada ponta ganhou 0,10 mm por lado no rabo de andorinha e no ressalto de retenção. A seção nominal mais larga passou de 8,18 para 8,38 mm. Os quatro pares mantêm 49,04, 47,04, 45,04 e 43,04 mm. As pernas usam a base e a tampa já impressas da v98.

O CAD verificou as quatro malhas, o curso de inserção com flexão prescrita, o assentamento e o bloqueio pelos batentes nas duas pontas. A força de montagem e a retenção precisam de teste físico. Para os dois gabaritos v18, o fatiamento rápido conserva as trajetórias entre as voltas nos pontos amostrados.

A bandeja inclui os quatro pares e os dois gabaritos v18. QIDI Q2, PLA branco no slot 4, bico de 0,4 mm, camada de 0,28 mm, quatro paredes e velocidades externa e interna de 90 e 150 mm/s. O G-code estima 23,00 g e 49 min 28 s. O arquivo foi salvo na QIDI e conferido por SHA-256. A partida aguarda início.

[Prévia da bandeja](bandeja.jpg) · [Arquivo salvo na QIDI](Pernas-v98-ABCD-Encaixe-Justo-Gabaritos-v18-PLA-S4.gcode.3mf) · [Bandeja editável](bandeja-editavel.3mf) · [OpenSCAD](pernas.scad)

## Perfis de impressão comparados

As pernas vão deitadas nos dois arquivos, com espessura de 5,10 mm na vertical. A bandeja com as oito pernas estima 8,54 g de PLA e 23 min 13 s. A bandeja completa com os dois gabaritos v18 estima 23,00 g e 49 min 06 s, redução de 22 s frente à referência. Os dois perfis usam 0,28 mm, quatro paredes e velocidades configuradas de 110 e 175 mm/s nas paredes externa e interna. Bico de 0,4 mm, PLA no slot 4 e vazão máxima de 14 mm³/s no perfil. Os tempos estimados se referem a cada bandeja.

O perfil com três paredes estimou 47 min 36 s na bandeja completa e reduziu a extrusão nas pernas. O perfil entregue conserva as quatro paredes. A conferência das trajetórias na camada superior dos gabaritos encontrou extrusão entre as quatro voltas. Os dois arquivos foram salvos na QIDI e conferidos por SHA-256. A partida segue pendente.

[Prévia só das pernas](somente-pernas.jpg) · [3MF só das pernas](Pernas-v98-ABCD-Somente-PLA-S4.gcode.3mf) · [3MF rápido com gabaritos](Pernas-v98-ABCD-Gabaritos-v18-PLA-Rapido-S4.gcode.3mf)

A QIDI aceitou a partida da bandeja das oito pernas em PLA branco no slot 4. O teste físico revelou perda de retenção vertical.
