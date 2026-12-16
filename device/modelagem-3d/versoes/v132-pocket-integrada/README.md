# Pocket V132

A V132 tem somente duas saídas de sonda. Ela não atende ao requisito de quatro termômetros. Os caminhos completos até o ESP32 não foram modelados.

A bandeja 6S e a eletrônica compartilham um corpo impresso, com a maior parte da divisória central aberta. Uma nervura baixa e as extremidades mantêm a união. A tampa única usa oito linguetas de encaixe. A malha de triângulos pequenos e passantes cobre as superfícies disponíveis.

As duas saídas circulares de Ø10 mm para os termômetros recebem os números 1 e 2 em relevo na face externa. As guias dos fios passam entre as pilhas e a eletrônica. As paredes foram aliviadas junto à placa e às sondas para acomodar os componentes de referência.

O envelope nominal é de 174 × 107 × 22,2 mm incluindo os números. O fatiamento da bandeja na QIDI Q2 com PLA, bico de 0,4 mm, camada de 0,28 mm e suportes automáticos estima 122,91 g e 3 h 50 min 48 s. No mesmo perfil, a V129 estimou 141,21 g e 4 h 11 min 29 s. As velocidades configuradas são 100 mm/s na parede externa e 160 mm/s na interna.

O CAD confirmou o corpo e a tampa como sólidos fechados. A tampa, os fios e a eletrônica de referência não têm interseção com o corpo. A rigidez, a retenção da tampa e a montagem dos componentes reais aguardam teste físico.

- [Corpo](corpo.stl)
- [Tampa](tampa.stl)
- [OpenSCAD](conjunto.scad)
- [Montagem](explodida.jpg)
- [Vista fechada](fechada.jpg)
- [Números dos termômetros](numeros.jpg)
- [Fundo](inferior.jpg)
- [Bandeja fatiada](bandeja-q2-pla.3mf) e [prévia da mesa](mesa-q2.jpg)

## Bandeja em PETG

O QIDI Studio comparou a mesma disposição com suportes orgânicos e normais. Os suportes orgânicos estimam 3 h 52 min 05 s e 123,14 g. Os suportes normais estimam 3 h 40 min 04 s e 118,74 g. O segundo fatiamento mantém as peças e usa camada de 0,28 mm, bico de 0,4 mm e PETG.

O [3MF fatiado](bandeja-q2-petg.3mf) contém a bandeja com suportes normais. O [G-code enviado à Q2](Austral-V132-PETG-S2.gcode) acrescenta a seleção do slot físico 2. Usa bico a 250 °C e mesa a 80 °C. A conclusão da impressão e os encaixes físicos ainda não foram verificados.
