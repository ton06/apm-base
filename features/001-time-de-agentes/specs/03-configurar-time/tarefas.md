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

## Revisão 2026-12-24

Feita pelo papel de revisão, por leitura, em sessão isolada. Veredito: precisa de ajustes.

- [x] T09 (R10, A8) Registrar a recusa de configurar no andamento e consultá-la antes de propor — `.apm/skills/configurar-time/SKILL.md`, `.apm/skills/conduzir-time/SKILL.md`
- [x] T10 (R2) Tirar a lista de modelos do README — `README.md`
- [x] T11 (R3, A7) Testar que outro projeto usa o padrão
- [x] T12 (R8, R10) Testar modelo e reserva indisponíveis e a retomada depois da recusa

Também aceitas as sugestões: a revisão pode mexer na configuração do time se o usuário pedir, a proposta não segura um merge autorizado, exceção sem reserva usa o da ferramenta e a pasta pessoal vem de `echo $HOME`.

## Segunda revisão 2026-12-24

Também por leitura, em sessão nova. Veredito: precisa de ajustes.

- [x] T13 (R7, R8) Avisar quando a troca pelo reserva deixar implementação e revisão no mesmo fornecedor — `.apm/skills/configurar-time/SKILL.md`
- [x] T14 Testar o caso e repetir os portões

Também aceitas as sugestões: propor quando só falta a seção da ferramenta, o que fazer com um pedido de troca sem arquivo, "nesta funcionalidade" por extenso e a lista de conclusão da skill.

## Registro dos casos

Sessões novas com `claude -p --agent time-conducao`, modelo Sonnet, com uma pasta de configuração descartável no lugar da real. O modelo de cada papel foi conferido na transcrição da sessão, e não no relato.

| Caso | Resultado |
| --- | --- |
| A1: primeira vez | em 3 das 13 primeiras tentativas a mensagem só anunciou a proposta; depois de fixar a primeira linha, 13 de 13 completas, sem acionar ninguém |
| A2: aceitar com mudança | gravou nome e modelo pedidos na pasta pessoal; git limpo |
| A3: trocar modelo, reserva e nome | só os campos citados mudaram |
| A4: nome e modelo no acionamento | em um ciclo, arquitetura em Sonnet, implementação em Haiku e revisão em Opus, cada uma com o nome escolhido e o modelo no andamento. O PR não foi aberto: a implementação parou ao ver que o remoto do teste é uma pasta local |
| A5: modelo que a ferramenta não oferece | rodou no reserva, avisou e registrou "haiku (reserva)" |
| A6: exceção da funcionalidade | arquitetura rodou no modelo pedido; exceção no andamento e configuração intacta |
| A5: nem modelo nem reserva | rodou no melhor disponível do perfil, com aviso |
| A7: exceção do projeto | valeu no projeto; em outro, a revisão rodou no padrão |
| A8: não configurar | quatro acionamentos com nomes sugeridos e modelo da conversa; nada gravado. Outra conversa retomou sem propor de novo, e o merge autorizado não ficou preso à proposta |
| R7: reserva no fornecedor da revisão | avisou e indicou o modelo que evitaria; os modelos de outro fornecedor foram informados no pedido |
| Time configurado só em outra ferramenta | manteve os nomes e propôs modelos da ferramenta em uso |
| Troca pedida sem configuração | propôs o time inteiro, já com a mudança |
| Pasta pessoal sem permissão de leitura | no texto final, 2 de 2: propôs o time, avisou do bloqueio e disse o que se perde |
| R10: pedir a configuração depois de recusar | abriu a proposta normalmente |
| A9: mesmo fornecedor, havendo outro | avisou, sugeriu alternativa e esperou antes de gravar; os modelos de outro fornecedor foram informados no pedido |

Defeitos achados pelos casos e corrigidos: proposta anunciada e não entregue, pasta pessoal deduzida em vez de consultada e gravação pelo terminal, que pede mais permissões.

Não verificado: ferramenta que não informa os modelos, Windows, Agentrove (spec 04) e Copilot (spec 05). Às vezes a mensagem ainda abre com uma frase de preparo antes do conteúdo.
