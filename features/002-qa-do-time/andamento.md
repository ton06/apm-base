# Andamento: 002-qa-do-time

- Paradas: só nas decisões
- Agentes ao mesmo tempo: 3
- Situação: em andamento
- Próximo passo: arquitetura escreve e planeja a spec 01-papel-de-qa

## Tarefas

Uma linha por acionamento, na ordem. Em `Resultado`, só o fato e o commit, porque a revisão lê este arquivo. `Devoluções` conta quantas vezes a spec já voltou da revisão para a implementação.

| Nº | Spec | Papel | Tarefa | Modelo | Resultado | Devoluções |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | — | produto | sabatina da funcionalidade, rodada 1 | opencode:omniroute-cheaperinference/cheaperinference/glm-5.3 | entregue: `sabatina.md`, commit d9500ff | 0 |
| 2 | — | produto | respostas da rodada 1 e `funcionalidade.md` | opencode:omniroute-cheaperinference/cheaperinference/glm-5.3 | entregue: `sabatina.md` e `funcionalidade.md`; pasta e branch renomeadas para `002-qa-do-time`, commit a4cfbb6 | 0 |
| 3 | — | arquitetura | divisão em specs e correção de três erros de digitação no `funcionalidade.md` | opencode:omniroute-claude/claude/claude-opus-5-6 | entregue: índice com três specs (proposta), commit f264efb | 0 |
| 4 | 01-papel-de-qa | arquitetura | spec, plano e tarefas | opencode:omniroute-claude/claude/claude-opus-5-6 | em curso | 0 |

## Decisões do usuário

- 2026-12-24: paradas só nas decisões; até 3 agentes ao mesmo tempo.
- 2026-12-24: os papéis novos são de pesquisa na internet e de QA pela tela (Playwright ou ferramenta semelhante), quando houver acesso à tela.
- 2026-12-24 (rodada 1): sem papel de pesquisa, porque a arquitetura já pesquisa (P2 e P3 caem). Só o QA entra, com o nome Alice (P7). O QA entra depois do merge e da execução do runner de deploy (P6). Sem tela, o QA pode ser pulado, mas a condução avisa o usuário antes de pular (P5). P1, P4, P8 e P9 aceitas como recomendadas: o usuário só disse o que mudava.
- 2026-12-24 (perguntas da condução sobre o QA depois do deploy): falha que o QA encontra depois do merge vira bug. Acompanhar o workflow de deploy é de quem fez o merge do PR. Sem runner de deploy, a Alice não roda, e a condução só avisa que a etapa foi pulada, sem esperar resposta.
- 2026-12-24: modelo da produto trocado para opencode:omniroute-claude/claude/claude-opus-5-6, na configuração pessoal, a partir do próximo acionamento.
- 2026-12-24: revisão renomeada de Vera para Anna; persona Vera apagada com autorização.
- 2026-12-24: `funcionalidade.md` aprovado ("pode seguir"). Não cobre apagar a branch remota antiga `002-novos-papeis-do-time/funcionalidade`, que continua lá até autorização explícita.
- 2026-12-24 ("sim" às quatro recomendações da arquitetura): divisão em três specs aprovada (01-papel-de-qa, 02-qa-no-ciclo, 03-qa-na-configuracao). O QA registra o bug no issue tracker do projeto ou, sem tracker, em `issues/`. No aviso antes de pular por falta de tela, a condução espera a resposta do usuário. Se o deploy falhar, o QA não é acionado, e a condução para e conta ao usuário.
- 2026-12-24: autorizada e feita a exclusão da branch remota `002-novos-papeis-do-time/funcionalidade`, cujo conteúdo já estava em `002-qa-do-time/funcionalidade`.

## Assumidas

Recomendações do time adotadas sem resposta do usuário.

- nenhuma

## Não verificado

- se a instância do Agentrove consegue abrir uma tela com Playwright (sabatina, P9): a arquitetura relatou que o Playwright 1.64.1 capturou uma página simples neste ambiente; site publicado e persona do QA ainda sem teste
