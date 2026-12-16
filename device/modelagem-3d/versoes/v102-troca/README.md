# V102. Troca rápida de bancada com reinício

[Kit](kit.png) · [União](parafusos.png) · [Contatos](terminais.png) · [Base](base.png) · [Bandeja](tray.png)

O kit contém dois cartuchos 4S e uma base externa para testar a troca sem mexer nos fios do aparelho. A alimentação é interrompida na retirada. A base ainda não integra a carcaça Compacta.

## Material para dois cartuchos e uma base

- [Kit fatiado](kit.3mf) com dois berços AC, dois DB e uma base. [Reposição](reposicao.3mf) contém só um AC e um DB.
- Oito AA, quatro por cartucho.
- Quatro parafusos M2 × 5 mm com cabeça de até Ø3,8 × 1,5 mm e quatro porcas M2 de 4 mm entre faces e 1,6 mm de altura. Confirme as medidas das ferragens antes da montagem.
- Quatro discos de cobre de Ø8 × 0,20 mm. Fixe com adesivo isolante fino na periferia e deixe livre o centro para contato. A espessura do adesivo não está no CAD.
- Arame condutor elástico de Ø0,30 mm compatível com a solda escolhida. Reserve 1,2 m para as dez peças de arame dos cartuchos, duas molas da base e sobras para dobra. Gabarito [v11](https://github.com/lfujiwara/austral/tree/fd40f8f/device/modelagem-3d/versoes/gabarito-duplo-aa-v11) reutilizado.
- Dois fios flexíveis isolados, vermelho e preto, solda, termo-retrátil, multímetro e regulador compatível com as pilhas e o aparelho. Wago ou protoboard opcionais depois da emenda isolada. Sem PCB dedicada.

## Montagem

1. Sem pilhas, encoste as faces planas dos dois berços. Alinhe as extremidades das duas pontes longas e os dois furos de Ø2,3 mm. Passe os parafusos do lado AC e aperte as porcas do lado DB até as costas encostarem. Não use a fita da v101.
2. No gabarito, forme os negativos com quatro voltas e os positivos com laço aberto. Ajuste o passo final para 16,3 mm. Na extremidade sem discos ligue A+ a C− e D+ a B−. No outro extremo ligue C+ a D−. Os três percursos de arame montados medem aproximadamente 96,2, 96,2 e 94,3 mm. Acrescente sobra de conformação antes de cortar.
3. Leve a mola A− e o laço B+ às duas pastilhas pelo rasgo de cada lado. Os percursos são 65,1 e 14,4 mm. Faça a solda no verso dos discos fora do ABS e acomode a emenda no rasgo. Isole e fixe os trechos retos sem prender as espiras móveis. O disco A− fica do lado da chave assimétrica. As vistas dos discos e da base estão em sentidos opostos.
4. Na base, coloque uma mola em cada sede, com a volta larga no fundo. Passe os rabichos pelos rasgos separados. Prenda as caudas e solde os fios isolados fora da base, preto no A− e vermelho no B+. Fixe os fios na bancada para a tração não chegar às molas. A saída dos arames foi modelada até a borda. Emendas, adesivo e ligação ao regulador são externos ao CAD.
5. Sem pilhas, confira continuidade das três pontes e isolamento entre elas e entre as saídas. Insira as AA com os polos negativos nas molas. Confira a polaridade e a tensão de cada cartucho e depois da base antes de conectar o regulador. Faça o primeiro ensaio sob carga com o multímetro. Para trocar, afaste as duas abas laterais, retire o cartucho e encaixe a reserva com a chave alinhada. Confira o reinício e a retenção.

## Verificações

Cartucho com discos de 31,60 × 33,40 × 63,78 mm. Base com abas de 41,10 × 38,20 × 21,30 mm. Conjunto encaixado de 41,10 × 38,20 × 70,80 mm. O CAD não encontrou interseção das ferragens com as AA nem dos condutores entre si. A retirada rígida encontrou os dois ganchos. O deslocamento lateral imposto de 1,50 mm nos ombros liberou o curso de 16 mm em passos de 0,25 mm. As rotações de 90°, 180° e 270° encontraram obstáculos com 3 mm ainda por percorrer. Para altura livre assumida de 6,20 mm, as molas da base trabalham em 4,42 mm, com compressão nominal de 1,78 mm antes das folgas. Faltam verificar flexão e desgaste do ABS, força de contato, queda de tensão, isolamento e reinício físicos.

Q2, ABS genérico, bico de 0,4 mm, camada de 0,28 mm, brim e sem suporte. Kit de cinco peças com 24,14 g e 1 h 03 min 18 s. Reposição de duas peças com 9,15 g e 25 min 05 s. Estimativas do fatiador, sem avisos. Picos de parede externa e interna de 168,7 e 132 mm/s. Identificação da revisão nos renders.

Em troca.scad os modos 0, 1 e 5 exportam AC, DB e base na posição de impressão. Modos 2, 3, 4, 6 e 7 mostram berços, base, ferragens e discos na montagem. contacts.py gera os arames com NumPy. Os STL de arame são referências, não peças para imprimir.
