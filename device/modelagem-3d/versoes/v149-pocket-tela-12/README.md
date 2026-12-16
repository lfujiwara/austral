# Pocket V149: telas de 1,2 mm

Estudo derivado da V147. A região de trama triangular é afinada na direção perpendicular à superfície, sem mudar o passo dos triângulos. Nas amostras medidas no STL, as nervuras da tela têm 1,2 mm na tampa, no fundo, nas laterais, nas extremidades e na divisória. A moldura e as áreas protegidas mantêm a geometria anterior: por exemplo, a borda da tampa tem 2,6 mm e as paredes externas estruturais retas têm 2,0 mm. A divisória tinha 1,55 mm nas partes não afinadas. O modelo anterior não tinha 3 mm uniformes nessas estruturas.

[Prévia](previa.jpg), [CAD](conjunto.scad), [corpo](corpo.stl), [tampa](tampa.stl), [insert de saída](insert-saida.stl) e [insert de ponte](insert-ponte.stl). Envelope com tampa: 174 × 106,4 × 32,2 mm. As quatro saídas circulares e os números na tampa foram mantidos.

O corpo e a tampa são malhas fechadas e cada um é um sólido conectado. Não há interseção da tampa, inserts e trechos de referência das sondas com o corpo. Em comparação booleana com a V147, não foi removido material das regiões verificadas das seis garras das pilhas e dos quatro apoios M3. As dimensões foram amostradas no STL, não ensaiadas fisicamente.

## Comparação de fatiamento

Na mesma bandeja com corpo, tampa e dois inserts, QIDI Q2, PETG, bico 0,4 mm, camada 0,28 mm e primeira camada 0,16 mm, 250 °C no bico e 80 °C na mesa, três paredes, grade de 10%, sem brim, suportes normais automáticos no corpo e inserts e sem suporte automático na tampa. Velocidades configuradas: externa 100 mm/s, interna 160 mm/s e preenchimento 200 mm/s. A V147 estimou 123,99 g e 3 h 47 min 58 s; a V149 estimou 107,77 g e 3 h 21 min 11 s. São estimativas do fatiador, não medições físicas. A [prévia da bandeja](mesa-comparacao.jpg) corresponde ao fatiamento de comparação da V149.

**Estudo não pronto para impressão.** A resistência da tela de 1,2 mm e a montagem física não foram testadas. Persistem a inspeção dos triângulos junto aos apoios, os defeitos localizados observados na impressão anterior, a parede duplicada das pilhas e a confirmação da placa e espaçadores reais. Nada foi enviado à impressora.
