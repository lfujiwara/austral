# V166 · Flat dividida

Revisão derivada da V165. O número de revisão é um recorte passante na tampa, com pontes de estêncil. Envelope virtual montado sem buchas: 174 × 97,7 × 32,2 mm. A tampa montada é `3.stl`.

O STL da tampa é uma malha fechada e conectada. A interseção booleana entre a tampa e o volume integral usado para abrir a marca foi 0 mm³. O recorte corresponde à revisão e foi conferido na [vista externa da montagem](tampa-exterior.png). A carcaça foi exportada com a mesma revisão. As saídas individuais e os números 1 a 4 foram mantidos no CAD.

O encaixe da base e dos painéis, a retenção dos pinos, os componentes reais e os percursos completos de fios ainda precisam de verificação; a revisão anterior V165 teve retirada amostrada no CAD e não teve teste físico. A correção de tela uniforme de 1,2 mm permanece pendente.

## Fatiamento

A [bandeja principal](bandeja-estudo.3mf) estima 121,83 g e 3 h 47 min 31 s em PETG na QIDI Q2. Bico de 0,4 mm, camada de 0,28 mm, três paredes, preenchimento de 10%, suportes automáticos e limite volumétrico de 15 mm³/s. Paredes externa e interna: 100 e 160 mm/s. Bico a 250 °C e mesa a 80 °C. São estimativas do fatiador.

A [bandeja das oito meias buchas](buchas-referencia.3mf) acrescenta 3,19 g e 27 min 19 s conforme os metadados do 3MF. Total das duas bandejas: 125,02 g e 4 h 14 min 50 s. A bandeja de buchas usa camada de 0,16 mm, quatro paredes e velocidades externa e interna de 45 e 100 mm/s.

[CAD](conjunto.scad) · [Prévia da tampa](tampa-exterior.png) · [Prévia da bandeja](bandejas.png)

Primeira publicação dos artefatos confirmada até 2026-12-17 21:21:55 UTC, branch `codex/flat-polygon`, commit `043af13`. O horário exato da publicação não foi verificado.
