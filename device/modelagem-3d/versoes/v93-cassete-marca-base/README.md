# Seta de base no cassete

A revisão parte da v92 desta branch, commit `125ada2`. Uma seta em relevo na face lateral da base aponta para o lado inferior do cassete. A seta mede 4,4 × 5 mm e sobressai 0,5 mm. Ela se junta à base em uma única malha. A geometria anterior não perdeu volume. A seta não indica polaridade das pilhas.

O CAD não encontrou interseção da base marcada com as pilhas de referência, os dois postes ou a placa superior. Com o cassete na orientação horizontal usada na v92, a base percorreu a abertura da carcaça em passos de 0,5 mm sem interseção. O teste não inclui o chicote, a eletrônica nem o movimento das tampas. A carcaça gerada é idêntica byte a byte à da v92. A retenção, a facilidade de leitura da seta e o acabamento aguardam teste físico.

Na QIDI Q2, em ABS genérico, camada de 0,28 mm e bico de 0,4 mm, a bandeja do cassete e do gabarito duplo v10 contém cinco peças e estima 12,84 g e 29 min 30 s. O G-code não contém trajetórias de suporte e contém trajetórias na região da seta em 17 camadas. As pontes e a definição do relevo não foram verificadas na impressão. A bandeja usa brim externo e não inclui a carcaça. A carcaça inalterada da v92 foi fatiada separadamente com suportes em 22,95 g e 1 h 27 min 11 s. Somando as duas bandejas, 35,79 g e 1 h 56 min 41 s, sem tampas, buchas, pilhas, fios, terminais ou fixadores.

Com a seta, o cassete mede 33,75 × 41,8 × 64,98 mm em CAD. Os picos de extrusão em paredes externa e interna do perfil são 168,7 e 132 mm/s. O 3MF contém cinco objetos e passou na verificação de integridade. Nenhum arquivo foi enviado à impressora. Os contatos, a ligação 4S e a trava na caixa continuam pendentes.
