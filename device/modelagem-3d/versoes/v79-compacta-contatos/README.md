# Compacta v79

Integra à Compacta v73 o grid quadrado e as quatro fendas laterais da placa v76. A portinhola dianteira mantém as travas e recebe o grid na face externa. A placa traseira mantém os trilhos: o grid é interrompido nas laterais para preservá-los. As fendas seguem os centros das pilhas da v73 e permitem a passagem de arame contínuo de 0,3 mm. A abertura externa de USB-C continua fechada. A tampa mantém os números dos termômetros em alto relevo e recebe a versão V79.

A caixa montada mede aproximadamente 66 × 103,8 × 43 mm. A bandeja inclui uma Compacta, dois gabaritos duplos v2 e oito meias buchas. O 3MF está fatiado para QIDI Q2, PLA e bico de 0,4 mm, em camadas de 0,28 mm. O fatiador estima 3 h 19 min 53 s e 77,1 g, com suportes. O render usa cores para distinguir as peças e não mostra os suportes.

As malhas das duas placas foram verificadas como peças únicas. A passagem geométrica de arame de 0,3 mm foi conferida no CAD; o encaixe, a retenção, a continuidade elétrica e o isolamento ainda precisam de teste físico. O grid não isola fios que se cruzam.

- `compacta-v79-PLA-Q2.3mf`: bandeja fatiada e editável.
- `bandeja-v79.jpg`: render da disposição das peças.
- `portinhola-grid.jpg` e `placa-grid.jpg`: detalhes das placas.
- `vista-explodida.html`: montagem interativa.
- `contatos.scad`: fontes das placas; modos 0 e 1 geram a montagem, modos 2 e 3 geram peças na orientação da bandeja. Os dois STL de entrada preservam as geometrias da v73.
- `tampa.scad`: fonte da tampa e da identificação; `tampa-aa-v64.stl` é a malha de entrada.
