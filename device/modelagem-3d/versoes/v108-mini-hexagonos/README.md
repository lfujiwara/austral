# Compacta v108 com mini-hexágonos entre os triângulos

A revisão retoma a geometria triangular da [v105](../v105-triangulos-maiores/README.md), commit `6fd41b7`. Os 3.743 triângulos passantes mantêm o tamanho e a posição. Os mini-hexágonos ocupam os vãos entre pontas opostas. O OpenSCAD insere cada furo quando os seis triângulos vizinhos cabem na mesma área livre. A portinhola conserva os canais dos fios.

![Triângulos e mini-hexágonos na mesma escala](comparacao.jpg)

A boca nominal mede 0,98 × 1,02 mm. O contorno tem seis pontas suaves e as bordas mantêm a transição G2. O avanço na espessura mede 0,48 mm nas faces horizontais e 0,20 mm nas verticais. O recuo de 0,11 mm em cada lado deixa a passagem interna com cerca de 0,76 × 0,80 mm. A menor distância calculada a um triângulo vizinho é de aproximadamente 0,37 mm na boca.

[OpenSCAD](compacta.scad) · [Caixa montada](montagem.jpg)

As seções de CAD contaram 1.353 mini-hexágonos além dos 3.743 triângulos. As quatro peças são sólidos fechados e os encaixes conferidos na posição montada não se intersectam. O conjunto mede 57,6 × 103,8 × 62 mm com a portinhola. A resistência, a limpeza e o acabamento aguardam teste físico.

## Fatiamento

A mesa tem as mesmas 14 peças nas mesmas posições do arranjo compacto da v105. O perfil usa PLA na QIDI Q2, bico de 0,4 mm, primeira camada de 0,16 mm e demais camadas de 0,28 mm. Os limites configurados são 280 mm/s nas paredes externas e 320 mm/s nas internas. O perfil usa suporte manual em árvore e dispensa brim.

| Revisão | PLA estimado | Tempo total estimado |
| --- | ---: | ---: |
| v105 | 84,48 g | 3 h 38 min 30 s |
| v108 | 85,15 g | 3 h 38 min 38 s |

A projeção dos percursos de extrusão deixou livres os centros das 3.182 aberturas horizontais amostradas, incluindo 909 mini-hexágonos. A conferência exclui os suportes removíveis.

![Mesa com as 14 peças](mesa.jpg)
