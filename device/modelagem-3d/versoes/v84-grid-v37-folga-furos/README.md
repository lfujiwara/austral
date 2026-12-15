# Grid da placa da Compacta v37 com folga nos furos

A revisão da placa v84 parte do [grid triangular v80](../v80-grid-triangulos-menores/README.md). No verso, uma faixa lisa de 5 mm a partir da borda de cada um dos quatro furos interrompe os sulcos. O grid mantém o passo de 2,4 mm e sulcos de 0,75 mm de largura por 0,5 mm de profundidade fora dessas áreas.

Cada placa mede 34,4 × 33,45 × 4,73 mm. O CAD confirmou duas malhas fechadas e verificou em cortes que as quatro fendas laterais, as sedes e o restante da geometria da v80 mantêm as suas dimensões.

O QIDI Studio estima 7,98 g e 22 min 41 s para as duas placas em PLA na QIDI Q2. Bico de 0,4 mm a 220 °C, mesa a 60 °C, camada de 0,24 mm, suportes automáticos e sem brim. Perfil com velocidades de parede externa de 45 mm/s e interna de 100 mm/s. O acabamento e o encaixe aguardam teste físico.

[3MF fatiado](duas-placas-pla-q2.3mf) · [Prévia da bandeja](bandeja.png) · [Vista das duas faces](dois-lados.png) · [STL das duas placas](duas-placas.stl) · [Modelo editável](placa.scad)

## Bandeja com os encaixes para cima

As duas placas usam a mesma geometria v84, com os encaixes das molas para cima e o grid voltado para a mesa. O QIDI Studio fatiou em PLA a 0,24 mm, primeira camada de 0,20 mm, bico de 0,4 mm a 220 °C, mesa a 60 °C, sem suportes e sem brim. As paredes externa e interna usam 45 e 100 mm/s. A estimativa é de 5,98 g e 16 min 32 s para as duas placas, ante 7,98 g e 22 min 41 s na orientação anterior com suportes.

O G-code confirmou que as duas placas são impressas sem trajetórias de suporte. O fatiamento usa pontes para fechar os rebaixos voltados para a mesa. A definição dos sulcos e o acabamento dos encaixes aguardam teste físico.

[3MF sem suportes](duas-placas-encaixes-para-cima-pla-q2.3mf) · [Prévia da bandeja](bandeja-encaixes-para-cima.png)
