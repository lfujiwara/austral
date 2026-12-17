# Pocket V162

**Correção de identificação:** esta revisão tem as pilhas em um único nível. Ela não corresponde à Pocket de dois andares definida por Anderson. O nome e os artefatos publicados foram preservados.

Revisão da Pocket V160 com faces externas planas e aberturas hexagonais passantes nas áreas livres. Os cortes rasos ao redor das aberturas foram removidos. A trama usa passo de 5,65 mm e nervuras mínimas nominais de 1,2 mm. Bordas, buchas, travas, apoios, fiação e inscrições mantêm áreas de proteção. A tampa tem a revisão em alto-relevo de 0,6 mm; a carcaça tem recorte em estêncil.

Preserva as sedes e tampinhas removíveis de rabicho, as quatro saídas individuais de Ø10 mm e os números de 1 a 4 na tampa. Cada saída recebe duas metades da bucha A V63. Envelope montado: **174 × 103,7 × 32,8 mm com buchas**, ou **174 × 99,5 × 32,8 mm sem buchas**.

[CAD](conjunto.scad) · [Carcaça](corpo.stl) · [Tampa](tampa.stl) · [Tampinha de saída](tampinha-saida.stl) · [Tampinha de ponte](tampinha-ponte.stl) · [Meia bucha A](../v63-compacta-buchas-press-fit/meia-bucha-A.stl) · [Vista montada](montada.png) · [Bandejas](bandejas.png) · [Comparação dos padrões](../../estudos/paredes-planas/README.md)

## Verificações

As quatro peças geradas são malhas fechadas e conectadas. Amostras por raios nas quatro faces externas não encontraram os rebaixos rasos da revisão anterior; a amostragem não cobre todos os pontos. O CAD não encontrou interseção volumétrica entre a carcaça e a tampa assentada, seis pilhas de referência com garras flexionadas, fios, contatos, tampinhas ou eletrônica de referência. Os quatro trechos de cabo de sonda de Ø3,5 mm ficaram livres. O corpo da bucha sem nervuras não apresentou interseção volumétrica no encaixe; as nervuras de pressão foram excluídas dessa comparação.

A retirada da tampa foi amostrada em 11 posições entre 0 e 20 mm com flexão imposta de 0,75 mm. A tampinha de saída foi amostrada a cada 0,5 mm por 10 mm com linguetas flexionadas. O alto-relevo da tampa mede 0,6 mm no CAD e no STL; a revisão também foi conferida na vista externa da carcaça. As simulações não medem força nem comprovam montagem física. A posição real do ESP32, os conectores, o percurso completo das sondas até a eletrônica, a retenção e a resistência física continuam pendentes.

## Fatiamento

[Principal](bandeja-principal.3mf): carcaça, tampa e duas tampinhas, **138,88 g e 5 h 48 min 08 s** estimados. [Buchas](../v63-compacta-buchas-press-fit/bandeja-4-buchas-petg.3mf): oito metades para quatro sondas, **3,19 g e 17 min 19 s** estimados. Total das duas bandejas: **142,07 g e 6 h 05 min 27 s**. Em relação à V160, na mesma configuração, são 16,79 g a mais e 16 min 09 s a menos. Não houve envio à impressora.

QIDI Q2, PETG, bico de 0,4 mm. Bandeja principal: camada de 0,28 mm, três paredes, grade de 10%, suportes normais automáticos, paredes externa e interna a 100 e 160 mm/s e limite volumétrico de 15 mm³/s. A tampa está com o relevo voltado para baixo; o acabamento apoiado em suporte precisa de teste físico. Buchas: camada de 0,16 mm, quatro paredes, sem suporte, paredes externa e interna a 45 e 100 mm/s. As prévias mostram as peças posicionadas nas bandejas fatiadas, sem exibir os suportes.

Primeira publicação dos artefatos: commit `33d1956e6feb08d5c6626e5b6acafc8d54d55a33`, branch `main`. Confirmação observada em 2026-12-16 23:44:26 UTC. O horário exato da publicação não foi medido.

[Vistas em vários ângulos](vistas/): frente, traseira, extremidade, fundo e interior sem pilhas e eletrônica.
