# Compacta v70: estudo do compartimento eletrônico

Estudo da compacta v69 com sinais de polaridade no berço, dois furos de Ø2,3 mm na divisória para os fios de alimentação e uma proposta de apoios para o ESP32 e o regulador. A placa de contatos com lingueta da v68 ainda não foi integrada a esta revisão.

Vista pela frente, oposta ao USB, os sinais são: superior esquerda +, superior direita −, inferior esquerda −, inferior direita +. A ligação 4S segue a [v34](../../case-termometro/versoes/v34-aa-empilhadas-4s/Montagem.md). O CAD gerou uma única malha para o berço marcado e não encontrou interseção com quatro cilindros de Ø14,5 mm nas posições de referência. A leitura dos sinais depois da montagem precisa ser conferida.

A referência do ESP32 é uma placa de 51,8 × 28,2 mm com duas fileiras de 15 pinos, passo de 2,54 mm e fileiras a 25,4 mm. Fonte: [referência dimensional DevKit V1](https://www.theengineeringprojects.com/uc-board/esp32-devkit-v1/reference-tables). A referência do módulo LM2596 é um volume de 43 × 21 × 14 mm. Fonte: [módulo de 43 × 21 mm](https://akizukidenshi.com/goodsaffix/MBC2596-01.pdf). Estas referências não identificam as placas compradas.

A carcaça inclui alívios para os pinos e apoios elevados para estudar a montagem do regulador sobre o ESP32. O volume de referência do ESP32 e o volume do regulador não intersectam a carcaça no CAD. O modelo genérico não representa detalhes da placa, conectores, componentes ou fios. O acesso aos pinos com conectores instalados não foi verificado.

A trava de pressão é somente um rascunho. Ela se sobrepõe aos apoios no CAD e ainda não tem inserção ou retenção verificadas. Os furos na divisória não completam o roteamento. Faltam a fixação e o chicote do regulador, análise de alimentação por USB e pilhas, acesso aos terminais e regulagem do módulo. Não fatiar nem imprimir esta revisão para montagem.

[Geometria editável](estudo.scad) · [Carcaça experimental](carcaca-estudo.stl) · [Berço marcado](berco-marcado.stl) · [Trava em estudo](trava-estudo.stl). As peças de referência da v69 e v67 estão incluídas em coordenadas de montagem para reproduzir a geometria.
