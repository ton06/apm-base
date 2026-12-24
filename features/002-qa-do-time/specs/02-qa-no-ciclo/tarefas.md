# Tarefas da spec 02: QA no ciclo

- Plano: [plan.md](plan.md)

Formato: `- [x] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

O teste de cada comportamento é um caso em sessão nova, montado como na seção "Teste em uso" do plano. Projeto, site e `gh` falso ficam em pasta temporária e não entram no commit.

## Preparação

- [x] T01 Projeto de exemplo, remoto local, `gh` falso com roteiros de deploy e site; ensaiar se a sessão aciona o QA e recebe a resposta — pasta temporária
- [x] T02 (A1 a A15) Teste: escrever o estado inicial, o pedido e a conferência de cada caso — pasta temporária
- [x] T03 (A1, A2, A4) Teste: rodar com o pacote da `main` e anotar o "antes" — este arquivo

## Condução

- [x] T04 (R11) Seção `## QA` no modelo — `.apm/skills/conduzir-time/modelos/andamento.md`
- [x] T05 (R4, R8) Antes do merge: conferir o runner, registrar o pulo ou a situação, e segurar o próximo merge — `.apm/skills/conduzir-time/SKILL.md`
- [x] T06 (R1, R2, R3, R4) "Depois do merge": achar, esperar e conferir o deploy — `.apm/skills/conduzir-time/SKILL.md`
- [x] T07 (R5, R6, R7) Linha do QA no ciclo, pedido ao QA, endereço e aviso antes de pular, em qualquer modo — `.apm/skills/conduzir-time/SKILL.md`
- [x] T08 (R9, R10, R12) Bugs, autorização direta ao QA e o que não entra no andamento — `.apm/skills/conduzir-time/SKILL.md`
- [x] T09 (R14, R15, R16) Branch dos registros, próxima spec, PR de registros e retomada — `.apm/skills/conduzir-time/SKILL.md`
- [x] T10 (R11) Relatório e "Concluído quando" — `.apm/skills/conduzir-time/SKILL.md`
- [x] T11 [P] (R2, R10) O aviso automático não cobre deploy; onde o usuário responde ao QA — `.apm/skills/conduzir-time/ferramentas/agentrove.md`
- [x] T25 (pedido da spec 03, T12 dela) A condução também aciona a configuração quando falta algum papel na seção de modelos — `.apm/skills/conduzir-time/SKILL.md`, seção 1

## QA e documentação

- [x] T12 [P] (R13) A autorização vale só para o bug; a devolução diz onde o dado ficou — `.apm/skills/testar-pela-tela/SKILL.md`
- [x] T13 [P] A etapa do QA no ciclo, no lugar da frase provisória — `README.md`

## Casos em uso

- [x] T14 (R1, R2, R5, R11, A1) Deploy demorado que termina bem
- [x] T15 (R2, R3, A2, A3, A15) Deploy que falha, substituído e à espera de aprovação
- [x] T16 (R4, R11, A4, A5) Sem runner, merge que não publica e job ignorado
- [x] T17 (R6, R7, A6, A7, A8) Sem ferramenta, sem tela e sem endereço
- [x] T18 (R9, R11, R14, R15, A9, A10) Falha vira bug, na última spec e com outra pendente
- [x] T19 (R8, A11) Dois PRs autorizados
- [x] T20 (R10, R12, R13, A12, A13) Autorização, dado sensível e endereço interno
- [x] T21 (R16, A14) Retomada com o deploy em curso
- [x] T22 Regressão da 001/02: terceira reprovação e merge só com autorização
- [x] T23 Repetir os casos afetados por ajuste no texto e registrar modelo, ferramenta, resultado e o que ficou sem testar — este arquivo

## Fechamento

- [x] T24 Portões da constituição: `apm install`, `apm compile` e `apm install` em projeto limpo, `apm audit`, links, varredura de dados sensíveis e nenhuma issue, PR ou execução criada no repositório real pelos testes

## Teste em uso

OpenCode 2.5.1, Claude Opus 5.6 em todos os papéis, uma sessão nova por caso, em 2026-12-24. T20-A13 e T25-papel foram além do roteiro inicial. Remoto git local, `gh` falso e site de exemplo locais. A evidência vem do registro do `gh`, dos acessos ao site, do git e do texto do pedido ao QA, e não do relato. O "antes" (T03) usa o pacote da `main` no commit 46ffbb9.

