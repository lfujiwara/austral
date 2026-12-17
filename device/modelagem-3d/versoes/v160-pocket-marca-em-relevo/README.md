# Pocket V160

**Correção de identificação:** esta revisão tem as pilhas em um único nível. Ela não corresponde à Pocket de dois andares definida por Anderson. O nome e os artefatos publicados foram preservados.

Revisão da Pocket V155 com o número da versão em alto-relevo de 0,6 mm na tampa e recorte de estêncil na carcaça. Preserva as sedes e tampinhas de rabicho da família V122, adaptadas para a saída junto à eletrônica. As tampinhas são removíveis. Os canais dos fios têm Ø1,55 mm e os fios de referência têm Ø1,35 mm. As quatro saídas individuais de Ø10 mm ficam na parede; a tampa tem os números 1 a 4. Cada saída recebe duas metades da bucha A V63. Envelope montado: **174 × 103,7 × 32,8 mm com buchas**, ou **174 × 99,5 × 32,8 mm sem buchas**.

[CAD](conjunto.scad) · [Carcaça](corpo.stl) · [Tampa](tampa.stl) · [Tampinha de saída](tampinha-saida.stl) · [Tampinha de ponte](tampinha-ponte.stl) · [Meia bucha A](../v63-compacta-buchas-press-fit/meia-bucha-A.stl) · [Vista montada](montada.png) · [Bandejas](bandejas.png)

## Verificações

As quatro malhas são fechadas e cada peça tem um componente. O CAD não encontrou interseção volumétrica entre a carcaça e a tampa assentada, seis pilhas de referência com garras flexionadas, fios ou eletrônica de referência. A saída dos termômetros ficou livre para os trechos modelados dos quatro cabos de Ø3,5 mm. Nas revisões de base, as tampinhas assentadas não intersectaram as carcaças e o corpo da bucha sem nervuras não apresentou interseção no encaixe; as nervuras de pressão foram excluídas dessa comparação. A retirada da tampa foi amostrada em 11 posições entre 0 e 20 mm com flexão imposta de 0,75 mm. A tampinha de saída foi amostrada a cada 0,5 mm por 10 mm com linguetas flexionadas. Isso não mede força nem comprova montagem física.

O alto-relevo da tampa mede 0,6 mm no STL. A revisão foi conferida no CAD, no STL e na vista externa. A posição real do ESP32, os conectores, o percurso completo das sondas até a eletrônica, o encaixe e a retenção física das travas e buchas continuam pendentes.

## Fatiamento

[Principal](bandeja-principal.3mf): carcaça, tampa e duas tampinhas, **122,09 g e 6 h 04 min 17 s** estimados. [Buchas](../v63-compacta-buchas-press-fit/bandeja-4-buchas-petg.3mf): oito metades para quatro sondas, **3,19 g e 17 min 19 s** estimados. Total das duas bandejas: **125,28 g e 6 h 21 min 36 s**. Não houve envio à impressora.

QIDI Q2, PETG, bico de 0,4 mm. Bandeja principal: camada de 0,28 mm, três paredes, grade de 10%, suportes normais automáticos, paredes externa e interna a 100 e 160 mm/s e limite volumétrico de 15 mm³/s. A tampa está com o relevo voltado para baixo; o acabamento apoiado em suporte precisa de teste físico. A alternativa com a tampa voltada para cima estimou 152,28 g e 6 h 58 min 45 s na mesma bandeja. Buchas: camada de 0,16 mm, quatro paredes, sem suporte, paredes externa e interna a 45 e 100 mm/s. As prévias mostram as peças posicionadas nas bandejas fatiadas, sem exibir os suportes.

Primeira publicação dos artefatos: commit `80d791b0b4a63bb3f3e82fe3737e08548c4def94`, branch `main`. Confirmação observada em 2026-12-16 23:15:00 UTC. O horário exato da publicação não foi medido.
