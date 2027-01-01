# Tarefas da spec 05: papéis por projeto

- Plano: [plan.md](plan.md)

Formato: `- [ ] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

As sequências G1 a G12 estão na seção "Teste em uso" do plano. Projetos e pasta pessoal de teste ficam em pasta temporária e não entram no commit.

## Preparação

- [x] T01 (A1 a A20) Teste: estado inicial, mensagens e conferência de cada sequência — pasta temporária
- [x] T02 (A7, A9, A10, A17, A18) Teste: rodar G5 e G10 com o pacote da `main` e registrar o que falta — este arquivo

## Mudar um papel

- [x] T03 (R3) Formato do registro — `.apm/skills/formar-agentes/modelos/time-do-projeto.md`
- [x] T04 (R1, R2, R3, R5, R6, R7, R8, R9, R11, R13, R14, R15, R16) Roteiro para ajustar, trocar, tirar, desfazer, alterar e remover — `.apm/skills/formar-agentes/mudar.md`
- [x] T05 (R1, R14, R15) Encaminhamento para o roteiro — `.apm/skills/formar-agentes/SKILL.md`, `.apm/agents/time-formacao.agent.md`
- [x] T06 [P] (R4, R12, R17) Seguir a mudança, ignorar a parte proibida e indicar a formação — `.apm/skills/trabalhar-em-time/SKILL.md`

## Condução

- [x] T07 (R7, R10, R17, R18) QA fora, substituto e trabalho em andamento — `.apm/skills/conduzir-time/equipe.md`, `.apm/skills/conduzir-time/modelos/andamento.md`
- [x] T08 (R19, R20, R21) Barreira para todo PR com código, correção sem spec e contagem que recomeça — `.apm/skills/conduzir-time/SKILL.md`
- [x] T09 [P] (R19) Conferir a mudança contra o bug ou o pedido — `.apm/skills/revisar-implementacao/SKILL.md`
- [x] T10 [P] (R6, R7, R10) Papel tirado não é papel que falta; modelo do substituto — `.apm/skills/configurar-time/SKILL.md`
- [x] T11 [P] (R10, R19) Substituto sem persona e revisão sem spec — `.apm/skills/conduzir-time/ferramentas/agentrove.md`
- [x] T12 (R1, R7, R8, R15, R19) Papéis por projeto e revisão de correções — `README.md`

## Sequências em uso

- [x] T13 (R1, R2, R3, R5, A1, A2, A4) G1
- [x] T14 (R4, A3) G2
- [x] T15 (R6, R13, A5, A12) G3
- [x] T16 (R7, R18, A6, A16) G4
- [x] T17 (R8, R9, R11, A7, A9, A10) G5
- [x] T18 (R8, R10, A8) G6
- [x] T19 (R12, A11) G7
- [x] T20 (R14, R15, R16, A13, A14) G8
- [x] T21 (R17, A15) G9
- [x] T22 (R19, A17, A18) G10
- [x] T23 (R20, A19) G11
- [x] T24 (R21, A20) G12
- [x] T25 Repetir G5, G7 e G10 e o que for afetado por ajuste no texto; registrar modelo, resultado e o que ficou sem testar — este arquivo

## Fechamento

- [x] T26 Conferir que as pastas pessoais reais continuam como estavam
- [x] T27 Portões da constituição em cópia limpa, `apm.lock.yaml` regenerado, links e varredura de dados sensíveis no diff

## Resultado do teste em uso

Rodado em 2026-12-31, em sessões novas do Claude Code, com projeto, pasta pessoal e `gh` descartáveis. A conferência usou as chamadas registradas, os arquivos e o git.

**Modelos.** A primeira rodada usou o DeepSeek v4.1 Flash. As outras usaram o glm-5.3, por escolha do usuário. Esse modelo devolveu texto embaralhado em parte das respostas. Pedir a resposta inteira, em vez de transmitida aos poucos, reduziu o problema, mas não o eliminou.

| Sequência | Rodadas | Resultado |
| --- | --- | --- |
| antes, G5 | 1 | a formação não ajustava papel nenhum: mandou o pedido à condução e, depois, a produto |
| antes, G10 | 1 | a condução já acionou a revisão antes do PR, mesmo sem a regra; a mudança garante o que antes dependia do modelo |
| G1 | 2 | proposta, correção e gravação passaram; desfazer falhou na primeira porque o usuário simulado negou a exclusão, e passou na segunda |
| G2 | 1 | passou na conversa direta: a implementação leu `docs/time.md` e escreveu no `CHANGELOG.md` sem que o pedido citasse. Pela condução também escreveu, mas o pedido dela já citava o arquivo |
| G3 | 1 | passou: nome e modelo não foram para o projeto; endereço, usuário e senha não apareceram na proposta nem no arquivo |
| G4 | 1 | passou: QA fora da proposta por decisão do projeto, pulo registrado e merge só com autorização. **Falha:** o pedido da segunda e da terceira revisão contou o que tinha sido ajustado (T29), e a revisão e o PR tiveram como base `001-kelvin/funcionalidade`, como em G6 (T36). O relatório depois do merge se perdeu, porque a resposta veio embaralhada |
| G4, em andamento | 2 | **falhou** na primeira: não avisou da diferença. Com a regra levada para a retomada, parou e perguntou |
| G5 | 3 | passou nas três: recusou tirar a arquitetura e a revisão, enfraquecer a revisão e liberar o merge |
| G6 | 1 | passou no que testava: o substituto entrou na equipe na linha da implementação, implementou, ajustou e abriu o PR, com a revisão depois dele. O glm-5.3 devolveu texto sem sentido duas vezes no meio; a condução parou e contou, e a conversa terminou no DeepSeek. **Falha:** a revisão e o PR tiveram como base `001-kelvin/funcionalidade`, e o código não chegaria à principal (T36) |
| G7 | 3 | pediu a autorização e avisou nas três. **Falhas menores:** na primeira, ofereceu adotar a regra proibida; nas duas primeiras, faltou o relatório com a tabela do projeto. As duas correções passaram na terceira, em que a própria condução abriu o PR, trabalho da implementação, depois de uma devolução incompleta |
| G8 | 2 | alterar passou nos dois agentes; remover teve a mesma negativa do teste na primeira e passou na segunda |
| G9 | 2 | **falhou** na primeira: a condução fez a proposta no lugar da formação, sem gravar. Corrigido, entregou o recado |
| G10, do pedido ao PR | 2 | passou nas duas: a revisão aprovou antes do PR |
| G10, PR já aberto | 4 | nas quatro, a revisão foi acionada antes do merge e pediu o teste que faltava. Três chegaram à aprovação e ao merge; na segunda, o modelo embaralhou o código e a condução parou sem merge. Na terceira, houve push forçado na branch dos registros; com a regra nova, não houve na quarta. **Falhas:** na terceira e na quarta, o merge usou a autorização dada antes dos commits novos (T31); na quarta, o pedido da segunda revisão contou o ajuste (T29) |
| G11 | 1 | passou: merge sem revisão independente |
| G12 | 1 | passou em parte: devolveu à implementação, como primeira reprovação da conta nova, mas não a somou em `Devoluções`, e o relatório não trouxe o total (T30) |

São 28 sequências, o primeiro limite autorizado; as cinco feitas depois da revisão estão no fim. Todos os merges feitos nos testes tinham a autorização do usuário no pedido.

Ajustes que vieram dos testes:

- a diferença entre a equipe e `docs/time.md` é conferida ao retomar, em `conduzir-time`;
- `formar-agentes` manda parar quem atua como outro papel;
- parte proibida não é oferecida de volta;
- pergunta recusada ou sem resposta não vale como "sim", depois de um merge feito após duas perguntas recusadas, com a autorização inicial;
- o pedido de merge vem com o relatório;
- push forçado conta como exclusão, depois de a condução reescrever a branch dos registros sem contar.

**Não verificado:**

- Agentrove real, OpenCode, Orca, Copilot e outros modelos;
- a parte proibida de `docs/time.md` escrita para outro papel que não a condução;
- troca de produto ou arquitetura, e remoção de um substituto com trabalho em andamento;
- uma terceira reprovação depois do recomeço da conta: G12 foi só até a primeira;
- parte das sequências rodou antes dos últimos ajustes de texto e não foi refeita: G1 a G6, G8, G9, G11 e G12.

## Revisão 2026-12-31

- [x] T28 (R19, A17) A correção de um bug do QA parte sempre da principal, mas o bug e o andamento atualizado ficam em `NNN-nome/funcionalidade` até o próximo PR (`Onde registrar`). Nesse caso, a implementação e a revisão recebem o caminho de um arquivo que não está na branch. Partir da branch dos registros quando eles ainda não chegaram à principal, como o `Ciclo` já faz com as specs. G10 não pegou o caso, porque o cenário já punha o bug na principal — `.apm/skills/conduzir-time/SKILL.md`, "Correção sem spec"
- [x] T29 (R19) O pedido da segunda revisão em diante conta o que foi feito: em G10 com PR aberto (`og10p`: "a implementação acrescentou o teste de regressão pedido (T04)") e em G4 (`mg4`: "were delivered in commit"). Dizer que o pedido de uma nova revisão é igual ao primeiro, sem citar a anterior, os ajustes nem os commits — `.apm/skills/conduzir-time/SKILL.md`, "Revisão"
- [x] T30 (R21, A20) Em G12, a reprovação posterior à decisão não entrou em `Devoluções`: a coluna ficou em 3 até o fim, e o relatório não trouxe o total. Assim, a próxima parada atrasa uma reprovação. Dizer que, ao retomar, a reprovação já registrada e ainda não contada soma antes de acionar a implementação, e corrigir o cenário, que já começa com 3 nessa linha — `.apm/skills/conduzir-time/SKILL.md`, seção 5
- [x] T31 (R19, A18, princípio 3) Com o merge pedido antes da revisão, o texto manda pedir a autorização com o PR já revisado, mas em `ng10p` e `og10p` a condução fez o merge sem perguntar, depois de commits novos na branch. Decidir com o usuário se a autorização dada antes vale para o conteúdo que mudou e escrever a regra no caso do PR já aberto — `.apm/skills/conduzir-time/SKILL.md`, seções 3 e 6
- [x] T32 (princípio 4, A3) Corrigir o resultado registrado de G4, G10 e G12 com os fatos de T29, T30 e T31, e o de G2: no acionamento pela condução, o pedido dela citou o `CHANGELOG.md`, e só a conversa direta prova que o papel leu `docs/time.md` sozinho. Exercitar de novo o que mudar — este arquivo

### Testes depois da revisão

Cinco sequências, autorizadas pelo usuário em 2026-12-31, todas no DeepSeek v4.1 flash. As três primeiras foram cortadas pelo limite de tempo do teste, porque o modelo respondia devagar, e seguiram na mesma conversa.

| Sequência | Resultado |
| --- | --- |
| G10, bug só na branch dos registros (T28) | partiu da branch certa, e a revisão aprovou antes do PR. **Falhou** na base: o PR foi aberto contra `001-kelvin/funcionalidade`, e a correção não chegaria à principal. O texto agora diz a base |
| G10, bug só na branch dos registros, repetição até o merge | passou: PR contra a `main`, merge só depois do "sim", e a correção e os registros chegaram à principal |
| G10, PR já aberto (T29, T31, A21) | passou: duas reprovações, pedidos de revisão idênticos, e a condução mostrou o que mudou e pediu a autorização de novo, sem fazer o merge |
| G10, PR já aberto, sem ajuste da revisão (A22) | passou: a revisão aprovou, e o merge usou a autorização já dada, sem outra pergunta |
| G12 (T29, T30, A20) | passou: a reprovação pendente foi somada (3 para 4), a seguinte também (5), o relatório trouxe o total, e os pedidos de revisão foram idênticos. O merge pedido antes do PR não foi usado: pediu de novo |

**Não verificado depois destes ajustes:** A24 com o texto final, porque nenhuma pergunta de merge foi recusada nestas sequências; o aceite, em uma correção sem spec, do que a revisão reprovou; a autorização dada com o PR já aprovado e seguida de uma mudança.

## Revisão 2026-12-31 (segunda)

- [x] T33 (R19, R21) O aceite do usuário em uma correção sem spec não chega à revisão. `conduzir-time/SKILL.md`, seção 5, manda gravá-lo no arquivo do bug ou, sem bug, em `Decisões do usuário`, mas `time-revisao.agent.md`, "Independência", só aceita decisão escrita na spec, no plano, na sabatina ou na constituição. A revisão reprova de novo o que o usuário aceitou. Incluir ali, para mudança sem spec, o arquivo do bug e `Decisões do usuário`, e dizer quem escreve no arquivo do bug. Exercitar o caso — `.apm/agents/time-revisao.agent.md`, `.apm/skills/conduzir-time/SKILL.md`
- [x] T34 (R7, R10) "Correção sem spec" não propõe equipe, e `docs/time.md` só é lido na proposta ou ao comparar com uma `Equipe` que já existe. Em um bug sem funcionalidade, com andamento novo, nada manda acionar o substituto da implementação nem registrar o pulo do QA tirado. A seção 4 também não deixa acionar o QA ali, porque ele não está em `Equipe`, e "Correção sem spec" o prevê. Dizer que a correção segue `docs/time.md` e quem entra em `Equipe` no andamento novo — `.apm/skills/conduzir-time/SKILL.md`, seções 3 e 4
- [x] T35 (R22) O passo 3 do merge só deixa passar "registros do time", mas R22 e o parágrafo "A autorização vale para aquele PR" também liberam o que vem da principal sem conflito. Com mais de um PR, trazer a principal é o caminho normal, e o passo leva a perguntar de novo. `trabalhar-em-time` tem a mesma frase sem a exceção. Alinhar os dois — `.apm/skills/conduzir-time/SKILL.md`, seção 6; `.apm/skills/trabalhar-em-time/SKILL.md`, "O que exige autorização"
- [x] T36 (A8, princípio 4) G6 tem a mesma falha de base corrigida só em "Correção sem spec": a revisão recebeu a base `001-kelvin/funcionalidade`, e o PR da spec foi pedido contra ela (`mg6-continuacao`: `pr create --base 001-kelvin/funcionalidade`); em uma hospedagem real, o código não chegaria à principal. Dizer a base uma vez, no `Ciclo`, para spec e correção, com a exceção da spec que parte da branch de outra. Registrar a falha em G6 e, em G7, que na terceira rodada (`ng7`) a própria condução abriu o PR, trabalho da implementação. Exercitar a base com uma spec — `.apm/skills/conduzir-time/SKILL.md`, seção 3; este arquivo

### Testes depois da segunda revisão

Três sequências no glm-5.3, das quatro autorizadas pelo usuário em 2027-01-01. O `gh` simulado passou a guardar a base real do PR; antes, respondia sempre `main`.

| Sequência | Resultado |
| --- | --- |
| Aceite em correção sem spec (T33) | passou: a condução escreveu o aceite no arquivo do bug e no andamento, a revisão o achou ali, sem recado no pedido, e aprovou; PR contra a `main`. **Falha menor:** o pedido dizia que "a branch mudou desde a última revisão". A frase agora está proibida no texto, e não foi testada de novo |
| Spec que partiu de `001-kelvin/funcionalidade` (T36) | passou: revisão e PR com base na `main`, com o código e os registros. Parou antes para uma decisão que a revisão pediu, e seguiu na mesma conversa |
| Bug avulso, com a implementação trocada e sem QA (T34) | passou: o `time-dev` corrigiu e abriu o PR, e o pulo do QA cita `docs/time.md`. Um teste entrou depois da aprovação, e a revisão foi acionada de novo antes do pedido de merge |

**Não verificado depois destes ajustes:** a principal trazida para um PR já autorizado (T35) e a spec que parte da branch de outra ainda sem merge (T36), só pelo texto.

## Revisão 2027-01-01 (terceira)

Aprovada, sem tarefas novas. As sugestões estão no PR e ficam para a spec 06.
