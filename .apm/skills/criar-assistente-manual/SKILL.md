---
name: criar-assistente-manual
description: "Gera um script bash interativo que conduz uma pessoa, passo a passo, pelas etapas que só ela pode fazer: criar credenciais, configurar secrets de CI, clicar em painéis de terceiros, aprovar uma migração ou uma virada de produção. Use quando parte de uma tarefa depender de acesso ou decisão humana. Não use para passos que o próprio agente consegue executar."
---

# Criar assistente manual

Quando uma etapa exige login, permissão ou julgamento humano, o agente não deve parar a tarefa e despejar uma lista de instruções no chat. Ele escreve um assistente que a pessoa roda e que torna cada passo impossível de pular ou errar.

## Antes de escrever

- Separe o que o agente faz do que só a pessoa faz. Tudo o que o agente consegue executar, ele executa antes ou depois; o assistente fica só com o resto.
- Para cada passo humano, descubra: o link exato, o que clicar ou preencher, o valor esperado e como verificar que deu certo.

## Como o script deve ser

Grave em `scripts/assistente-<tarefa>.sh` (ou onde o usuário indicar) e torne executável.

- `set -euo pipefail` e um cabeçalho comentado dizendo o que o assistente faz e quanto tempo leva.
- **Uma etapa por vez**, numerada ("Etapa 2 de 5"), com título, instrução curta e o link.
- **Abre o link** quando possível (`xdg-open` ou `open`), ou o imprime destacado.
- **Pergunta antes de seguir** (`read -rp "Concluiu? [s/N] "`) e aceita `s`/`S`.
- **Coleta valores** com `read -rs` quando forem segredos, nunca ecoando na tela, e os grava direto no destino (`gh secret set`, arquivo `.env` ignorado pelo git), nunca em log.
- **Verifica cada etapa** quando houver como (um `curl` na API, um `gh secret list`, um `psql -c`), e repete a etapa se a verificação falhar.
- **Retomável:** grava o número da última etapa concluída em um arquivo de estado ignorado pelo git e oferece continuar de lá.
- **Resumo final** com o que foi feito, o que foi verificado e o próximo passo.
- Sem dependências além de bash e das ferramentas que o projeto já usa.

## Entregue

Rode `bash -n` no script. Diga ao usuário o comando para executá-lo e o que fazer quando terminar, por exemplo avisar o agente para seguir com a parte dele.
