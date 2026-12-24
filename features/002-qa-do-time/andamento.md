# Andamento: 002-qa-do-time

- Paradas: só nas decisões
- Agentes ao mesmo tempo: 3
- Situação: em andamento: spec 01 concluída com o merge do PR #11
- Próximo passo: arquitetura escreve e planeja as specs 02 e 03, em paralelo

## Tarefas

Uma linha por acionamento, na ordem. Em `Resultado`, só o fato e o commit, porque a revisão lê este arquivo. `Devoluções` conta quantas vezes a spec já voltou da revisão para a implementação.

| Nº | Spec | Papel | Tarefa | Modelo | Resultado | Devoluções |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | — | produto | sabatina da funcionalidade, rodada 1 | opencode:omniroute-cheaperinference/cheaperinference/glm-5.3 | entregue: `sabatina.md`, commit d9500ff | 0 |
| 2 | — | produto | respostas da rodada 1 e `funcionalidade.md` | opencode:omniroute-cheaperinference/cheaperinference/glm-5.3 | entregue: `sabatina.md` e `funcionalidade.md`; pasta e branch renomeadas para `002-qa-do-time`, commit a4cfbb6 | 0 |
| 3 | — | arquitetura | divisão em specs e correção de três erros de digitação no `funcionalidade.md` | opencode:omniroute-claude/claude/claude-opus-5-6 | entregue: índice com três specs (proposta), commit f264efb | 0 |
| 4 | 01-papel-de-qa | arquitetura | spec, plano e tarefas | opencode:omniroute-claude/claude/claude-opus-5-6 | entregue: `spec.md`, `plan.md`, `tarefas.md`, commit 3119080 | 0 |
| 5 | 01-papel-de-qa | implementação | tarefas da spec e teste em uso | opencode:omniroute-cheaperinference/cheaperinference/deepseek-v4.1-flash | entregue, commit 70109c5 | 0 |
| 6 | 01-papel-de-qa | revisão | revisão da implementação | opencode:omniroute-claude/claude/claude-opus-5-6 | precisa de ajustes: T20 a T26 em `tarefas.md` | 1 |
| 7 | 01-papel-de-qa | implementação | ajustes T20 a T26 | opencode:omniroute-cheaperinference/cheaperinference/deepseek-v4.1-flash | entregue, commit 8fc5f02 | 1 |
| 8 | 01-papel-de-qa | arquitetura | spec e plano: dado sensível fora da spec | opencode:omniroute-claude/claude/claude-opus-5-6 | entregue: R14, R15, A13 a A16 e T27 a T34, commit bcf2655 | 1 |
| 9 | 01-papel-de-qa | implementação | T27 a T34: dado sensível fora da spec | opencode:omniroute-cheaperinference/cheaperinference/deepseek-v4.1-flash | parada pela condução sem entrega: só leitura do harness, nenhuma edição | 1 |
| 10 | 01-papel-de-qa | implementação | T27 a T34, de novo, com o harness descrito no pedido | opencode:omniroute-cheaperinference/cheaperinference/deepseek-v4.1-flash | parada pela condução sem entrega: quatro leituras do harness, nenhuma edição | 1 |
| 11 | 01-papel-de-qa | implementação | T27 a T34, com o modelo reserva | opencode:omniroute-kimi-coding/kimi-coding/kimi-for-coding | falhou sem trabalho: "provider authentication required" | 1 |
| 12 | 01-papel-de-qa | implementação | T27 a T34 | opencode:omniroute-codex-app-server/cxa/gpt-6.2-sol | falhou sem trabalho: "Codex app-server transport is not configured" | 1 |
| 13 | 01-papel-de-qa | implementação | T27 a T34 | opencode:omniroute-claude/claude/claude-opus-5-6 | entregue, commit 0d5cff4 | 1 |
| 14 | 01-papel-de-qa | revisão | revisão da implementação, segunda rodada | opencode:omniroute-deepseek/deepseek/deepseek-flash-high | parada pela condução sem veredito: leituras repetidas | 1 |
| 15 | 01-papel-de-qa | revisão | revisão da implementação, segunda rodada, de novo | opencode:omniroute-deepseek/deepseek/deepseek-flash-high | aprovada, sem tarefas novas | 1 |
| 16 | 01-papel-de-qa | implementação | descrição e abertura do PR, fechamento da spec | opencode:omniroute-cheaperinference/cheaperinference/deepseek-v4.1-flash | PR #11 aberto, índice fechado, commit 2c17d8c | 1 |
| 17 | 01-papel-de-qa | condução | merge do PR #11 | da conversa | merge autorizado pelo usuário | 1 |

