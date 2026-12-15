# Modelagem 3D

- Leia o `STATUS.md` daqui e o do repositório local `case-termometro/`. Aplique a skill `modelagem-3d` quando disponível.
- Use `./dev cad`, `./dev render` e `./dev slice` para exportar, renderizar e fatiar. Use os logs limitados. Use `case-termometro/` como referência para as revisões históricas.
- A cada mudança de geometria, use um novo número de versão por variante, preserve as versões anteriores e faça commit da revisão no Git do Austral, em `device/modelagem-3d/versoes/`. Inclua a alteração editável e um arquivo geométrico da revisão.
- Quando encontrar um defeito, procure a mesma causa nas demais peças e variantes ativas. Corrija as ocorrências confirmadas.
- Registre dimensões, consumo, tempo estimado, render e vista da bandeja. Diferencie validação em CAD, fatiamento e teste físico.

- Identifique a revisão em alto relevo nas tampas dos conjuntos e com recorte passante na carcaça. Confira a leitura pelo lado externo e use pontes de estêncil para prender as ilhas dos caracteres.

- Inclua labels de identificação e a revisão em renders estáticos. Em cenas do Blender deste projeto, use `views[].labels`. Posicione as linhas-guia e os nomes sem cobrir as peças. Na vista interativa, deixe as tags ocultas inicialmente, com controle para exibi-las.
