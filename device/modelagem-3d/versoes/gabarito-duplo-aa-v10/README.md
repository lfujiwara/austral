# Gabarito duplo AA v10 com transições suaves

A v10 aplica suavização por campo de distância às duas variantes da v9. As transições abrangem o topo da base, as bordas externas, os formadores, os rasgos e a régua. A malha triangulada aproxima a superfície contínua usada no cálculo.

O gabarito com régua mede 92,6 × 14 × 9,65 mm. A variante sem régua mede 36,92 × 14 × 9,65 mm. As duas malhas são fechadas. O modelo foi verificado com um arame virtual de Ø0,30 mm nos dois canais da base, nos rasgos junto aos formadores e na canaleta e nos cinco rasgos de corte da régua. O encaixe físico e a forma do arame após a retirada aguardam teste.

O rascunho da QIDI Q2 em `outputs/gabarito-duplo-aa-v10/bandeja/` tem quatro objetos separados. São as duas variantes e as duas placas v85 da Compacta, com os encaixes voltados para cima. O QIDI Studio reabriu o projeto e estimou 9,59 g de PLA e 26 min 15 s, com bico de 0,4 mm, camada de 0,24 mm, 10% de preenchimento e sem suportes. O arquivo editável não contém G-code.

Para regenerar os STLs, execute `round_surfaces.py` com o STL de origem da v9 e o caminho de saída. O script usa Python com NumPy, SciPy, scikit-image e libigl.

[STL com régua](gabarito-duplo-v10.stl) · [STL sem régua](gabarito-duplo-v10-sem-regua.stl) · [Fonte](round_surfaces.py)
