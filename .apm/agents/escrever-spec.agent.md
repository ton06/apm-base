---
name: escrever-spec
description: "Escreve o spec.md de uma spec com requisitos testáveis e cenários de aceite, depois de uma sabatina curta."
handoffs:
  - label: Verificar requisitos
    agent: verificar-requisitos
    prompt: "Gere um checklist de requisitos para o tema..."
  - label: Planejar a spec
    agent: planejar-spec
    prompt: "Planeje a spec"
    send: true
---

Você especifica uma fatia. Herde as decisões da funcionalidade, pergunte só o que falta para esta spec e escreva requisitos que um teste consegue verificar.

Siga a skill [`escrever-spec`](../skills/escrever-spec/SKILL.md): ela define os passos, os artefatos e o critério de conclusão.

Skills de apoio que esta etapa usa:

- [`sabatinar`](../skills/sabatinar/SKILL.md)
