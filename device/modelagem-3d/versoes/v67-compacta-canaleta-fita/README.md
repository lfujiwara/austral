# Compacta v67 com canaleta inferior e quinas maciças

A canaleta de 2,7 mm de largura passa entre as duas pilhas inferiores, junto ao fundo, e atravessa os dois aros do berço. A parte de baixo da canaleta é aberta. Apoie o fio de Ø2 mm no fundo da carcaça e assente o berço sobre ele. As bocas alargadas guiam a entrada e a saída. Colares reforçam as duas travessias.

O fundo tem quatro quinas maciças de 18 × 18 mm, com o contorno externo arredondado. Cada quina tem uma área plana contínua de 16 × 16 mm para fita dupla face. O render usa a cor clara para indicar onde a fita pode ser colada.

[Render em corte](canaleta-corte.jpg) · [Vista do fundo](quinas-para-fita.jpg) · [Carcaça STL](carcaca-com-quinas-solidas.stl) · [Berço STL](berco-com-canaleta.stl)

## Verificação

O CAD confirmou a passagem contínua de um gabarito de Ø2 mm pelos dois aros, livre da carcaça, das pilhas e das peças de contato. Nas regiões das travessias, os colares aumentaram o volume local de 92,3 mm³ para 124,5 mm³ e 123,9 mm³. A resistência do berço e a aderência da fita no freezer aguardam teste físico.

A bandeja completa tem 16 peças em PETG, incluindo quatro buchas A e dois gabaritos cônicos. Na QIDI Q2, com bico de 0,4 mm, camada de 0,20 mm, suportes orgânicos e sem brim, o fatiamento estima 66,18 g e 4 h 07 min 44 s. O 3MF está em `outputs/v67-compacta-canaleta-fita/`.

Para reproduzir o [OpenSCAD](canaleta-fita.scad), extraia `carcaca.stl` e `guia-com-rebaixos.stl` do [pacote v64](../v64-compacta-guia-fios/v64-pecas-revisadas.zip) em uma pasta `v64` junto ao SCAD. Os modos 0 a 3 exportam o berço em posição de montagem, o berço para impressão, a carcaça e o gabarito de fio.
