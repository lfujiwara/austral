# Compacta V117 com seis AA em série

A V117 parte da [V116](../v116-energia/README.md), commit `91db961`. O berço tem duas fileiras de três pilhas de referência de Ø14,5 × 50,2 mm. Os seis alojamentos têm Ø15,2 mm. A caixa mede **57,6 × 103,8 × 62 mm** sem as buchas e chega a **62,8 mm** no relevo da tampa. A carcaça preserva as interfaces da tampa e das buchas duplas, a bandeja inferior e o suporte para o regulador de referência.

![Compacta V117 aberta](montagem.jpg)

## Contatos

Numeração vista pela frente da caixa, com a portinhola removida.

| Fileira | Esquerda | Centro | Direita |
| --- | --- | --- | --- |
| Superior | 6, negativo na frente | 5, positivo na frente | 4, negativo na frente |
| Inferior | 1, positivo na frente | 2, negativo na frente | 3, positivo na frente |

| Peça | Ligações |
| --- | --- |
| Portinhola | 1+ com 2−, 3+ com 4− e 5+ com 6− |
| Placa traseira | 2+ com 3− e 4+ com 5− |
| Saídas traseiras | 1− para a entrada negativa do regulador e 6+ para a entrada positiva |

A portinhola leva apenas as três pontes. Os dois fios do pack ficam presos ao lado traseiro. O CAD representa os caminhos dos fios e as furações de Ø1,45 mm nos pontos de contato. A fixação e a pressão dos contatos dependem dos terminais que forem usados no protótipo.

## Verificação

- Os seis STL principais são sólidos fechados com um componente cada. O CAD confirmou a montagem estática e o percurso axial de seis AA. A inserção vertical do berço e da placa traseira foi amostrada a cada 1 mm. A retirada da portinhola foi amostrada a cada 0,5 mm com as abas recolhidas 1,5 mm no gabarito.
- O CAD confirmou sete volumes separados para os cinco jumpers e os dois fios do pack. Os gabaritos ficaram livres das peças que os alojam e das AA na posição final. O relevo da tampa, o recorte da carcaça e a gravação da bandeja aparecem nas [vistas externas](fechada.jpg) e na [vista da bandeja inferior](marca-bandeja.jpg).
- O QIDI Studio fatiou uma mesa com dez peças e suportes em árvore. PLA, bico de 0,4 mm, primeira camada de 0,16 mm, demais de 0,28 mm, duas paredes e preenchimento de 15%. Limites de parede externa e interna de 280 e 320 mm/s e vazão de 24 mm³/s. O G-code estima **81,77 g e 2 h 15 min 45 s**. O 3MF registrou um aviso de temperatura de mesa para o perfil de PLA com mesa a 60 °C.
- Impressão, retenção, pressão dos contatos e alimentação do ESP32 com as pilhas reais aguardam teste de bancada.

![Mesa do QIDI Studio](mesa.jpg)

[OpenSCAD](conjunto.scad) · [Carcaça](carcaca.stl) · [Bandeja inferior](bandeja-inferior.stl) · [Tampa](tampa.stl) · [Guia AA](guia-aa.stl) · [Placa traseira](placa-traseira.stl) · [Portinhola](portinhola.stl) · [Buchas duplas da V109](../v109-buchas-duplas/meia-bucha-dupla.stl)
