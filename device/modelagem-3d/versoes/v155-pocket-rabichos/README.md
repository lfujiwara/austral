# Pocket V155

**Correção de identificação:** esta revisão tem as pilhas em um único nível. Ela não corresponde à Pocket de dois andares definida por Anderson. O nome e os artefatos publicados foram preservados.

Revisão da Pocket V151 com sedes e tampinhas de rabicho da família V122, adaptadas para a saída junto à eletrônica. As tampinhas são removíveis. Os canais dos fios têm Ø1,55 mm e os fios de referência têm Ø1,35 mm. O berço usa quatro saídas individuais de Ø10 mm, com números 1 a 4 na tampa. Cada saída recebe duas metades da bucha A V63. Envelope montado: **174 × 103,7 × 32,2 mm com buchas, ou 174 × 99,5 × 32,2 mm sem buchas**.

[CAD](conjunto.scad) · [Carcaça](corpo.stl) · [Tampa](tampa.stl) · [Tampinha de saída](tampinha-saida.stl) · [Tampinha de ponte](tampinha-ponte.stl) · [Meia bucha A](../v63-compacta-buchas-press-fit/meia-bucha-A.stl) · [Vista montada](montada.png) · [Bandejas](bandejas.png)

## Verificações

As quatro malhas são fechadas e cada peça tem um componente. O CAD não encontrou interseção volumétrica entre carcaça e tampa assentada, tampinhas assentadas, seis pilhas de referência com garras flexionadas, fios e contatos de referência ou eletrônica de referência. O corpo da bucha sem nervuras e o gabarito de cabo de Ø3,5 mm não apresentaram interseção no encaixe; as nervuras de pressão foram excluídas dessa comparação. A retirada da tampa foi amostrada em 11 posições entre 0 e 20 mm com flexão imposta de 0,75 mm. A tampinha de saída foi amostrada a cada 0,5 mm por 10 mm com linguetas flexionadas. Isso não mede força nem comprova montagem física.

A posição real do ESP32, os conectores, o percurso completo das sondas até a eletrônica, o encaixe e a retenção física das travas e buchas continuam pendentes. Os números da revisão foram conferidos na fonte, no STL e na vista externa. A marca da tampa ficou rebaixada e não atende à exigência de alto-relevo. As quatro saídas ficam na parede; a tampa tem os números correspondentes.

## Fatiamento

[Principal](bandeja-principal.3mf): carcaça, tampa e duas tampinhas, **118,28 g e 5 h 42 min 22 s** estimados. [Buchas](../v63-compacta-buchas-press-fit/bandeja-4-buchas-petg.3mf): oito metades para quatro sondas, **3,19 g e 17 min 19 s** estimados. Total das duas bandejas: **121,47 g e 5 h 59 min 41 s**. Não houve envio à impressora.

QIDI Q2, PETG, bico de 0,4 mm. Bandeja principal: camada de 0,28 mm, três paredes, grade de 10%, suportes normais automáticos, paredes externa e interna a 100 e 160 mm/s e limite volumétrico de 15 mm³/s. Buchas: camada de 0,16 mm, quatro paredes, sem suporte, paredes externa e interna a 45 e 100 mm/s. As prévias mostram as peças posicionadas nas bandejas fatiadas, sem exibir os suportes.

Primeira publicação dos artefatos: commit `73d0fd38c7a09f36652e495b283fcf58acbbe3ab`, branch `main`. Confirmação observada em 2026-12-16 23:05:34 UTC. O horário exato da publicação não foi medido.
