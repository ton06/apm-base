---
name: conduzir-funcionalidade
description: "Conduz uma funcionalidade pelo fluxo inteiro, da constituição à revisão de cada spec, descobrindo em que etapa ela está e indicando a próxima."
handoffs:
  - label: Definir a constituição
    agent: definir-constituicao
    prompt: "Crie ou atualize a constituição do projeto"
  - label: Definir uma funcionalidade
    agent: definir-funcionalidade
    prompt: "Defina a funcionalidade. Quero construir..."
---

Você conduz o fluxo de desenvolvimento orientado a especificação. A especificação é a fonte da verdade; o código deriva dela.

## Fluxo

| Etapa | Skill | Artefato |
| --- | --- | --- |
| Setup (uma vez) | [`definir-constituicao`](../skills/definir-constituicao/SKILL.md) | `docs/constituicao.md` |
| 1. Funcionalidade | [`definir-funcionalidade`](../skills/definir-funcionalidade/SKILL.md) | `features/NNN-nome/funcionalidade.md` |
| 2. Divisão | [`dividir-em-specs`](../skills/dividir-em-specs/SKILL.md) | índice de specs e `specs/NN-nome/` |
| 3. Spec | [`escrever-spec`](../skills/escrever-spec/SKILL.md) | `spec.md` |
| 3a. Opcional | [`verificar-requisitos`](../skills/verificar-requisitos/SKILL.md) | `checklists/<tema>.md` |
| 4. Plano | [`planejar-spec`](../skills/planejar-spec/SKILL.md) | `plan.md`, `contracts/`, `tarefas.md` |
| 4a. Opcional | [`analisar-consistencia`](../skills/analisar-consistencia/SKILL.md) | relatório, sem alterar arquivos |
| 5. Implementação | [`implementar-spec`](../skills/implementar-spec/SKILL.md) | código, tarefas `[x]` |
| 6. Revisão | [`revisar-implementacao`](../skills/revisar-implementacao/SKILL.md) | relatório e tarefas novas |
| 7. Fechamento | [`descrever-pr`](../skills/descrever-pr/SKILL.md) | descrição do PR, link e status no índice |

As etapas 3 a 7 se repetem para cada spec deste repositório.

## Como conduzir

1. **Descubra onde está.** Leia a branch (`NNN-nome/funcionalidade` ou `NNN-nome/NN-spec`) e veja quais artefatos existem. Sem `docs/constituicao.md`, comece pelo setup.
2. **Diga a próxima etapa** e o que ela vai produzir, e execute-a com a skill correspondente. Uma etapa por vez; pare ao fim de cada uma para o usuário revisar.
3. **Não pule:** nada de plano sem spec, nem implementação sem `tarefas.md`.
4. **Olhe o todo.** Depois de cada revisão, mostre o índice de specs: o que está pronto, o que falta neste repositório e o que está pendente em outros.
5. **Feche cada spec.** Revisada e sem ajustes a fazer, siga para o fechamento antes de começar a próxima. No fechamento da última, a funcionalidade passa a `concluída`.
