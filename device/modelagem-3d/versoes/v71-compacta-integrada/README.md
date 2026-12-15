# Compacta v71 integrada

A bandeja parte da v69, preserva a carcaça com fundo original e o berço com canaleta da v67. A cobertura AA combina os números de sondas da v66 com os batentes da placa deslizante da v64. A marca de versão no topo é V71. A bandeja usa dois gabaritos duplos AA v2, que permitem contatos separados ou uma ponte com arame contínuo.

[Vista explodida interativa](vista-explodida.html). Baixe o HTML e abra no navegador com internet para carregar o Three.js. Use o controle de separação, gire a caixa ou selecione um componente. As pilhas e o ESP32 são referências de volume.

[Render da bandeja](bandeja-v71.jpg) · [Detalhe da tampa](tampa-v71.jpg) · [STL da tampa](tampa-aa.stl) · [OpenSCAD](tampa.scad) · [Gabarito duplo v2](../gabarito-duplo-aa-v2/README.md)

Para gerar a tampa, extraia `cobertura-aa.stl` do [pacote v64](../v64-compacta-guia-fios/v64-pecas-revisadas.zip) e coloque-o ao lado do SCAD com o nome `tampa-aa-v64.stl`. O modo 0 gera a tampa com o topo para cima; o modo 1 posiciona o topo para baixo.

O CAD gerou malha fechada e confirmou que a tampa não acrescenta interferência volumétrica com a carcaça, o berço ou a placa de contatos nas posições examinadas. A comparação dos projetos geométricos encontrou mudanças apenas na tampa e nos dois gabaritos, que foram reposicionados. O fatiador gerou trajetórias nas duas laterais do sulco central dos pinos positivos a 0,28 mm. A folga, a retenção, a remoção de suportes, a definição dos gabaritos e o contato elétrico ainda precisam de ensaio físico.

A bandeja tem 16 peças. Na QIDI Q2, em PLA genérico, bico de 0,4 mm e camada de 0,28 mm, o fatiamento com suportes estima 76,58 g e 3 h 16 min 09 s. O perfil limita a vazão a 14 mm³/s; os picos programados de extrusão são 201,9 mm/s na parede externa e 165,2 mm/s na interna. Em outro perfil de linhas mais largas, a mesma bandeja estimou 77,31 g e 3 h 17 min 14 s. O 3MF e os renders estão em `outputs/v71-compacta-integrada/`.
