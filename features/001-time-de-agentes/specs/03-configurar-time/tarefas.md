# Tarefas da spec 03: configurar o time

- Plano: [plan.md](plan.md)

Formato: `- [x] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

## Preparação

- [x] T01 (A1 a A9) Teste: configurações prontas e pasta pessoal descartável para os casos, em pasta temporária

## Configuração

- [x] T02 (R3, R4) Modelo do arquivo — `.apm/skills/configurar-time/modelos/time.md`
- [x] T03 (R1 a R7, R10) Skill de configuração — `.apm/skills/configurar-time/SKILL.md`

## Uso

- [x] T04 (R1, R6, R8, R9) Condução usa nome e modelo — `.apm/skills/conduzir-time/SKILL.md`, `.apm/agents/time-conducao.agent.md`
- [x] T05 [P] (R8) De onde vem o nome — `.apm/skills/trabalhar-em-time/SKILL.md`

## Fechamento

- [x] T06 Documentar — `README.md`
- [x] T07 (A1 a A9) Rodar os casos e registrar os resultados
- [x] T08 Portões da constituição

## Registro dos casos

Sessões novas com `claude -p --agent time-conducao`, modelo Sonnet, com uma pasta de configuração descartável no lugar da real. O modelo de cada papel foi conferido na transcrição da sessão, e não no relato.

| Caso | Resultado |
| --- | --- |
| A1: primeira vez | antes do ajuste, 1 vez só anunciou a proposta; depois, 4 de 4 trouxeram tabela, perguntas e como responder, sem acionar ninguém |
| A2: aceitar com mudança | gravou nome e modelo pedidos na pasta pessoal; git limpo |
| A3: trocar modelo e nome | só os dois campos citados mudaram |
| A4: nome e modelo no acionamento | revisão pedida em `opus` rodou em Opus, com o nome escolhido; andamento registrou |
| A5: modelo que a ferramenta não oferece | rodou no reserva, avisou e registrou "haiku (reserva)" |
| A6: exceção da funcionalidade | arquitetura rodou no modelo pedido; exceção no andamento e configuração intacta |
| A7: exceção do projeto | valeu no projeto |
| A8: não configurar | quatro acionamentos com nomes sugeridos e modelo da conversa; nada gravado |
| A9: mesmo fornecedor, havendo outro | avisou, sugeriu alternativa e esperou antes de gravar; os modelos de outro fornecedor foram informados no pedido |

Defeitos achados pelos casos e corrigidos: proposta anunciada e não entregue, pasta pessoal deduzida em vez de consultada e gravação pelo terminal, que pede mais permissões.
