# Pocket V151

Revisão da V149. A parede externa do lado das pilhas foi deslocada até coincidir com a parede do suporte, formando uma parede compartilhada. A largura externa passa de 106,4 para 99,5 mm; o envelope com tampa é 174 × 99,5 × 32,2 mm. A tela triangular continua com 1,2 mm de espessura nominal nas áreas afinadas. Células junto a raízes das garras, guias, divisória e suportes foram mantidas fechadas para evitar triângulos parcialmente obstruídos. A tampa foi ajustada à nova largura e as quatro linguetas foram reposicionadas para a parede de 2 mm.

[Interior](interior.jpg), [fundo](fundo.jpg), [conjunto fechado](fechado.jpg), [CAD](conjunto.scad), [corpo](corpo.stl), [tampa](tampa.stl), [insert de saída](insert-saida.stl), [insert de ponte](insert-ponte.stl) e [bandeja fatiada para comparação](bandeja-comparacao.3mf). As quatro saídas circulares e os números de 1 a 4 na tampa permanecem. Os inserts são as peças pequenas da V149, geometricamente idênticas.

## Verificação virtual

O corpo e a tampa são sólidos fechados; o corpo tem um componente. Não houve interseção do corpo com a tampa assentada, os inserts ou os cabos de referência das sondas. Um gabarito cilíndrico de Ø9,5 mm atravessou a parede nas quatro saídas de Ø10 mm. O trajeto completo dos cabos e conectores não foi modelado.

O CAD amostrou a inserção dos dois inserts em 31 alturas, de 0 a 30 mm, sem interseção; inserts trocados também foram testados na Pocket e apresentaram interseção, inclusive girados. As seis pilhas de referência não intersectaram o corpo com as garras modeladas em flexão. Na tampa, o modelo sem flexão encontrou interferência ao subir 1 mm; com 0,75 mm de flexão imposta, 11 alturas de retirada entre 0 e 20 mm não apresentaram interseção. Isso verifica posições amostradas, não mede força, fadiga nem garante encaixe físico.

Cinco pontos em cada abertura selecionada foram verificados por raios no STL: 486 triângulos no fundo até 20 mm acima, 85 na parede compartilhada até 4,5 mm para dentro, além das células selecionadas da frente, extremidades, divisória e tampa. As amostras verificadas ficaram livres. A checagem não comprova cada ponto da área das aberturas. As partes estruturais próximas aos apoios foram mantidas fechadas. A espessura nominal de 1,2 mm foi mantida nas nervuras da tela e medida em amostras da parede compartilhada; a parede sólida mede 2 mm em corte amostrado.

A montagem real, a força e resistência das linguetas, a posição real dos furos e espaçadores M3 do ESP, os conectores USB e das sondas e a causa das irregularidades observadas na impressão anterior continuam pendentes. Não trate o fatiamento como validação física.

## Comparação de fatiamento

Na mesma bandeja com uma unidade de corpo, tampa e cada insert: QIDI Q2, PETG, bico 0,4 mm, camada 0,28 mm e primeira camada 0,16 mm, bico 250 °C, mesa 80 °C, três paredes, grade de 10%, sem brim. Velocidades configuradas: parede externa 100 mm/s, interna 160 mm/s e preenchimento 200 mm/s. Suportes normais automáticos no corpo e inserts; tampa sem suporte automático. A V149 estimou 107,77 g e 3 h 21 min 11 s; a V151 estimou **101,72 g e 3 h 06 min 27 s**. A [prévia](mesa-comparacao.jpg) corresponde à bandeja fatiada da V151. Valores estimados, não medições físicas. Não foi enviada à impressora.
