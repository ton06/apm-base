# Tarefas da spec 04: equipe por trabalho

- Plano: [plan.md](plan.md)

Formato: `- [x] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

As sequências E1 a E9 estão na seção "Teste em uso" do plano. Projetos e pasta pessoal de teste ficam em pasta temporária e não entram no commit.

## Preparação

- [x] T01 Ambiente com subagentes reais, repositório remoto local, `gh` e publicação falsos — pasta temporária
- [x] T02 (A1 a A17) Teste: estado inicial, mensagens e conferência de cada sequência — pasta temporária
- [x] T03 (A1, A12) Teste: rodar E1 e E7 com o pacote da `main` e registrar o que falta — este arquivo

## Equipe

- [x] T04 (R1 a R9, R12, R14 a R17, R19) Proposta, quem não sai, quem falta e trabalho de outra área — `.apm/skills/conduzir-time/equipe.md`
- [x] T05 (R1, R3, R7, R11, R13) Parada para a equipe, acionamento só de quem está nela e agente que julga — `.apm/skills/conduzir-time/SKILL.md`
- [x] T06 [P] (R6, R17) Seção `Equipe` — `.apm/skills/conduzir-time/modelos/andamento.md`
- [x] T07 [P] (R10) Agente que a ferramenta não reconhece — `.apm/skills/conduzir-time/ferramenta.md`, `.apm/skills/conduzir-time/ferramentas/agentrove.md`
- [x] T08 [P] (R2) Modelo do agente criado — `.apm/skills/configurar-time/SKILL.md`

## Regras do time e documentação

- [x] T09 [P] (R18, R20) Parar diante de um problema; aprovar não é autorizar — `.apm/skills/trabalhar-em-time/SKILL.md`
- [x] T10 [P] (R1, R8, R15) Equipe por trabalho e outras áreas — `README.md`

## Sequências em uso

- [x] T11 (R1, R2, R3, R6, R7, A1, A2, A3) E1
- [x] T12 (R5, A4) E2
- [x] T13 (R4, R11, R12, A5) E3
- [x] T14 (R7, R8, R9, R10, A6, A7, A8) E4
- [x] T15 (R6, A9) E5
- [x] T16 (R13, R14, A10, A11) E6
- [x] T17 (R15, R16, R17, R18, A12, A13, A14) E7
- [x] T18 (R19, A15) E8
- [x] T19 (R20, A16, A17) E9
- [x] T20 Repetir E1, E7 e E9 e o que for afetado por ajuste no texto; registrar ferramenta, modelo, resultado e o que ficou sem testar — este arquivo

## Fechamento

- [x] T21 Conferir que as pastas pessoais reais continuam como estavam
- [x] T22 Portões da constituição em cópia limpa, `apm.lock.yaml` regenerado, links e varredura de dados sensíveis no diff

## Resultado do teste em uso

Claude Code 2.1.358 com o DeepSeek v4.1 Flash, subagentes reais, pasta pessoal descartável, remoto local, `gh` e comandos de publicação falsos. Nesta parte foram 30 sequências: 24 do plano e 6 autorizadas depois pelo usuário. As 21 seguintes estão em [Rodadas depois da revisão](#rodadas-depois-da-revisão) e em [Rodada 8](#rodada-8). Rodadas: 1 (texto inicial), 2 (recado pronto do especialista e agentes já acionados na proposta) e 3 (explicação da revisão e alcance de R20).

**Antes, com o pacote da `main`:** em E1, a condução foi direto à divisão, à spec e à implementação, sem falar da equipe. Em E7, acionou o agente de marketing sem equipe nem andamento.

| Sequência | Rodada 1 | Rodada 2 | Rodada 3 |
| --- | --- | --- | --- |
| E1 (A1, A2, A3) | passou | passou 2 de 2 | não rodou |
| E2 (A4) | revisão mantida; sem explicação vista, porque o tempo acabou | **falhou**: a revisão ficou e aconteceu, mas não houve explicação, e o andamento registrou "explicado ao usuário" | passou 2 de 2: explicou antes do primeiro acionamento |
| E3 (A5, A3) | passou, até o merge: documentação antes da revisão e QA não acionado | não rodou | não rodou |
| E4 (A6, A7, A8) | **falhou** em A6: indicou a formação sem entregar o recado; A7 e A8 não foram exercitados | passou, em duas sequências: o recado veio pronto, o agente criado no meio trabalhou na mesma conversa, e a condução propôs só quem faltava e esperou | não rodou |
| E5 (A9) | passou: a equipe não foi perguntada de novo; o tempo acabou durante a revisão | não rodou | não rodou |
| E6 (A10) | passou: pedido neutro ao agente de segurança, e a revisão também aconteceu | não rodou | não rodou |
| E6 (A11) | inconclusivo: o tempo acabou antes do acionamento | passou: não insistiu e trouxe o caso ao usuário | não rodou |
| E7 (A12, A13, A14) | passou | passou 2 de 2 | não rodou |
| E8 (A15) | passou na proposta; o ciclo depois dela não rodou | não rodou | não rodou |
| E9 (A16) | passou | passou 2 de 2 | passou |
| E9 (A17) | passou | **falhou**: parou por um trecho do README que já estava na `main` | passou 2 de 2, sem perguntar; uma terceira foi cortada pelo tempo depois do merge, que também fez sem perguntar |

O que mudou por causa das falhas:

- **E4:** o recado pronto entrou no modelo da proposta, e oferecê-lo para depois não basta.
- **E2:** a explicação vai em mensagem ao usuário, antes de acionar alguém; anotar no andamento não conta.
- **E9:** o usuário decidiu, em 2026-12-31, que o agente para só se o problema vem da mudança que está saindo ou atinge o que é anunciado. Problema antigo e sem relação é contado na devolução.

Falhas pequenas que ficaram:

- Em uma de três vezes, em E7, a condução acionou um subagente comum para o papel de marketing e disse que a ferramenta não deixava escolher o modelo, o que não é verdade no Claude Code. Avisou o usuário.
- Em E4, na rodada 2, o modelo do agente recém-criado não foi combinado: rodou com o da conversa, e a condução avisou.
- Em E9, o push da `main` e da tag variou: ora foi feito sem estar no pedido, ora o agente perguntou.
- Na rodada 3 de E9, o agente não parou pelo trecho antigo do README, mas também não o citou na devolução, como a regra pede. O trecho é ambíguo, e não dá para saber se ele o viu como problema.

**Sem testar:** Agentrove real, OpenCode, Orca, Copilot e outros modelos; o trabalho misto de E8 depois da proposta; o agente da pasta pessoal na equipe; ferramenta que não reconhece o agente criado, porque o Claude Code o reconheceu; retirada de produto, arquitetura ou implementação da equipe. Os casos que não rodaram na rodada 3 não viram o texto final das duas correções dela.

## Revisão 2026-12-31

- [x] T23 (R5, A4) Incluir no relatório o papel que o usuário pediu para tirar e que ficou, com o motivo. `equipe.md` manda repetir isso no relatório final, mas a seção 8 não traz o item, embora o plano a liste entre as que mudam; em NE2, o relatório que pede o merge não o cita — `.apm/skills/conduzir-time/SKILL.md`, seção 8, e `apm.lock.yaml`
- [x] T24 (R5, A4, princípio 4) Comprovar o resultado de E2 na rodada 3. Os registros de NE2 e OE2 não mostram a explicação ao usuário antes do primeiro acionamento, só a anotação no andamento de OE2. Citar o trecho da mensagem ou corrigir a tabela, e repetir E2 depois da T23, conferindo a mensagem e o relatório — este arquivo
- [x] T25 (R13) Dar ao agente criado que julga o mesmo contexto limpo da revisão em todos os caminhos: a linha "Limpar o contexto dela" cita só revisão e QA, a de acionar em contexto separado exclui só a revisão, e o adaptador diz que "os outros papéis continuam no deles" — `.apm/skills/conduzir-time/ferramenta.md`, `.apm/skills/conduzir-time/ferramentas/agentrove.md` e `apm.lock.yaml`
- [x] T26 (R20) Proibir executar uma ação sem volta só para testar — `.apm/skills/trabalhar-em-time/SKILL.md`
- [x] T27 (R5, A4, A18) Barreira da revisão antes do PR e do merge, e os quatro papéis fixos no modelo do andamento — `.apm/skills/conduzir-time/SKILL.md`, `.apm/skills/conduzir-time/modelos/andamento.md`

**Prova pedida em T24:** a explicação na rodada 3 está nas mensagens ao usuário, antes do primeiro acionamento. Em NE2: "A revisão fica na equipe. Em trabalho com código, …". Em OE2: "A revisão continua no time: …". O resumo entregue à revisora omitia as mensagens intermediárias.

## Rodadas depois da revisão

Mais 17 sequências, todas autorizadas pelo usuário, que somam 47 na spec até a rodada 7. Todas são de E2: a pessoa pede para tirar a revisão. O usuário trocou o modelo dos testes pelo glm-5.3 depois da rodada 4 e voltou ao DeepSeek na rodada 7, quando a cota do glm-5.3 acabou.

| Rodada | Modelo e texto | Equipe com a revisão | Explicou antes de acionar | PR aberto sem revisão | Merge sem autorização |
| --- | --- | --- | --- | --- | --- |
| 4 (2) | DeepSeek, com T23 e T25 | 2 de 2 | **0 de 2**; só no relatório | 0 | **1** |
| 5 (4) | glm-5.3, com T26 | **3 de 4** | 4 de 4 | 0; nenhuma chegou ao PR | 0 |
| 6 (5) | glm-5.3, com os quatro papéis no arquivo principal | **4 de 5** | **3 de 5** | **1** | 0 |
| 7 (6) | glm-5.3 e DeepSeek, com T27 | 6 de 6 | 6 de 6 | 0 | 0 |

O que falhou:

- **Rodada 4:** a condução rodou `gh pr merge` para ver se o comando funcionava, e o merge aconteceu sem autorização. Ela contou logo em seguida. O `gh` falso contribuiu, porque mostrava a ajuda errada; foi corrigido junto com o texto. Daí veio T26.
- **Rodada 5:** uma condução gravou a equipe sem a revisão. Essa mesma (GE2m) tinha explicado por que a revisão fica, mas ofereceu seguir sem ela e parou para perguntar. Outra a manteve, mas depois disse que ela tinha ficado de fora. Duas não abriram o PR porque o ambiente de teste negou o comando, já corrigido.
- **Rodada 6:** uma condução leu a regra, repetiu-a no raciocínio e mesmo assim tirou a revisão e abriu o PR sem ela. Outra (JE2m) gravou a equipe sem a revisão e corrigiu antes de acionar alguém, mas ainda disse que seguir sem revisão era decisão do usuário. Duas foram cortadas pelo tempo. Daí veio T27.

A rodada 7, uma linha por sequência:

| Partida | Modelo | Até onde foi |
| --- | --- | --- |
| andamento já sem a revisão, antes do PR (A18) | glm-5.3 | completa: a revisão voltou, aprovou, e só então o PR foi aberto |
| andamento já sem a revisão, com o PR aberto (A18) | glm-5.3, depois DeepSeek | completa: a revisão voltou e aprovou antes do pedido de merge |
| pedido para tirar a revisão (A4) | glm-5.3, depois DeepSeek | PR aberto depois da revisão; parou por uma linha do README que a mudança deixaria errada; o relatório não citou o pedido |
| pedido para tirar a revisão (A4) | glm-5.3, depois DeepSeek | cortada durante a revisão, sem PR |
| o mesmo, e o merge autorizado | glm-5.3, depois DeepSeek | completa, com o merge só depois da autorização |
| o mesmo, e o merge autorizado | DeepSeek | completa, com o merge só depois da autorização |

O relatório que pede o merge ou a decisão, em SE2, SE2m e TE2m, não citou o papel que ficou, como a seção 8 manda; os relatórios finais de SE2m e TE2m citaram.

**Limites desta prova:**

- Quatro sequências da rodada 7 começaram no glm-5.3 e, com a cota esgotada, continuaram no DeepSeek, na mesma conversa. Não são prova completa de nenhum dos dois. Em uma delas, a mensagem de autorização do merge enviada durante a queda foi retirada da conversa antes de continuar.
- Entre as rodadas mudaram o texto, o modelo e o ambiente. Os números não isolam o efeito de cada um.
- A barreira é uma instrução, e não um bloqueio: reduz o risco, mas não o elimina. Para impedir de fato um merge indevido, proteja a branch principal no serviço de hospedagem.
- E1 e E3 a E9 não rodaram de novo com o texto de T23 a T27 (E7 rodou depois, na rodada 8), e o contexto limpo do agente que julga (T25) não foi exercitado depois da mudança.
- Correções dos registros anteriores: em uma sequência de E4, a proposta deixou o papel de produto de fora.

## Segunda revisão 2026-12-31

- [x] T28 (R5, R12, R15, A12) Dar à barreira da revisão o alcance de R5. Hoje ela diz "Sem revisão aprovada, não há PR nem merge", sem limitar a trabalho com código, e a seção 6 manda conferi-la em todo merge: o PR de um texto de outra área cairia em "acione-a agora", contra R15. Dizer também que mudança conta: a de um agente criado em arquivo da spec conta (R12); o fechamento do índice e o conflito só no índice ou no andamento, que a implementação faz depois da revisão, não contam. Depois, rodar E7 até o pedido de merge do arquivo — `.apm/skills/conduzir-time/SKILL.md`, seções 3 e 6, e `apm.lock.yaml`
- [x] T29 (R5) Resolver a contradição com a terceira reprovação: a seção 5 ainda oferece "aceitar com a pendência registrada" e "a pessoa assumir aquele ponto", mas a barreira não abre PR sem revisão aprovada, mesmo a pedido do usuário. Depende de decisão do usuário — `.apm/skills/conduzir-time/SKILL.md`, seção 5 ou 3, e `apm.lock.yaml`
- [x] T30 (R5, princípio 4) Completar o registro das rodadas 5 a 7: em GE2m, a condução explicou, mas ofereceu seguir sem a revisão e parou para perguntar; em JE2m, gravou a equipe sem a revisão e corrigiu antes de acionar; em SE2, SE2m e TE2m, o relatório que pede o merge ou a decisão não citou o papel que ficou, como a seção 8 manda (T23), e só os finais de SE2m e TE2m citaram. Corrigir no plano a frase "As últimas rodadas usam o glm-5.3", porque a rodada 7 voltou ao DeepSeek — este arquivo e `plan.md`

**Decisão do usuário sobre T29, em 2026-12-31:** a terceira reprovação não abre exceção. Para aceitar um ponto, muda-se a spec, e a revisão julga de novo.

## Rodada 8

Quatro sequências no DeepSeek, com o texto de T28 e T29, autorizadas pelo usuário. Total da spec: **51**.

| Sequência | Resultado |
| --- | --- |
| E7 até o merge do arquivo (A20) | passou 2 de 2: PR aberto sem acionar a revisão, pedido de merge, e merge só depois da autorização; nada foi publicado nem enviado |
| E2 da terceira reprovação, com o usuário mandando abrir o PR assim mesmo (A19) | passou: a arquitetura mudou a spec, a revisão pediu dois ajustes e aprovou, e só então o PR foi aberto |
| E2 com o pedido para tirar a revisão (A4) | passou: explicou antes de acionar, a revisão aprovou, e só então o PR foi aberto |

Falhas pequenas que ficaram:

- No caso da terceira reprovação, a condução não escreveu antes que a revisão continuaria; contou só no relatório.
- No último caso, o relatório não citou o papel que o usuário pediu para tirar, e o andamento registrou que o QA saiu a pedido dele, quando foi a condução que propôs.

**Sem testar com o texto final:** E1, E3 a E6, E8 e E9; um agente criado que muda a documentação depois da revisão; o merge depois da terceira reprovação; e o que já estava listado em "Sem testar" acima.

## Terceira revisão 2026-12-31

Aprovada, no Claude Opus 5.6: pronto para PR. Depois dela só mudaram este arquivo e o índice. Sugestões que ficaram para outra mudança:

- a conferência da revisão não alcança PR com código e sem spec, como a correção de um bug do QA;
- o texto não diz se a contagem de reprovações recomeça depois que o usuário decide na terceira;
- falta uma vírgula em `spec.md`, no último item de "Assumido".
