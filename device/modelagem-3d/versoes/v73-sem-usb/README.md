# Compacta v73 sem abertura para USB-C

A revisão parte da v72. O recorte externo dedicado ao conector USB-C foi fechado com material na parede lateral. A decisão de uso é gravar o firmware do ESP32 antes da montagem e alimentar o conjunto somente por bateria. O conector continua na placa de referência; o fechamento não demonstra compatibilidade com uma placa específica nem define o circuito de alimentação.

[Lateral](lateral-sem-usb.jpg) · [Bandeja](bandeja-v73.jpg) · [Vista explodida](vista-explodida.html) · [3MF fatiado em PLA](compacta-v73-PLA-Q2.3mf)

[Carcaça STL](carcaca.stl) · [OpenSCAD da carcaça](carcaca.scad) · [Tampa STL](tampa-aa.stl) · [OpenSCAD da tampa](tampa.scad). Para reproduzir a carcaça, coloque o [STL da v69](../v69-compacta-fundo-original/carcaca.stl) ao lado do SCAD com o nome `carcaca-v72.stl`. Para a tampa, extraia `cobertura-aa.stl` do [pacote v64](../v64-compacta-guia-fios/v64-pecas-revisadas.zip) e renomeie para `tampa-aa-v64.stl`.

O CAD gerou a carcaça fechada em uma malha e confirmou material no volume do antigo recorte. O material acrescentado não interceptou a placa de referência, a portinhola, o berço, a placa de contatos nem a tampa nas posições verificadas. A placa de referência termina em x=55,35 mm e a nova parede começa em x=55,75 mm. As dimensões e a posição da placa real ainda precisam de conferência.

Na comparação dos projetos, as malhas alteradas são a carcaça e a tampa, que recebeu a marca V73. As 16 peças mantêm as posições da v72, incluindo dois gabaritos duplos AA v2. Foi removido apenas o suporte específico do antigo recorte USB-C; os suportes das quatro buchas e das quatro janelas de abas permanecem. O 3MF e o MD5 do G-code passaram na verificação. A vista explodida foi conferida no navegador com as peças montadas.

Na QIDI Q2, em PLA genérico, bico de 0,4 mm e camada de 0,28 mm, a bandeja com suportes estima 76,77 g e 3 h 15 min 45 s. A caixa montada mede aproximadamente 66 × 103,8 × 43 mm, com buchas e relevo. Os picos programados são 201,9 mm/s na parede externa e 165,2 mm/s na interna. O render não mostra os suportes.

A montagem real da placa, o circuito de alimentação por bateria, a aderência da fita, os contatos e a impressão aguardam teste físico. A carcaça continua vazada nas demais regiões e não foi validada como estanque.
