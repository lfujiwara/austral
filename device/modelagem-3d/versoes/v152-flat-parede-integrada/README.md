# Flat V152

Revisão da V150. A parede externa do lado das pilhas foi unida à parede do suporte. A largura externa passa de 98,4 para 91,5 mm; o envelope com tampa é 174 × 91,5 × 32,2 mm. A tela triangular mantém 1,2 mm de espessura nominal nas áreas afinadas. Células próximas às garras, guias, divisória e apoios foram fechadas quando havia obstrução. A tampa foi adaptada à nova largura e suas quatro linguetas foram reposicionadas.

[Interior](interior.jpg), [conjunto fechado](fechado.jpg), [CAD](conjunto.scad), [corpo](corpo.stl), [tampa](tampa.stl), [insert de saída](insert-saida.stl), [insert de ponte](insert-ponte.stl) e [bandeja fatiada para comparação](bandeja-comparacao.3mf). Mantém as quatro saídas circulares, os números na tampa e os alojamentos M3 de referência.

O corpo e a tampa são sólidos fechados; o corpo tem um componente. Não houve interseção do corpo com a tampa assentada, os inserts ou os trechos de referência dos cabos de sondas. Um gabarito de Ø9,5 mm atravessou cada saída de Ø10 mm na parede. Com garras modeladas em flexão, as seis pilhas de referência não intersectaram o corpo. Os inserts foram amostrados em 31 alturas, de 0 a 30 mm, sem interseção. A tampa com flexão imposta de 0,75 mm foi verificada em 11 alturas de retirada, de 0 a 20 mm, sem interseção. A força e a montagem física não foram medidas.

Cinco pontos por abertura selecionada ficaram livres nas amostras: 449 triângulos do fundo até 20 mm acima, 85 da parede compartilhada até 4,5 mm para dentro e as células selecionadas da frente, extremidades, divisória e tampa. Não é uma verificação de todos os pontos. A tela mede 1,2 mm e a parede sólida 2 mm em amostras da face compartilhada.

Os furos e espaçadores reais do ESP, os conectores, o trajeto completo das sondas, a resistência e o encaixe físicos e as irregularidades da impressão anterior continuam pendentes. Nenhuma simulação comprova o resultado físico.

## Comparação de fatiamento

Na mesma bandeja com uma unidade de corpo, tampa e cada insert: QIDI Q2, PETG, bico 0,4 mm, camada 0,28 mm e primeira camada 0,16 mm, bico 250 °C, mesa 80 °C, três paredes, grade de 10%, sem brim. Velocidades configuradas: parede externa 100 mm/s, interna 160 mm/s e preenchimento 200 mm/s. Suportes normais automáticos no corpo e inserts; tampa sem suporte automático. A V150 estimou 103,98 g e 3 h 12 min 08 s; a V152 estimou **97,56 g e 2 h 58 min 10 s**. A [prévia](mesa-comparacao.jpg) corresponde à bandeja fatiada da V152. São estimativas; não houve envio à impressora.
