# Flat V165: estudo dividido

Estudo derivado da Flat V163, commit `33d1956`. A base mantém as extremidades; os dois painéis longitudinais são peças separadas, com pinos verticais e folga diametral nominal de 0,4 mm. A tampa é removível. Duas abas externas na traseira sustentam os encaixes. As quatro saídas de sondas e os números 1 a 4 da V163 foram mantidos. O conjunto sem buchas mede aproximadamente 174 × 96,7 × 32,8 mm. Com buchas instaladas, o envelope não foi medido.

[CAD](conjunto.scad) · [Base](0.stl) · [Painel frontal](1.stl) · [Painel traseiro](2.stl) · [Tampa montada](3.stl) · [Visor interativo](visor.html) · [Bandejas de estudo](bandejas.png).

## Fatiamento comparativo

Na QIDI Q2, PETG, bico de 0,4 mm, camada de 0,28 mm, primeira camada de 0,16 mm, três paredes, 10% de preenchimento e suporte normal automático. As velocidades de parede externa e interna são 100 e 160 mm/s; a vazão máxima é 15 mm³/s. Bico a 250 °C e mesa a 80 °C. A bandeja comparada contém base ou corpo, tampa, duas tampinhas e, na V165, os dois painéis. Os dois arquivos foram fatiados na mesma configuração.

| Bandeja principal | Massa estimada | Tempo estimado |
| --- | ---: | ---: |
| [V163 de referência](comparacao-v163.3mf) | 115,95 g | 3 h 34 min 26 s |
| [V165 dividida](bandeja-estudo.3mf) | 124,82 g | 3 h 57 min 50 s |

A [bandeja de oito meias buchas](buchas-referencia.3mf), comum às duas opções, estima 3,19 g e 27 min 19 s conforme os metadados do 3MF. Ela usa camada de 0,16 mm, quatro paredes, sem suporte, com paredes externa e interna a 45 e 100 mm/s. Somando as duas bandejas, a V163 estima 119,14 g e 4 h 01 min 45 s; a V165, 128,01 g e 4 h 25 min 09 s. O fatiamento estima 8,87 g e 23 min 24 s a mais para a dividida. A V157 anterior usava uma geometria diferente e sua estimativa não incluía a bandeja de buchas.

A documentação anterior da V163 registra 17 min 19 s para as buchas; o `prediction` do 3MF correspondente é 1.639 s, ou 27 min 19 s. Os totais acima usam os metadados do arquivo, sem afirmar que correspondem ao tempo físico.

## Estado das verificações

Base, painéis e tampa foram exportados como sólidos fechados e conectados. A tampa assentada e os painéis montados não tiveram interseção volumétrica com a base. A retirada vertical dos painéis foi amostrada nas alturas de 0, 1, 2, 3, 4, 5, 10 e 20 mm, sem interseção com a base nessas posições. As sondas de referência não intersectaram as quatro peças. As pilhas de referência sem flexão intersectaram a base em 86,494 mm³, igual ao resultado da V163 de referência sem flexão; os painéis não intersectaram as pilhas. Isso não verifica o encaixe real nem a flexão das garras.

A V163 usa paredes sólidas nominais de 2 mm e tampa de 2,6 mm; este estudo ainda não corrigiu a malha para 1,2 mm uniformes. A capacidade de retenção dos pinos, os contatos, o trajeto completo de fios e sondas, os conectores e o ESP32 reais, as marcações em todas as vistas e a resistência física seguem pendentes. A retirada só foi amostrada e não substitui o ensaio físico. O modelo e as bandejas são estudos, não estão liberados para impressão.

Primeira publicação dos artefatos confirmada até 2026-12-17 03:34:24 UTC, branch `codex/flat-polygon`, commit `c2c133d`. O horário exato da publicação não foi verificado.
