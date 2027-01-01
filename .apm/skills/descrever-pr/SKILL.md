---
name: descrever-pr
description: "Escreve a descrição de um pull request: o porquê, um resumo visual da mudança (árvore de arquivos, fluxo, diagrama ou antes e depois), as evidências de que funciona e o risco de fazer o merge. Quando o PR entrega uma spec, também fecha o índice de specs. Use quando o usuário pedir para escrever, abrir ou melhorar a descrição de um PR, ou para fechar uma spec."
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
- **O PR corrige um bug de um issue tracker?** Ponha em `Por quê` a ligação que o fecha no merge, na forma da hospedagem (`Fixes #12` no GitHub, `Closes #12` no GitLab). Não feche, comente nem edite o bug direto. Tracker de outro serviço: ponha só o link e diga que o bug precisa ser fechado lá. Bug que é um arquivo em `issues/`: cite só o caminho, sem `Fixes` nem `#`, porque o número do arquivo fecharia outra issue.
- Não crie nem edite o PR no GitHub sem o usuário pedir; entregue o texto.

## Fechar a spec

Só para branches `NNN-funcionalidade/NN-spec`. Com o PR aberto, atualize `funcionalidade.md` na mesma branch, para o índice chegar à branch principal junto com o código:

1. Na linha da spec, ponha o link do PR na coluna `Link` e confira o status: `pronta`, ou `em andamento` se ainda falta a integração real com outro repositório.
2. Se todas as specs do índice estão `pronta`, inclusive as de outros repositórios, mude o status da funcionalidade para `concluída`.
3. Em um repositório que não é o canônico, avise que a cópia canônica precisa da mesma atualização.

O commit, o push e o merge seguem o que o usuário autorizou. Se o PR ainda não existe, diga que o fechamento fica para depois de abri-lo.
