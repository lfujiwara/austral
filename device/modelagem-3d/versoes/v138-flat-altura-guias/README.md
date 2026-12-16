# Flat V138

A Flat V138 parte da [V135](../v135-pocket-quatro-sondas/README.md), commit 408c2a9. O corpo e a tampa têm 10 mm adicionais de altura. O conjunto fechado mede 174 × 98,4 × 32,81 mm.

Uma parede separa a eletrônica das seis pilhas. Há uma abertura na ponta para os fios de alimentação e duas passagens Ø3,2 mm. Seis guias na região do fundo e das paredes têm passagem Ø2,6 mm. As quatro saídas das sondas permanecem identificadas de 1 a 4 na tampa.

O ESP recebe quatro pinos de encaixe com pedestal Ø5 mm e pino de 3 mm de altura, com diâmetro de 2,85 mm na entrada e ponta arredondada de Ø2 mm. Os centros estão em X = 7,2 e 51,6 mm e Y = ±11,2 mm. Estas posições são referências ajustáveis, pois os furos da placa real não foram confirmados. O pedestal de Ø5 mm fica sob a placa.

O CAD conferiu as malhas, a tampa montada, a divisória, os contatos e os percursos representados de fios e sondas. O modelo de referência do ESP é maciço e não representa os furos. Por isso, a interferência dos pinos com essa referência foi esperada e o encaixe real permanece pendente. As garras das pilhas têm interferência intencional no estado sem carga. A força de retenção, as folgas das travas, o chicote completo e os cabos reais ainda precisam de teste físico.

[Visor 3D](visor.html) · [STLs](stl/) · [OpenSCAD](conjunto.scad) · [Bandeja Q2](bandeja-q2-petg.3mf) · [Prévia da bandeja](bandeja.jpg) · [Vista do conjunto](vista.jpg)

Na QIDI Q2, a bandeja de quatro peças em PETG, bico 0,4 mm, camada 0,20 mm e brim 5 mm estima 140,30 g e 7 h 06 min 04 s. Parede externa a 65 mm/s, interna a 110 mm/s e deslocamentos a 250 mm/s. Bico a 250 °C e mesa a 70 °C. Há suportes em coluna. O fatiador registra aviso de temperatura da mesa. O G-code ficou livre de suporte nas passagens dos guias e da divisória nas regiões amostradas.
