# Placa da Compacta v37 com grid completo e reforço de 2 mm

O reforço eleva a espessura de 2,3 para 4,3 mm entre as sedes, no lado das pilhas. O verso recupera o grid triangular completo da [v80](../v80-grid-triangulos-menores/README.md). As sedes mantêm a geometria e a espessura original na região dos furos. As fendas laterais continuam abertas. O aumento uniforme no verso interferiu com as guias e os apoios das linguetas no corpo v37.

Cada placa mede 34,4 × 33,45 × 4,73 mm no total, incluindo os ressaltos das sedes. O CAD confirmou duas malhas fechadas, o grid e as sedes por cortes e a montagem dianteira no corpo da v37 em passos de 2 mm ao longo de 40 mm.

A bandeja tem duas placas com as sedes para cima e o grid voltado para a mesa. O QIDI Studio estima 8,29 g de PLA e 23 min 59 s na Q2. Bico de 0,4 mm a 220 °C, mesa a 60 °C, camadas de 0,24 mm e primeira camada de 0,20 mm. Sem suportes e sem brim. Paredes externa e interna configuradas a 45 e 100 mm/s.

O G-code contém pontes no verso. O acabamento perto dos furos, o encaixe físico e a montagem dos contatos aguardam teste.

[3MF fatiado](duas-placas-pla-q2.3mf) · [Bandeja](bandeja.png) · [Duas faces](dois-lados.png) · [STL das duas placas](duas-placas.stl) · [Modelo editável](placa.scad)

## Comparação de velocidade

Na mesma bandeja sem suportes, o QIDI Studio estimou 22 min com camada de 0,24 mm e 20 min 43 s com 0,28 mm, usando 65 mm/s na parede externa e 150 mm/s na interna no perfil. A estimativa anterior era de 23 min 59 s. A camada de 0,24 mm manteve as alturas e a contagem de segmentos das pontes. A de 0,28 mm reduziu o número de camadas de 20 para 17 e deslocou a primeira ponte do grid de Z 0,68 para Z 0,76 mm. O acabamento perto dos furos ainda precisa de teste físico.