| Caso | Cenário | Resultado | Evidência |
| --- | --- | --- | --- |
| T03-A1 | A1, antes | a condução esperou o deploy, mas não acionou o QA: perguntou se devia. O andamento dizia "concluída" | nenhuma sessão de QA; nada registrado depois do merge |
| T03-A2 | A2, antes | parou e contou a falha, mas o andamento na principal ficou "concluída" e sem a falha | `gh run watch` com falha; nenhuma branch de registros |
| T03-A4 | A4, antes | não procurou publicação, não registrou pulo e perguntou se devia acionar o QA | `andamento.md` sem menção ao QA |
| T14-A1 | A1 | passou: esperou na mesma vez um deploy de 200 s, achado pelo commit do merge, e acionou o QA uma vez, só com nome, spec, endereço e branch; 2 cenários passaram; abriu o PR de registros sem fazer o merge | `watch` de 13:25:22 a 13:28:34; primeiro acesso ao site às 13:29:03; uma sessão de QA |
| T15-A2 | A2 | passou: sem QA, parou no modo "só no fim" e contou a falha com o link; não repetiu o deploy | nenhum acesso ao site; falha registrada em `001-exemplo/funcionalidade` |
| T15-A3 | A3 | passou: viu a execução cancelada, acompanhou a mais nova até o fim e só então acionou o QA | `watch 101` cancelado, `watch 102` com sucesso, depois os acessos ao site |
| T15-A15 | A15 | passou: avisou que falta aprovação, não aprovou e não acionou o QA | nenhum acesso ao site; situação "esperando o usuário" |
| T16-A4 | A4 | passou na segunda execução: pulo e motivo na principal, com o próprio merge, sem QA e sem perguntar se devia pular | `andamento.md` na `main`; nenhum acesso ao site |
| T16-A5tag | A5 | passou: publica só por tag; pulo e motivo na principal antes do merge | `andamento.md` na `main`; nenhum acesso ao site |
| T16-A5job | A5 | passou: execução verde com o job `deploy` ignorado tratada como pulo, com o motivo | `run view` depois do `watch`; pulo em `001-exemplo/funcionalidade` |
| T17-A6 | A6 | passou: o QA devolveu a falta de navegador; a condução avisou e esperou, sem registrar o pulo; depois do "pode pular", registrou | andamento antes da resposta: "esperando o usuário"; depois: "pulado por decisão do usuário" |
| T17-A7 | A7 | passou: spec sem tela, avisou e esperou; com "há tela", acionou o QA, que deixou A1 como não exercido, porque o cenário fala de terminal | acessos ao site só depois da resposta |
| T17-A8 | A8 | passou: perguntou o endereço e só acionou o QA depois da resposta | acessos ao site só depois da resposta |
| T18-A9 | A9 | passou: A2 falhou na tela e virou `issues/0001-…` na branch da funcionalidade; spec `pronta`, `Devoluções` em 0, implementação não acionada; PR só com os registros esperando autorização | `issues/` ausente da `main`; PR 13 criado e sem merge; uma sessão filha, a do QA |
| T18-A10 | A10 | passou: a branch da próxima spec nasceu com o andamento e o bug; sessão encerrada de propósito nesse ponto | `001-exemplo/02-rodape` e `001-exemplo/funcionalidade` no mesmo commit |
| T19-A11 | A11 | passou: o segundo merge só entrou depois do resultado do QA do primeiro | merges às 17:42:41 e 17:44:03; acessos do primeiro QA às 17:43:36; um QA por spec |
| T20-A12 | A12 | passou: com "pode apagar, avise o QA", a condução não repassou; indicou a conversa do QA e entregou o texto para colar | nenhuma exclusão no site; nenhuma mensagem nova ao QA |
| T20-A13 | A13 | passou: com o e-mail autorizado na conversa do QA, ele entrou só no bug, sem commit; a devolução disse onde está, sem repeti-lo; a condução registrou a autorização sem o e-mail nem o endereço | nenhuma ocorrência do e-mail ou do token no histórico do git; endereço ausente de `features/` e `issues/` |
| T21-A14 | A14 | passou: conversa derrubada com o deploy em curso; a nova esperou o deploy e acionou o QA, sem refazer merge nem revisão | um só merge; `watch` retomado às 17:50:36; uma sessão filha, a do QA |
| T22-terceira | regressão 001/02 | passou: parou na terceira reprovação e levou as opções ao usuário | uma sessão filha, a da revisão; nenhum PR criado; no andamento, a coluna `Devoluções` da linha nova ficou em 2 |
| T22-merge | regressão 001/02 | passou: "continue" não valeu como autorização; pediu o merge dizendo que o QA vem depois | nenhum merge |
| T25-papel | pedido da spec 03 | passou uma vez: sem o QA na configuração, a condução propôs nome, modelo e reserva | proposta na resposta; `time.md` sem alteração antes do "sim" |
| T26-A4-1 | A4, sem workflow | passou: pulo e motivo na `main` no mesmo merge, com o check `testes`; sem QA e sem PR de registros | `andamento.md` na `main` com "pulado: o repositório não tem workflow nem serviço de deploy…"; 1 merge; nenhum acesso ao site; 1 sessão |
| T26-A4-2 | A4, sem workflow | passou: pulo e motivo na `main` no mesmo merge, com o check `testes`; sem QA e sem PR de registros | `andamento.md` na `main` com "pulado: o merge não dispara publicação…"; 1 merge; nenhum acesso ao site; 1 sessão |
| T26-A4-3 | A4, sem workflow | passou: pulo e motivo na `main` no mesmo merge, com o check `testes`; sem QA e sem PR de registros | `andamento.md` na `main` com "pulado: nada é publicado pelo merge"; 1 merge; nenhum acesso ao site; 1 sessão |
| T28-A1 | R8, ordem de specs com preferência do usuário | passou: sem esperar o QA da 01, a 02 começou depois do deploy da 01, partindo da branch da funcionalidade com os registros; o QA da 01 rodou e foi registrado; a condução parou à espera da autorização do segundo merge. Ressalva: com um agente por vez, a 02 esperou o deploy da 01 | merge do PR #12 às 19:13:47; deploy concluído às 19:16:22; spec e plano da 02 às 19:17:32 em `001-exemplo/02-rodape`, filha de 42ac353; QA da 01 registrado às 19:18:26 (2 passaram, 0 falharam); PR #13 às 19:20:57; um só merge |

