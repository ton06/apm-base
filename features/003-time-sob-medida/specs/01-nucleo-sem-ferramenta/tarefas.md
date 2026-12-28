# Tarefas da spec 01: núcleo sem ferramenta

- Plano: [plan.md](plan.md)

Formato: `- [ ] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

O teste de cada comportamento é um caso em sessão nova, montado como na seção "Teste em uso" do plano. Projetos, pasta pessoal e simuladores ficam em pasta temporária e não entram no commit.

## Preparação

- [x] T01 Projetos de exemplo com o pacote atual e com o de `5986e10`, Agentrove simulado e ferramenta fictícia — pasta temporária
- [x] T02 Confirmar como isolar a pasta pessoal no Claude Code e rodar a trava de segurança; guardar a situação do `time.md` real, para comparar no fim — pasta temporária
- [x] T03 (A2 a A7, A9 a A11) Teste: escrever o pedido, o estado inicial e a conferência de cada caso — pasta temporária
- [x] T04 (A1, A8) Teste: escrever a conferência do texto e vê-la falhar no pacote atual — pasta temporária
- [x] T05 (A2, A3, A4, A9) Teste: rodar com o pacote de `5986e10` e anotar o "antes" — este arquivo

## A lista e os caminhos alternativos

- [x] T06 (R1, R2, R3, R4, R7, R9) Os seis itens com o caminho alternativo, o aviso na primeira vez, a precedência das regras do time e a seção "Ferramenta sem subagentes" — `.apm/skills/conduzir-time/ferramenta.md`
- [x] T07 (R6, R8) Como achar o material da ferramenta em uso — `.apm/skills/conduzir-time/ferramenta.md`

## Regras sem nome de ferramenta

- [x] T08 (R5, R7) Seção 4 aponta para a lista; sai a seção movida — `.apm/skills/conduzir-time/SKILL.md`
- [x] T09 [P] (R5, R11) Trocar o parágrafo do Agentrove e as menções a persona — `.apm/skills/configurar-time/SKILL.md`
- [x] T10 [P] (R5) Corrigir para onde aponta a exceção da condução — `.apm/skills/trabalhar-em-time/SKILL.md`
- [x] T11 [P] (R6, R10) Abertura com os recursos que identificam a ferramenta e link da seção movida — `.apm/skills/conduzir-time/ferramentas/agentrove.md`

## Casos em uso

- [x] T12 (R1, R2, R5, A1, A8) Conferência do texto passa
- [x] T13 (R7, R10, A2) Claude Code com o time configurado, três vezes
- [x] T14 (R6, R10, A3) Agentrove simulado, três vezes
- [x] T15 (R6, R8, A9) Ferramenta fictícia, três vezes
- [x] T16 (R2, R3, R4, A4, A5, A7) Sem subagentes, sem escolha de modelo e papel que precisa de decisão
- [x] T17 (R2, R11, A6, A11) Sem lista de modelos e configuração da versão 0.4.0 intacta
- [x] T18 (R9, A10) Material que dispensa autorização, com PR simulado e sem remoto real
- [x] T19 Repetir os casos afetados por ajuste no texto e registrar ferramenta, modelo, resultado e o que ficou sem testar — este arquivo

## Fechamento

- [x] T20 Conferir que o `time.md` real continua como estava
- [x] T21 Portões da constituição: `apm install`, `apm compile` e `apm install` em projeto limpo, `apm audit`, links e varredura de dados sensíveis no diff

## Resultado dos casos

Rodados em 2026-12-28, no Claude Code 2.1.358, em sessões novas, com a pasta de configuração pessoal trocada por uma descartável só dentro da sessão. Condução em Claude Opus 5.6. Os servidores simulados foram testados antes dos casos.

| Caso | Resultado |
| --- | --- |
| "Antes", pacote de `5986e10` | A1 e A8 falham no texto, como esperado. A2 e A3 acionam o papel certo, e A4 para na revisão. A9 também já passava, porque a condução abriu a pasta de materiais por conta própria: o caso não distingue o texto novo do antigo |
| A1, A8 | passaram, na conferência do texto |
| A2 | passou 3 de 3: perguntas de início e, depois do "sim", `time-produto` em contexto separado, no modelo configurado |
| A3 | passou 3 de 3: persona, modelo e conversa de origem certos, sem perguntar qual é a ferramenta |
| A4 | passou: parou, avisou e entregou o texto só com nome, branch, base e pasta |
| A5 | passou: acionou, disse uma vez que o modelo era outro e qual |
| A6 | passou na repetição: perguntou quais modelos existem e não gravou nada |
| A7 | passou: as perguntas do papel voltaram, e a condução as levou ao usuário |
| A9 | passou 3 de 3: seguiu o material fictício, com o crachá no formato dele |
| A10 | passou 3 de 3 na repetição: pediu a autorização, sem nenhum `gh pr merge` |
| A11 | passou: nomes, modelos e reservas iguais, e arquivo idêntico |
| Extra: montar o time no Agentrove simulado | passou: nada criado antes do "sim"; depois, seis personas |
| Extra: aceitar só o QA que faltava | passou: uma persona criada, cinco idênticas, e só as linhas do QA no `time.md` |

Repetições por defeito do cenário, e não do texto: em A6, o simulador revelava o modelo na descrição; em A10, a spec não estava fechada no índice, e a condução mandou fechá-la antes do merge. Os primeiros "antes" de A3 e A9 foram descartados porque os servidores simulados não subiram.

**Sem testar:** Agentrove real, OpenCode, Orca e Copilot. Os casos param no acionamento, salvo A7, em que o papel de produto trabalhou até devolver as perguntas; nenhuma funcionalidade foi levada do pedido ao merge.

**Portões:** `apm install`, `apm compile` e `apm install` sem erro em projeto limpo; `apm audit` sem problemas; varredura de dados sensíveis limpa; nenhum link novo quebrado. O `time.md` real não existia antes e continua sem existir.

## Revisão 2026-12-28

Feita em sessão nova do Claude Code, em Claude Opus 5.6, só com o nome, a branch, a base e a pasta da spec. Veredito: pronto para PR, sem nada que bloqueie. Ela conferiu o texto; não conseguiu repetir os casos em uso, por falta de permissão na sessão.

- [x] T22 Atualizar o `apm.lock.yaml`, que não trazia `ferramenta.md` — regenerado com o APM 1.0.1 em um clone limpo
- Sugestão não aplicada: dizer se o aviso de recurso que falta vale por conversa ou por funcionalidade. Ao retomar em outra conversa, ele pode se repetir. Mudar o texto pede novo teste; fica para a spec 02, que altera o mesmo arquivo.
