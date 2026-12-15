# Tampas com trava lateral

A v53 revisa a horizontal de favo rebaixado v40. A v54 revisa a compacta v41. As v55 e v56 aplicam o fecho às bases com malha óssea v42 e v43. A v57 aplica o fecho às tampas superiores da compacta v46, que usa uma portinhola frontal para trocar as pilhas.

Aperte as duas abas laterais da tampa e puxe para cima. Para fechar, alinhe as guias com os alojamentos e pressione a tampa para baixo. Cada guia entra 10 mm no alojamento fêmea. O CAD prevê 0,15 mm de folga por face e 0,15 mm de curso vertical antes de o gancho prender. A ponta chanfrada centraliza a guia na entrada. O botão tem 11,1 mm de largura e curso de 2,12 mm medido no gancho no CAD.

Monte a carcaça e as duas tampas da mesma revisão. A bandeja de cada revisão contém essas três peças. Os berços, as placas, as meias buchas e os demais acessórios vêm da revisão de origem.

## Arquivos

- [STL das cinco versões e 3MF da prova](v53-v57-stl.zip)
- [Vista explodida da horizontal v53](v53-encaixe.jpg) e [bandeja da v53](v53-bandeja.jpg)
- [Vista explodida da compacta v54](v54-encaixe.jpg)
- [Detalhe da amostra de encaixe v53](prova-v53.jpg)
- [Bandeja da amostra em PETG preto](bandeja-petg-preto.jpg)
- [Amostra fatiada para QIDI Q2, slot físico 2](Austral-V53-Amostra-Trava-PETG-Preto-S2.gcode.3mf)

## Validação

O CAD conferiu malhas fechadas, assentamento, travamento e 16 mm de retirada vertical com as abas pressionadas. A retirada foi amostrada a cada 0,1 mm. A força para apertar, a firmeza da tampa, o fechamento e a durabilidade aguardam teste físico.

Estimativas do G-code na QIDI Q2 com PETG Basic, bico de 0,4 mm, camada de 0,28 mm e suporte a partir da mesa.

| Revisão | Carcaça com tampas superiores, sem buchas | Massa | Tempo |
| --- | --- | ---: | ---: |
| v53 horizontal | 171 × 124 × 62 mm | 118,04 g | 4 h 27 min 27 s |
| v54 compacta | 57,6 × 101 × 42,2 mm | 42,56 g | 2 h 00 min 17 s |
| v55 horizontal, malha óssea | 171 × 124 × 62 mm | 116,52 g | 4 h 36 min 42 s |
| v56 compacta, malha óssea | 57,6 × 101 × 42,2 mm | 40,79 g | 1 h 59 min 19 s |
| v57 compacta com portinhola | 57,6 × 101 × 42,2 mm | 38,85 g | 1 h 50 min 39 s |
| Prova de encaixe v53 | Recorte de 33 mm de uma lateral | 2,69 g | 14 min 55 s |

Na v53, os picos programados foram de 180,3 mm/s na parede externa, 172,8 mm/s na interna e 50 mm/s nas pontes. A amostra recorta uma aba e um alojamento da lateral da v53. Ela permite medir a folga e testar o clique antes de imprimir o conjunto.

## CAD editável

Extraia as [referências de montagem](referencias-cad.zip) junto a [fecho.scad](fecho.scad). Os prefixos de modo 0, 10, 20, 30 e 40 escolhem as bases v40, v41, v42, v43 e v46, respectivamente. Some 0 para a carcaça, 1 para a tampa AA e 2 para a tampa ESP em posição de montagem. Some 4 ou 5 para as tampas com as abas pressionadas. Some 6 ou 7 para orientar as tampas na impressão.
