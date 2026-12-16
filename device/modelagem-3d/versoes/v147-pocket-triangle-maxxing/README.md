# Pocket V147: estudo triangle maxxing

Estudo derivado da V145. A malha usa uma origem comum e o mesmo passo nominal de 5,65 mm em tampa, fundo, laterais e extremidades. Cada célula é escolhida inteira no CAD, com exclusão perto de apoios, furos e interfaces. As antigas faixas de proteção que atravessavam todo o fundo da eletrônica foram substituídas por proteções locais dos apoios. O corpo mantém paredes externas retas de 2 mm, quatro saídas de sondas, tampa numerada, encaixes e furos M3.

[Prévia do fundo](inferior.jpg), [tampa](tampa.jpg), [CAD](conjunto.scad), [corpo](corpo.stl), [tampa STL](tampa.stl), [insert de saída](insert-saida.stl) e [insert de ponte](insert-ponte.stl). Envelope com tampa: 174 × 106,4 × 32,2 mm.

O corpo é uma malha fechada e um sólido conectado. Tampa montada, trechos de referência das sondas e inserts não apresentaram interseção com a carcaça. Os eixos dos quatro furos M3 estão livres. Estas são verificações geométricas, não testes físicos.

**Estudo não pronto para impressão.** Na prévia do fundo, alguns triângulos parecem parcialmente obstruídos por apoios internos. É preciso verificar cada face e diferenciar furos cortados de aberturas com material atrás antes de afirmar que o padrão está uniforme e passante. A parede duplicada das pilhas, as irregularidades observadas na impressão anterior, a resistência, os encaixes e as dimensões reais do ESP continuam pendentes.

## Comparação da carcaça isolada

QIDI Q2, PETG, bico de 0,4 mm, camada de 0,28 mm, preenchimento em grade de 10% e suportes normais. A V145 estimou 78,67 g e 2 h 33 min 58 s; a V147 estimou 81,10 g e 2 h 27 min 31 s. A comparação usa somente o corpo, com a mesma orientação e perfil; não representa a bandeja completa. [Prévia da mesa comparada](mesa-comparacao.jpg). Nada foi enviado à impressora.
