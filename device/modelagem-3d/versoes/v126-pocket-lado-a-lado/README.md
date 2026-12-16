# Pocket V126

A bandeja de seis AA em série fica ao lado da carcaça da eletrônica, com 0,4 mm de folga entre as peças. Uma tampa de 2,6 mm fecha e une os dois compartimentos com oito parafusos M2 de cabeça escareada. A tampa tem quatro apoios que limitam a subida dos módulos de contato da V123.

Dois fios de referência de Ø1,35 mm saem pela parede lateral da bandeja e entram pela parede adjacente da carcaça. O rasgo superior alinhado, de 11,5 × 8,2 mm, permite baixar os fios nas duas paredes antes de colocar a tampa. As duas passagens das sondas ficam na face externa da carcaça. A abertura USB fica na ponta oposta à saída das pilhas.

O conjunto fechado mede **174 × 106,4 × 22,2 mm** sem os conectores, ante 174 × 53 × 44,2 mm da V124. A identificação V126 aparece em relevo em um rebaixo da tampa, em recorte passante na carcaça e gravada no fundo da bandeja.

![Pocket V126 em vista explodida](explodida.jpg)

- [Vista fechada](fechada.jpg)
- [Passagem lateral dos fios](passagem.jpg)
- [Face inferior da bandeja](inferior.jpg)
- [OpenSCAD](conjunto.scad)
- [Bandeja 6S](bandeja-6s.stl), [carcaça](carcaca.stl) e [tampa única](tampa-unica.stl)
- [Bandeja fatiada para QIDI Q2](bandeja-q2-pla.3mf) e [prévia da disposição](mesa-q2.jpg)

As três peças foram exportadas como sólidos fechados. O CAD confirmou o assentamento da tampa e a passagem dos dois fios sem interseção com paredes, pilhas ou tampa. A bandeja mantém as linguetas flexíveis da V124. O modelo com as linguetas defletidas acomodou as pilhas sem sobreposição.

O QIDI Studio fatiou as três peças e os dois módulos V123 juntos em PLA. A configuração de **0,28 mm** estimou **142,27 g e 3 h 11 min**, com bico de 0,4 mm, suporte automático e velocidades de 100 mm/s na parede externa e 160 mm/s na interna. A mesma bandeja com camada de 0,24 mm estimou 141,91 g e 3 h 28 min. O teste físico precisa conferir a flexão das linguetas, a montagem da tampa com os parafusos e o espaço para os fios e conectores reais.
