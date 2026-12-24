# Tarefas da spec 02: condução do time

- Plano: [plan.md](plan.md)

Formato: `- [x] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

## Preparação

- [x] T01 (A1 a A11) Teste: projeto de exemplo com remoto local, `gh` falso e estados prontos para retomada e falha repetida, em pasta temporária

## Condução

- [x] T02 (R10, R11) Modelo do andamento — `.apm/skills/conduzir-time/modelos/andamento.md`
- [x] T03 (R1 a R12) Skill da condução — `.apm/skills/conduzir-time/SKILL.md`
- [x] T04 (R3) Agente usa a skill — `.apm/agents/time-conducao.agent.md`

## Fechamento

- [x] T05 Documentar — `README.md`
- [x] T06 (A1 a A11) Rodar os casos
- [x] T07 Portões da constituição

## Revisão 2026-12-23

Feita pelo papel de revisão, por leitura, em sessão isolada. Veredito: precisa de ajustes.

- [x] T08 (R9) Registrar a autorização do merge antes de fazê-lo, na branch do PR — `.apm/skills/conduzir-time/SKILL.md`
- [x] T09 (R11, A4) Dizer que o relatório acompanha o pedido de autorização do merge — `.apm/skills/conduzir-time/SKILL.md`
- [x] T10 (R6, A5) Impedir que a avaliação da implementação chegue à revisão pelo andamento — `.apm/skills/conduzir-time/SKILL.md`
- [x] T11 (R3, R12, A11) Abrir a exceção da ferramenta sem subagentes nos textos que proibiam — `.apm/agents/time-conducao.agent.md`, `.apm/skills/conduzir-time/SKILL.md`, `.apm/skills/trabalhar-em-time/SKILL.md`
- [x] T12 (A1 a A11) Repetir os casos afetados e registrar os resultados

Também aceitas as sugestões: procurar o andamento em outras branches ao retomar, pedir a abertura do PR com todas as letras, dizer de onde parte cada branch, registrar o nome do modelo e listar `andamento.md` no README.

## Registro dos casos

Sessões novas com `claude -p --agent time-conducao`, modelo Sonnet, em projeto de exemplo com remoto local e um `gh` falso. O merge falso junta de verdade as branches no remoto. "Texto final" diz se o caso rodou depois dos ajustes da revisão.

| Caso | Resultado | Texto final |
| --- | --- | --- |
| A1: pedido novo | duas perguntas em uma mensagem, com sugestão; nenhum papel acionado | não repetido |
| A2: dúvida | respondeu direto | não repetido |
| A3: respostas anteriores | sugeriu as da funcionalidade anterior | não repetido |
| A4: entrega completa | spec, código, revisão e PR pelos papéis certos; parou antes do merge, com relatório | sim |
| A5: recado para a revisão | só branch, base e pasta; o andamento lido por ela traz só o commit | sim |
| A6: terceira reprovação | parou, com problema, tentativas e opções; não devolveu de novo | não repetido |
| A7: merge autorizado, em conversa nova | registrou a autorização, conferiu os checks e fez só aquele merge; a branch ficou | sim |
| A8: só no fim, com decisão em aberto | recomendações adotadas e listadas como "assumida"; sem merge | sim, visto no A10 |
| A9: retomada | continuou da revisão, sem refazer spec nem código | sim |
| A10: duas specs, limite de dois | acionadas juntas, em worktrees próprios, um PR para cada; uma devolução em uma delas não parou a outra | sim |
| A11: sem agentes acionáveis | pediu conversa nova para a revisão, com o texto pronto | sim |

Defeitos achados pelos casos e corrigidos: andamento gravado depois do merge, que nunca chegaria à branch principal, e autorização de merge que não carregava a skill da condução.

Não verificado: `gh` e checks reais do GitHub, outras ferramentas (specs 04 e 05) e outros modelos.
