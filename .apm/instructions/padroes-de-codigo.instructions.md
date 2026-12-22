---
description: "Padrões gerais para qualquer alteração de código"
applyTo: "**"
---

- Siga as convenções, as ferramentas e o estilo que o repositório já usa; na dúvida, imite o código vizinho.
- Mantenha a mudança dentro do que a tarefa pede; refatoração não relacionada vai em outra mudança.
- Não deixe saída de depuração, código morto nem código comentado.
- Comportamento alterado leva teste e documentação atualizados na mesma mudança.
- Rode os testes e o linter do projeto antes de dar a tarefa por concluída, e diga o que não pôde ser rodado.
- Antes de todo commit, revise os arquivos que vão entrar, principalmente `docs/` e `features/`: nada de segredo (token, senha, chave, certificado privado) nem de informação de conexão (hosts e domínios internos, IPs, portas, nomes de tailnet, tags e regras de ACL, identificadores de credenciais). Troque por uma descrição genérica e avise o usuário do que foi trocado.
- Não versione os arquivos que o APM implanta (`.agents/`, `.claude/skills/`, `.github/instructions/`, `AGENTS.md`, `CLAUDE.md` e afins); eles ficam no `.gitignore`.
