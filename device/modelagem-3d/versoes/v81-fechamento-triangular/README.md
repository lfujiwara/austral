# Compacta v81

A lateral onde ficava a abertura USB-C recebe dois vazados triangulares de 5,4 × 6,5 mm. A nervura central interrompe o antigo acesso do conector. A parede de 1,85 mm segue o plano externo da carcaça. A tampa recebe a marca V81 em alto relevo.

A bandeja atual tem 14 peças, sem os dois gabaritos. Em PLA a 0,32 mm na QIDI Q2, o fatiador estima **2 h 59 min 13 s e 72,85 g**. [3MF sem gabaritos](compacta-v81-PLA-Q2-sem-gabaritos.3mf) e [render atualizado](bandeja-v81-sem-gabaritos.jpg).

A caixa montada mede aproximadamente 66 × 103,8 × 43 mm. A bandeja anterior mantém as posições e dimensões das 16 peças da v79, incluindo os dois gabaritos duplos v2. O 3MF está fatiado para QIDI Q2 em PLA, com bico de 0,4 mm e camada de 0,32 mm. O QIDI Studio estima **3 h 05 min 27 s e 76,20 g** com suportes. Os picos programados de parede externa e interna são 178,6 e 148,0 mm/s.

| Comparação | Camada | Tempo estimado | PLA estimado |
| --- | ---: | ---: | ---: |
| v79, fechamento maciço | 0,28 mm | 3 h 19 min 53 s | 77,10 g |
| v81, parede de 1,85 mm | 0,28 mm | 3 h 19 min 51 s | 77,03 g |
| v81, parede de 1,25 mm | 0,32 mm | 3 h 05 min 41 s | 76,14 g |
| **v81, parede de 1,85 mm** | **0,32 mm** | **3 h 05 min 27 s** | **76,20 g** |

Os 15 sulcos dianteiros tiveram trajetórias de parede nas duas camadas amostradas. Acabamento, encaixe e resistência aguardam impressão de teste.

- [Bandeja fatiada e editável](compacta-v81-PLA-Q2.3mf)
- [Vista 3D interativa](vista-explodida.html) com separação das peças e controle de tags.
- [Render da bandeja](bandeja-v81.jpg) e [detalhe da lateral](lateral-usb-v81.jpg)
- `carcaca.scad` usa a malha de entrada da v72. O modo 0 gera a revisão entregue. O modo 1 gera o comparativo de 1,25 mm.
- `tampa.scad` usa `tampa-aa-v64.stl` da pasta da v79 como entrada.
