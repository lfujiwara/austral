# Estado da modelagem 3D

O checkout do Austral em `~/github/austral` está na branch `anderson`. O repositório mecânico local `case-termometro/` preserva 27 commits da pasta pessoal até `ea5bceb`, incluindo as revisões v07 a v23. Ele tem histórico próprio e fica fora do Git público do Austral.

A referência é o case v23 de quatro sondas, com buchas Ø15/10/4 mm e tampa AA de encaixe. O comando `./dev case-v23` foi executado neste checkout. O corpo e a tampa AA regenerados são malhas fechadas com dimensões e volumes iguais aos dos STL da v23. O Blender gerou as vistas fechada, aberta e dos encaixes. O QIDI Studio fatiou localmente a bandeja geométrica de 21 peças com os perfis de ABS azul, slot 2, e camada de 0,28 mm. Os arquivos gerados estão em `outputs/`. Os testes físicos do encaixe das buchas e da durabilidade da trava seguem pendentes.

O guia de modelagem fica no [README](README.md). As decisões mecânicas e as revisões ficam no `STATUS.md` e em `versoes/` do repositório local do case.
