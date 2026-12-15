# Estado da modelagem 3D

O checkout do Austral em `~/github/austral` está na branch `anderson`. O repositório mecânico local `case-termometro/` preserva 27 commits da pasta pessoal até `ea5bceb`, incluindo as revisões v07 a v23. Ele tem histórico próprio e fica fora do Git público do Austral.

A referência é o case v23 de quatro sondas, com buchas Ø15/10/4 mm e tampa AA de encaixe. O comando `./dev case-v23` foi executado neste checkout. O corpo e a tampa AA regenerados são malhas fechadas com dimensões e volumes iguais aos dos STL da v23. O Blender gerou as vistas fechada, aberta e dos encaixes. O QIDI Studio fatiou localmente a bandeja geométrica de 21 peças com os perfis de ABS azul, slot 2, e camada de 0,28 mm. Os arquivos gerados estão em `outputs/`. Os testes físicos do encaixe das buchas e da durabilidade da trava seguem pendentes.

O [estudo de vazamento v24](outputs/estudo-vazados/Comparacao.jpg) foi executado no Austral. A armação aberta fatiada ficou em 111,50 g e 3 h 58 min 21 s. A referência v23 ficou em 159,50 g e 4 h 25 min 20 s na mesma bandeja de 21 peças. A validação física está pendente.

O [estudo de perfurações v25](outputs/estudo-perfuracoes/Comparacao.jpg) compara hexágonos e furos redondos. Os fatiamentos estimam 134,05 g em 4 h 47 min 51 s e 133,78 g em 4 h 48 min 52 s, respectivamente. Ambas as alternativas passaram na conferência das interfaces no CAD.

O suporte AA 4S v27 incorpora o teste físico da v16. A nova base tem uma longarina central e uma fixação no centro de cada régua. Os calços dianteiros e a saída do rabicho foram conferidos no CAD. O lote está fatiado e ainda precisa de teste físico.

A v28 reúne as réguas 4S em um quadro treliçado com acesso aos oito ajustes. O lote completo também contém gabarito e refis de régua para um ensaio posterior com molas. O CAD e o fatiamento foram concluídos. A montagem física está pendente.

A caixa v29 usa a malha hexagonal densa de 694 furos. O corpo e as duas tampas foram fatiados sem trajetórias de suporte. A montagem foi conferida no CAD com o quadro AA v28.

O estudo v30 usa quatro AA verticais em 4S e o ESP32 ao lado, dentro de 74,3 × 54 × 68,7 mm. O CAD confirmou quatro passagens para sondas de Ø3,5 mm. A bandeja de prova de 13 peças estima 52,04 g e 1 h 59 min 05 s em ABS a 0,28 mm. O teste físico dos contatos e das travas está pendente. O guia e os arquivos estão em `versoes/v30-aa-verticais/` no repositório local do case.

O quadro horizontal v31 alarga a base de 76,2 para 84,2 mm e coloca as duas treliças entre as pilhas. A bancada mantém os centros das duas AA internas. O CAD confirmou entrada das AA e curso dos oito ajustes. A bandeja principal em ABS a 0,28 mm prevê 29,82 g e 1 h 35 min 08 s. A caixa anterior usa o quadro estreito. O material está em `versoes/v31-aa-trelica-baixa/` no repositório local do case.

A caixa v32 preserva os 694 furos da v29 e usa hexágonos regulares de aresta 3,464 mm. O CAD confirmou o perfil nas sete faces perfuradas. A bandeja prevê 109,83 g e 4 h 42 min 48 s em ABS a 0,28 mm, sem trajetórias de suporte. A revisão está em `versoes/v32-hexagonos-regulares/` no repositório local do case. O acabamento da malha vertical ainda precisa de teste físico.

A caixa v33 distribui 1.241 hexágonos regulares nas paredes, no fundo e nas tampas. As faixas diagonais deixam zonas trianguladas no corpo. O CAD confirmou as interfaces e a contagem. A bandeja em ABS a 0,28 mm prevê 104,14 g e 5 h 16 min 28 s, sem trajetórias de suporte. O registro está em `versoes/v33-malha-miuda/` no repositório local do case. A rigidez e o acabamento físico estão pendentes.

A bandeja completa da caixa v33 reúne 24 peças em uma única bandeja da Q2 com quadro v28, oito cursores, oito meias buchas, quatro clipes, corpo e duas tampas. O fatiador prevê 123,75 g e 6 h 17 min 59 s em ABS a 0,28 mm. O render e o 3MF estão em `versoes/v33-malha-miuda/` no repositório local do case.

