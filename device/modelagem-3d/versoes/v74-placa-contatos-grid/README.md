# Placas de contato com grid v74

Duas placas iguais derivadas da placa dianteira de contatos da Compacta v37, extraída do projeto geométrico versionado em `../v37-fatiamento-rapido/compacta.3mf`. A placa original está em `placa-v37.stl`. O modelo mantém o contorno e as sedes e abre quatro passagens de Ø1,2 mm nas posições dos contatos. O espaçamento dos centros é 15,9 × 18,6 mm.

No verso há 15 sulcos em cada direção, com passo de 1,8 mm, largura de 0,55 mm e profundidade de 0,5 mm. O grid ocupa 25,75 × 25,75 mm. Cada placa mede 34,4 × 33,45 × 4,73 mm. Os sulcos são abertos, sem presilha: a retenção do arame de Ø0,3 mm precisa de teste físico. Os cruzamentos não isolam fios de contatos diferentes. Isole os fios ou evite que se toquem.

O CAD gerou a malha de duas placas fechadas, com o grid para cima e as sedes para baixo. O QIDI Studio fatiou em PLA com bico de 0,4 mm, camada de 0,16 mm e suporte automático. Estima 7,59 g e 29 min 23 s, com paredes externa e interna configuradas a 45 e 100 mm/s. O G-code contém trajetórias na altura do grid. A definição dos sulcos, remoção dos suportes, retenção do fio, encaixe na caixa e continuidade elétrica aguardam teste físico.

[Prévia das duas placas](grid.png) · [3MF fatiado](duas-placas-pla-q2.3mf) · [STL das duas placas](duas-placas.stl) · [Modelo editável](placa.scad)
