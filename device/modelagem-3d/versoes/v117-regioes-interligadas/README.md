# Compacta v117 com três compartimentos interligados

A revisão parte da [v116](../v116-grelha-esp/README.md) em `0139e24`. Acrescenta sete fendas arredondadas de 18 × 3,6 mm ao centro do piso das pilhas, mantém as oito sob o ESP32 e usa a bandeja inferior como passagem comum entre os dois compartimentos. A bandeja preserva as 24 fendas do fundo. O padrão de triângulos e mini-hexágonos permanece nas demais regiões.

O CAD confirmou um sólido fechado de 57,6 × 101 × 40 mm e aberturas passantes nos dois pisos. A conferência de volume livre amostrou a montagem com as pilhas, guia, placa traseira e referência do ESP32 em uma grade de 0,5 mm. O G-code deixou livres os centros das 39 fendas. A mesa de 14 peças com oito meias-buchas avulsas fatiou sem avisos em PLA na QIDI Q2, com bico de 0,4 mm, camada de 0,28 mm e vazão de 20 mm³/s. A estimativa foi de 2 h 28 min 55 s e 77,12 g, 2 min 23 s abaixo da v116 no mesmo perfil. O teste físico da ventilação está pendente.

O [SCAD](compacta.scad) exporta a carcaça no modo 0. Render e 3MF locais em `outputs/estudo-impressoes-rapidas/intercomunicacao/`.
