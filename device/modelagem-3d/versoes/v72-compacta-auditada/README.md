# Compacta V72

A V72 foi montada no CAD e fatiada para a QIDI Q2. A montagem, a resistência e a troca das pilhas aguardam ensaio físico.

## Mudanças desde a V71

| Peça | Mudança |
| --- | --- |
| Cobertura AA | Inscrição V72. Mantém a numeração das sondas em relevo e os batentes da placa deslizante. |
| Berço | Adiciona marcas de polaridade da V70 à frente do berço com canaleta. De frente, a fileira superior indica + e −. A inferior indica − e +. |

A comparação dos projetos 3MF encontrou mudanças de geometria somente nessas duas peças. As 16 posições na bandeja permanecem iguais. A carcaça vazada da V69, a portinhola, a tampa do ESP32, a placa deslizante, as buchas e os dois gabaritos duplos AA v2 vêm da V71.

## Arquivos

- [Vista explodida interativa](vista-explodida.html). Abra o HTML no navegador com internet. O controle de separação posiciona as peças e os rótulos acompanham a vista. ESP32 e pilhas representam volumes de referência.
- [Bandeja editável](bandeja-editavel.3mf), [prévia da bandeja](bandeja.jpg) e [detalhe da polaridade](polaridade.jpg).
- [Cobertura AA em OpenSCAD](tampa.scad) e [STL](tampa-aa.stl). Use como referência a cobertura do [pacote V64](../v64-compacta-guia-fios/v64-pecas-revisadas.zip) com o nome `tampa-aa-v64.stl`.
- [Berço com polaridade](berco-montado.stl) e [orientação no fatiador](berco.scad). As marcas vêm do [estudo V70](../v70-compacta-eletronica/estudo.scad).

O fatiamento de 16 peças em PLA a 0,28 mm, com bico de 0,4 mm e suportes, estima 76,60 g e 3 h 16 min 03 s.

## Pontos para revisar antes do ensaio

O berço herda trilhos longitudinais de 1,5 mm com comprimento nominal de 51,8 mm. A portinhola herda braços flexíveis de 1,6 mm com altura nominal de 28,7 mm. A análise dimensional aponta ambos para inspeção, e o fatiamento não confirma resistência.