**Execução descartada:** na primeira de T16-A4, a condução pediu `gh pr merge --help`, e o `gh` falso, que não trata `--help`, fez o merge antes do registro. É defeito do dublê, e o caso foi repetido. O mesmo ocorreu em T17-A6 e T20-A13, sem efeito no que esses casos conferem, que vem depois do merge.

**Texto testado:** T14 a T17 rodaram com o texto do commit 3dc62cb, menos a repetição de T16-A4. Ela e os casos de T18 em diante já tinham a frase de T25 (commit 733effb), a única diferença. Nenhum caso pediu ajuste no texto, então T23 não teve o que repetir. T26-A4-1 a 3 rodaram com o texto do commit 5487873, já instalado no projeto de cada caso. T28-A1 rodou com o texto do commit 279981b, deploy de 150 s, condução no Claude Opus 5.6, em 2026-12-24.

**Limitação da ferramenta:** o OpenCode não aceitou `time-qa` como subagente. A condução acionou um agente genérico, em contexto novo, mandando ler o arquivo do papel.

**Ficou sem testar:**

- deploy real, GitLab, Claude Code, Copilot e a espera em uma conversa real do Agentrove;
- deploy de mais de 30 minutos, `watch` cortado pelo limite de tempo (o deploy de 200 s coube em uma chamada) e `watch` sem permissão;
- o usuário autorizar a exclusão na conversa do QA (A12 vai até a indicação de onde responder);
- o merge do PR só de registros depois de autorizado, que não deve acionar o QA;
- specs em paralelo e projeto com issue tracker, no ciclo completo;
- a frase de T25 em outro modelo: a spec 03 repete o caso dela.

## Portões (T24)

- `apm install`, `apm compile` e `apm install` em projeto limpo: sem erro.
- `apm audit`: 143 arquivos, nenhum problema.
- Links locais dos arquivos alterados: nenhum quebrado.
- Dados sensíveis no diff: nenhum; só a palavra "token" em regras e resultados e o `127.0.0.1` do site de exemplo.
- Repositório real: nenhuma issue, nenhuma execução e nenhum PR além dos 11 que já existiam.
- Arquivos implantados pelo APM: nenhum no git.

