# Austral V174: jack com solda livre

Revisão da Flat V173 para montar o DC-005 sem soldar dentro da carcaça. A abertura quadrada superior mede 20 × 20 mm e recebe o jack na vertical, de cima para baixo. O passacabo antigo na parede oposta foi fechado. Solde os fios no jack fora da peça e baixe o conjunto pré-soldado pela abertura; o furo P4 circular na extremidade alinha o conector. A tampa pressiona e retém o corpo. A marca V174 atravessa a lateral e a extremidade da carcaça; os números 1 a 4 das sondas atravessam a tampa. O desenho do 3 foi corrigido para leitura normal.

O envelope da carcaça com tampa permanece em **174,1 × 53,2 × 32,2 mm**. A V173 media 174,1 × 53,1 × 32,2 mm.

[Vista 3D interativa](visor.html) · [CAD](conjunto.scad) · [Base](base.stl) · [Tampa com retenção](tampa.stl) · [Jack de referência](jack-referencia.stl).

## Montagem do jack

1. Solde os fios de alimentação nos terminais do jack ainda fora da carcaça.
2. Abaixe o jack pré-soldado verticalmente pela abertura quadrada superior, mantendo os fios no canal livre sob os terminais.
3. Deslize o corpo até encostar nos guias, alinhando o conector P4 ao furo circular da parede de extremidade.
4. Feche a tampa. Os dois dedos internos pressionam o corpo do jack.

O jack foi representado pelo envelope nominal de 14,2 × 9 × 15,1 mm, com encaixe P4 de 5,5 × 2,1 mm. A abertura superior deixa cerca de 2,9 mm de folga em X e 5,5 mm em Y em relação ao corpo nominal. Medir a peça real e testar o assentamento continua pendente.

## Potência preliminar

Os tipos de sonda registrados no firmware são NTC de 10 kΩ e DS18B20. Quatro DS18B20 em conversão simultânea ficam no maior caso entre eles: até 6 mA no conjunto, cerca de **0,03 W a 5 V**. Quatro divisores NTC de 10 kΩ ficam abaixo disso, com limite estimado de **0,0044 W**. O orçamento conservador do circuito completo com ESP32 e Wi-Fi permanece **2,5 W a 5 V**. Com o MP1584 existente, a proposta de fonte é **9 V, 1 A**. É capacidade nominal disponível, não dissipação ou consumo contínuo medido; confirme a faixa de entrada do módulo real.

O firmware atual lê uma NTC e o primeiro DS18B20 encontrado. As quatro saídas físicas não significam que o firmware já leia quatro sensores.

## Visor

O visor mostra a carcaça, tampa, jack e quatro saídas com controles independentes, mais os quatro cabos e um controle contínuo para vista explodida. A cena usa o Three.js já carregado pelo visor anterior; não adiciona dependências.

Também encontrei o [PartScope](https://github.com/mgd1984/partscope), publicado sob licença MIT, com visualização explodida e isolamento de peças. Ele é um aplicativo completo de revisão CAD. Adaptá-lo acrescentaria a estrutura do próprio aplicativo para esta cena pequena; os controles do visor existente cobrem as peças desta revisão com menos código. Outro projeto encontrado, [3D Bloom Viewer](https://github.com/siatwangmin/exploded_viewer), exige conversão STEP para GLB e um manifesto. Nenhum código externo foi copiado.

## Verificações

- CAD gerou base, tampa, jack de referência e conjunto como malhas manifold. Os recortes V174 da lateral e da extremidade cruzam a parede; os números 1 a 4 cruzam toda a tampa. O 3 está orientado para leitura normal.
- A interseção entre jack e base ficou vazia. A tampa tem 0,2 mm de interferência virtual nos dois pontos de pressão.
- A base mede 174,1 × 53,2 × 29,6 mm; a tampa mede 174 × 53 × 9,85 mm.
- O CAD fecha o passacabo da parede oposta e mantém a abertura superior quadrada de 20 × 20 mm e o furo P4 na extremidade. A base e o conjunto com tampa são malhas manifold.
- Massa geométrica estimada da base e tampa: **82,3 g em PETG a 1,27 g/cm³**. Não inclui jack, fios ou suportes.
- Tempo de impressão: **não disponível**; a revisão não foi fatiada.
- Medidas do jack real, carga e retenção física ainda precisam de teste.

Artefatos publicados no remoto em 2026-12-24 19:46 UTC, branch `codex/jack-solder-access`, commit `e653b09`. A correção do passacabo foi publicada e confirmada em 2026-12-24 19:53 UTC, commit `f1a64c7`. O PR [#7](https://github.com/lfujiwara/austral/pull/7) está aberto contra `codex/flat-polygon`; auto-merge está desativado nas configurações do repositório.
