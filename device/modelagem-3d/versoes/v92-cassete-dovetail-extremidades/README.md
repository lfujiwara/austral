# Estudo do cassete com extremidades espessas

Esta revisão parte do cassete indicado em `2026-12-15_194540-cassete-aa-2x2-aros-na-placa-superior` e usa como base a revisão posterior [`d105745`](https://github.com/lfujiwara/austral/tree/d105745/device/modelagem-3d/versoes/2026-12-15_195330-cassete-aa-2x2-ajuste-pressao-contatos), que ajusta o vão para os contatos. A base e a placa superior recebem 2 mm adicionais em suas faces externas, sem deslocar as sedes de contato ou os quatro encaixes dos dois postes. A altura montada passa de 60,98 para 64,98 mm; a seção permanece 33,25 × 41,80 mm. As pilhas dos renders são referências cilíndricas, sem botão positivo.

O acréscimo prolonga o contorno da face externa, inclusive as aberturas. Na comparação de malhas, nenhum volume da base ou da tampa de origem foi removido. Calibres retangulares de 2,2 mm percorreram os dois canais da base e as quatro saídas laterais da placa ao longo da região conferida. O CAD conferiu sem interseção as quatro pilhas de referência de Ø14,5 × 50,5 mm e as peças montadas. Em amostragem de 0,25 mm ao longo de 6,5 mm, os dois postes passaram pelos encaixes; deslocamentos verticais de 1 mm encontraram as sedes. A flexão do material, retenção lateral, enrolamento de fios, pressão dos contatos e montagem física não foram testados.

Para estudo de integração, o cassete foi orientado horizontalmente na carcaça derivada da v91. A abertura frontal foi alargada e houve alívios internos locais. A passagem das duas extremidades, dos dois postes e dos quatro cilindros de referência foi amostrada em passos de 0,5 mm durante a retirada, sem interseção com essa carcaça. As tampas de referência v64 e v62 não intersectaram a carcaça na posição assentada. Não foram verificados o movimento das tampas, resistência da carcaça, buchas, chicote, nem uma trava para segurar o cassete na caixa. A ligação 4S, os contatos de saída e o isolamento também não estão concluídos. O conjunto é uma prova de geometria, não um projeto completo funcional.

## Fatiamento

QIDI Q2, ABS genérico, bico de 0,4 mm, camada de 0,28 mm e brim externo. A bandeja do cassete tem base, placa superior e dois postes: 10,40 g e 22 min 55 s. Com o gabarito duplo AA v10, a bandeja tem cinco peças: 12,83 g e 29 min 29 s. Nenhuma das duas gera trajetórias de suporte; a bandeja com gabarito contém trajetórias de ponte. A qualidade das pontes e dos encaixes ainda não foi testada na impressão.

A carcaça foi fatiada separadamente com suportes automáticos: 22,95 g e 1 h 27 min 11 s. A soma das duas bandejas com gabarito é 35,78 g e 1 h 56 min 40 s. Não inclui tampas, buchas, filamento de outro material, pilhas, fios, terminais, ferramentas ou parafusos. Picos de extrusão nas paredes externa e interna: 168,7 e 132 mm/s. Os 3MFs passaram na verificação de integridade. Nada foi enviado à impressora.

- [Cassete com gabarito, sem suporte](cassete-gabarito-sem-suporte.3mf)
- [Cassete sem gabarito, sem suporte](cassete-sem-suporte.3mf)
- [Carcaça com suporte](carcaca-com-suporte.3mf)
- [Vista montada](montado.png) · [Encaixes](explodido.png) · [Na carcaça](case-explodido.png)
