# Compacta v103 com malha triangular uniforme

A base é a [v102](../v102-malha-densa/README.md), commit `ed6dcee`. A mesma malha cobre as áreas livres da frente, das laterais, da traseira, da tampa e dos fundos. Ela substitui a grelha superior, a trama orgânica e os dois triângulos maiores da direita. O perfil G2 tem boca nominal de 1,955 × 1,815 mm. O passo horizontal é de 3,46 mm e as fileiras se repetem a cada 3 mm.

![Frente e traseira da v103](montagem.jpg)

| Peça | Aberturas passantes |
| --- | ---: |
| [Carcaça](carcaca.stl), laterais | 322 + 318 |
| Carcaça, traseira | 257 |
| Carcaça, fundo interno | 725 |
| [Tampa](tampa-unica.stl) | 708 |
| [Bandeja](bandeja.stl), paredes | 552 |
| Bandeja, fundo | 881 |
| [Portinhola frontal](portinhola-aa.stl) | 21 |
| **Total** | **3.784** |

No centro da portinhola, 111 triângulos em relevo substituem a grade quadrada. Os canais entre eles têm 0,51 mm de profundidade. As quatro fendas de contato permanecem livres no CAD. As regiões de encaixe, apoio, identificação e proteção dos cabos permanecem maciças.

O [OpenSCAD](compacta.scad) usa as curvas da v101. Os modos 0, 1, 2, 3 e 4 exportam carcaça, bandeja, tampa em posição montada, tampa em posição de impressão e portinhola. O corpo com tampa e bandeja mede 57,6 × 101 × 62 mm. A portinhola acrescenta 2,8 mm à frente.

## Verificação

As quatro malhas são sólidos fechados. Na posição montada, a carcaça não intercepta a tampa, a bandeja, a portinhola, o guia de pilhas, a placa traseira nem a referência do ESP32. A contagem usa seções dos STL. A projeção dos percursos de extrusão das peças no G-code deixou livres os centros das 3.784 aberturas. A conferência exclui os suportes removíveis.

[Detalhes das faces e identificação](detalhes.jpg) · [Mesa com as 14 peças](mesa.jpg)

A comparação usa o perfil rápido da v102 na QIDI Q2 com PLA, bico de 0,4 mm e camada de 0,32 mm. O perfil configura duas paredes, Arachne, linhas de 0,48 e 0,54 mm a 280 e 320 mm/s nas paredes externas e internas, respectivamente, retração a partir de 5 mm de deslocamento, suporte manual em árvore e sem brim.

| Revisão | PLA estimado | Tempo total estimado |
| --- | ---: | ---: |
| v102 | 77,31 g | 2 h 55 min 01 s |
| v103 | 83,25 g | 3 h 16 min 03 s |

A camada supera a extensão de 0,20 mm das curvas das bordas. A reprodução das curvas, a formação de fios, a retenção do arame nos canais, a resistência e o encaixe físico aguardam teste.
