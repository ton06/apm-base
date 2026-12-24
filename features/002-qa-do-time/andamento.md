# Andamento: 002-qa-do-time

- Paradas: só nas decisões
- Agentes ao mesmo tempo: 3
- Situação: esperando o usuário: autorização do merge do PR #13 (spec 03, a última)
- Próximo passo: com autorização, condução leva a cópia deste andamento para o PR #13 e faz o merge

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
| 17 | 01-papel-de-qa | condução | merge do PR #11 | da conversa | merge feito, commit 46ffbb9 | 1 |
| 18 | 02-qa-no-ciclo | arquitetura | spec, plano e tarefas | opencode:omniroute-claude/claude/claude-opus-5-6 | entregue: 16 requisitos, 15 cenários, 24 tarefas, commit d8bfc4c | 0 |
| 19 | 03-qa-na-configuracao | arquitetura | spec, plano e tarefas | opencode:omniroute-claude/claude/claude-opus-5-6 | entregue: 12 requisitos, 14 cenários, 22 tarefas, commit 39f8acb | 0 |
| 20 | 02-qa-no-ciclo | implementação | tarefas da spec e teste em uso | opencode:omniroute-cheaperinference/cheaperinference/deepseek-v4.1-flash | falhou: saldo insuficiente no provedor; nenhum commit; harness em /tmp/opencode/qa02 | 0 |
| 22 | 02-qa-no-ciclo | implementação | tarefas da spec e teste em uso, continuação | opencode:omniroute-claude/claude/claude-opus-5-6 | caiu por limite de taxa do provedor (429, reset ~24 min): texto no commit 3dc62cb, testes em /tmp/opencode/qa02 sem terminar | 0 |
| 21 | 03-qa-na-configuracao | implementação | tarefas da spec e teste em uso | opencode:omniroute-cheaperinference/cheaperinference/deepseek-v4.1-flash | falhou: saldo insuficiente no provedor; T05 a T10 editadas sem commit no worktree | 0 |
| 23 | 03-qa-na-configuracao | implementação | tarefas da spec e teste em uso, continuação | opencode:omniroute-claude/claude/claude-opus-5-6 | entregue, commits 755e9d5 e 4f9ec6f; T12 e T21 abertas | 0 |
| 24 | 03-qa-na-configuracao | revisão | revisão da implementação | opencode:omniroute-deepseek/deepseek/deepseek-flash-high | precisa de ajustes: T23 a T25 em `tarefas.md` | 1 |
| 25 | 03-qa-na-configuracao | implementação | ajustes T24 e T25; T23 depois do merge da spec 02 | opencode:omniroute-claude/claude/claude-opus-5-6 | caiu por limite de taxa do provedor (429, reset ~14 min): T24 e A11 feitos, edição do A8 sem commit no worktree | 1 |
| 26 | 02-qa-no-ciclo | implementação | frase da T12 da 03, conferência de T14 a T17 e T18 a T24 | opencode:omniroute-claude/claude/claude-opus-5-6 | entregue, commit 32bdbc8; frase da T12 da 03 no commit 733effb | 0 |
| 27 | 02-qa-no-ciclo | revisão | revisão da implementação | opencode:omniroute-cheaperinference/cheaperinference/glm-5.4 | precisa de ajustes: T26 e T27 em `tarefas.md`, commit 9f9c689 | 1 |
| 28 | 03-qa-na-configuracao | implementação | término de T24 e T25 | opencode:omniroute-cheaperinference/cheaperinference/deepseek-v4.1-flash-1214 | entregue, commit 67812f9; T24 e T25 fechadas; A8 reprovado em a8d1, a8e e a8f, T16 reaberta | 1 |
| 29 | 03-qa-na-configuracao | arquitetura | spec e plano: atualizar personas só depois do "sim" | opencode:omniroute-claude/claude/claude-opus-5-6 | entregue: R13, R14, A8 e T26 a T31, commit 5e5ef0b | 1 |
| 30 | 03-qa-na-configuracao | implementação | T26 a T31: atualizar personas só depois do "sim" | opencode:omniroute-cheaperinference/cheaperinference/deepseek-v4.1-flash-1214 | entregue, commit 58c0134; T31 aberta | 1 |
| 31 | 02-qa-no-ciclo | implementação | ajustes T26 e T27 | opencode:omniroute-cheaperinference/cheaperinference/deepseek-v4.1-flash-1214 | entregue, commit a5b2d96 | 1 |
| 32 | 02-qa-no-ciclo | revisão | revisão da implementação, segunda rodada | opencode:omniroute-cheaperinference/cheaperinference/glm-5.3 | aprovada, com a T28 opcional, commit 279981b | 1 |
| 33 | 02-qa-no-ciclo | implementação | ensaio T28, PR e fechamento da spec | opencode:omniroute-cheaperinference/cheaperinference/deepseek-v4.1-flash-1214 | ensaio T28-A1 rodado; conversa parada pela condução antes do registro, por releitura | 1 |
| 34 | 02-qa-no-ciclo | implementação | registro da T28, PR e fechamento da spec | opencode:omniroute-cheaperinference/cheaperinference/deepseek-v4.1-flash-1214 | PR #12 aberto, índice fechado, commit 51189ff | 1 |
| 35 | 02-qa-no-ciclo | condução | merge do PR #12 | da conversa | merge feito, commit cb32e0a; QA pulado: o repositório não tem deploy | 1 |
| 36 | 03-qa-na-configuracao | implementação | trazer a main, repetir A5 e fechar T11, T12, T23 e T31 | opencode:omniroute-cheaperinference/cheaperinference/deepseek-v4.1-flash-1214 | entregue, commit 85369a9 | 1 |
| 37 | 03-qa-na-configuracao | revisão | revisão da implementação, segunda rodada | opencode:omniroute-cheaperinference/cheaperinference/glm-5.3 | aprovada, sem tarefas novas, commit f83e623 | 1 |
| 38 | 03-qa-na-configuracao | implementação | PR e fechamento da spec | opencode:omniroute-cheaperinference/cheaperinference/deepseek-v4.1-flash-1214 | PR #13 aberto, índice fechado, commit b004136 | 1 |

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
- 2026-12-24 (decisão da condução em nome do usuário): o provedor cheaperinference ficou sem saldo; a implementação das specs 02 e 03 continua com opencode:omniroute-claude/claude/claude-opus-5-6, o melhor disponível do perfil (o reserva Kimi está sem autenticação). A revisão delas deve usar outro fornecedor, como opencode:omniroute-deepseek/deepseek/deepseek-flash-high. A configuração do time não mudou.
- 2026-12-24 (decisão da condução): a frase da T12 da spec 03 em `conduzir-time/SKILL.md` entra pela spec 02, dona do arquivo. A T21 da spec 03 foi conferida pela condução: as personas reais (nomes e tamanhos) estão iguais às de antes dos testes.
- 2026-12-24 (decisão da condução, contra a recomendação da revisão de pôr a frase também na branch da 03): a frase da T12 fica só na spec 02; a 03 é rebaseada na `main` depois do merge da 02, e a T23 repete o A5 então. Motivo: um só lugar para a mudança e nenhum conflito no merge.
- 2026-12-24: issues no GitHub para acompanhamento: uma por spec e uma por bug, com rótulo de tipo e de estado, fechadas quando a tarefa termina. Vai para uma funcionalidade própria, a 003 (recomendação da condução; o usuário não escolheu entre 003 e spec 04).
- 2026-12-24 ("sim"): conta como exposição só o dado sensível mostrado a quem não deveria vê-lo; na dúvida, bug com a dúvida escrita. As duas recomendações da implementação seguem sem objeção do usuário: o `.gitignore` dos implantados fica fora da spec 01, e a apresentação pelo nome não ganha reforço.
- 2026-12-24: reabrir a implementação no Opus 5.6, uma spec por vez, começando pela 02. Modelos do time divididos entre Claude e DeepSeek: Opus 5.6 em condução, produto, arquitetura e implementação, com reserva deepseek-v4-pro-high; revisão com deepseek-flash-high e reserva deepseek-v4-pro-high. A divisão por papel foi escolha da condução. Gravado na configuração pessoal.
- 2026-12-24: cheaperinference com saldo de novo. Modelos do time trocados para Kimi, DeepSeek e GLM por ele: condução e arquitetura kimi-k3.1-pro, produto glm-5.4, implementação kimi-k2.7-code, revisão deepseek-v4-pro-0813; reserva glm-5.4 (produto: kimi-k3.1-pro). Substitui a divisão entre Claude e DeepSeek. A distribuição por papel foi escolha da condução. Vale a partir do próximo acionamento.
- 2026-12-24: modelos por papel definidos pelo usuário, no lugar da distribuição da condução: condução e arquitetura no claude-opus-5-6; pelo cheaperinference, produto kimi-k3.1-pro, implementação deepseek-v4.1-flash-1214 e revisão glm-5.4. Reservas escolhidos pela condução: glm-5.4 (condução, produto e arquitetura), kimi-k2.7-code (implementação) e kimi-k3.1-pro (revisão). Vale a partir do próximo acionamento.
- 2026-12-24: revisão trocada de glm-5.4 para glm-5.3, pelo cheaperinference, a partir do próximo acionamento. A revisão da spec 02 em curso termina no glm-5.4.
- 2026-12-24 ("siga a recomendação"): ao pedido de atualizar as personas do time, a condução mostra o que muda e espera o "sim" antes de gravar. Substitui a decisão anterior da condução, de que o próprio pedido já autorizava. Muda a spec 03 (R7, A8).
- 2026-12-24 ("pode fazer"): se a implementação da spec 03 (T26 a T31) travar lendo sem escrever, a condução pode trocá-la para o reserva, kimi-k2.7-code, sem perguntar de novo. Vale para esta tarefa; a configuração não muda.
- 2026-12-24 (condução, sobre a T31 da spec 03): o `~/.config/apm-base/time.md` real difere da cópia de antes dos testes porque a condução gravou nele as trocas de modelo pedidas pelo usuário, a última às 18:11:46. Mudança intencional: não restaurar a cópia. Fechar a T31 com esse registro, junto com a T23.
- 2026-12-24 ("pode seguir"): merge do PR #12 (spec 02) autorizado. Não cobre apagar branches.
- 2026-12-24 ("tem meu aceite para criar"): persona Alice (QA) criada na conta do usuário, com o texto do `time-qa` da `main`; as outras cinco não mudaram. Modelo e reserva ainda sem escolha do usuário. A linha do QA em `~/.config/apm-base/time.md` só entra depois dessa escolha e do fim dos testes da spec 03, porque o harness aborta se esse arquivo mudar durante uma sessão.

