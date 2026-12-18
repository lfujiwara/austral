# Estado da modelagem 3D

As [v53 a v57](versoes/v53-v57-trava-lateral/README.md) usam guias de 10 mm com folga nominal de 0,15 mm por face e duas abas laterais para liberar a tampa na vertical. CAD e fatiamento conferidos. A [amostra v53 em PETG preto](versoes/v53-v57-trava-lateral/Austral-V53-Amostra-Trava-PETG-Preto-S2.gcode.3mf) foi carregada na QIDI Q2 para o slot físico 2. O teste físico da firmeza e do clique está pendente.

As referências Pocket V151 e Flat V152 e o conjunto Compacta V122 foram integrados para a revisão dos rabichos. V155 e V156 estão reservadas, respectivamente, para Pocket e Flat. A adaptação da sede e da tampinha, as verificações de montagem e fios, o fatiamento e o teste físico estão pendentes.

Um rascunho em `estudos/rabichos-v122/` remove o recorte dos inserts e recoloca as tampinhas da família V122. A geometria final da sede, a passagem elétrica e o encaixe ainda não foram verificados. O STL isolado de uma tampinha foi gerado; a renderização do corpo foi interrompida antes da conclusão. Não usar o rascunho para impressão.

A variante antes chamada Cartucho se chama Bulky. Cartucho de pilhas continua sendo o nome do componente.

A comparação das sedes identificou que a saída elétrica da família V122 fica na extremidade oposta à saída modelada nas V151 e V152. O rascunho ainda não conecta as saídas aos fios existentes. A adaptação da sede, o trajeto completo dos condutores e a verificação de interferências seguem pendentes.

O estudo foi alterado para inverter as sedes dos contatos. A renderização e a conferência dos encaixes estão pendentes; a ligação completa dos rabichos permanece sem solução validada.

O OpenSCAD gerou o berço experimental invertido e uma tampinha isolada. As malhas amostradas não têm arestas abertas; dimensões externas do berço 167,7 × 39,1 × 15,15 mm e da tampinha 3,45 × 30,08 × 8,07 mm. Isso não valida encaixe nem fiação. A comparação de interseção entre contatos e berço está pendente.

Na sede experimental, o gabarito dos dois fios de Ø1,35 mm intersectava 1,267 mm³ do berço. Os canais foram ampliados para Ø1,55 mm e a interseção local ficou vazia no CAD. A interseção da tampinha assentada com o berço também ficou vazia. Isso não valida o restante do trajeto, a inserção nem a retenção física. A verificação dos fios nos corpos completos segue pendente.

O estudo removeu os três recortes de chave dos inserts antigos, que atingiam a região das travas da sede. As verificações no corpo completo precisam ser refeitas após essa alteração.

O gabarito dos fios também intersectava a tampinha. Foram abertos dois canais de Ø1,55 mm na tampinha experimental; a comparação localizada com fios de Ø1,35 mm ficou vazia. Resistência e retenção da peça modificada ainda não foram verificadas.

As fontes das bases V151 e V152 passam duas áreas de proteção da trama como listas planas, causando avisos de parâmetros indefinidos no OpenSCAD. Os rascunhos das duas variantes foram corrigidos para agrupar cada área. As bases já publicadas foram preservadas. A geometria e as verificações completas devem ser refeitas sem esses avisos.

Nos estudos atualizados, o CAD encontrou 3,461 mm³ de interseção dos fios de referência com cada corpo. Após criar canais de Ø1,55 mm, as interseções com fios de Ø1,35 mm ficaram vazias nas duas variantes. As tampinhas assentadas não intersectaram os corpos. A retirada da tampinha de saída foi amostrada em passos de 0,5 mm por 10 mm, com linguetas flexionadas, sem interseção com o berço. Fatiamento e testes físicos pendentes.

As tampas dos dois estudos tinham quatro pinos que intersectavam os berços após a troca dos inserts. Os pinos foram removidos. A comparação das tampas assentadas com os corpos ficou sem volume de interseção; as seis pilhas de referência não intersectaram os corpos com as garras flexionadas. As quatro buchas A da V63 foram conferidas em cada conjunto sem interferência volumétrica do corpo da bucha, excluídas as nervuras de pressão. Encaixe físico pendente.

