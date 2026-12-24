# Austral V173: alimentação externa compacta

Revisão da Flat V172 para remover o compartimento de pilhas e o espaço da eletrônica de bateria. A carcaça usa o lado da ESP32 e da placa; mantém quatro saídas individuais de sonda e os números 1 a 4 na tampa. O jack DC-005 entra pela abertura superior. Dois dedos flexíveis na tampa pressionam o corpo do jack quando ela fecha.

O envelope montado mede **174,1 × 53,1 × 32,2 mm**. A V172 media 174 × 96,7 × 32,2 mm; a largura cai 43,6 mm (45%).

[Vista 3D interativa](visor.html) · [CAD](conjunto.scad) · [Base](base.stl) · [Tampa](tampa.stl) · [Envelope de referência do jack](jack-referencia.stl).

## Jack

O corpo foi representado por um envelope nominal de 14,2 × 9 × 15,1 mm, com encaixe P4 de 5,5 × 2,1 mm. A medida veio de listagens do modelo DC-005 e não de medição da peça comprada. O STL do jack é referência visual e não faz parte da impressão.

## Potência preliminar

Os tipos de sonda registrados no firmware são NTC de 10 kΩ e DS18B20. O firmware atual lê uma NTC e o primeiro DS18B20 encontrado. As quatro portas físicas da V173 não significam que o firmware já leia quatro sensores.

No pior caso entre os tipos usados, quatro DS18B20 em conversão simultânea consomem até 6 mA (1,5 mA por sensor), cerca de **0,03 W a 5 V**. Quatro divisores NTC, limitados por resistores de 10 kΩ a 3,3 V, consomem até 1,32 mA no conjunto, cerca de **0,0044 W**. Os sensores ficam abaixo do consumo da ESP32 e da placa.

A documentação da Espressif recomenda uma fonte capaz de fornecer pelo menos 500 mA na linha de 3,3 V para o ESP32. Isso é capacidade recomendada da fonte, não consumo medido. Como orçamento conservador do circuito completo em Wi-Fi, adoto **2,5 W na linha de 5 V** (5 V × 0,5 A). Para manter o MP1584 existente, uma fonte de **9 V, 1 A (9 W)** oferece margem sobre esse orçamento; confirme a faixa de entrada do módulo real e ajuste sua saída para 5,0 V. Os 9 W são capacidade disponível da fonte, não dissipação contínua do case.

Fontes: [datasheet DS18B20 da Analog Devices](https://www.analog.com/media/en/technical-documentation/data-sheets/ds18b20.pdf), [recomendação de alimentação do ESP32 da Espressif](https://docs.espressif.com/projects/esp-hardware-design-guidelines/en/latest/esp32/schematic-checklist.html) e [anúncio DC-005 informado pelo usuário](https://www.mercadolivre.com.br/conector-dc-jack-p4-femea-dc-005-21mm-pci-kit-10-pecas/up/MLBU1739173845).

## Verificações

- CAD gerou base, tampa e referência do jack como malhas manifold.
- A interseção da referência do jack com a base ficou vazia. A tampa intersecta 0,2 mm os pontos de pressão, conforme a proposta de dedos flexíveis.
- As saídas, a passagem, a folga do jack real e a flexão dos dedos ainda precisam de conferência com as peças físicas.
- A geometria virtual não comprova retenção, resistência nem montagem física.
- Massa estimada dos STLs impressos: **81,3 g em PETG a 1,27 g/cm³**, calculada pelo volume geométrico da base e da tampa. Não inclui suportes nem o jack comprado.
- Tempo de impressão: **não disponível**; a revisão ainda não foi fatiada.

Publicada no remoto em `codex/flat-polygon`, commit `6238ac4`. O horário exato de confirmação do push não foi registrado.
