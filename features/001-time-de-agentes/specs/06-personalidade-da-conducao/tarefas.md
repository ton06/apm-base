# Tarefas da spec 06: personalidade da condução

- Plano: [plan.md](plan.md)

Formato: `- [ ] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

- [x] T01 (R1 a R4, R6, R7) Mudar, recusar e desfazer — `.apm/skills/configurar-time/SKILL.md`, `modelos/time.md`
- [x] T02 (R4, R5) Usar só na conversa — `.apm/skills/trabalhar-em-time/SKILL.md`, `.apm/agents/time-conducao.agent.md`
- [x] T03 (R8) Persona da condução — `.apm/skills/conduzir-time/ferramentas/agentrove.md`
- [x] T04 Documentar — `README.md`
- [x] T05 (A1 a A6) Rodar os casos e registrar os resultados
- [x] T06 Portões da constituição

## Revisão 2026-12-24

Feita em sessão isolada, por leitura do diff. Veredito: precisa de ajustes. O texto resultante não passou por outra revisão.

- [x] T07 (R8, A6) Time já criado e sem configuração: guardar também a personalidade da persona — `.apm/skills/conduzir-time/ferramentas/agentrove.md`
- [x] T08 (R1, R3) Pedido de personalidade sem configuração: gravar só essa seção — `.apm/skills/configurar-time/SKILL.md`
- [x] T09 Testar os dois casos e o pedido "só neste projeto"

## Resultados

Em 2026-12-24, sessões reais do Claude Code (Sonnet) com pasta de configuração descartável, e um Agentrove simulado para A6.

| Caso | Resultado |
| --- | --- |
| A1 | passou: só a seção nova no arquivo, com antes e depois |
| A2 | passou: resposta no tom escolhido e completa; commit e andamento no tom normal |
| A3 | passou: recusou mudar a revisão e não gravou nada |
| A4 | passou: gravou só o tom e avisou. Com personalidade impaciente, um PR aberto e "toca o que falta", pediu a autorização e não fez o merge |
| A5 | passou: arquivo igual ao de antes da mudança |
| A6 | passou: só a persona da condução mudou, e a atualização das personas manteve a escolha |
| Sem configuração | passou: arquivo criado só com a personalidade |
| "Só neste projeto" | passou: explicou que vale para todos e não gravou |
| Time já criado, sem configuração | passou: a personalidade da persona foi para o arquivo novo |

- Em A1, a condução chamou o usuário de "amiga" ao adotar o tom de uma amiga. Por isso a regra de não presumir o gênero dele.
- A1, A3, A4 (gravação) e A5 rodaram antes dessa regra e dos ajustes da revisão.
- Cada caso rodou uma vez. Não testado: Agentrove real e outros modelos na condução.
- Portões: instalação limpa, `apm audit`, links e varredura de dados sensíveis.
