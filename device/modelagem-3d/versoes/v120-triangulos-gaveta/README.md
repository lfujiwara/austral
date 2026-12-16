# Compacta V120: triângulos na gaveta

A V120 parte da V119 e troca o padrão de aberturas na carcaça, na gaveta e na tampa. Os triângulos arredondados medem aproximadamente 3,96 × 3,66 mm, com a disposição alternada e o passo da V113. A malha geométrica nominal deixa cerca de 1,4 mm entre aberturas vizinhas. Bordas, marca e saídas dos sensores recebem áreas de proteção. O CAD gera até 288 aberturas por lateral da carcaça, 92 por lateral da gaveta e 360 em cada plano horizontal, sujeitas ao encontro com outras geometrias. Os cortes são passantes.

O conjunto mantém o envelope aproximado de 59,6 × 172 × 52,5 mm, com pega e saliências. A carcaça, a gaveta e a tampa geraram uma malha conectada cada. O CAD estático não encontrou interseção da carcaça com os gabaritos da gaveta, das pilhas, do ESP32 e do LM2596. A verificação não mede a resistência das paredes ou a flexão das peças. O padrão é uma referência para teste, não prova do maior tamanho seguro de abertura.

Continuam pendentes as travas, os contatos e linguetas, o roteamento elétrico, a fixação das placas, as buchas e os testes físicos. Não há fatiamento ou estimativa de massa e tempo da V120. O modelo não está pronto para impressão funcional.

`conjunto.scad` é o modelo paramétrico; os três STLs usam as coordenadas de montagem. As placas são gabaritos.
