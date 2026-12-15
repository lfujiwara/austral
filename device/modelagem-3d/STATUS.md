# Estado da modelagem 3D

O checkout do Austral em `~/github/austral` está na branch `anderson`. O repositório mecânico local `case-termometro/` preserva 27 commits da pasta pessoal até `ea5bceb`, incluindo as revisões v07 a v23. Ele tem histórico próprio e fica fora do Git público do Austral.

A referência é o case v23 de quatro sondas, com buchas Ø15/10/4 mm e tampa AA de encaixe. O comando `./dev case-v23` foi executado neste checkout. O corpo e a tampa AA regenerados são malhas fechadas com dimensões e volumes iguais aos dos STL da v23. O Blender gerou as vistas fechada, aberta e dos encaixes. O QIDI Studio fatiou localmente a bandeja geométrica de 21 peças com os perfis de ABS azul, slot 2, e camada de 0,28 mm. Os arquivos gerados estão em `outputs/`. Os testes físicos do encaixe das buchas e da durabilidade da trava seguem pendentes.

O [estudo de vazamento v24](outputs/estudo-vazados/Comparacao.jpg) foi executado no Austral. A armação aberta fatiada ficou em 111,50 g e 3 h 58 min 21 s. A referência v23 ficou em 159,50 g e 4 h 25 min 20 s na mesma bandeja de 21 peças. A validação física está pendente.

O [estudo de perfurações v25](outputs/estudo-perfuracoes/Comparacao.jpg) compara hexágonos e furos redondos. Os fatiamentos estimam 134,05 g em 4 h 47 min 51 s e 133,78 g em 4 h 48 min 52 s, respectivamente. Ambas as alternativas passaram na conferência das interfaces no CAD.

O suporte AA 4S v27 incorpora o teste físico da v16. A nova base tem uma longarina central e uma fixação no centro de cada régua. Os calços dianteiros e a saída do rabicho foram conferidos no CAD. O lote está fatiado e ainda precisa de teste físico.

A v28 reúne as réguas 4S em um quadro treliçado com acesso aos oito ajustes. O lote completo também contém gabarito e refis de régua para um ensaio posterior com molas. O CAD e o fatiamento foram concluídos. A montagem física está pendente.

A caixa v29 usa a malha hexagonal densa de 694 furos. O corpo e as duas tampas foram fatiados sem trajetórias de suporte. A montagem foi conferida no CAD com o quadro AA v28.

O guia de modelagem fica no [README](README.md). As decisões mecânicas e as revisões ficam no `STATUS.md` e em `versoes/` do repositório local do case.
