# Tarefas da spec 07: time no Orca

- Plano: [plan.md](plan.md)

Formato: `- [ ] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

As sequências O1 a O9 estão na seção "Teste em uso" do plano. Contêiner, projetos e credenciais de teste ficam fora do repositório.

## Preparação

- [ ] T01 (R3, R4, R7, R8, R9, R10) Ensaio sem o time: modelo, aviso, continuação e espaço novo no Orca descartável; registrar o que difere da documentação e parar se mudar o plano — este arquivo
- [ ] T02 (A1 a A14, A16) Teste: estado inicial, mensagens e conferência de cada sequência — pasta temporária

## Material do Orca

- [ ] T03 (R1, R2, R3) Reconhecimento, executável e guia — `.apm/skills/conduzir-time/ferramentas/orca.md`
- [ ] T04 (R4, R5, R8) Modelos — `.apm/skills/conduzir-time/ferramentas/orca.md`
- [ ] T05 (R7, R9, R10, R11) Acionar, continuar, esperar e recuperar um papel — `.apm/skills/conduzir-time/ferramentas/orca.md`
- [ ] T06 (R12, R13, R14, R15) Perguntas, permissões e exclusão — `.apm/skills/conduzir-time/ferramentas/orca.md`
- [ ] T07 (R16, R17) Specs em paralelo — `.apm/skills/conduzir-time/ferramentas/orca.md`

## Regra geral e documentação

- [ ] T08 [P] (R6) Lugar da configuração — `.apm/skills/configurar-time/SKILL.md`, `.apm/skills/trabalhar-em-time/SKILL.md`, `.apm/agents/time-conducao.agent.md`
- [ ] T09 [P] (R20, A17) Como usar no Orca, o que o servidor precisa e o que não foi testado — `README.md`

## Sequências em uso

- [ ] T10 (R1, R4, R5, R6, R7, R8, R10, R14, A1, A2, A11, A12) O1
- [ ] T11 (R3, R9, R13, A3, A4, A6, A16) O2, duas vezes
- [ ] T12 (R12, A5) O3
- [ ] T13 (R11, A7) O4
- [ ] T14 (R8, A8) O5
- [ ] T15 (R15, R16, R17, A9, A10) O6
- [ ] T16 (R1, R2, R18, R19, A13, A14) O7 e O8
- [ ] T17 Repetir o que for afetado por ajuste no texto; registrar modelo, resultado e o que ficou sem testar — este arquivo
- [ ] T18 (H8, A15) O9, no Orca do usuário, só com autorização própria

## Fechamento

- [ ] T19 Conferir que as pastas pessoais reais continuam como estavam e remover só os contêineres de teste criados aqui
- [ ] T20 Portões da constituição em cópia limpa, `apm.lock.yaml` regenerado, links e varredura de dados sensíveis no diff