Os dois modelos AA 4S estão fatiados para aprovação. A v33 horizontal tem 24 peças, 123,75 g e 6 h 17 min 59 s. A v34 empilha duas AA deitadas sobre outras duas, com contatos elásticos, e mede 75,3 × 67 × 42,2 mm. A bandeja v34 tem 14 peças, 50,49 g e 1 h 47 min 30 s. Q2, ABS azul, camada de 0,28 mm. Os arquivos da v34 estão em `versoes/v34-aa-empilhadas-4s/` no repositório local do case. A pressão física e os contatos ainda precisam de teste.

A Q2 confirmou v33 horizontal e v34 empilhada na fila pausada. Depois foi concluído o estudo v35 de sete padrões, com CAD, simulação de rigidez no plano de um painel padronizado e fatiamento das carcaças. O favo com rebaixo removeu até 34,6% do volume na horizontal e 21,4% na compacta. As pranchas e os dados estão em `versoes/v35-estudo-vazados/` no repositório local. Nenhuma variante do estudo entrou na fila.

A correção v36 aumenta o raio dos canais dos anexos para 4,20 mm e reduz o giro para 65°, com retas tangentes. Réguas AA ativas e guias abertas da v30 também usam arcos circulares nos pontos afetados. CAD confirmou a passagem do gabarito de Ø1,10 mm e os ajustes das réguas v28 e v31. A bandeja com oito anexos em ABS a 0,28 mm prevê 2,32 g e 19 min 27 s sem suporte. A passagem do arame real está pendente. Os arquivos estão em `versoes/v36-canais-raio-constante/` no repositório local do case.

A v34 empilhada tem uma prancha com vistas fechada, em corte e explodida e um GLB da montagem. As vistas usam a mesma geometria da caixa 2×2 fatiada. Os arquivos estão em `versoes/v34-aa-empilhadas-4s/` no repositório local do case.

As quatro saídas da v34 estão marcadas em uma nova vista lateral no repositório do case. A esquerda recebe as sondas 1 e 2 e a direita recebe 3 e 4. As saídas 1 e 4 ficam na metade próxima à traseira, no lado do USB-C.

O favo miúdo com rebaixo foi escolhido para a caixa horizontal. Os sete padrões nas duas geometrias estão arquivados em 14 projetos 3MF no estudo v35 do repositório local. As sete horizontais encaixam o quadro AA 4S v28. O quadro alargado v31 interfere na divisória, na parede oposta e nos berços. As compactas usam o berço 2×2 v34.

A revisão v37 coloca as quatro sondas numa canaleta removível abaixo das pilhas, na horizontal de favo rebaixado com quadro v28 e na compacta v34. O CAD confirmou rotas sem interferência com as pilhas e subida apenas no compartimento eletrônico. As bandejas de corpo e canaleta em ABS a 0,28 mm preveem 130,71 g e 5 h 14 min 11 s na horizontal e 49,77 g e 1 h 39 min 16 s na compacta. Renders e arquivos estão em versoes/v37-passagem-inferior/ no repositório local.

A v37 tem um corte de montagem das tampas no repositório local do case. A horizontal usa quatro M3 e porcas cativas na tampa da eletrônica e fecho por encaixe na tampa das AA. A compacta usa duas tampas de encaixe. A canaleta inferior usa linguetas nos dois modelos.

O guia de modelagem fica no [README](README.md). As decisões mecânicas e as revisões ficam no `STATUS.md` e em `versoes/` do repositório local do case.

A [v42 base e a v43 compacta](versoes/v42-v43-malha-ossea/README.md) usam malha óssea, que curva as diagonais e arredonda os encontros das nervuras. A v43 parte da malha triangular e mantém 59,9 × 101 × 42,2 mm com as buchas. A v42 parte do favo rebaixado e mede 171 × 124 × 62 mm sem as buchas. O CAD confirmou as dimensões, as seis peças fechadas, o assentamento das tampas e a retenção geométrica no curso amostrado. Carcaça e tampas perderam 5,2% do volume na compacta e 1,2% na base em relação às referências. As bandejas completas da Q2 em ABS Rapido a 0,28 mm, bico de 0,4 mm, estimam 37,80 g e 1 h 53 min 28 s para as 14 peças da compacta e 114,85 g e 5 h 15 min 21 s para as 24 peças da base. Rigidez, retenção e acabamento aguardam teste físico. [Compacta](outputs/estudo-organico/compacta-comparacao.jpg) · [Base](outputs/estudo-organico/base-comparacao.jpg) · [Bandejas](outputs/estudo-organico/vista-superior.png).

