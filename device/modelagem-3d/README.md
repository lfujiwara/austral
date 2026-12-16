# Modelagem 3D

## Reserva de versões

A `main` do GitHub é a fonte das revisões. Antes de modelar, atualize `origin/main`, confira as versões já usadas, as worktrees e as reservas remotas em `refs/austral/versoes/`. Cada número identifica uma única revisão, independentemente da variante.

Reserve cada número no remoto antes de gerar artefatos. Crie um commit de reserva sem alterar arquivos, baseado na `main`, com uma mensagem que identifique número, variante e trabalho. Publique a referência `refs/austral/versoes/v<N>` com `git push --force-with-lease=refs/austral/versoes/v<N>:`. A condição vazia exige que a referência ainda não exista. Para reservar vários números juntos, use `git push --atomic` e uma condição para cada referência. Se o push falhar, atualize as referências, escolha números livres e tente novamente. Não use uma reserva de outra tarefa nem apague reservas antigas para reutilizar números.

Desenvolva na `main`. Antes de publicar, atualize a `main` por fast-forward, confira número, variante, CAD, STL e prévias e valide que cada reserva ainda aponta para seu commit de reserva. Publique a `main` e atualize as referências das reservas para o commit da revisão no mesmo `git push --atomic`, usando `--force-with-lease` com o hash esperado em cada reserva. Se a `main` avançar ou uma condição falhar, atualize e confira novamente antes de tentar. Mantenha as referências após a entrega. Sem acesso ao remoto, não atribua número definitivo nem publique a revisão.
