# Compacta v108 com mini-hexágonos entre os triângulos

A revisão retoma a geometria triangular da [v105](../v105-triangulos-maiores/README.md), commit `6fd41b7`. Os 3.743 triângulos passantes mantêm o tamanho e a posição. Os mini-hexágonos ocupam os vãos entre pontas opostas. O OpenSCAD insere cada furo quando os seis triângulos vizinhos cabem na mesma área livre. A portinhola conserva os canais dos fios.

![Triângulos e mini-hexágonos na mesma escala](comparacao.jpg)

A boca nominal mede 0,98 × 1,02 mm. O contorno tem seis pontas suaves e as bordas mantêm a transição G2. O avanço na espessura mede 0,48 mm nas faces horizontais e 0,20 mm nas verticais. O recuo de 0,11 mm em cada lado deixa a passagem interna com cerca de 0,76 × 0,80 mm. A menor distância calculada a um triângulo vizinho é de aproximadamente 0,37 mm na boca.

[OpenSCAD](compacta.scad) · [Caixa montada](montagem.jpg)

As seções de CAD contaram 1.353 mini-hexágonos além dos 3.743 triângulos. As quatro peças são sólidos fechados e os encaixes conferidos na posição montada não se intersectam. O conjunto mede 57,6 × 103,8 × 62 mm com a portinhola. A resistência, a limpeza e o acabamento aguardam teste físico.

## Fatiamento

A mesa tem as mesmas 14 peças nas mesmas posições do arranjo compacto da v105. O perfil usa PLA na QIDI Q2, bico de 0,4 mm, primeira camada de 0,16 mm e demais camadas de 0,28 mm. Os limites configurados são 280 mm/s nas paredes externas e 320 mm/s nas internas. O perfil usa suporte manual em árvore e dispensa brim.

| Revisão | PLA estimado | Tempo total estimado |
| --- | ---: | ---: |
| v105 | 84,48 g | 3 h 38 min 30 s |
| v108 | 85,15 g | 3 h 38 min 38 s |

A projeção dos percursos de extrusão deixou livres os centros das 3.182 aberturas horizontais amostradas, incluindo 909 mini-hexágonos. A conferência exclui os suportes removíveis.

![Mesa com as 14 peças](mesa.jpg)

## Ajustes para imprimir mais rápido

A comparação usa a mesma geometria e as mesmas posições na mesa, com PLA e camada de 0,28 mm. A altura do salto é quanto o bico sobe durante certos deslocamentos. O limite de retração indica a distância a partir da qual o fatiador retrai o filamento.

| Perfil | Salto do bico | Retração a partir de | Paredes | PLA estimado | Tempo total |
| --- | ---: | ---: | ---: | ---: | ---: |
| Original | 0,40 mm | 5 mm | 2 | 85,15 g | 3 h 38 min 38 s |
| Salto menor | 0,20 mm | 5 mm | 2 | 85,15 g | 3 h 34 min 47 s |
| Salto menor e menos retrações | 0,20 mm | 7 mm | 2 | 85,15 g | 3 h 31 min 28 s |
| Uma parede | 0,40 mm | 5 mm | 1 | 77,28 g | 3 h 36 min 33 s |

O perfil mais rápido reduziu 7 min 10 s, com duas paredes. As trajetórias de extrusão deixaram livres os centros das 3.182 aberturas horizontais conferidas nos três testes. O salto menor reduz a folga do bico durante o deslocamento. Menos retrações podem deixar fios entre os furos. Esses efeitos e a resistência da opção de uma parede ainda aguardam teste físico.

## Tempo por peça e opções perto de três horas

Os fatiamentos mantêm a geometria dos triângulos e mini-hexágonos, o bico de 0,4 mm e a camada de 0,28 mm. A primeira camada usa 0,16 mm. Os tempos são estimativas do QIDI Studio.

| Bandeja ou ajuste | Peças | PLA | Tempo total |
| --- | ---: | ---: | ---: |
| Perfil rápido de referência, vazão de 14 mm³/s | 14 | 85,15 g | 3 h 31 min 28 s |
| Mesmo perfil, reaproveitar as oito meias-buchas | 6 | 82,16 g | 3 h 25 min 04 s |
| Mesmo perfil, reaproveitar também o guia AA | 5 | 75,76 g | 3 h 08 min 39 s |
| Só carcaça, tampa e bandeja inferior | 3 | 64,87 g | 2 h 44 min 24 s |
| Limite de vazão de 18 mm³/s | 14 | 85,15 g | 3 h 17 min 39 s |
| Limite de 20 mm³/s, retração a partir de 9 mm | 14 | 85,15 g | 3 h 12 min 43 s |
| Mesmo perfil de 20 mm³/s, reaproveitar as meias-buchas | 6 | 82,16 g | 3 h 06 min 58 s |
| Limite de 22 mm³/s, retração a partir de 10 mm e salto de 0,12 mm | 14 | 85,15 g | 3 h 08 min 15 s |
| Mesmo perfil de 22 mm³/s, reaproveitar as meias-buchas | 6 | 82,16 g | 3 h 02 min 35 s |

O guia, a portinhola, a placa traseira e as oito meias-buchas têm malhas idênticas às da bandeja v105. Reaproveite as peças da revisão correspondente se estiverem disponíveis. A mesa com três peças serve para conferir a geometria externa ou montar com os componentes já impressos. O conjunto funcional usa as buchas nas sondas, o guia nas pilhas, a portinhola e a placa traseira. As vazões de 18 a 22 mm³/s são limites no fatiador e aguardam teste com o PLA e o hotend. Reduzir o salto diminui a folga do bico. Aumentar o deslocamento mínimo para retrair pode deixar fios entre aberturas.

![Mesas com seis, cinco e três peças](mesas-reaproveitamento.jpg)

As estimativas avulsas abaixo usam o perfil de referência, com vazão de 14 mm³/s, e excluem cerca de 44 s de preparação e encerramento. Elas medem cada peça fatiada separadamente. A soma varia em relação à bandeja porque as peças compartilham deslocamentos e tempo de resfriamento.

| Peça | Impressão avulsa |
| --- | ---: |
| Carcaça | 1 h 26 min 47 s |
| Tampa superior | 39 min 08 s |
| Guia das pilhas AA | 21 min 57 s |
| Portinhola AA | 21 min 09 s |
| Placa traseira | 15 min 32 s |
| Bandeja inferior | 41 min 46 s |
| Meia-bucha 1 | 2 min 28 s |
| Meia-bucha 2 | 2 min 28 s |
| Meia-bucha 3 | 2 min 27 s |
| Meia-bucha 4 | 2 min 27 s |
| Meia-bucha 5 | 2 min 27 s |
| Meia-bucha 6 | 2 min 28 s |
| Meia-bucha 7 | 2 min 27 s |
| Meia-bucha 8 | 2 min 27 s |

Na mesa só das oito meias-buchas, o total estimado é de 8 min 05 s. A diferença entre as mesas de 14 e 6 peças é de 6 min 24 s no perfil de referência.

O G-code deixou livres os centros das 3.182 aberturas horizontais conferidas nas mesas de reaproveitamento com cinco peças, de três peças e no teste de 22 mm³/s com seis peças.
