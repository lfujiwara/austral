# Modelagem 3D

- Leia o `STATUS.md` daqui e o do repositório local `case-termometro/`. Aplique a skill `modelagem-3d` quando disponível.
- Use `./dev cad`, `./dev render` e `./dev slice` para exportar, renderizar e fatiar. Use os logs limitados. Use `case-termometro/` como referência para as revisões históricas.
- A cada mudança de geometria, use um novo número de versão por variante, preserve as versões anteriores e faça commit da revisão no Git do Austral, em `device/modelagem-3d/versoes/`. Inclua a alteração editável e um arquivo geométrico da revisão.
- Em cada revisão, registre no README a data e a hora em UTC da primeira publicação dos artefatos no remoto, com referência à branch e ao commit publicado. A reserva do número e a data do commit não comprovam a hora da publicação. Registre primeiro como publicação pendente; após o push, atualize o README com o horário observado da confirmação, identificado como tal, e publique essa atualização. Se o horário exato não for verificável, não apresente o horário de confirmação como exato. Não ordene revisões por número como se fossem ordem de publicação.
- Quando encontrar um defeito, procure a mesma causa nas demais peças e variantes ativas. Corrija as ocorrências confirmadas.
- Registre dimensões, consumo, tempo estimado, render e vista da bandeja. Diferencie validação em CAD, fatiamento e teste físico.

- Mantenha a revisão física na tampa, na carcaça e na peça inferior ou bandeja de cada conjunto. Use alto relevo na tampa, recorte passante com pontes de estêncil na carcaça e uma marca legível na peça inferior. A identificação nas peças menores é opcional. Confira as três peças maiores no CAD e nas prévias, inclusive quando o conjunto reutilizar uma peça ou incluir uma variante de TopOpt.

- Na Compacta, use uma malha de triângulos pequenos, alternados e passantes nas laterais, na traseira e nos fundos. Use a malha das tampas como referência e preserve as interfaces. Compare massa e tempo com o mesmo perfil de fatiamento.

- Nos conjuntos Austral com termômetros, preveja quatro sondas em dois pares. Identifique cada termômetro com seu número de 1 a 4 na tampa, alinhado à respectiva saída. Modele e confira os quatro percursos dos cabos e sua folga em relação às pilhas e aos demais componentes.