## Assumidas

Recomendações do time adotadas sem resposta do usuário.

- O QA não executa, no ambiente publicado, ação sem volta ou que atinja outras pessoas sem autorização do usuário — motivo: segurança do ambiente publicado; onde está: `specs/01-papel-de-qa/spec.md`
- Se o tracker recusar o registro, o bug vai para `issues/`, com aviso — motivo: não perder o achado; onde está: `specs/01-papel-de-qa/spec.md`
- Falha fora da spec vira observação na devolução, e não bug, exceto a que expõe dado sensível (decisão do usuário) — motivo: o QA testa o que a spec promete; onde está: `specs/01-papel-de-qa/plan.md`
- Conta como exposição só o dado mostrado a quem não deveria vê-lo; na dúvida, bug com a dúvida escrita — motivo: evitar bug em página de perfil comum; onde está: `specs/01-papel-de-qa/plan.md`
- O bug sai sem o dado e a pergunta vai na devolução; dado autorizado entra como comentário na issue, ou no arquivo de `issues/` sem commit; captura só citada com aviso — motivo: não perder o registro, não editar issue, princípio 6; onde está: `specs/01-papel-de-qa/plan.md`
- O arquivo em `issues/` só recebe commit quando o pedido indica a branch; a spec 02 define qual — motivo: depois do merge não há branch de spec; onde está: `specs/01-papel-de-qa/plan.md`
- Spec 02: bug registrado em `issues/` depois do merge vai para a branch `NNN-nome/funcionalidade` e chega à principal pelo PR da próxima spec ou, na última, por um PR só de registros, com autorização — motivo: commit direto na principal não passa por PR e pode disparar deploy; onde está: `specs/02-qa-no-ciclo/plan.md`
- Spec 02: a autorização para incluir dado sensível vale só para o bug; a devolução diz onde o dado ficou, sem repeti-lo — motivo: a condução copia a devolução para o andamento; onde está: `specs/02-qa-no-ciclo/plan.md`
- Spec 02: a condução espera o deploy na própria vez, por até 30 minutos, e depois avisa o usuário — motivo: o Agentrove só acorda a condução por sub-thread; onde está: `specs/02-qa-no-ciclo/plan.md`
- Spec 02: merge que não dispara publicação conta como falta de runner (só registra o pulo); com dois PRs autorizados, o segundo merge espera o QA do primeiro; correção de bug só a pedido do usuário; autorização pedida pelo QA é respondida pelo usuário direto a ele — onde está: `specs/02-qa-no-ciclo/plan.md`
- Spec 03: quem já tem cinco papéis recebe a proposta só do QA, no próximo começo ou retomada de trabalho, ou quando mexer no time, nunca no meio do ciclo — onde está: `specs/03-qa-na-configuracao/spec.md`
- Spec 03: recusar a configuração do QA não desliga a etapa; ele roda como Alice, no modelo da conversa, sem persona; persona só nasce com aceite — onde está: `specs/03-qa-na-configuracao/spec.md`
- Spec 03: o aviso de mesmo fornecedor da implementação vale também para o QA — onde está: `specs/03-qa-na-configuracao/spec.md`
- Spec 03: na atualização das personas, um só "sim" aceita as mudanças das cinco, a configuração do QA e a persona dele, e a mensagem diz isso; dá para aceitar só uma parte — motivo: evita uma segunda parada; onde está: `specs/03-qa-na-configuracao/spec.md`

## Não verificado

- spec 03: até o caso A6, as sessões de teste herdaram variáveis do ambiente, inclusive credenciais; uma saída mostrou endereços internos, que ficaram só em `/tmp/opencode/e2e03` e na conversa; nada no git. Limpar `/tmp/opencode` ao fim da funcionalidade

- provedor Kimi sem autenticação no Agentrove: o reserva da implementação (kimi-for-coding) e o da revisão (k3.1-pro) podem não funcionar
- provedor Codex sem configuração no Agentrove: os reservas da condução, da produto e da arquitetura (gpt-6.2-sol e gpt-6.1-terra) podem não funcionar

- se a instância do Agentrove consegue abrir uma tela com Playwright (sabatina, P9): a arquitetura relatou que o Playwright 1.64.1 capturou uma página simples neste ambiente; site publicado e persona do QA ainda sem teste
