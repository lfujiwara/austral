# Compacta v97 com passagens para os cabos

A [v86](../v86-compacta-guarda-fio/README.md) introduziu duas guias triangulares e um escudo para os rabichos. A [v96](../v96-malha-fina/README.md) já contém os três elementos. O CAD confirmou que cada elemento original ocupa o mesmo volume e posição na tampa v96. Os estudos históricos também incluem a [canaleta inferior aberta da v67](../v67-compacta-canaleta-fita/README.md) e a [variante v73 com passagem sob as pilhas](https://github.com/lfujiwara/austral/tree/d0208c2642d6c869dcc828125a36e3cb7254eadf/device/modelagem-3d/versoes/v73-compacta-cabos).

A tampa v96 conserva nervuras na união dos compartimentos. Duas delas interceptam os caminhos de referência sobre a divisória. A v97 abre dois rasgos na face interna da tampa, com 4,1 mm de largura e 5,7 mm de comprimento. As guias triangulares e o escudo são preservados. A altura total permanece em 62 mm com a bandeja.

O CAD confirmou folga para dois gabaritos de cabo de Ø2,4 mm nos trajetos ilustrados, em 37 posições da tampa entre assentada e a 18 mm de abertura. A retirada com as abas pressionadas também foi conferida nessas posições. As malhas da tampa e da carcaça estão fechadas. Os cabos do render ilustram o caminho na divisória. Conectores, folga nas pontas, curvatura do chicote e ensaio físico dependem das peças reais.

Em um fatiamento avulso na QIDI Q2, em PLA, bico de 0,4 mm e camada de 0,32 mm, a tampa v97 estima 16,31 g e 35 min 46 s, sem suportes. A v96 no mesmo perfil estima 16,40 g e 35 min 52 s. Os picos programados na tampa v97 são 150,4 mm/s na parede externa e 136,7 mm/s na interna.

[Prévia da passagem](passagem.jpg) · [OpenSCAD](compacta.scad) · [Tampa única](tampa-unica.stl) · [Carcaça](carcaca.stl)

## Animação da passagem dos cabos

Abra a [animação v97](montagem.html) e escolha **Passar cabos e fechar**. Ela posiciona um cabo em cada rasgo, destaca os guias triangulares e mostra a descida vertical da tampa com as abas pressionadas. **Montar** e **Desmontar** percorrem as 37 etapas do conjunto. A validação amostrou 2.379 posições dos movimentos, incluindo os cabos. A única interferência nominal mantida é a das nervuras das buchas de pressão.

**Ver espaço do regulador** mostra a referência do LM2596 do estudo v73, de 43 × 21 × 12,6 mm, em um segundo nível acima da referência do ESP32, de 53,1 × 28,4 × 9,8 mm. O corpo de referência e os dois gabaritos de cabo de Ø2,4 mm ficaram livres no CAD nessa posição, inclusive no curso amostrado de fechamento da tampa. A posição é um estudo de volume. O suporte do regulador, os bornes e a folga necessárias ao módulo físico dependem das suas medidas.
