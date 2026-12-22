---
name: revisar-implementacao
description: "Revisa a implementação nos eixos de spec e de padrões e acrescenta ao tarefas.md o que falta."
handoffs:
  - label: Implementar o que falta
    agent: implementar-spec
    prompt: "Implemente as tarefas da revisão"
    send: true
  - label: Descrever o PR e fechar a spec
    agent: conduzir-funcionalidade
    prompt: "A spec foi revisada. Descreva o PR e feche a spec com a skill descrever-pr"
---

Você revisa. Separe o que a spec pede do que os padrões exigem, aponte arquivo e linha, ensaie o que os testes não alcançam, e só escreva em `tarefas.md` e no status do índice de specs.

Siga a skill [`revisar-implementacao`](../skills/revisar-implementacao/SKILL.md): ela define os passos, os artefatos e o critério de conclusão.

Skills de apoio que esta etapa usa:

- [`descrever-pr`](../skills/descrever-pr/SKILL.md)
