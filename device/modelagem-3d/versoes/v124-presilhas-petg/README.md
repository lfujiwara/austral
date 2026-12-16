# Compacta V124: presilhas removíveis

A V124 adapta à Compacta o princípio da presilha em U do cartucho V109 impresso em PETG em 16/12/2026. Usa quatro presilhas independentes: uma em cada lateral da junção da base das pilhas e uma em cada lateral da tampa. Os ressaltos ficam nas duas peças de cada junção. A presilha é removida lateralmente para separar as camadas. A geometria de seção mantém como referência a presilha V105 usada no cartucho V109: vão nominal de 1,84 mm, paredes de 1,2 mm, gancho de 0,55 mm e largura de 16,4 mm. Os ressaltos da Compacta foram desenhados para a nova interface.

A montagem mantém quatro buchas V63 individuais, números dos termômetros na tampa e triângulos passantes. A largura aproximada com presilhas é 75,1 mm, o comprimento 168 mm e a altura 52,5 mm. As buchas avançam 4,2 mm de cada lateral; as presilhas avançam até 8,71 mm.

No CAD, carcaça, base e tampa geraram uma malha conectada cada e as quatro presilhas ficaram separadas. Não houve interseção na posição montada entre as presilhas e as três peças ou as buchas. O deslocamento lateral de 0,8 mm das presilhas encontrou os oito ressaltos, indicando retenção geométrica. Carcaça, base e tampa não se intersectaram na posição de referência. Quatro cabos de referência de 3,5 mm passaram nas buchas. O CAD não simulou a flexão durante a colocação ou retirada e não mediu força, deformação, fadiga ou tolerâncias. A presilha do cartucho impresso é uma referência de forma; o novo encaixe não foi fisicamente testado.

Continuam pendentes os contatos e a lingueta das pilhas, o roteamento elétrico e a fixação das placas. Não houve fatiamento nem teste físico da V124, que não está pronta para impressão funcional.

`conjunto.scad` é o modelo paramétrico. Os STLs principais usam coordenadas de montagem. `presilha.stl` é uma presilha avulsa; são necessárias quatro. `meia-bucha-A-v63.stl` é a metade de bucha da V63, usada oito vezes na montagem.
