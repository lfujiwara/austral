# Compacta V129 com ancoragens para a eletrônica

A V129 parte da [V128](../v128-compacta-apoios-internos/README.md), commit `2c38bd0`. A carcaça central recebe quatro pontos de ancoragem para o ESP32 e quatro para o regulador LM2596. Cada placa apoia nos berços, fica posicionada por guias laterais e batentes e é presa por duas abraçadeiras. Os pontos ficam de cada lado da placa, com fendas passantes de 4,40 × 1,60 mm e entrada chanfrada.

| Placa de referência | Envelope da placa | Centros das ancoragens |
| --- | --- | --- |
| ESP32 | 51,80 × 28,20 mm | X = 13,40 e 45,00 mm e Y = ±17,60 mm |
| LM2596 | 43,00 × 21,00 mm | X = 78,00 e 93,50 mm e Y = ±13,40 mm |

O CAD usou abraçadeiras de 3,60 × 0,88 mm como referência. Passe as abraçadeiras pela parte de baixo da carcaça antes de encaixar a base. Os alívios na divisória e nas laterais da base acomodam as fitas. O USB, os caminhos dos fios e os oito apoios internos da V128 mantêm suas posições. O conjunto fechado mede **174,00 × 49,23 × 42,98 mm**.

[Visor com vista Ancoragens](visor.html) · [STL da carcaça](stl/carcaca.stl) · [STL da base](stl/base-pilhas.stl) · [Fonte OpenSCAD](conjunto.scad)

## Impressão

[Bandeja 3MF](fatiamento/v129-compacta-rapida.3mf) · [Prévia da bandeja](fatiamento/bandeja.jpg)

Na QIDI Q2, as cinco peças somam **103,85 g de PETG e 2 h 54 min 55 s estimados**. O perfil usa bico de 0,4 mm a 250 °C, mesa texturizada a 70 °C, camada de 0,28 mm, brim de 5 mm e paredes externa e interna a 135 e 190 mm/s. O fatiador mantém o aviso de temperatura da mesa do perfil.

O CAD conferiu a montagem, os caminhos das abraçadeiras e a folga com as placas de referência, a tampa e as pilhas. As passagens amostradas no G-code ficaram livres de suporte. A posição de componentes e conectores varia entre módulos comerciais. O encaixe com as placas reais e a retenção física aguardam teste.

## Perfil equilibrado

A [bandeja equilibrada](fatiamento/v129-compacta-equilibrada.3mf) usa as mesmas cinco peças. A [prévia](fatiamento/bandeja-equilibrada.jpg) mostra a posição na mesa. O QIDI Studio estima **4 h 53 min 57 s e 103,73 g de PETG**. O bico de 0,4 mm usa camada de 0,20 mm e primeira camada de 0,16 mm. As paredes externa e interna usam 65 e 110 mm/s, o deslocamento 250 mm/s e a aceleração de deslocamento 4.000 mm/s². O limite de fluxo é 12 mm³/s. Bico a 250 °C, mesa a 70 °C, brim de 5 mm e suportes em coluna. O fatiador registra aviso de temperatura da mesa.

O G-code passou na verificação de integridade. As passagens de fios, os rasgos dos terminais, as garras, os assentos e as ancoragens ficaram livres de suporte nas regiões amostradas. A impressão e os encaixes físicos aguardam teste.
