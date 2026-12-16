# Compacta V126 com trama triangular densa

A V126 parte da [Compacta V123](../v123-v125-compacta-triangulos-longitudinais/README.md), commit `cdb98dc`. Mantém as seis AA deitadas e a eletrônica sobre elas, além das garras, do rabicho e das tampinhas de encaixe. A carcaça fechada mede **174 × 48,66 × 42,98 mm**.

A pele externa usa uma trama contínua de **1.480 triângulos passantes**, com passo de 5,65 mm, cantos arredondados e ligações nominais de 0,92 mm entre triângulos adjacentes. Há **445 triângulos no topo** e **432 no fundo**. A trama segue pelas duas laterais e pelas duas pontas. As áreas de fixação, os terminais, a marca V126 e as bordas dos conectores conservam material ao redor.

As quatro saídas de sonda são **furos circulares passantes de Ø10 mm**. Os centros permanecem em X = 126 e 148 mm, Z = 32,2 mm, nos dois lados. O CAD confirmou passagem para Ø9,80 mm e bloqueio em Ø10,20 mm. A abertura do USB mantém sua geometria.

[Visor dos STLs](visor.html) · [STL do corpo](stl/corpo.stl) · [STL da tampa superior](stl/tampa-eletronica.stl) · [STL da tampa inferior](stl/tampa-pilhas.stl)

[OpenSCAD](conjunto.scad) · [Fonte da trama](trama.scad) · [3MF da bandeja](fatiamento/v126-compacta.3mf) · [Prévia da bandeja](fatiamento/bandeja.jpg)

O QIDI Studio estima **97,70 g e 3 h 14 min 25 s** para as seis peças. PETG Basic na QIDI Q2, bico de 0,4 mm a 250 °C, mesa a 80 °C, camada de 0,28 mm, paredes externa e interna a 105 e 165 mm/s, limite de 15 mm³/s e suporte em coluna. Com o mesmo perfil, a V123 estima 114,12 g e 3 h 15 min 10 s. A V126 economiza 16,42 g e 45 s.

A conferência em CAD passou nas malhas fechadas, nos encaixes, no percurso do rabicho e das lâminas e nas saídas circulares. O G-code mantém livres as regiões amostradas dos rasgos e das chaves. O fatiador registrou o aviso de temperatura da mesa do perfil PETG. A medida impressa dos furos, a resistência das ligações e o acabamento aguardam teste físico.
