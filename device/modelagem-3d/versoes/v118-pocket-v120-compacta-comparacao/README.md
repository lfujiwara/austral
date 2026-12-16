# Eletrônica ao lado ou acima do pack de seis AA

O comparador usa a cama longitudinal com garras, o rabicho interno e os terminais frontais da [Pocket v117 e da Compacta v119](../v117-pocket-v119-compacta-pressao/README.md), commit `7caa75b`. A disposição lateral dá origem aos estudos Pocket v118 e Compacta v120. O mesmo ESP32, regulador LM2596 e volume de referência das quatro sondas aparecem nas duas posições.

| Carcaça | Eletrônica acima | Eletrônica ao lado |
|---|---:|---:|
| Compacta | 174 × 48,66 × 44,40 mm | 174 × 96,45 × 26,10 mm |
| Pocket | 174 × 53,66 × 44,40 mm | 174 × 106,45 × 26,10 mm |

As medidas são dos envelopes com a caixa fechada no CAD, em comprimento × largura × altura. A lateral reduz a altura em 18,30 mm. O aumento de largura é de 47,79 mm na Compacta e 52,79 mm na Pocket.

## Modelos 3D em corte

[Compacta com eletrônica acima](modelos/compacta-em-cima.glb) · [Compacta com eletrônica ao lado](modelos/compacta-ao-lado.glb)

[Pocket com eletrônica acima](modelos/pocket-em-cima.glb) · [Pocket com eletrônica ao lado](modelos/pocket-ao-lado.glb)

Cada GLB tem as peças separadas e usa metros, como definido pelo formato. O [comparador](comparador.html) alterna as quatro combinações, gira, aproxima e afasta o conjunto, separa a eletrônica e mostra as etiquetas quando ativadas. A página do repositório usa Three.js 0.170.0 e pode ser servida por HTTP. Os arquivos GLB também abrem separadamente em visualizadores que suportam glTF.

O [CAD lateral](lateral.scad) modela a base e a tampa do novo compartimento, os quatro furos externos para sondas, o USB e o percurso dos dois fios. A conferência nominal checou o suporte e os componentes de referência contra a tampa e os fios contra a carcaça e a tampa. A montagem definitiva entre o compartimento lateral e o pack, o fechamento do trajeto dos fios e o teste físico seguem em aberto. O corte dos modelos serve para inspeção. O comparativo ficou em CAD, sem fatiamento.