## Decisões do usuário

- 2026-12-24: paradas só nas decisões; até 3 agentes ao mesmo tempo.
- 2026-12-24: os papéis novos são de pesquisa na internet e de QA pela tela (Playwright ou ferramenta semelhante), quando houver acesso à tela.
- 2026-12-24 (rodada 1): sem papel de pesquisa, porque a arquitetura já pesquisa (P2 e P3 caem). Só o QA entra, com o nome Alice (P7). O QA entra depois do merge e da execução do runner de deploy (P6). Sem tela, o QA pode ser pulado, mas a condução avisa o usuário antes de pular (P5). P1, P4, P8 e P9 aceitas como recomendadas: o usuário só disse o que mudava.
- 2026-12-24 (perguntas da condução sobre o QA depois do deploy): falha que o QA encontra depois do merge vira bug. Acompanhar o workflow de deploy é de quem fez o merge do PR. Sem runner de deploy, a Alice não roda, e a condução só avisa que a etapa foi pulada, sem esperar resposta.
- 2026-12-24: modelo da produto trocado para opencode:omniroute-claude/claude/claude-opus-5-6, na configuração pessoal, a partir do próximo acionamento.
- 2026-12-24: revisão renomeada de Vera para Anna; persona Vera apagada com autorização.
- 2026-12-24: `funcionalidade.md` aprovado ("pode seguir"). Não cobre apagar a branch remota antiga `002-novos-papeis-do-time/funcionalidade`, que continua lá até autorização explícita.
- 2026-12-24 ("sim" às quatro recomendações da arquitetura): divisão em três specs aprovada (01-papel-de-qa, 02-qa-no-ciclo, 03-qa-na-configuracao). O QA registra o bug no issue tracker do projeto ou, sem tracker, em `issues/`. No aviso antes de pular por falta de tela, a condução espera a resposta do usuário. Se o deploy falhar, o QA não é acionado, e a condução para e conta ao usuário.
- 2026-12-24: merge do PR #11 (spec 01) autorizado pelo usuário ("pode fazer o merge"). Não cobre apagar a branch `002-qa-do-time/01-papel-de-qa`.
- 2026-12-24: autorizada e feita a exclusão da branch remota `002-novos-papeis-do-time/funcionalidade`, cujo conteúdo já estava em `002-qa-do-time/funcionalidade`.
- 2026-12-24 (perguntas da revisão da spec 01): 1 = sim: o bug leva o endereço publicado completo quando ele for público; se for interno, o bug traz uma descrição genérica e o endereço vai só na devolução. 2 = não: o usuário não confirmou as três regras assumidas (ação sem volta só com autorização, bug em `issues/` se o tracker recusar, commit em `issues/` só na branch indicada); falta saber qual delas muda e como. 3: sem resposta ainda.
- 2026-12-24: "pode seguir com o assumido": as três regras assumidas ficam como estão. Pedido novo: os papéis cabíveis criam issues no GitHub para acompanhamento, separadas por rótulo de tipo (bug, spec...) e de estado (pronta para execução, aguardando algo...). Escopo a definir com o usuário. A condução leu "seguir com o assumido" como valendo também para a quarta regra assumida: falha fora da spec continua só observação, sem exceção para dado sensível (pergunta 3 da revisão).
- 2026-12-24 (correção da leitura acima): falha fora da spec que expõe dado sensível vira bug. O bug não traz o dado por padrão; antes de incluir qualquer dado sensível, o QA pergunta ao usuário. Muda a spec 01: arquitetura ajusta spec e plano depois da entrega atual da implementação.
- 2026-12-24: a condução pode liberar sempre as leituras de arquivos dos sub-threads dentro de `/tmp/opencode`.
- 2026-12-24 (decisão da condução em nome do usuário): implementação trocada pelo reserva só para T27 a T34, depois de duas conversas com o modelo principal que só leram o harness. A configuração do time não mudou.
- 2026-12-24 (decisão da condução em nome do usuário): o reserva da implementação falhou por falta de autenticação do provedor Kimi; T27 a T34 seguem com opencode:omniroute-codex-app-server/cxa/gpt-6.2-sol, de fornecedor diferente da revisão.
- 2026-12-24 (decisão da condução em nome do usuário): o gpt-6.2-sol também falhou, por falta de configuração do provedor Codex. T27 a T34 seguem com opencode:omniroute-claude/claude/claude-opus-5-6, o melhor disponível do perfil. Implementação e revisão ficam no mesmo fornecedor (Anthropic) nesta rodada; o que evitaria isso é uma revisão com glm-5.3 ou deepseek-v4.1-flash, ou um provedor reautenticado.
- 2026-12-24: revisão desta rodada da spec 01 com opencode:omniroute-deepseek/deepseek/deepseek-flash-high, do DeepSeek direto, sem cheaperinference. Vale só para esta revisão; a configuração do time não muda.
- 2026-12-24: issues no GitHub para acompanhamento: uma por spec e uma por bug, com rótulo de tipo e de estado, fechadas quando a tarefa termina. Vai para uma funcionalidade própria, a 003 (recomendação da condução; o usuário não escolheu entre 003 e spec 04).
- 2026-12-24 ("sim"): conta como exposição só o dado sensível mostrado a quem não deveria vê-lo; na dúvida, bug com a dúvida escrita. As duas recomendações da implementação seguem sem objeção do usuário: o `.gitignore` dos implantados fica fora da spec 01, e a apresentação pelo nome não ganha reforço.

