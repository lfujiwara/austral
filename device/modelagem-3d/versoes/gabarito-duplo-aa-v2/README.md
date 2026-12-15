# Gabarito duplo AA v2 para arame contínuo

A peça forma a mola negativa e o contato positivo, separados ou ligados pelo mesmo arame de Ø0,3 mm. Os centros dos formadores ficam a 15,9 mm, distância dos contatos de uma mesma fileira da Compacta. O topo da guia do positivo fica 3,05 mm acima da entrada da mola. Os rasgos laterais abertos permitem posicionar e retirar o arame sem passar o rolo por um furo.

Para uma ponte, forme primeiro o positivo no pino marcado com +, conduza o trecho pelo canal até a base do cone e enrole a mola negativa. Para contatos separados, use cada formador com seu próprio pedaço. O sulco no topo do pino ajuda a orientar um trecho do arame pelo centro do contato. A acomodação do arame entre as sedes precisa ser conferida com as peças impressas. Isole o trecho da ponte onde houver risco de contato com outras partes metálicas.

[STL](gabarito-duplo-v2.stl) · [OpenSCAD](gabarito-duplo-v2.scad). Para editar, coloque o [STL do cone negativo v46](../v46-compacta-leve/gabarito-mola.stl) ao lado do arquivo.

A peça mede 36,9 × 14 × 9,65 mm. O CAD gerou uma malha fechada; um gabarito virtual de seção quadrada de 0,3 mm passou pela entrada da mola e pelo percurso central até o canal superior do pino sem interseção. Isso não testa o enrolamento nem a retirada simultânea dos contatos. Na QIDI Q2, quatro peças em PLA a 0,20 mm, bico de 0,4 mm e sem suportes estimam 6,36 g e 17 min 07 s. Fatiamento e imagens em `outputs/gabarito-duplo-aa-v2/`.

O retorno elástico, a pressão nas pilhas, a remoção do arame, a montagem, o isolamento e a continuidade sob movimento aguardam ensaio físico. Não há confirmação de contato elétrico confiável.
