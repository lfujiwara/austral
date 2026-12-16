# Cassete v107 com duas saídas independentes

![Circuito aberto](circuito.jpg)

O [modelo dos condutores](circuito.scad) mostra as três pontes e as duas saídas. A base liga A+ a C− e D+ a B−. A tampa liga C+ a D−. A− sai pelo fio preto e B+ pelo vermelho. Os dois terminais traseiros ficam separados. Uma quarta ponte entre eles fecharia o circuito em curto. A figura mostra a tampa na orientação de montagem, vista através da placa.

O modo 3 do [conjunto](cassete.scad) inclui a referência elétrica. Os discos marcam os pontos de contato. O modelo simplifica as molas e o revestimento dos fios. A conferência das malhas encontrou cinco condutores separados. Ao incluir as quatro pilhas no mapa de conexões, há um único caminho do preto ao vermelho, na ordem A, C, D, B. Não houve ensaio elétrico.

Os fundos dos rasgos estão fechados. A tampa tem duas saídas laterais de 1,60 mm para fios de diâmetro externo de referência de 1,30 mm. As três pontes usam canais cobertos. O CAD verificou o espaço das AA sem molas, as seis travas e as rotas nominais. A retenção das coberturas, o assentamento das molas e o isolamento dependem de teste físico. Antes de inserir as pilhas, confira a continuidade de cada ponte e de cada saída separadamente, com o cassete vazio e desconectado. Os cinco condutores devem permanecer isolados entre si.

![Bandeja](bandeja.jpg)

A bandeja contém base, tampa, três [postes v102](../v102-cassete-gancho/poste.stl) e três coberturas. O conjunto mede 33,25 × 49,21 × 60,78 mm sem os fios. QIDI Q2, PLA, T0, bico de 0,4 mm, quatro paredes a 110 e 175 mm/s, sem suportes. A 0,28 mm as coberturas ficaram com 0,56 mm. A 0,22 mm atingiram os 0,66 mm do desenho. A estimativa é de 16,64 g e 42 min 56 s.

## Perfis rápidos para a mesma bandeja

O QIDI Studio estimou os totais abaixo para as oito peças nas mesmas coordenadas. Os arquivos usam PLA em T0, bico de 0,4 mm, quatro paredes, preenchimento de 10%, limite de 14 mm³/s e nenhum suporte. A revisão e o CAD permanecem iguais.

| Perfil | Primeira camada | Demais camadas | Tempo total | PLA |
| --- | ---: | ---: | ---: | ---: |
| [Original](Cassete-v107-PLA-Q2.gcode.3mf) | 0,22 mm | 0,22 mm | 42 min 56 s | 16,64 g |
| [Rápido fino](perfis/v107-rapido-022.gcode.3mf) | 0,22 mm | 0,22 mm | 36 min 45 s | 16,64 g |
| [Rápido](perfis/v107-rapido-028.gcode.3mf) | 0,10 mm | 0,28 mm | 31 min 46 s | 17,10 g |

Os dois perfis rápidos configuram paredes externa e interna a 145 e 200 mm/s. A aceleração externa é 13.000 mm/s², a dos deslocamentos curtos é 9.000 mm/s² e a da superfície superior é 7.000 mm/s². A retração começa em deslocamentos de 2 mm e a elevação do bico é 0,25 mm. O perfil de 0,28 mm usa paredes clássicas com largura externa de 0,42 mm e interna de 0,58 mm.

A [prévia](perfis/bandeja.jpg) corresponde às posições conferidas no G-code. As três coberturas terminam em 0,66 mm com três camadas. No perfil de 0,28 mm os postes terminam em 5,14 mm para 5,10 mm nominais. As amostras nas seis guias indicam degraus de 0,84 mm. As trajetórias deixam passagem nos três canais e nas duas saídas nos pontos conferidos. Os testes de bancada de adesão da primeira camada, precisão, encaixe e resistência seguem pendentes.