## Assumidas

Recomendações do time adotadas sem resposta do usuário.

- O QA não executa, no ambiente publicado, ação sem volta ou que atinja outras pessoas sem autorização do usuário — motivo: segurança do ambiente publicado; onde está: `specs/01-papel-de-qa/spec.md`
- Se o tracker recusar o registro, o bug vai para `issues/`, com aviso — motivo: não perder o achado; onde está: `specs/01-papel-de-qa/spec.md`
- Falha fora da spec vira observação na devolução, e não bug, exceto a que expõe dado sensível (decisão do usuário) — motivo: o QA testa o que a spec promete; onde está: `specs/01-papel-de-qa/plan.md`
- Conta como exposição só o dado mostrado a quem não deveria vê-lo; na dúvida, bug com a dúvida escrita — motivo: evitar bug em página de perfil comum; onde está: `specs/01-papel-de-qa/plan.md`
- O bug sai sem o dado e a pergunta vai na devolução; dado autorizado entra como comentário na issue, ou no arquivo de `issues/` sem commit; captura só citada com aviso — motivo: não perder o registro, não editar issue, princípio 6; onde está: `specs/01-papel-de-qa/plan.md`
- O arquivo em `issues/` só recebe commit quando o pedido indica a branch; a spec 02 define qual — motivo: depois do merge não há branch de spec; onde está: `specs/01-papel-de-qa/plan.md`

## Não verificado

- provedor Kimi sem autenticação no Agentrove: o reserva da implementação (kimi-for-coding) e o da revisão (k3.1-pro) podem não funcionar
- provedor Codex sem configuração no Agentrove: os reservas da condução, da produto e da arquitetura (gpt-6.2-sol e gpt-6.1-terra) podem não funcionar

- se a instância do Agentrove consegue abrir uma tela com Playwright (sabatina, P9): a arquitetura relatou que o Playwright 1.64.1 capturou uma página simples neste ambiente; site publicado e persona do QA ainda sem teste
