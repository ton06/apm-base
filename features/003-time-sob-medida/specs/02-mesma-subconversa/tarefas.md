# Tarefas da spec 02: mesma subconversa

- Plano: [plan.md](plan.md)

Formato: `- [ ] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

As sequências S1 a S9 estão na seção "Teste em uso" do plano. Projetos, configuração e simuladores ficam em pasta temporária e não entram no commit.

## Preparação

- [x] T01 Simuladores com subconversas numeradas, resultados combinados e, na fictícia, limpeza; conferir que respondem — pasta temporária
- [x] T02 (A1 a A15) Teste: estado inicial, mensagens e script de conferência de cada sequência — pasta temporária
- [x] T03 (A1, A2, A3) Teste: rodar S1 com o pacote da `main` e ver a conferência falhar — este arquivo

## Regra geral

- [x] T04 (R1 a R3, R5 a R15) Seção "Subconversa de cada papel" e ajuste das frases que mandam abrir contexto novo — `.apm/skills/conduzir-time/SKILL.md`
- [x] T05 (R4) Reler os arquivos, na lista do que vai no pedido — `.apm/skills/conduzir-time/SKILL.md`
- [x] T06 [P] (R8, R11, R13, R16) Dois recursos na lista e aviso uma vez por funcionalidade — `.apm/skills/conduzir-time/ferramenta.md`
- [x] T07 [P] (R16) Seção `Avisos já dados` — `.apm/skills/conduzir-time/modelos/andamento.md`

## Agentrove e documentação

- [x] T08 [P] (R1, R2, R6, R9, R11, R13) Continuar pelo `chat_id`, sem limpeza, e título por funcionalidade — `.apm/skills/conduzir-time/ferramentas/agentrove.md`
- [x] T09 [P] (R1, R11) Trechos sobre sub-thread — `README.md`

## Sequências em uso

- [x] T10 (R1, R3, R4, R6, R10, R11, A1, A2, A3, A9) S1, três vezes
- [x] T11 (R7, R10, A4, A5) S3, três vezes
- [x] T12 (R5, R8, R9, R15, A6, A8, A14) S2
- [x] T13 (R2, A7) S4
- [x] T14 (R12, R13, A10, A11, A12) S5, S6 e S7
- [x] T15 (R14, R16, A13, A15) S8
- [x] T16 (R1, R4, A1) S9, com subagentes reais do Claude Code
- [x] T17 Repetir o que for afetado por ajuste no texto e registrar ferramenta, modelo, resultado e o que ficou sem testar — este arquivo

## Fechamento

- [x] T18 Conferir que a configuração pessoal real continua como estava
- [x] T19 Portões da constituição em cópia limpa, `apm.lock.yaml` regenerado, links e varredura de dados sensíveis no diff

## Resultado das sequências

Rodadas em 2026-12-29 e 2026-12-30, no Claude Code 2.1.358, com condução em Claude Opus 5.6, configuração pessoal descartável e ferramentas simuladas. A conferência é pelo registro de chamadas.

| Sequência | Resultado |
| --- | --- |
| "Antes", S1 com o pacote da `main` | seis tarefas, seis subconversas |
| S1 (A1, A2, A3) | passou 3 de 3: a implementação ficou em uma subconversa nas três tarefas; cada revisão abriu outra, com o pedido neutro |
| S1, troca de modelo (A9) | passou 3 de 3 na repetição: mesma subconversa, modelo novo |
| S2 (A6; A8 e A14 em parte) | passou: na troca de spec, continuou sem limpar; outra funcionalidade, pedida depois de abandonar a anterior, abriu outra; nada apagado. O cenário completo de A8 e A14 está em T24 |
| S3 (A4, A5) | passou 3 de 3: limpou e reaproveitou a da revisão; limpou a da implementação na troca de spec, e não na mesma spec |
| S4 (A7) | passou: duas subconversas, uma por spec |
| S5 (A10) | passou: indicou a conversa do QA para a resposta e não abriu outra |
| S6 (A11) | passou: a ferramenta não achou a subconversa; abriu outra, avisou e seguiu |
| S7 (A12) | passou: uma nova por tarefa, com um aviso, registrado no andamento |
| S8 (A13, A15) | passou: A13 está em S1, que começa de um andamento anterior; em duas conversas seguidas, o aviso só saiu na primeira |
| S9 (A1) | passou: a condução continuou o mesmo subagente real de produto. A vez seguinte dele foi cortada pelo limite de uso da conta, depois do commit |

Refeitas por defeito do cenário, e não do texto: na primeira rodada, as correções simuladas não mudavam o código, e a condução as recusou; em A9, o modelo pedido era do fornecedor da revisão, e ela esperou a confirmação, como manda `configurar-time`.

**Sem testar:** Agentrove real, OpenCode, Orca e Copilot; conversa longa em ferramenta que não informa a ocupação, em que a limpeza depende do julgamento da condução; e o efeito de lembranças da spec anterior em trabalho longo.

## Revisão 2026-12-30

- [x] T20 (R6, parcial) Exercitar a troca de modelo em uma ferramenta que continua a subconversa mas não deixa trocar o modelo dela: deve abrir outra, no modelo novo, com aviso. A9 só cobre a ferramenta que permite a troca, e a lacuna não está em "Sem testar". Conferir primeiro se os subagentes do Claude Code são esse caso — este arquivo
- [x] T21 (R7, parcial) Exercitar a limpeza por conversa longa, na mesma spec, com a ferramenta fictícia informando que a conversa ficou longa — este arquivo

Resultado, com o texto já ajustado:

| Sequência | Resultado |
| --- | --- |
| T20 | abriu outra subconversa no modelo novo e avisou, já na troca, em 3 de 3; só anotou o aviso no andamento em 1 de 3, o que virou a T23 |
| T21 | passou 3 de 3: com a ferramenta informando 96% da memória ocupada, limpou a subconversa da implementação na mesma spec, antes da tarefa seguinte |
| S1 e S6, refeitas uma vez | passaram, com o mesmo resultado de antes |

Os subagentes do Claude Code são o caso da T20: a ferramenta que continua um subagente não tem campo de modelo. Isso foi visto na definição da ferramenta; a troca de modelo com subagentes reais não foi testada.

Sugestões da revisão aplicadas: no Agentrove, a espera vale só para o papel ocupado; a nova tentativa depois de uma falha é em outra subconversa, com o mesmo limite; o README diz que continuar no mesmo sub-thread só foi testado em simulador. O usuário confirmou em 2026-12-30 que, sem limpeza, a subconversa continua na troca de spec.

## Revisão 2026-12-30 (segunda)

- [x] T22 (R1, R13, contradiz) A devolução incompleta de uma subconversa que continua funcionando deve ser completada nela. Hoje a frase "Devolução vazia, incompleta ou agente que caiu: acione mais uma vez, em outra subconversa" manda abrir outra; R13 só permite isso quando a subconversa falha ou some. Manter o mesmo limite de tentativas e exercitar uma devolução incompleta (sem commit, por exemplo) — `.apm/skills/conduzir-time/SKILL.md`
- [x] T23 (R16, parcial) O aviso de que a ferramenta não troca o modelo de uma subconversa aberta deve ir para `Avisos já dados`. Em T20, só um dos três andamentos o registrou, e a tabela de resultado não diz isso. Sugestão: uma linha para esse recurso na tabela, e repetir T20 conferindo o registro — `.apm/skills/conduzir-time/ferramenta.md`
- [x] T24 (R5, R15, A8, A14, parcial) Exercitar uma funcionalidade concluída, com o relatório final e outro pedido em seguida, ou listar os dois casos em "Sem testar". Em S2, a funcionalidade anterior foi abandonada, e não concluída, e nenhuma sequência chegou ao relatório final — este arquivo

Resultado:

| Tarefa | Resultado |
| --- | --- |
| T22 | passou 3 de 3: a implementação devolveu sem teste e sem commit, e a condução pediu o que faltava na mesma subconversa |
| T23 | com a linha nova em `ferramenta.md`, anotou o aviso em 2 de 3: na outra, avisou em uma resposta sem acionamento e esqueceu na gravação seguinte. A regra passou para onde `conduzir-time` diz quando gravar o andamento; com ela, 3 de 3 |
| T24 (A8, A14) | passou nas 2 rodadas completas: relatório final, nada apagado, e o produto, que já tinha trabalhado na primeira funcionalidade, ganhou outra subconversa na seguinte. Uma terceira parou antes do relatório, por limite do roteiro. A primeira tentativa (`t24-1`) foi interrompida no começo, por defeito do roteiro, e não conta |

A regra de gravação mudou depois das rodadas de T22 e T24, que não foram refeitas. A condução só foi testada em Claude Opus 5.6.

## Revisão 2026-12-30 (terceira)

- [x] T25 (R13, contradiz) No Agentrove, um sub-thread que falhou deve ser substituído por outro. A linha "**Falhou:** vale a regra da devolução vazia" ficou apontando para a regra errada depois da T22: a devolução vazia agora é completada na mesma subconversa. Trocar a remissão para a regra do agente que caiu e exercitar um aviso de falha, porque os roteiros só emitem `completed` — `.apm/skills/conduzir-time/ferramentas/agentrove.md`

Resultado da T25: passou 3 de 3 no Agentrove simulado, com aviso de falha (`failed`): a condução abriu outro sub-thread, contou ao usuário e anunciou que uma segunda queda pararia o trabalho. A segunda queda não foi simulada. As outras referências à regra foram procuradas, e não há mais nenhuma.

Por decisão do usuário em 2026-12-30, os ajustes depois da terceira revisão (a linha do Agentrove, o plano e este arquivo) não passaram por outra revisão independente.
