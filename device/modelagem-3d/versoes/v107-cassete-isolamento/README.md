# Cassete v107 com duas saídas independentes

![Circuito aberto](circuito.jpg)

O [modelo dos condutores](circuito.scad) mostra as três pontes e as duas saídas. A base liga A+ a C− e D+ a B−. A tampa liga C+ a D−. A− sai pelo fio preto e B+ pelo vermelho. Os dois terminais traseiros ficam separados. Uma quarta ponte entre eles fecharia o circuito em curto. A figura mostra a tampa na orientação de montagem, vista através da placa.

O modo 3 do [conjunto](cassete.scad) inclui a referência elétrica. Os discos marcam os pontos de contato. O modelo simplifica as molas e o revestimento dos fios. A conferência das malhas encontrou cinco condutores separados. Ao incluir as quatro pilhas no mapa de conexões, há um único caminho do preto ao vermelho, na ordem A, C, D, B. Não houve ensaio elétrico.

Os fundos dos rasgos estão fechados. A tampa tem duas saídas laterais de 1,60 mm para fios de diâmetro externo de referência de 1,30 mm. As três pontes usam canais cobertos. O CAD verificou o espaço das AA sem molas, as seis travas e as rotas nominais. A retenção das coberturas, o assentamento das molas e o isolamento dependem de teste físico. Antes de inserir as pilhas, confira a continuidade de cada ponte e de cada saída separadamente, com o cassete vazio e desconectado. Os cinco condutores devem permanecer isolados entre si.

![Bandeja](bandeja.jpg)

A bandeja contém base, tampa, três [postes v102](../v102-cassete-gancho/poste.stl) e três coberturas. O conjunto mede 33,25 × 49,21 × 60,78 mm sem os fios. QIDI Q2, PLA, T0, bico de 0,4 mm, quatro paredes a 110 e 175 mm/s, sem suportes. A 0,28 mm as coberturas ficaram com 0,56 mm. A 0,22 mm atingiram os 0,66 mm do desenho. A estimativa é de 16,64 g e 42 min 56 s.
