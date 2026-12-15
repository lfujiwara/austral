# Modelagem 3D

- Leia o `STATUS.md` daqui e o do repositório local `case-termometro/`. Aplique a skill `modelagem-3d` quando disponível.
- Use `./dev cad`, `./dev render` e `./dev slice` para exportar, renderizar e fatiar. Use os logs limitados. Use `case-termometro/` como referência para as revisões históricas.
- Atribua um novo número de versão quando integrar mudanças ao conjunto completo da base. Nomeie os arquivos e diretórios de cada iteração de peça avulsa no formato `AAAA-MM-DD_HHMMSS-peca-ajuste`, com o horário local do projeto e nomes curtos que identifiquem a peça e a mudança.
- Preserve os nomes e arquivos das revisões anteriores. Faça commit da alteração editável e de um arquivo geométrico no Git do Austral, em `device/modelagem-3d/versoes/`.
- Quando encontrar um defeito, procure a mesma causa nas demais peças e variantes ativas. Corrija as ocorrências confirmadas.
- Registre dimensões, consumo, tempo estimado, render e vista da bandeja. Diferencie validação em CAD, fatiamento e teste físico.
