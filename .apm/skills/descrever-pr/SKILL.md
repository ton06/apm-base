---
name: descrever-pr
description: "Escreve a descrição de um pull request: o porquê, um resumo visual da mudança (árvore de arquivos, fluxo, diagrama ou antes e depois), as evidências de que funciona e o risco de fazer o merge. Use quando o usuário pedir para escrever, abrir ou melhorar a descrição de um PR."
---

# Descrever o PR

A descrição existe para que a pessoa revisora entenda a mudança **antes** de abrir o diff, e decida rápido onde olhar com cuidado.

## Levante o material

- O diff contra a base: `git diff <base>...HEAD --stat` e o diff completo.
- Os commits da branch.
- A spec, se a branch seguir `NNN-funcionalidade/NN-spec`: o objetivo, os requisitos atendidos e o relatório de `revisar-implementacao`, se existir.
- O resultado dos testes e de qualquer verificação manual feita na sessão.

## Estrutura

```markdown
## Por quê

<O problema ou a spec que motivou, em duas ou três frases, com link para a spec ou issue.>

## O que muda

<Resumo visual escolhido abaixo.>

## Como foi verificado

- <testes adicionados ou alterados, e o comando que os roda>
- <verificação manual, com o passo e o resultado>

## Risco

<Baixo, médio ou alto, e por quê. O que pode quebrar, quem é afetado, e como desfazer.>

## Pendências

<Dependências de outros repositórios, testes de integração aguardando, decisões adiadas. Omita a seção se não houver.>
```

## Resumo visual

Escolha **um** formato, o que mais ajuda a entender esta mudança:

- **Árvore de arquivos**, com uma nota por arquivo, quando a mudança espalha por várias pastas.
- **Diagrama Mermaid** de sequência ou de fluxo, quando a mudança altera o caminho de uma requisição ou de um evento.
- **Antes e depois**, em pseudocódigo curto ou em uma tabela, quando o comportamento muda mas o código é pequeno.
- **Árvore de chamadas** quando uma função nova entra no meio de uma cadeia existente.
- **Captura de tela ou GIF** para mudança visual (peça ao usuário, se você não conseguir gerar).

Nada de lista de commits nem repetição do diff em prosa.

## Regras

- Escreva para quem não acompanhou a sessão.
- Diga o que **não** foi testado.
- Não crie nem edite o PR no GitHub sem o usuário pedir; entregue o texto.
