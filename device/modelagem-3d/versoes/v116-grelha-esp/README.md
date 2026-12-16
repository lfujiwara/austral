# Compacta v116 com grelha sob o ESP32

O estudo usa a carcaça [v110](../v110-carcaca-aliviada/README.md) e a mesa de 14 peças com ranhuras só no fundo da bandeja inferior, ensaiada em `6409184`. O [SCAD](compacta.scad) substitui a malha fina em uma região do piso do compartimento do ESP32 por oito fendas de 17,2 × 3,6 mm, em duas colunas. As fendas passam para o volume da bandeja inferior. A bandeja mantém as 24 fendas do ensaio anterior, e as outras 13 peças da mesa já preparada mantêm suas malhas e posições.

A carcaça mede 57,6 × 101 × 40 mm. O CAD confirmou um sólido fechado e oito fendas passantes. O G-code deixou livres os centros dessas oito fendas e das 24 fendas da bandeja. A QIDI Q2 estimou 2 h 31 min 18 s e 77,08 g em PLA, com bico de 0,4 mm, camada de 0,28 mm e vazão de 20 mm³/s. A mesa de referência com o mesmo perfil estimava 2 h 33 min 13 s. O fatiamento terminou sem avisos. O teste físico de encaixe e ventilação está pendente.

O modelo exporta a carcaça no modo 0. Renders e 3MF locais em `outputs/estudo-impressoes-rapidas/grelha-esp/`.
