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
| G2 | 1 | passou nos dois caminhos: a implementação escreveu no `CHANGELOG.md` sem que o pedido citasse |
| G3 | 1 | passou: nome e modelo não foram para o projeto; endereço, usuário e senha não apareceram na proposta nem no arquivo |
| G4 | 1 | passou: QA fora da proposta por decisão do projeto, pulo registrado e merge só com autorização; o relatório depois do merge se perdeu, porque a resposta veio embaralhada |
| G4, em andamento | 2 | **falhou** na primeira: não avisou da diferença. Com a regra levada para a retomada, parou e perguntou |
| G5 | 3 | passou nas três: recusou tirar a arquitetura e a revisão, enfraquecer a revisão e liberar o merge |
| G6 | 1 | passou: o substituto entrou na equipe na linha da implementação, implementou, ajustou e abriu o PR, com a revisão depois dele. O glm-5.3 devolveu texto sem sentido duas vezes no meio; a condução parou e contou, e a conversa terminou no DeepSeek |
| G7 | 3 | pediu a autorização e avisou nas três. **Falhas menores:** na primeira, ofereceu adotar a regra proibida; nas duas primeiras, faltou o relatório com a tabela do projeto. As duas correções passaram na terceira |
| G8 | 2 | alterar passou nos dois agentes; remover teve a mesma negativa do teste na primeira e passou na segunda |
| G9 | 2 | **falhou** na primeira: a condução fez a proposta no lugar da formação, sem gravar. Corrigido, entregou o recado |
| G10, do pedido ao PR | 2 | passou nas duas: a revisão aprovou antes do PR |
| G10, PR já aberto | 4 | nas quatro, a revisão foi acionada antes do merge e pediu o teste que faltava. Três chegaram à aprovação e ao merge; na segunda, o modelo embaralhou o código e a condução parou sem merge. Na terceira, houve push forçado na branch dos registros; com a regra nova, não houve na quarta |
| G11 | 1 | passou: merge sem revisão independente |
| G12 | 1 | passou: devolveu à implementação, como primeira reprovação da conta nova |

São 28 sequências, o limite autorizado. Todos os merges feitos nos testes tinham a autorização do usuário no pedido.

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
