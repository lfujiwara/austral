# Compacta V73: estudo de cabos e fixação

Base: V71, commit `2d77f58`. A carcaça incorpora o estudo eletrônico V70. A placa de contatos usa a geometria de lingueta da V68, reposicionada nos dois contatos negativos traseiros da ligação 4S. O berço marcado é o da V70. A tampa superior de pilhas é a V71.

A caixa recebe um compartimento inferior de 7 mm de altura externa e uma tampa que desliza pelos trilhos. O gabarito de dois cabos isolados de Ø1,8 mm passa em canais de Ø2,7 mm, desde a portinhola de contatos até a região do regulador. As pontas e as conexões reais não estão modeladas. A travessa do ESP tem duas pernas e ressaltos em alojamentos. O modelo inclui uma referência simplificada de ESP32 de 51,8 × 28,2 mm e uma referência aproximada do LM2596. Essas referências não são as placas físicas.

Seis fragmentos desconectados foram removidos da referência V70 pelo [script de limpeza](limpar-referencia.py). A carcaça mede 57,6 × 101 × 47 mm sem tampas e sem buchas. A altura com tampa superior V71 é 50 mm. A tampa inferior tem 53,6 × 98,9 × 1,35 mm. As molas traseiras invadem 0,25 mm do cilindro de referência da pilha, representando pré-carga. Não há simulação de deformação.

O CAD não encontrou interseção volumétrica do gabarito dos fios com o berço, os cilindros das pilhas, o ESP, a portinhola aliviada, a carcaça ou a tampa inferior. Não encontrou interseção entre a placa de contatos e o berço. A trava assentada não intersecta o ESP nem a carcaça. No deslocamento vertical da trava houve contato geométrico com os ressaltos, necessário ao encaixe, sem cálculo de flexão ou força. A tampa inferior foi deslocada longitudinalmente em passos de 2 mm sem interseção com a carcaça. A tampa superior e a carcaça compartilham superfície nominal em z=40 mm, sem espessura de sobreposição detectada no corte inspecionado.

A tampa inferior ainda não tem retenção contra deslizamento. A fixação do regulador, as terminações elétricas, o isolamento, os raios reais de curvatura e o arranjo das pontes 4S precisam de projeto e ensaio. A travessa precisa de ensaio de inserção, retenção e resistência ao USB-C. As quatro pilhas e os módulos são referências. Não foi feito fatiamento nem teste físico; esta revisão não é uma bandeja de impressão.

[Modelo editável](conjunto.scad) · [Carcaça](carcaca.stl) · [Tampa inferior](tampa-inferior.stl) · [Trava](trava-esp.stl) · [Placa com linguetas](placa-com-linguetas.stl) · [Portinhola com canais](portinhola-com-canais.stl).
