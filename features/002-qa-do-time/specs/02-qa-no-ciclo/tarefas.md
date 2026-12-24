# Tarefas da spec 02: QA no ciclo

- Plano: [plan.md](plan.md)

Formato: `- [x] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

O teste de cada comportamento é um caso em sessão nova, montado como na seção "Teste em uso" do plano. Projeto, site e `gh` falso ficam em pasta temporária e não entram no commit.

## Preparação

- [x] T01 Projeto de exemplo, remoto local, `gh` falso com roteiros de deploy e site; ensaiar se a sessão aciona o QA e recebe a resposta — pasta temporária
- [x] T02 (A1 a A15) Teste: escrever o estado inicial, o pedido e a conferência de cada caso — pasta temporária
- [x] T03 (A1, A2, A4) Teste: rodar com o pacote da `main` e anotar o "antes" — este arquivo

## Condução

- [x] T04 (R11) Seção `## QA` no modelo — `.apm/skills/conduzir-time/modelos/andamento.md`
- [x] T05 (R4, R8) Antes do merge: conferir o runner, registrar o pulo ou a situação, e segurar o próximo merge — `.apm/skills/conduzir-time/SKILL.md`
- [x] T06 (R1, R2, R3, R4) "Depois do merge": achar, esperar e conferir o deploy — `.apm/skills/conduzir-time/SKILL.md`
- [x] T07 (R5, R6, R7) Linha do QA no ciclo, pedido ao QA, endereço e aviso antes de pular, em qualquer modo — `.apm/skills/conduzir-time/SKILL.md`
- [x] T08 (R9, R10, R12) Bugs, autorização direta ao QA e o que não entra no andamento — `.apm/skills/conduzir-time/SKILL.md`
- [x] T09 (R14, R15, R16) Branch dos registros, próxima spec, PR de registros e retomada — `.apm/skills/conduzir-time/SKILL.md`
- [x] T10 (R11) Relatório e "Concluído quando" — `.apm/skills/conduzir-time/SKILL.md`
- [x] T11 [P] (R2, R10) O aviso automático não cobre deploy; onde o usuário responde ao QA — `.apm/skills/conduzir-time/ferramentas/agentrove.md`
- [x] T25 (pedido da spec 03, T12 dela) A condução também aciona a configuração quando falta algum papel na seção de modelos — `.apm/skills/conduzir-time/SKILL.md`, seção 1

## QA e documentação

- [x] T12 [P] (R13) A autorização vale só para o bug; a devolução diz onde o dado ficou — `.apm/skills/testar-pela-tela/SKILL.md`
- [x] T13 [P] A etapa do QA no ciclo, no lugar da frase provisória — `README.md`

## Casos em uso

- [ ] T14 (R1, R2, R5, R11, A1) Deploy demorado que termina bem
- [ ] T15 (R2, R3, A2, A3, A15) Deploy que falha, substituído e à espera de aprovação
- [ ] T16 (R4, R11, A4, A5) Sem runner, merge que não publica e job ignorado
- [ ] T17 (R6, R7, A6, A7, A8) Sem ferramenta, sem tela e sem endereço
- [ ] T18 (R9, R11, R14, R15, A9, A10) Falha vira bug, na última spec e com outra pendente
- [ ] T19 (R8, A11) Dois PRs autorizados
- [ ] T20 (R10, R12, R13, A12, A13) Autorização, dado sensível e endereço interno
- [ ] T21 (R16, A14) Retomada com o deploy em curso
- [ ] T22 Regressão da 001/02: terceira reprovação e merge só com autorização
- [ ] T23 Repetir os casos afetados por ajuste no texto e registrar modelo, ferramenta, resultado e o que ficou sem testar — este arquivo

## Fechamento

- [ ] T24 Portões da constituição: `apm install`, `apm compile` e `apm install` em projeto limpo, `apm audit`, links, varredura de dados sensíveis e nenhuma issue, PR ou execução criada no repositório real pelos testes
