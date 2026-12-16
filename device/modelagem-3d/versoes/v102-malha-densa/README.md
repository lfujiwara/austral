# Compacta v102 com 2.043 triângulos

A v102 parte da [v101](../v101-curvas-g2/README.md), commit `1917907`. A malha agora ocupa todas as fileiras. O passo horizontal caiu de 5,32 para 3,46 mm. As fileiras se repetem a cada 3 mm, com 0,75 mm de deslocamento vertical entre triângulos opostos. Os recortes mantêm a boca nominal de 1,955 × 1,815 mm e as bordas G2 de 0,20 mm do perfil paramétrico. O STL usa 28 amostras por contorno pequeno.

![Laterais na mesma escala](comparacao.jpg)

A carcaça tem 322 triângulos à esquerda e 288 à direita, incluindo os dois maiores. A bandeja tem 881 no fundo e 552 nas paredes. A distância mínima calculada entre bocas vizinhas é de aproximadamente 0,43 mm. O centro da parede mantém cerca de 0,83 mm entre as passagens. A malha reserva espaço para encaixes, sondas, divisória interna e identificação. A tampa mantém a grelha da v101.

[OpenSCAD](compacta.scad) · [Carcaça](carcaca.stl) · [Bandeja](bandeja.stl) · [Tampa](tampa-unica.stl) · [Montagem](detalhes.jpg)

## Impressão

A mesa tem 14 peças. O fatiamento usa QIDI Q2, PLA a 14 mm³/s de vazão máxima configurada, bico de 0,4 mm, camada de 0,32 mm, duas paredes, suporte manual em árvore e sem brim. O perfil pede 280 mm/s nas paredes externas e 320 mm/s nas internas. São limites configurados. O G-code estima os totais abaixo.

| Revisão e perfil | Triângulos | PLA | Tempo total |
| --- | ---: | ---: | ---: |
| v101 original | 426 | 82,47 g | 3 h 01 min 54 s |
| v102 original | 2.043 | 77,25 g | 3 h 38 min 29 s |
| v101 rápido | 426 | 82,81 g | 2 h 48 min 16 s |
| v102 rápido | 2.043 | 77,31 g | 2 h 55 min 01 s |

A tabela compara os oito fatiamentos da v102. As larguras são da linha externa e interna, nessa ordem. O deslocamento mínimo define quando retrair o filamento. O perfil rápido usa a última linha.

| Gerador | Larguras (mm) | Resolução (mm) | Deslocamento mínimo (mm) | Tempo total |
| --- | ---: | ---: | ---: | ---: |
| Arachne | 0,42 / 0,52 | 0,012 | 1 | 3 h 38 min 29 s |
| Arachne | 0,46 / 0,54 | 0,020 | 2 | 3 h 19 min 44 s |
| Clássico | 0,42 / 0,50 | 0,020 | 2,5 | 3 h 32 min 59 s |
| Arachne | 0,42 / 0,52 | 0,012 | 2,5 | 3 h 21 min 03 s |
| Arachne | 0,46 / 0,54 | 0,020 | 3,5 | 3 h 05 min 11 s |
| Arachne | 0,48 / 0,54 | 0,020 | 4 | 2 h 58 min 09 s |
| Arachne | 0,46 / 0,54 | 0,020 | 4,5 | 2 h 59 min 43 s |
| Arachne | 0,48 / 0,54 | 0,020 | 5 | 2 h 55 min 01 s |

![Posições extraídas do 3MF rápido](mesa.jpg)

As seções dos STL confirmam a contagem. As três peças formam sólidos fechados. A carcaça não intercepta a tampa nem a bandeja na posição montada. O conjunto mede 57,6 × 101 × 62 mm. A projeção das trajetórias de extrusão das peças no G-code rápido deixou livres os centros dos 2.043 furos, excluídos os suportes removíveis.

O menor número de retrações pode deixar fios entre os triângulos. A camada supera a extensão da curva da borda. Acabamento, resistência e encaixes aguardam teste físico.
