# Compacta v96 com malha fina

O passo da malha de triângulos passantes passou de 7,6 para 5,32 mm na tampa, nas laterais da carcaça e na bandeja. Os triângulos e raios de canto da malha nova foram reduzidos linearmente em 30%. O fundo e a traseira da carcaça mantêm as aberturas e reforços originais. A tampa continua única, a bandeja acrescenta 15 mm e a altura total é 62 mm.

## Montagem e desmontagem

A [animação](montagem.html) mostra 19 componentes em 33 etapas. Use **Desmontar** para avançar, **Montar** para reproduzir ao contrário ou selecione uma etapa. As duas abas da tampa recolhem antes de ela subir. A portinhola sai para a frente com as presilhas pressionadas e libera a saída axial das quatro pilhas. O berço sai por cima junto com a placa traseira, que desliza para trás fora da caixa. O ESP32 segue pelo topo. Cada bucha sai inteira na direção do furo e só então suas duas metades se afastam. A bandeja desce com as abas pressionadas.

O CAD conferiu 1.993 posições, com deslocamentos amostrados a cada 0,5 mm ou menos. Fora a interferência nominal das nervuras das buchas por pressão, de até 0,11 mm³ por metade, os movimentos ficaram livres de sobreposição acima da tolerância de 0,03 mm³ usada na conferência. O CAD usa volumes de referência das pilhas e do ESP32. Cabeamento, força das abas e montagem física aguardam ensaio.

## Fatiamento

Estimativas da QIDI Q2 em PLA, bico de 0,4 mm e camada de 0,32 mm. Todas as opções têm triângulos de passo 5,32 mm. As três primeiras linhas usam os mesmos perfis e posições, em duas impressões, para comparar a geometria.

| Malha | Massa | Tempo total |
| --- | ---: | ---: |
| Contínua | 78,67 g | 3 h 21 min 58 s |
| Duas faixas vazadas a cada três | 83,09 g | 3 h 12 min 52 s |
| Uma faixa vazada a cada duas | 84,33 g | 3 h 10 min 10 s |
| Uma faixa vazada a cada duas, em uma mesa | 84,26 g | 3 h 09 min 36 s |

A última opção foi a mais rápida entre as fatiadas. A mesa contém 14 peças. A tampa e a bandeja ficaram sem suportes. O conjunto usa suportes onde definidos no projeto de fatiamento. O G-code chegou a 153,7 mm/s na parede externa e 148,0 mm/s na interna. A prévia da mesa foi extraída do 3MF fatiado, com 14 itens e MD5 do G-code conferidos.

[Vista explodida](vista-explodida.jpg) · [Bandeja fatiada](bandeja-fatiada.jpg)

O [OpenSCAD](compacta.scad) exporta [carcaça](carcaca.stl), [bandeja](bandeja.stl) e [tampa única](tampa-unica.stl) nos modos 0, 1 e 3. O modo 2 exporta a tampa na orientação de montagem. As peças internas e buchas continuam nas versões de referência.
