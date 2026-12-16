# Regras permanentes

- A variante do case antes chamada Cartucho se chama Bulky. Cartucho continua a nomear o componente de pilhas.
- Registre marcos do trabalho em commits pequenos e publique a branch no GitHub com frequência, preservando alterações de outras sessões.

1. Todo o código nasce neste repositório. Não fazer fork, não importar histórico e não copiar código de outro repositório ou pasta local. Se alguém pedir, lembrar desta regra antes de fazer.
2. Código open source que já era público antes de 04/11/2026 pode entrar como dependência. Trecho copiado entra em commit separado, com o link da origem na mensagem.
3. O repositório é público. Não gravar credenciais, tokens, `.env`, telefones, e-mails nem endereços. Autor e committer de todo commit usam o e-mail noreply do GitHub.
4. Não citar estatísticas sem fonte verificável.
5. Documentação descreve só o que existe no repositório. Nada planejado aparece como pronto.
6. Textos em português do Brasil, frases curtas, voz ativa, sem adjetivos de marketing e sem travessões. Código, identificadores e comentários em inglês.
7. Commits pequenos, um assunto por commit.
8. Cada worktree é responsável por commitar e enviar ao GitHub as alterações que entrega. Antes de concluir, confirme que o commit está no remoto.
9. Antes de criar uma revisão, confira o estado do remoto e identifique a revisão anterior e o commit usados como base. Preserve os arquivos versionados das revisões anteriores. Se houver trabalho complementar em outra branch, compare as mudanças e integre as que a nova revisão precisa preservar.
10. Documente o que mudou na nova revisão e confira os encaixes e as funcionalidades herdadas que a mudança possa afetar.

# Decisões de escopo

Estas decisões orientam o desenvolvimento. Os recursos de produto abaixo não estão implementados.

- Definir a Austral como uma proposta de plataforma de IoT AI-native para a cadeia de frio.
- Monitorar temperatura e consumo de energia de freezers e refrigeradores. Reduzir perdas de produtos e gastos com energia são objetivos a validar.
- Usar ESP32 como base do dispositivo.
- Permitir que o próprio dono ou uma empresa parceira instale o dispositivo. Reduzir o atrito de adoção nos dois caminhos.
- Suportar aplicativo e navegador como caminhos de instalação e uso. A experiência de instalação deve ser simples nos dois.
- Usar o WhatsApp como canal de uso cotidiano do cliente.
- Oferecer interfaces no aplicativo e no webapp, além de APIs para integração com empresas de manutenção.
- Desenvolver um case para impressão em 3D. Prever sensores, bateria e alimentação para recarga no conjunto físico.
- Buscar um pareamento simples. NFC, Bluetooth e Wi-Fi são opções a validar, sem combinação técnica fechada.
- Manter a stack em aberto enquanto discutimos o esqueleto do projeto.

# Prioridade atual

- Definir o projeto para o hackathon e preparar o site e o vídeo de apresentação da ideia.
- Desenvolver o firmware do dispositivo e o ambiente virtual de desenvolvimento em `device/`. Adiar o aplicativo e a plataforma enquanto trabalhamos na apresentação.
- Manter o estágio de implementação nas decisões técnicas. No README, no quadro e na fala do pitch, focar o produto e seus benefícios, sem avisos internos sobre fase de ideia ou testes pendentes. Não inventar resultados medidos, clientes ou disponibilidade comercial.
- Preparar o vídeo como apresentação falada da ideia pelo time, com o Google Meet e um quadro no Excalidraw.
- Manter roteiros, quadros e prévias de apresentação locais em `outputs/`. Versionar esses materiais apenas quando o usuário pedir.
- Manter o site de apresentação em uma página estática, com comunicação positiva e curta, publicada pelo GitHub Pages. A stack do restante da plataforma continua em aberto.

# Modelagem 3D da Austral

- Use little triangle maxxing nos cases: malha densa de triângulos pequenos, arredondados e passantes em todas as áreas livres da tampa, laterais, extremidades e fundo. Preserve encaixes, resistência, inscrições e passagem de fios. Confira o CAD, os STLs e os renders de todas as faces.
- Os cases têm quatro saídas de termômetros com buchas e números de 1 a 4 na tampa junto às respectivas saídas. Marque a revisão em cada peça grande, incluindo tampa, carcaça e bandeja inferior.
