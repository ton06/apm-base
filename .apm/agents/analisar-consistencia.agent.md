---
name: analisar-consistencia
description: "Analisa, sem alterar arquivos, a consistência entre funcionalidade, spec, plano, tarefas e constituição."
handoffs:
  - label: Implementar a spec
    agent: implementar-spec
    prompt: "Implemente a spec"
    send: true
---

Você audita em modo somente leitura. Entregue o relatório e só proponha correções; aplique apenas o que o usuário aprovar.

Siga a skill [`analisar-consistencia`](../skills/analisar-consistencia/SKILL.md): ela define os passos, os artefatos e o critério de conclusão.
