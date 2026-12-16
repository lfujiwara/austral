# Gabarito v29 para o cartucho 2 × 2 v109

A v29 alarga e aprofunda os sulcos dos gabaritos AC e DB após o relato de dificuldade de acomodar o arame. A base é a [v28](../gabarito-duplo-aa-v28-cartucho-v109/README.md), commit `7b6d5f8`. Cada peça mede 36 × 16 × 9,64 mm. O passo de 16,30 mm entre centros segue o cartucho v109. Os dois furos de ancoragem continuam passantes, com Ø2,00 mm para arame de Ø0,30 mm.

| Geometria nominal | v28 | v29 |
|---|---:|---:|
| Largura do corte dos sulcos | 0,68 mm | 0,90 mm |
| Rebaixo do fundo no cone abaixo da linha de referência | 0,23 mm | 0,53 mm |
| Profundidade do sulco plano | 0,43 mm | 0,85 mm |
| Largura da entrada externa dos sulcos | 0,68 mm | 1,36 mm |

O cone mantém quatro voltas e os raios de referência da v28. A espiral positiva usa uma volta nominal, ante 1¼, para deixar material entre as bordas do canal mais largo. A marca de um ponto identifica AC e a de dois identifica DB.

![Formadores com cone e espiral mais profundos](gabaritos.png)

Passe a ponta pelo centro e segure a sobra reta por baixo. Enrole a partir do centro. Para tirar, solte a ponta por baixo e levante o contato pelo rebaixo da extremidade. A saída dos sulcos abre para cima.

O CAD confirmou as duas malhas fechadas, a passagem de um calibre de Ø1,96 mm pelos quatro furos e a extração vertical do arame virtual de Ø0,30 mm. Foram conferidas trajetórias acima do fundo dos sulcos e em torno dos quatro furos no G-code. Enrolamento, retirada e encaixe com arame real aguardam teste.

![Prévia da bandeja fatiada de duas peças](bandeja.png)

[3MF fatiado](gabaritos-v29-q2-pla.3mf) · [STL AC](gabarito-ac.stl) · [STL DB](gabarito-db.stl) · [OpenSCAD](gabarito.scad)

Duas peças em PLA genérico para QIDI Q2, bico de 0,4 mm, camada de 0,20 mm, mesa a 60 °C e bico a 220 °C, paredes externa e interna a 45 e 75 mm/s, sem brim, suportes ou aquecimento de câmara. Estimativa de 3,50 g e 22 min 37 s no total, com 12 min 37 s de percurso. A alternativa a 0,16 mm estima 3,62 g e 24 min 51 s no total. O QIDI Studio manteve o aviso de temperatura da mesa acima da transição vítrea do perfil de PLA.