As revisões [Pocket V155](versoes/v155-pocket-rabichos/README.md) e [Flat V156](versoes/v156-flat-rabichos/README.md) foram geradas com sedes e tampinhas adaptadas, quatro saídas e buchas V63. CAD verificou os fios de referência, as tampas, as pilhas e as buchas nos limites descritos em cada revisão. As duas bandejas em PETG estimam 121,47 g e 5 h 59 min 41 s para a Pocket e 117,67 g e 5 h 43 min 06 s para a Flat. Testes físicos e conexões reais pendentes. Publicação dos artefatos na `main`: commit `73d0fd38c7a09f36652e495b283fcf58acbbe3ab`, com confirmação observada em 2026-12-16 23:05:34 UTC.

Os volumes de referência dos pinos do ESP intersectavam os apoios nas duas variantes. Foram abertos alívios de 0,1 mm ao redor dos pinos modelados. A interseção volumétrica com a eletrônica de referência ficou vazia; as medidas reais da placa e os conectores continuam pendentes.

Na conferência após a publicação, a marca de revisão nas tampas V155 e V156 está rebaixada, em vez do alto-relevo exigido. Os artefatos publicados foram preservados. A correção requer novas revisões numeradas e fatiamentos correspondentes.

As revisões corretivas [Pocket V160](versoes/v160-pocket-marca-em-relevo/README.md) e [Flat V161](versoes/v161-flat-marca-em-relevo/README.md) preservam os rabichos e substituem a marca rebaixada por alto-relevo de 0,6 mm nas tampas. Carcaças e tampas são malhas fechadas e conectadas; CAD conferiu as referências de fios, pilhas, eletrônica e saídas. As duas bandejas em PETG estimam 125,28 g e 6 h 21 min 36 s para a Pocket e 121,30 g e 6 h 02 min 45 s para a Flat. Retenção, acabamento, componentes reais e montagem física pendentes. Publicação dos artefatos na `main`: commit `80d791b0b4a63bb3f3e82fe3737e08548c4def94`, com confirmação observada em 2026-12-16 23:15:00 UTC.

As revisões V162 Pocket e V163 Flat estão reservadas para corrigir os rebaixos irregulares das faces. A fonte das V160/V161 contém cortes rasos ao redor da trama; os estudos de paredes planas e três padrões ainda estão pendentes de CAD, fatiamento e teste físico.

Os [estudos de paredes planas](estudos/paredes-planas/README.md) com círculos, triângulos e hexágonos foram fatiados nas duas variantes. As seis carcaças e tampas são malhas fechadas e conectadas; as amostras das faces frontal e traseira não mostraram rebaixos. Hexágonos tiveram o menor tempo nas duas bandejas principais. Os estudos não têm marca de revisão e não passaram por teste físico.

A [Pocket V162](versoes/v162-pocket-paredes-planas/README.md) e a [Flat V163](versoes/v163-flat-paredes-planas/README.md) removem os rebaixos rasos das faces e aplicam hexágonos nas áreas livres. Malhas fechadas e conectadas, quatro faces externas amostradas sem rebaixos e montagem de referência conferida no CAD. Em PETG na QIDI Q2, as duas bandejas estimam 142,07 g e 6 h 05 min 27 s para a Pocket e 137,61 g e 5 h 53 min 15 s para a Flat. Testes físicos de montagem, resistência e acabamento pendentes. Publicação dos artefatos na `main`: commit `33d1956e6feb08d5c6626e5b6acafc8d54d55a33`, com confirmação observada em 2026-12-16 23:44:26 UTC.

As vistas estáticas da Pocket V162 e da Flat V163 mostram frente, traseira, extremidade, fundo e interior. São renders dos STLs publicados; as vistas abertas omitem pilhas e eletrônica. O estado de CAD, fatiamento e teste físico das revisões não mudou.
# Correção da Pocket

Anderson definiu a Pocket como a variante com pilhas em dois andares. As V155, V160 e V162 publicadas como Pocket têm pilhas em um único nível e foram identificadas incorretamente. Os artefatos existentes foram preservados. A base correta e suas modificações estão em investigação.

