# Andamento: 002-novos-papeis-do-time

- Paradas: só nas decisões
- Agentes ao mesmo tempo: 3
- Situação: em andamento
- Próximo passo: produto, com as respostas da rodada 1, escreve o `funcionalidade.md`

## Tarefas

Uma linha por acionamento, na ordem. Em `Resultado`, só o fato e o commit, porque a revisão lê este arquivo. `Devoluções` conta quantas vezes a spec já voltou da revisão para a implementação.

| Nº | Spec | Papel | Tarefa | Modelo | Resultado | Devoluções |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | — | produto | sabatina da funcionalidade, rodada 1 | opencode:omniroute-cheaperinference/cheaperinference/glm-5.3 | entregue: `sabatina.md`, commit d9500ff | 0 |
| 2 | — | produto | respostas da rodada 1 e `funcionalidade.md` | opencode:omniroute-cheaperinference/cheaperinference/glm-5.3 | em curso | 0 |

## Decisões do usuário

- 2026-12-24: paradas só nas decisões; até 3 agentes ao mesmo tempo.
- 2026-12-24: os papéis novos são de pesquisa na internet e de QA pela tela (Playwright ou ferramenta semelhante), quando houver acesso à tela.
- 2026-12-24 (rodada 1): sem papel de pesquisa, porque a arquitetura já pesquisa (P2 e P3 caem). Só o QA entra, com o nome Alice (P7). O QA entra depois do merge e da execução do runner de deploy (P6). Sem tela, o QA pode ser pulado, mas a condução avisa o usuário antes de pular (P5). P1, P4, P8 e P9 aceitas como recomendadas: o usuário só disse o que mudava.
- 2026-12-24 (perguntas da condução sobre o QA depois do deploy): falha que o QA encontra depois do merge vira bug. Acompanhar o workflow de deploy é de quem fez o merge do PR. Sem runner de deploy, a Alice não roda, e a condução só avisa que a etapa foi pulada, sem esperar resposta.

## Assumidas

Recomendações do time adotadas sem resposta do usuário.

- nenhuma

## Não verificado

- se a instância do Agentrove consegue abrir uma tela com Playwright (sabatina, P9)
