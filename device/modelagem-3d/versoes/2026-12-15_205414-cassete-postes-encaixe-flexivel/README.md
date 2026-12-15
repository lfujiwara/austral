# Cassete AA 2×2 com postes de encaixe flexível

A impressão anterior em PLA branco terminou na QIDI Q2 às 20h48. O teste de bancada apontou postes compridos e rabos de andorinha folgados na base e na placa superior.

Cada rabo de andorinha ganhou 1 mm por lado, de 6,18 para 8,18 mm na face mais larga. A correção vale para as duas pontas de cada poste e para os quatro pares. As pontas têm chanfros e uma fenda de 2,20 mm para os flancos cederem na inserção nos alojamentos já impressos. Os quatro postes são malhas fechadas. A conferência de seção em CAD mostrou entrada pelo chanfro e passagem pela seção plena sob deslocamento hipotético de 0,80 mm por flanco. A flexão, o esforço de montagem e a retenção precisam de teste físico.

| Par | Comprimento | Redução frente ao poste impresso | Vão estimado entre sedes |
|---|---:|---:|---:|
| A | 49,04 mm | 2 mm | 53,13–53,14 mm |
| B | 47,04 mm | 4 mm | 51,13–51,14 mm |
| C | 45,04 mm | 6 mm | 49,13–49,14 mm |
| D | 43,04 mm | 8 mm | 47,13–47,14 mm |

A seção externa dos postes mede 8,18 × 5,10 mm. Comece pelo par A para testar com pilhas e contatos. Os pares C e D deixam o vão menor que o comprimento mínimo de 49,50 mm da AA de referência. Use esses dois pares para ensaiar o encaixe da estrutura sem as pilhas. O par B ainda depende da altura real dos contatos.

A bandeja contém oito postes e um [gabarito v11 sem régua](https://github.com/lfujiwara/austral/tree/fd40f8f/device/modelagem-3d/versoes/gabarito-duplo-aa-v11) de 62 × 52 × 12,65 mm. Reaproveite a base e a placa superior da bandeja anterior.

Na QIDI Q2, o G-code estima 19,35 g de PLA e 42 min 54 s. O perfil usa bico de 0,4 mm, camada de 0,24 mm, três paredes e velocidades configuradas de 65 mm/s na parede externa e 150 mm/s na interna. A bandeja dispensa suportes e brim. As nove peças e o arquivo fatiado foram conferidos.

[Prévia identificada](bandeja.jpg) · [Bandeja editável](bandeja-editavel.3mf) · [Bandeja fatiada](bandeja-qidi-q2-pla.gcode.3mf) · [OpenSCAD](postes.scad) · [Par A](poste-A.stl) · [Par B](poste-B.stl) · [Par C](poste-C.stl) · [Par D](poste-D.stl)