A [compacta v44](versoes/v44-tampa-aa/README.md) usa tampa de encaixe com duas pontes de fio e guia fixa para quatro AA. Mede 59,9 × 103,8 × 42,2 mm. O CAD confirmou os quatro trajetos de saída com Ø15 mm, o curso com abas recolhidas e as pontes de Ø1,1 mm. A [bandeja](versoes/v44-tampa-aa/bandeja.jpg) de 14 peças na Q2 prevê 52,56 g e 2 h 26 min 55 s em ABS Rapido a 0,28 mm. [Render](versoes/v44-tampa-aa/troca.jpg) e fatiamento em outputs/v44/. Próximo passo físico em bancada com as travas, a queda das AA e a continuidade dos contatos.

A [compacta v45](versoes/v45-compartimento-aa/README.md) abre o compartimento central, mantém guias de 7 mm em cada ponta e acrescenta ressaltos para os contatos na tampa. Envelope de 59,9 × 103,8 × 42,2 mm. O CAD confirmou montagem, saída axial com gabaritos de Ø15 mm, retirada com as abas pressionadas e fios de Ø1,1 mm. A [bandeja](versoes/v45-compartimento-aa/bandeja.jpg) de 14 peças estima 45,46 g e 2 h 12 min 20 s em ABS Rapido a 0,28 mm na Q2. Render [da guia e da tampa](versoes/v45-compartimento-aa/apoios.jpg). Fatiamento em `outputs/v45/`. Queda, travas e contatos aguardam ensaio físico.

A [v37 em fatiamento rápido](versoes/v37-fatiamento-rapido/README.md) reúne as peças completas das duas caixas com canaleta inferior. Na Q2, ABS Rapido a 0,32 mm, Arachne com linhas mais largas e bico de 0,4 mm, a horizontal tem 25 peças em duas bandejas, 170,04 g e 5 h 24 min 33 s estimados. A compacta 2×2 tem 15 peças em uma bandeja, 68,77 g e 1 h 44 min 46 s. Foram conferidos os STL binários, a posição das peças e os checksums dos três 3MFs fatiados em `outputs/caixa-v37-rapida/entrega/`. Ensaios físicos pendentes.

A [compacta v46](versoes/v46-compacta-leve/README.md) usa guias de 3,6 mm, tampa com face de 2,4 mm e canaletas abertas pelo lado interno. A placa fixa recebe fios pelas bordas. O CAD confirmou quatro trajetos de saída de Ø15 mm, retirada com as abas pressionadas e gabaritos de fio de Ø2 mm nas canaletas, fendas e janelas. Na Q2, a [bandeja](versoes/v46-compacta-leve/bandeja.jpg) de 14 peças estima 42,40 g e 2 h 08 min 09 s em ABS Rapido a 0,28 mm. [Render da tampa e das guias](versoes/v46-compacta-leve/apoios.jpg) e fatiamento em `outputs/v46/final/`. Falta ensaio de montagem dos fios e troca de pilhas com o protótipo.

O [gabarito de mola da v46](versoes/v46-compacta-leve/README.md#gabarito-para-as-molas-dos-contatos-negativos) enrola fio de Ø0,3 mm em pino de Ø5,2 mm. O CAD confirmou a malha fechada de 20 × 14 × 9,7 mm e o furo passante. Na Q2, o G-code de ABS a 0,28 mm com bico de 0,4 mm estima 0,84 g e 3 min 38 s sem suportes. Picos de 168,7 mm/s na parede externa e 132 mm/s na interna. [Render](versoes/v46-compacta-leve/gabarito-mola.jpg). A bandeja está em `outputs/gabarito-mola-v46/fatiamento/`. Enrolamento, encaixe e continuidade aguardam teste físico.

A [comparação da v37 por material](versoes/v37-fatiamento-rapido/README.md#comparação-dos-materiais) mede as mesmas peças na Q2. PLA genérico a 0,32 mm estima 6 h 33 min 07 s e 198,88 g na horizontal e 2 h 14 min 41 s e 80,35 g na compacta. PETG genérico a 0,32 mm estima 7 h 02 min 02 s e 205,68 g na horizontal e 2 h 26 min 36 s e 83,18 g na compacta. Os seis 3MFs foram conferidos e empacotados em `outputs/caixa-v37-materiais/entrega/`. Vazão dos rolos e encaixe físico em PLA e PETG pendentes.

O rolo azul atual da Q2 é ABS Premium. ABS Rapido era o nome selecionado no equipamento e nos ensaios de fatiamento. Para novos envios com esse rolo, a [v37 refatiada](versoes/v37-fatiamento-rapido/README.md#abs-premium-na-q2) usa Generic ABS a 17 mm³/s, bico de 0,4 mm e camada de 0,32 mm. A horizontal estima 6 h 00 min 03 s e 168,43 g em duas bandejas. A compacta estima 2 h 00 min 21 s e 68,11 g em uma bandeja. Arquivos e posições conferidos. Vazão e encaixe físicos pendentes.
