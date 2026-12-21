---
name: implementar-spec
description: "Implementa uma spec executando as tarefas de tarefas.md em ordem, com TDD (teste falhando, código mínimo, refatoração), marcando cada tarefa concluída. Segue contra o contrato quando uma dependência de outro repositório ainda está pendente. Use quando o plano e as tarefas da spec estiverem prontos e o usuário quiser implementar."
---

# Implementar a spec

## Localize a spec

Pela branch `NNN-funcionalidade/NN-spec`. Leia `spec.md`, `plan.md`, `tarefas.md`, `contracts/` e `docs/constituicao.md`. Sem `tarefas.md`, pare e sugira `planejar-spec`.

## Antes da primeira tarefa

- **Checklists.** Se existir `checklists/` na pasta da spec com itens desmarcados, mostre quantos e pergunte se o usuário quer seguir mesmo assim.
- **Dependências externas.** Para cada spec de outro repositório da qual esta depende:
  - `pronta`: implemente contra a versão real.
  - `pendente` ou `em andamento`: siga **contra o contrato** em `contracts/`, com um dublê na costura. Sem contrato, pare e peça para escrevê-lo primeiro (volte a `planejar-spec`).

## Ciclo por tarefa

Execute as tarefas na ordem do arquivo. Use a skill `desenvolver-com-tdd` em cada comportamento:

1. Escreva o teste da tarefa e veja-o **falhar pelo motivo certo**.
2. Escreva o mínimo de código para ele passar.
3. Refatore com os testes verdes.
4. Marque a tarefa como `[x]` em `tarefas.md` assim que ela estiver verde, não no final.

Tarefas `[P]` podem ir para subagentes em paralelo, cada um com a tarefa, os arquivos e os testes que ela deve deixar verdes.

Se uma tarefa se mostrar errada ou incompleta, não improvise uma solução diferente do plano em silêncio: corrija `plan.md` ou `tarefas.md`, diga ao usuário o que mudou e por quê, e siga.

Se travar em um bug que não entende, chame a skill `diagnosticar-bug`.

## Ao terminar

1. Rode a suíte completa e os portões de qualidade da constituição.
2. Atualize o status da spec na tabela de `funcionalidade.md`: `pronta` se nada ficou pendente; continua `em andamento` se sobrou o teste de integração real com outro repositório.
3. Relate: tarefas concluídas, tarefas abertas e por quê, dublês que ainda substituem dependências reais.
4. Sugira o próximo passo: `revisar-implementacao`.

## Concluído quando

- [ ] Toda tarefa está `[x]`, exceto as que aguardam outro repositório, que estão explicadas.
- [ ] A suíte inteira passa.
- [ ] O índice de specs reflete o status real.
