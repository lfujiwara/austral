# Modelagem 3D

- Leia o `STATUS.md` daqui e o do repositório local `case-termometro/`. Aplique a skill `modelagem-3d` quando disponível.
- Use `./dev cad`, `./dev render` e `./dev slice` para exportar, renderizar e fatiar. Use os logs limitados. Use `case-termometro/` como referência para as revisões históricas.
- A cada mudança de geometria, use um novo número de versão por variante, preserve as versões anteriores e faça commit da revisão no Git do Austral, em `device/modelagem-3d/versoes/`. Inclua a alteração editável e um arquivo geométrico da revisão.
- Quando encontrar um defeito, procure a mesma causa nas demais peças e variantes ativas. Corrija as ocorrências confirmadas.
- Registre dimensões, consumo, tempo estimado, render e vista da bandeja. Diferencie validação em CAD, fatiamento e teste físico.

- Mantenha a revisão física na tampa, na carcaça e na peça inferior ou bandeja de cada conjunto. Use alto relevo na tampa, recorte passante com pontes de estêncil na carcaça e uma marca legível na peça inferior. A identificação nas peças menores é opcional. Confira as três peças maiores no CAD e nas prévias, inclusive quando o conjunto reutilizar uma peça ou incluir uma variante de TopOpt.

- Na Compacta, use uma malha de triângulos pequenos, alternados e passantes nas laterais, na traseira e nos fundos. Use a malha das tampas como referência e preserve as interfaces. Compare massa e tempo com o mesmo perfil de fatiamento.

- Antes de criar uma revisão numerada, execute `python3 device/modelagem-3d/reservar-revisao.py` a partir da raiz do repositório. O script verifica as revisões nas referências e worktrees e reserva o número no remoto com criação atômica. Use o número retornado nos artefatos e mantenha a tag de reserva.
