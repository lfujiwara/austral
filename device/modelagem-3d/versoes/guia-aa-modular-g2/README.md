# Guia simplificado G2 para a Compacta v88

A bandeja inferior recebe um dovetail em cada ponta e une os dois quadros que posicionam as pilhas. Os quadros ficaram 1,2 mm mais altos. A divisória solta entre as fileiras tem duas tiras com quatro apoios baixos. O G2 retira os quadros intermediários e os pinos do G1. O conjunto montado mede 33,5 × 52,15 × 36,1 mm.

O CAD conferiu a passagem de um calibre de Ø2 mm pelo canal inferior, o espaço das quatro AA de referência e a montagem na caixa da v88. O estudo confirmou deslizamento vertical em seis posições amostradas e bloqueio longitudinal dos dovetails no deslocamento simulado de 0,5 mm. A folga real, a retenção das pilhas e a rigidez das peças aguardam teste físico.

| Guia isolado | Tempo estimado | PLA |
| --- | ---: | ---: |
| Modular G1 | 26 min 06 s | 7,72 g |
| Simplificado G2 | 13 min 58 s | 4,74 g |

As bandejas foram fatiadas com o mesmo perfil de PLA na QIDI Q2, bico de 0,4 mm, camada de 0,32 mm e suporte orgânico automático. Para o G2, o fatiador estima cerca de 27 s nas trajetórias de suporte. Os picos programados foram 142,2 mm/s na parede externa e 143,6 mm/s na interna.

[Montagem explodida](montagem-g2.jpg) · [Bandeja com labels](bandeja-g2.jpg) · [3MF de teste](guia-g2-PLA-Q2.3mf) · [Modelo editável](guia-g2.scad)

## Comparação com quadros integrados

Foram fatiadas quatro orientações com os dois quadros unidos à bandeja e a divisória solta. Com o mesmo perfil do G2, a opção integrada mais rápida apoiou o quadro traseiro na mesa e estimou 26 min 27 s e 7,35 g. O G2 separado estima 13 min 58 s e 4,74 g. As trajetórias de suporte subiram de 27 s para 6 min 16 s na versão integrada. O CAD conferiu a alternativa integrada no envelope da v88. A comparação mantém o G2 separado como bandeja de teste.

[Render da opção integrada](comparacao-bandeja-integrada.jpg) · [OpenSCAD do comparativo](comparacao-integrada.scad)
