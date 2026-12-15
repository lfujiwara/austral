# Tampas de encaixe da Base v47 e da Compacta v48

As tampas superiores do ESP32 e das pilhas usam quatro pilares por tampa. Cada lado da tampa tem dois ganchos ligados por uma aba de pressão. Empurre a tampa para baixo até os ganchos prenderem nos pilares. Para retirar, aperte ao mesmo tempo as duas abas opostas e puxe a tampa para cima.

- [Base montada](base-fechada.jpg)
- [Compacta com as tampas levantadas](compacta-encaixes.jpg)
- [Pacote com as seis peças em STL](v47-v48-tampas-snap.zip)
- [OpenSCAD](tampas.scad)

## Fatiamento na QIDI Q2

O pacote inclui a carcaça e as duas tampas superiores de cada revisão. Use os acessórios da Base v42 e da Compacta v46. A bandeja de cada revisão contém apenas as três peças do pacote. O fatiamento usou ABS, bico de 0,4 mm, camada de 0,28 mm e suportes.

| Revisão | Dimensões montadas | Bandejas | Massa estimada | Tempo estimado |
| --- | --- | ---: | ---: | ---: |
| Base v47, sem buchas | 171 × 137 × 62 mm | 2 | 106,81 g | 4 h 53 min 22 s |
| Compacta v48, com tampa frontal e buchas | 70,6 × 103,8 × 42,2 mm | 1 | 37,16 g | 2 h 02 min 18 s |

## CAD

As seis malhas são fechadas. O teste de retenção ao levantar 0,8 mm confirmou quatro interseções entre ganchos e pilares em cada tampa. Com as abas pressionadas 1,45 mm por lado, o CAD confirmou a retirada vertical nas posições amostradas até 17 mm de elevação. A força para encaixar e soltar, a folga na impressão e a durabilidade das abas precisam de ensaio físico.

Extraia as referências [Base v42](../v42-v43-malha-ossea/v42-base.zip) e [Compacta v46](../v46-compacta-leve/v46.zip) junto ao SCAD. Os modos 0, 1 e 2 exportam carcaça, tampa ESP32 e tampa AA da Base em posição de montagem. Os modos 3, 4 e 5 exportam as mesmas peças da Compacta. O parâmetro `stroke` simula a pressão das abas em milímetros.
