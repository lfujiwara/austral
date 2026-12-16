# Compacta V125: abas de fechamento embutidas

A V125 parte da V123 e substitui a proposta de presilhas externas da V124 por quatro abas flexíveis integradas, em pares nas laterais: duas na tampa e duas na base das pilhas. As abas e seus ganchos ficam dentro do contorno do case. Janelas laterais de 12,4 × 4 mm dão acesso aos pontos rebaixados de pressão. Para separar uma camada, a intenção é pressionar as duas abas correspondentes para dentro e afastar a peça. Não há presilhas separadas.

As buchas simples V63, os números dos quatro termômetros em relevo na tampa, os triângulos passantes e as três camadas permanecem. O envelope de referência com as buchas é aproximadamente 66 × 168 × 52,5 mm. Cada bucha usa duas metades A, em oito metades ao todo.

O CAD gerou carcaça, base e tampa com uma malha conectada cada. Na posição nominal, não detectou interseção da carcaça com base ou tampa. Um deslocamento de 0,3 mm para afastar cada peça provocou encontro geométrico dos dois ganchos correspondentes com as bordas das janelas. Um ensaio geométrico deslocou os modelos rígidos das abas 0,7 mm para dentro e amostrou a retirada em passos de 0,5 mm até 6 mm, sem interseção com a carcaça. Isso não simula a flexão da aba nem comprova força de pressão, resistência ou retenção física; as janelas e tolerâncias precisam de prova impressa.

Continuam pendentes os contatos e a lingueta das pilhas, o roteamento elétrico e a fixação das placas. Não há fatiamento nem teste físico da V125. Não é uma versão pronta para impressão funcional.

`conjunto.scad` é o modelo paramétrico. As três peças usam coordenadas de montagem. `meia-bucha-A-v63.stl` é a metade de bucha V63 no mesmo repositório.
