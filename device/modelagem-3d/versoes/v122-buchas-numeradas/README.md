# Compacta V122: buchas e numeração na tampa

A V122 recupera as buchas duplas da V109 para as quatro saídas laterais da V121. Cada lateral recebe duas metades duplas, com dois furos de 10 mm separados por 39 mm. Os números 1 e 2 ficam em relevo na tampa junto às saídas de uma lateral; 3 e 4 identificam a outra lateral. A tampa também recebe a revisão em relevo e a carcaça conserva a marca passante. A montagem de referência contém quatro metades idênticas `bucha-v109.stl`.

O envelope de referência com buchas é aproximadamente 66 × 168 × 52,5 mm. A base de seis pilhas, a carcaça da eletrônica e a tampa continuam empilhadas. Os triângulos de referência da V120 permanecem passantes. O tamanho de abertura não foi validado por ensaio de resistência.

No CAD, a carcaça, a base e a tampa formam uma malha conectada cada. A posição estática de referência não mostrou interseções entre carcaça e base, pilhas, placas ou tampa. O contato entre buchas e carcaça corresponde às 24 regiões das nervuras de pressão. Quatro cilindros de referência de 3,5 mm passam sem interseção com buchas e carcaça. A montagem não mede força de encaixe, vedação, tolerância ou durabilidade e precisa de teste físico com os cabos reais.

A trava, os contatos e as linguetas das pilhas, o roteamento e a fixação das placas continuam pendentes. Não houve fatiamento ou teste físico. O modelo não está pronto para impressão funcional.

`conjunto.scad` é o modelo paramétrico. Os STLs principais usam as coordenadas de montagem. `bucha-v109.stl` é a metade dupla copiada da V109 no mesmo repositório e aparece quatro vezes na montagem.
