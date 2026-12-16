# Compacta V118: seis AA em um nível

Estudo derivado da V116. Duas fileiras paralelas de três pilhas AA ponta com ponta, com sentidos opostos. Uma ponte dianteira liga as fileiras em série e dois fios saem pelo lado traseiro para o LM2596. O modelo usa pilhas de referência de 14,5 × 50,5 mm. As pilhas de cada fileira encostam umas nas outras.

A carcaça e a bandeja foram alongadas em 101,3 mm; o compartimento do ESP32 e do LM2596 foi deslocado para trás. O conjunto sem buchas mede aproximadamente 57,6 × 205,1 × 62,8 mm. As malhas da carcaça, bandeja, tampa e placa traseira são conectadas. O CAD verificou a passagem vertical das pilhas e as interferências dos trajetos de referência; o contato nas extremidades é intencional. As indicações de polaridade e os fios são referências de montagem, não um circuito validado.

A lingueta flexível herdada da V68 não foi dimensionada para a variação acumulada no comprimento das três pilhas. O modelo não comprova pressão elétrica suficiente. Também faltam validar fisicamente contatos, isolamento, continuidade, fixação e resistência ao USB-C, além das dimensões dos módulos comprados. Não é uma versão pronta para impressão funcional. Não foi fatiada; massa e duração não foram estimadas.

`conjunto.scad` usa os arquivos `base-*.stl`, derivados dos arquivos da V116 no próprio repositório. Os STLs de saída usam as coordenadas de montagem do CAD. As buchas duplas são as da V109.
