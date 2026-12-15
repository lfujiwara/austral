# Estudo v74 do cartucho reforçado

A v74 parte do estudo v73, commit c7b8d16. A placa frontal passa de 3,6 mm para 5 mm. O puxador mede 12 × 3,9 × 5,4 mm. Duas linguetas incorporadas à placa têm 3,2 mm de largura, 1,8 mm de espessura e trecho livre nominal de 18,2 mm. Rasgos de 0,8 mm separam as laterais e há um vazio atrás de cada lingueta.

As linguetas são um estudo de flexão. Não há ganchos nem contrapartes na carcaça, portanto ainda não formam uma trava. A flexão, resistência, fadiga e remoção dos suportes não foram verificadas fisicamente. A ligação 4S, os contatos com o aparelho e a retenção das pilhas também permanecem pendentes.

O CAD gerou uma malha conectada de 33,5 × 62,5 × 34,9 mm com puxador. Na amostragem a cada 0,5 mm ao longo de 62 mm, não houve interseção com a carcaça v73. Os quatro cilindros de referência das pilhas não intersectaram o cartucho. Não foram incluídos buchas, cabos, contatos e tampas nesse teste.

A QIDI Q2 fatiou apenas o cartucho com a placa traseira na mesa, em ABS genérico, bico 0,4 mm, camada 0,28 mm, suportes normais automáticos e velocidades configuradas das paredes de 200 mm/s. Estimativa: 10,81 g e 35 min 31 s. O G-code contém trajetórias de suporte. O fatiamento não comprova que os rasgos ou o suporte possam ser limpos sem dano. A bandeja não contém a carcaça ou outros componentes.

[Cartucho com pilhas de referência](cartucho-detalhe.png) · [Linguetas](frente-linguetas.png) · [Montagem](montagem.png) · [Bandeja](bandeja.png) · [STL](cartucho-impressao.stl) · [Fonte](cartucho.scad)

## Avaliação do acesso às pilhas e esquema 4S

A amostragem de translação vertical dos quatro cilindros das AA contra o cartucho encontrou bloqueio no berço para todas as pilhas. As superiores encontram bloqueio em deslocamentos de 1 a 15 mm; as inferiores, de 1 a 33 mm. O estudo não permite concluir que as pilhas possam ser inseridas. A estrutura precisa ser revista antes de fixar os contatos.

O [esquema elétrico proposto](ligacao-4s.svg) ordena quatro células em série, mas ainda não define as peças de contato, seu alojamento nem o conjuntor removível. Não representa uma montagem validada.
