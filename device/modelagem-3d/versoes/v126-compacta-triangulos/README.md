# v126 | Compacta com cartucho frontal 6S

![Fechada e com o cartucho em retirada](compacta.png)

A traseira foi ampliada em 16 mm. A tampa, as laterais e o fundo do compartimento do cartucho receberam uma grade passante de triângulos arredondados. A carcaça contínua, a tampa superior com recortes triangulares, a saída lateral das sondas e a gaveta frontal vêm da [Compacta de quatro AA v73](../v73-compacta-cartucho/README.md) e da [v63](../v63-compacta-buchas-press-fit/compacta-com-buchas.jpg). O cartucho de seis AA, a tampa dos rabichos, as duas presilhas e a base joint vêm da [v123](../v123-sem-parafusos/README.md). A frente nova encaixa na tampa dos rabichos. As duas travas da base ficam acessíveis pelas janelas superior e inferior. Pressione as duas e retire o cartucho pela frente.

![Base joint interna e eletrônica](interior.png)

## Eletrônica e cabos

- A ESP32 DOIT de 30 pinos usa o envelope de 51,8 × 28,2 mm da v70. O USB sai na lateral oposta às sondas.
- O LM2596 fica na prateleira removível acima da ESP32, com espaço para o trimpot. O envelope de projeto é 43 × 21 × 14 mm. Confirme o modelo e a altura do módulo físico. [Referência dimensional](https://akizukidenshi.com/goodsaffix/MBC2596-01.pdf#page=3)
- O espaço ao lado do regulador recebe uma pequena seção de protoboard com os resistores e emendas isoladas. As duas sondas saem pelo mesmo lado da carcaça. Passe o chicote pelo rasgo baixo na divisória entre a base joint e a eletrônica. Use alívio de tração para evitar puxões nos pinos.

Ligue a saída 6S da base ao regulador, com proteção e chave no positivo. Ajuste e confira a saída em 5,0 V com multímetro antes de conectar o VIN da ESP32. Una os terras. O LM2596 é um conversor redutor. Verifique se mantém 5 V sob carga à medida que o pack descarrega. Desconecte a alimentação do pack para programar via USB. [LM2596 da Texas Instruments](https://www.ti.com/product/LM2596)

A ligação segue o [firmware do Austral](../../firmware/device.yaml) e o [mapa de ligações](../../docs/ligacoes.md) para os sensores. NTC 10 kΩ no GPIO34 com divisor de 3,3 V. DS18B20 no GPIO4 com pull-up de 4,7 kΩ a 3,3 V. A alimentação regulada do DS18B20 segue o mapa do projeto.

## Bandeja única

![Bandeja das dez peças](bandeja.png)

O [3MF completo](compacta-6s-q2-petg.3mf) contém carcaça, tampa superior, prateleira, frente do cartucho, duas camas, duas presilhas, tampa dos rabichos e base joint. Os dez objetos estão nomeados. Os componentes eletrônicos, fios, contatos e pilhas são itens de bancada.

Dimensões do conjunto fechado de **135,2 × 65,9 × 49,7 mm**, sem sondas e cabos. QIDI Q2, PETG, bico de 0,4 mm, camada de 0,28 mm, dois perímetros e suportes automáticos. Para todas as peças, **2 h 32 min 53 s e 93,48 g** estimados.

## Conferência

O CAD verificou o assentamento nominal do cartucho e da base, a descida da base com deflexão imposta nas guias, o acesso às duas travas, a retirada frontal com as travas abertas e os envelopes da ESP32, do LM2596 e do protoboard. O fatiamento terminou sem avisos. Falta testar folgas, esforço dos encaixes, passagem do chicote, estabilidade elétrica, temperatura e interferência real dos plugues. O desenho prevê ventilação e não foi qualificado contra água ou condensação.
