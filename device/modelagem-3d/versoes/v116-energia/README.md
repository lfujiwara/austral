# Compacta V116: energia para teste de bancada

Base: [V115](../v115-topopt/README.md), commit `3d066ba`. A bandeja inferior usa as duas abas laterais herdadas da [V92](../v92-trava-inferior/README.md). Aperte as duas abas para soltar a bandeja. A carcaça recebe dois apoios transversais e quatro linguetas para uma placa de regulador de referência de 43 × 21 × 1,6 mm. O desenho conserva as linguetas de contato da [V73](../v73-compacta-cabos/README.md), deslocadas para os polos negativos traseiros. As aberturas inferiores e o padrão V115 permanecem. A marca V116 aparece na tampa e na parede externa.

As peças externas medem 57,6 × 103,8 × 62,8 mm sem buchas, incluindo o relevo superior. A carcaça, a placa traseira e a portinhola receberam alívios para os fios de referência. Os dois fios de entrada usam diâmetro externo de 1,8 mm, os fios de saída usam 1,2 mm e as pontes de referência usam 0,9 mm. Os trajetos ilustram os centros dos condutores e a posição aproximada dos terminais; não representam conectores nem terminais reais. A placa do ESP32, o regulador e as pilhas são gabaritos genéricos.

## Ligação de bancada

As quatro AA ficam em série. Na portinhola dianteira há uma ponte em cada fileira. Na placa traseira, uma ponte une os dois contatos da coluna direita. As duas saídas ficam na placa traseira, à esquerda: o positivo na pilha inferior e o negativo na superior. Assim a portinhola não leva fios para fora dela. As posições são vistas da frente, pelo lado oposto ao USB.

| Origem | Destino |
| --- | --- |
| Positivo do pack | IN+ do LM2596 |
| Negativo do pack | IN− do LM2596 |
| OUT+ do LM2596 | VIN ou 5V do ESP32 |
| OUT− do LM2596 | GND do ESP32 |

A pinagem da placa real deve ser conferida pelos rótulos. A geometria usa como referência dois pinos junto ao USB no DevKit de 30 pinos; ela não confirma a pinagem da placa comprada. Os pontos de solda, a fixação dos arames e as conexões físicas ainda não foram detalhados. Não há chave de seleção de fonte: desconecte a saída do regulador antes de alimentar o ESP pelo USB.

O usuário escolheu manter o LM2596 para teste de bancada. Um [módulo de referência](https://akizukidenshi.com/goodsaffix/MBC2596-01.pdf) pede entrada pelo menos 1,5 V acima da saída. Para 5 V regulados isso corresponde a 6,5 V, acima dos 6 V nominais de quatro AA alcalinas. O comportamento com as pilhas reais precisa ser medido; não está confirmada alimentação regulada de 5 V. Ajuste e meça a saída antes de conectar o ESP. A documentação da [Espressif](https://documentation.espressif.com/esp-dev-kits/en/latest/esp32/esp32-devkitc/user_guide_v2.html) determina usar uma única fonte de alimentação no DevKitC; a placa de 30 pinos precisa de confirmação própria.

## Verificação

As malhas da carcaça, placa traseira, portinhola e tampa resultaram em um componente conectado cada. Na posição de referência, o CAD não encontrou interseção entre o suporte do regulador e a tampa, a placa do ESP32 ou o volume do regulador. A amostragem da inserção mostra passagem dos ressaltos sobre a borda da placa; não calcula a flexão ou força. As duas saídas de referência não se cruzam nem intersectam a carcaça, a tampa ou a placa geométrica do ESP. O CAD encontrou dois contatos nos pinos de referência e contato das pontas na placa genérica do regulador. As pontas e suas polaridades reais não foram verificadas.

Os trajetos dos fios de entrada e das pontes não intersectam a carcaça aliviada, a placa traseira aliviada, a portinhola aliviada, o berço, os cilindros das pilhas ou a referência do ESP. Os dois fios do pack não se cruzam no CAD. O CAD não mede raio de curvatura, isolamento, continuidade, contato, retenção ou efeito de USB-C. A resistência dos apoios e dos trechos aliviados, o movimento das abas e a compatibilidade das peças reais aguardam ensaio físico. O Blender descartou triângulos degenerados na importação da visualização; as malhas ainda precisam ser verificadas para impressão. Não houve fatiamento desta revisão.

[Modelo editável](conjunto.scad) · [Carcaça com suporte](carcaca-integrada.stl) · [Bandeja inferior](revisao-1.stl) · [Tampa superior](tampa-v116.stl) · [Placa traseira](placa-com-canais.stl) · [Portinhola](portinhola-com-canais.stl). A geometria da marca fica em [revisao.scad](revisao.scad) e [marca-tampa.scad](marca-tampa.scad).
