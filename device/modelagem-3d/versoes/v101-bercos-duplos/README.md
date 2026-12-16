# V101. Dois berços de duas AA

[Montagem](montado.png) · [Berços separados](separados.png) · [Presilhas](uniao.png) · [Bandeja](tray.png)

Imprima um AC e um DB. A montagem usa as faces planas costas com costas, com 0,20 mm reservados para fita dupla face fina. Essa espessura é uma hipótese. Aplique nas áreas planas comuns, deixando livres as janelas e a ponte transversal. Alinhe as extremidades das pontes AC e DB do mesmo lado. As pilhas entram e saem lateralmente com o conjunto fora da caixa. Não há tampa axial, postes ou quadro solto. A marcação das polaridades está neste guia e não foi gravada nas peças.

Cada berço mede 63,58 × 33,40 × 15,80 mm. O conjunto ocupa 63,58 × 33,40 × 31,80 mm. O CAD verificou a passagem das peças pela carcaça em passos de 0,50 mm, com o centro transversal em 28,30 mm. Cada malha é conectada. Com cilindros AA de 14,50 mm e comprimento total de 50,50 mm incluindo o botão, as presilhas rígidas bloqueiam a retirada. A trajetória lateral de 17 mm em passos de 0,25 mm ficou livre com recuo linear imposto de 0,90 mm na ponta das presilhas. A simulação de retirada não inclui o movimento das molas. Verificar na bancada a troca, a retenção com uma única pilha, o esforço, a aderência e a fadiga.

## Ligação 4S

Os arames usam as referências v11 da v100. Na extremidade das duas pontes, AC liga A+ a C− e DB liga D+ a B−. Na outra extremidade, instale CD entre C+ e D− após unir as costas. As saídas são A− e B+. A mola apoia no negativo. Cada positivo recebe o laço. O vão com as novas sedes é 55,13 a 55,14 mm. A compressão prevista é 0,86 a 1,87 mm para AA de 49,50 a 50,50 mm, fio de 0,30 mm e altura livre assumida de 6,20 mm.

Os cinco arames modelados não interceptam o plástico na posição nominal. As saídas terminam nos rasgos. Faltam fixação física dos rabichos, conexão ao aparelho, ensaios de pressão e continuidade. Os STL A, B, AC, DB e CD representam arames e não entram na bandeja. Gere-os com contacts.py e NumPy. No OpenSCAD, os modos 0 e 1 são os berços para impressão e 2 e 3 são as posições montadas.

## Fatiamento

QIDI Q2, ABS genérico, bico de 0,4 mm, camada de 0,28 mm, brim. Duas peças sem gabarito, sem avisos ou trajetórias de suporte. Estimativa de 9,12 g e 24 min 20 s. Máximas de 168,7 mm/s na parede externa e 132 mm/s na interna. O peso é de filamento e não inclui pilhas, fita ou fios.
