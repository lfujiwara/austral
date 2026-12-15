# Gabarito duplo AA v11

A mesma base tem duas estações espelhadas. Olhando por cima e seguindo da base do cone até a ponta, uma espiral gira no sentido horário e a outra no anti-horário. Cada lado tem um cone de quatro voltas, um pino positivo e dois rasgos passantes de 1,6 mm com bocas alargadas. Os centros do cone e do pino ficam a 28 mm na mesma estação. As estações ficam a 22 mm entre si.

Para formar o positivo, deite o arame de Ø0,30 mm no rasgo do pino. Apoie o trecho reto na canaleta rasa e dobre a ponta em torno do pino. A canaleta chega pela tangente e orienta a entrada do rabicho. O pino mede 6 mm de altura e afunila de Ø3 a Ø1,8 mm. Para usar um arame contínuo, passe o trecho de ligação pela canaleta da base. Ajuste o trecho ao passo de 15,9 mm da Compacta depois de formar os contatos a 28 mm.

A variante com régua mantém a escala de 5 cm, traços a cada 2 mm e cinco posições de corte. Use `modo=0` no OpenSCAD para gerar a variante com régua e `modo=1` para a variante sem régua.

| Variante | Dimensões | PLA estimado | Tempo total estimado |
|---|---:|---:|---:|
| Sem régua | 62 × 52 × 12,65 mm | 10,72 g | 22 min 26 s |
| Com régua | 121 × 52 × 12,65 mm | 13,13 g | 29 min 16 s |

O CAD confirmou duas malhas fechadas e a passagem virtual do arame pelos rasgos, canais superior e inferior, entradas dos pinos e espirais. O teste físico de dobra, retirada e encaixe nas pilhas está pendente.

A QIDI Q2 recebeu no fatiador uma peça por bandeja. O perfil selecionado usa PLA genérico, bico de 0,4 mm, camada de 0,24 mm, três paredes e 10% de preenchimento, sem suporte ou brim. O perfil usa 60 mm/s na parede externa e 100 mm/s na interna. A camada de 0,20 mm estimou 24 min 11 s e 10,16 g sem régua e 31 min 08 s e 12,39 g com régua. As estimativas da tabela vêm do G-code local em `outputs/gabarito-duplo-aa-v11/fatiamento-024/`.

[Vista superior](v11-vista-superior.jpg) · [Bandejas](v11-bandejas.jpg) · [OpenSCAD](gabarito-duplo-v11.scad) · [STL sem régua](gabarito-duplo-v11-sem-regua.stl) · [STL com régua](gabarito-duplo-v11.stl)