Anderson confirmou seis pilhas, três por andar. A V164 foi reservada no remoto para essa Pocket. O conjunto V134 e o cartucho V123 foram integrados à `main` como referências de geometria e encaixe; o conjunto V134 pertence à linha Compacta/Bulky e não representa por si só uma Pocket V164 concluída. O [primeiro estudo](estudos/pocket-dois-andares/README.md) aplica hexágonos à carcaça de referência, mas apresenta faces degeneradas e aberturas parcialmente obstruídas por apoios. O encaixe completo, a passagem dos fios, a comparação das malhas e o fatiamento seguem pendentes. Não houve teste físico; a V164 não foi entregue.

O histórico também identifica a [Pocket V134 experimental](versoes/v134-pocket-buchas/integrado.scad), que combina a seção eletrônica Pocket com a gaveta para o cartucho V123. É a referência Pocket de dois andares mais recente identificada; a integração da base e a fiação completa permaneciam pendentes. As vistas da carcaça, sem cartucho, tampa ou eletrônica, estão no [estudo](estudos/pocket-dois-andares/README.md). A V164 ainda precisa ser aplicada a essa geometria e verificada.

A [vista interna da tampa V134](estudos/pocket-dois-andares/pocket-v134-tampa-interna.png) foi gerada do CAD histórico e omite buchas. Ela não altera o estado de verificação da V164.

Anderson corrigiu a referência para `polygon-maxxing`. A [comparação da tampa isolada](estudos/pocket-dois-andares/README.md#comparativo-de-polygon-maxxing-na-tampa) fatiou círculos, triângulos e hexágonos nas mesmas condições. Círculos ficaram em 46,20 g e 3 h 12 min 02 s, a menor estimativa entre as três alternativas; a referência anterior ficou em 58,90 g e 2 h 48 min 45 s. As alternativas são estudos fechados, não uma revisão entregue. Verificação de encaixe e resistência, demais faces, rabichos e teste físico seguem pendentes para a V164.

Anderson corrigiu a geometria dos triângulos: a malha agora alterna aberturas encaixadas para cima e para baixo. A tampa isolada corrigida é uma malha fechada e conectada; o fatiamento estima 51,81 g e 4 h 03 min 15 s. A comparação anterior dos triângulos usava outra geometria e foi substituída. A V164 continua pendente.

Na referência V123, as três pontes e seis contatos de arame nominal de 0,30 mm foram gerados pelo código histórico. O CAD não encontrou volume de interseção das pontes com a tampa de rabichos nem dos contatos com a base. Na posição nominal, as interseções entre camas, tampa e base, e entre corpo e tampa da Pocket V134, tiveram volume zero; contatos coplanares não validam folgas ou movimentos. Foi integrada a dependência necessária para reproduzir os arames. A base ainda não foi integrada ao corpo Pocket e o chicote completo, os quatro termômetros, as travas em movimento e os ensaios físicos seguem pendentes. A V164 ainda não foi concluída.

O [ensaio de posição do cartucho](estudos/pocket-dois-andares/README.md#ensaio-de-posição-do-cartucho) encontrou interseção da base com duas guias na posição inicial. Um deslocamento de 3 mm eliminou a sobreposição estática com a carcaça. Em nove posições amostradas até 75 mm de retirada, as camas, a tampa dos rabichos e os cilindros AA não intersectaram a carcaça; a base permaneceu fixa. Houve interseção das camas com a base em duas posições iniciais da retirada, ainda sem flexão das travas. A fixação da base e a liberação das travas permanecem pendentes. Não houve teste físico.

Com as travas deslocadas rigidamente 1,5 mm para fora no CAD, as posições amostradas de 0 a 6 mm de retirada não apresentaram volume de interseção com camas, tampa ou pilhas de referência. A aproximação não simula deformação nem comprova a liberação física. A fixação da base e o restante da V164 seguem pendentes.

As [vistas do cartucho de referência](estudos/pocket-dois-andares/README.md#ensaio-de-posição-do-cartucho) mostram as seis AA em dois andares, sem arames ou presilhas. Não são vistas de uma V164 concluída.

