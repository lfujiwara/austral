# Compacta v72 auditada

A revisão parte da v71 e acrescenta ao berço as quatro marcas de polaridade da v70. A tampa mantém os números das sondas e os batentes, com a versão atualizada para V72. As outras 14 malhas e as posições da bandeja permanecem iguais às da v71.

[3MF fatiado em PLA](compacta-v72-PLA-Q2.3mf) · [Bandeja](bandeja-v72.jpg) · [Polaridade](polaridade.jpg) · [Vista explodida interativa](vista-explodida.html) · [Auditoria das revisões](AUDITORIA.md)

[Berço STL](berco.stl) · [OpenSCAD do berço](berco.scad) · [Tampa STL](tampa-aa.stl) · [OpenSCAD da tampa](tampa.scad). Para gerar o berço, coloque o [berço marcado da v70](../v70-compacta-eletronica/berco-marcado.stl) ao lado do SCAD com o nome `berco-montado.stl`. Para gerar a tampa, extraia `cobertura-aa.stl` do [pacote v64](../v64-compacta-guia-fios/v64-pecas-revisadas.zip) e renomeie para `tampa-aa-v64.stl`. O modo 1 do berço e o modo 0 da tampa geram as peças orientadas para impressão.

A vista explodida usa as geometrias da v72. As pilhas e o ESP32 são referências de volume e não identificam componentes comprados. A visualização interativa requer conexão para carregar a biblioteca Three.js.

O CAD não encontrou interseção volumétrica do berço marcado com a carcaça, a portinhola, a tampa, a placa e quatro cilindros de Ø15 mm nas posições das AA. O G-code contém extrusões nas quatro marcas. A visualização foi aberta no navegador e a montagem foi conferida com separação zero. Os 3MF geométricos têm 16 peças nas mesmas posições e diferem apenas nas malhas do berço e da tampa. Não houve teste físico de montagem, leitura das marcas ou continuidade.

A QIDI Q2 estima 76,60 g e 3 h 16 min 03 s em PLA, bico de 0,4 mm, camada de 0,28 mm e suportes. A peça montada mede aproximadamente 66 × 103,8 × 43 mm, com buchas e relevo. Os picos programados de extrusão são 201,9 mm/s na parede externa e 165,2 mm/s na interna. A bandeja fatiada está no arquivo 3MF acima. A resistência, a fita, os contatos, os gabaritos e a retirada dos suportes aguardam ensaio físico.

A lingueta v68 e os apoios eletrônicos v70 permanecem estudos separados. A primeira define apenas um contato e não tem percurso elétrico ou curso verificado. Os apoios da segunda usam referências genéricas e a trava apresenta interferência. Nenhum dos dois está incluído como solução pronta na v72.
