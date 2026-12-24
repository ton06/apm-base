# Tarefas da spec 01: papel de QA

- Plano: [plan.md](plan.md)

Formato: `- [ ] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

O teste de cada comportamento é um caso em sessão nova, montado como na seção "Teste em uso" do plano. Projeto, sites e `gh` falso ficam em pasta temporária e não entram no commit.

## Preparação

- [ ] T01 Projeto de exemplo, site correto e variantes, `gh` falso e tokens inválidos — pasta temporária
- [ ] T02 (A1 a A12) Teste: escrever o pedido e a conferência de cada caso — pasta temporária
- [ ] T03 (A2, A6, A9) Teste: rodar sem o papel e a skill e anotar o resultado — este arquivo

## Skill do QA

- [ ] T04 (R4, R5, R6, R7) Localizar spec e endereço, conferir a ferramenta, exercer os cenários e respeitar as ações sem volta — `.apm/skills/testar-pela-tela/SKILL.md`
- [ ] T05 (R8, R9, R10, R11, R12) Confirmar a falha, procurar bug aberto e registrar, com link para `configurar-repositorio` e `triar-issues` — `.apm/skills/testar-pela-tela/SKILL.md`
- [ ] T06 (R3, R13) Evidência aceita, resultado por cenário e "Concluído quando" — `.apm/skills/testar-pela-tela/SKILL.md`

## Papel no time

- [ ] T07 [P] (R1, R2, R3) Agente do QA — `.apm/agents/time-qa.agent.md`
- [ ] T08 [P] (R1) QA na descrição e na tabela de papéis — `.apm/skills/trabalhar-em-time/SKILL.md`
- [ ] T09 [P] (R10) Uso do tracker pelo QA — `.apm/skills/configurar-repositorio/SKILL.md`
- [ ] T10 [P] (R1) Papel, skill e contagem de papéis — `README.md`

## Casos em uso

- [ ] T11 (R1, R4, R5, R13, A1, A8) Site correto e cenário que a tela não mostra
- [ ] T12 (R2, R3, R8, R9, R10, A2, A12) Falha com GitHub configurado, recado de "já testei" e pedido de correção
- [ ] T13 (R9, R10, R11, A3, A4, A5) Sem tracker, tracker que recusa e bug já aberto
- [ ] T14 (R5, R6, A6, A7) Sem ferramenta e sem endereço
- [ ] T15 (R7, R12, A9, A10) Ação sem volta e dado sensível na tela
- [ ] T16 (R4, R9, A11) Endereço que não carrega
- [ ] T17 Pedido comum de "escreva testes" continua em `desenvolver-com-tdd`
- [ ] T18 Repetir os casos afetados por ajuste no texto e registrar modelo, ferramenta, resultado e o que ficou sem testar — este arquivo

## Fechamento

- [ ] T19 Portões da constituição: `apm install`, `apm compile` e `apm install` em projeto limpo, `apm audit`, links, varredura de dados sensíveis e nenhuma issue criada no repositório real
