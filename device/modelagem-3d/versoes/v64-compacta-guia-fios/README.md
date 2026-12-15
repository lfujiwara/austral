# Compacta v64 com berço de duas faces e placa deslizante

O berço central tem dois pontos de apoio por pilha. A face superior sustenta a fileira de cima. A inferior limita a subida da fileira de baixo. Há oito rebaixos de Ø2,6 mm nos aros das extremidades, com saídas para as laterais. As travessas intermediárias também têm alívios nas bordas.

Retire a tampa superior AA para inserir a placa traseira de contatos de cima para baixo. Dois trilhos em rabo de andorinha guiam a placa. A tampa fecha sobre dois batentes que limitam a subida depois de montada. A divisória dos contatos passa de 1,6 para 3,5 mm no trecho reforçado. Há reforço adicional atrás dos trilhos e espaço para os fios ao lado dos contatos.

[Render da bandeja](bandeja-completa.jpg) · [Render do berço e dos rebaixos](berco-rebaixos.jpg) · [Render da placa nos trilhos](placa-deslizante.jpg) · [Pacote STL das quatro peças revisadas](v64-pecas-revisadas.zip)

## Bandeja completa

A bandeja reúne 16 peças. São uma carcaça, duas tampas superiores, uma portinhola frontal, um berço AA, uma placa traseira, oito meias buchas cônicas A e dois gabaritos compactos para fio de aço de Ø0,3 mm. As cores do render distinguem as peças. O 3MF usa PETG para todas.

A QIDI Q2 estima 64,79 g e 4 h 06 min 17 s com bico de 0,4 mm, camada de 0,20 mm, apoios orgânicos localizados na carcaça e sem brim. As paredes externas usam 85 mm/s na carcaça e nas tampas, 60 mm/s no berço e na placa e 45 mm/s nas buchas e nos gabaritos. A bandeja fatiada está em `outputs/v64-compacta-guia-fios/`.

A carcaça montada com portinhola frontal e buchas mede 66 × 103,8 × 42,2 mm sem os cabos. O CAD verificou a posição das quatro AA, o apoio central nas duas faces, oito percursos nos rebaixos e quatro passagens na placa com gabaritos de Ø2 mm. Verificou também o deslizamento da placa em passos de 0,25 mm e a retirada da tampa. Força de retenção, encaixe impresso e continuidade elétrica precisam de ensaio físico.

## Fonte editável

Extraia `v46/guia.stl` e `v46/placa-traseira.stl` do [pacote v46](../v46-compacta-leve/v46.zip) e a pasta `v62-compacta` do [pacote v61/v62](../v61-v62-femeas-embutidas/v61-v62-stl.zip) junto ao [OpenSCAD](guia.scad). Os modos 0 a 7 exportam, na ordem, berço montado, berço para impressão, gabaritos virtuais de fio, carcaça, placa montada, placa para impressão, cobertura AA montada e cobertura AA para impressão.
