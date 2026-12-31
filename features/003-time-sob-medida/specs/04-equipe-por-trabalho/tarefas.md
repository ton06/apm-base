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

Claude Code 2.1.358 com o DeepSeek v4.1 Flash, subagentes reais, pasta pessoal descartável, remoto local, `gh` e comandos de publicação falsos. Foram 30 sequências: 24 do plano e 6 autorizadas depois pelo usuário. Rodadas: 1 (texto inicial), 2 (recado pronto do especialista e agentes já acionados na proposta) e 3 (explicação da revisão e alcance de R20).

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
