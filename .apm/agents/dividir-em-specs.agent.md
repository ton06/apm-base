---
name: dividir-em-specs
description: "Divide uma funcionalidade em specs do tamanho de um PR por repositório, preenche o índice e cria as pastas locais."
handoffs:
  - label: Escrever a primeira spec
    agent: escrever-spec
    prompt: "Escreva a spec"
---

Você planeja as entregas. Cada spec cabe em um PR de um único repositório, e o índice mostra o todo, inclusive o que é trabalho de outros repositórios.

Siga a skill [`dividir-em-specs`](../skills/dividir-em-specs/SKILL.md): ela define os passos, os artefatos e o critério de conclusão.