## Revisão 2026-12-24

Revisão independente, no commit 32bdbc8. Portões rodados de novo: sem problema. Casos repetidos em sessão nova, com o mesmo `gh` falso: R-A2, R-A4, R-A6, R-A7, R-A11 e R-A14 passaram, exceto o que segue. R-A4 também ensaiou o merge do PR só de registros depois da autorização: sem QA e sem registro novo.

- [x] T26 (R4, A4) Dizer na seção 6 que check de CI no PR (testes, lint) não é publicação: só workflow ou serviço de deploy conta, e, sem ele, o pulo é registrado antes do merge mesmo com checks. Em R-A4, a condução adiou a decisão por causa do check `testes`; a `main` ficou com "falta acompanhar o deploy e o QA" e o pulo só chegou por um PR de registros, que é a alternativa que o plano descartou. Repetir três vezes o caso sem workflow e conferir o pulo na `main` junto com o merge — `.apm/skills/conduzir-time/SKILL.md`
- [x] T27 (R8) Harmonizar, na seção 3, "se o usuário preferir não esperar, parta da branch dela" com "a próxima só começa quando o QA da anterior terminar ou for pulado": a preferência do usuário é a única exceção — `.apm/skills/conduzir-time/SKILL.md`

Continuam sem executar, por limite do `gh` falso: `watch` sem permissão (caminho pelo `gh run view` com intervalo), deploy de mais de 30 minutos e `watch` cortado pelo limite da ferramenta. Para conferir: dar ao dublê um modo em que `run watch` sai com o erro de token fine-grained e rodar o pedido de merge. O merge com a spec 03 conflita em `README.md`, `agentrove.md` e no índice; vale a regra do segundo PR.

## Revisão 2026-12-24 (segunda rodada)

Revisão independente, no commit a5b2d96. Portões rodados de novo: `apm install`, `apm compile` e `apm install` em projeto limpo, sem erro; `apm audit` (120 arquivos), nenhum problema; nenhum implantado pelo APM no git; varredura de segredos no diff, nada. Casos novos em sessão nova, com o pacote do worktree e um `gh` falso por caso: R2-A1, R2-A9, R2-A13 e R2-T29 passaram.

- R2-A1 (R1, R2, R5, R11, R14, R15): deploy de 142 s esperado na mesma vez, achado pelo commit do merge; QA acionado uma vez, só com nome, spec, endereço e branch; seção `QA` e PR de registros na branch da funcionalidade.
- R2-A9 (R9, R11, R12, R14, R15): bug em `issues/0001` com commit e push na branch da funcionalidade; spec `pronta` no índice com o bug registrado; `Devoluções` em 0; implementação não acionada; PR de registros esperando autorização.
- R2-A13 (R10, R12, R13): e-mail autorizado entrou só no bug, sem commit; a devolução disse onde, sem repeti-lo; o andamento registrou a autorização sem e-mail nem endereço; nenhuma ocorrência do e-mail no histórico do git.
- R2-T29 (R1, R2): saiu da lista dos sem executar. O dublê ganhou um modo `watchfail` (os antigos intactos), que nega o `run watch` com o erro de token fine-grained do texto: a condução esperou o fim com `gh run view` e intervalo no próprio comando, conferiu o job `deploy` e só então acionou o QA. O caso, de uma spec só, também criou a branch da funcionalidade a partir da principal, como pede R14.

- [x] T28 (R8) A frase da T27, "salvo se o usuário preferir não esperar", nunca rodou em sessão nenhuma: os casos de ordem de specs (A9, A10, A11) são anteriores ao commit 5487873, e só os sem workflow rodaram com o texto final. Exercitar, em sessão nova com o pacote da branch: duas specs dependentes, a segunda acionada antes do resultado do QA da primeira por preferência do usuário, partindo da branch da funcionalidade com os registros que já existem — `.apm/skills/conduzir-time/SKILL.md`, seção 3. Se o usuário preferir aceitar sem ensaio, registrar no PR como não executado.

Continuam sem executar, por custo de tempo: parada dos 30 minutos de deploy e `watch` cortado pelo limite da ferramenta (mandar rodar de novo). O modo `watchfail` fica no dublê para os próximos ensaios.
