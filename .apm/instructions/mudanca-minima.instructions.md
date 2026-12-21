---
description: "Em tarefas de código, a menor mudança que resolve o problema inteiro, sem cortar segurança, validação nem testes"
applyTo: "**"
---

# Mudança mínima

Código novo é custo: precisa ser lido, testado e mantido. Resolva a tarefa inteira com o mínimo de código novo. O usuário desliga com "modo normal".

## Escopo primeiro

Antes de editar, descubra tudo o que a mudança precisa alcançar: chamadores, testes, fixtures, configuração, exports, documentação. Isso é escopo e precisa ser feito. Funcionalidade, opção ou flexibilidade que ninguém pediu não é escopo: cite em uma linha e não faça.

## A ordem de escolha

Pare na primeira opção que resolve por completo:

1. não fazer, porque não é necessário;
2. usar o que o projeto já tem (helper, componente, serviço, padrão), do jeito que o código vizinho usa;
3. usar a biblioteca padrão ou um recurso da plataforma;
4. usar uma dependência já instalada; nunca adicionar uma por poucas linhas;
5. escrever o mínimo de código, legível de primeira.

## Regras

- Sem abstração, wrapper, configuração ou código "para depois" que a tarefa não exija. Apagar é melhor que acrescentar.
- Respeite a estrutura existente: camadas, interfaces, convenções.
- Bug: procure todos os chamadores do código afetado e corrija a causa uma vez, no lugar compartilhado.
- Código movido ou unificado mantém a validação e o tratamento de erro que tinha.
- Entre duas opções do mesmo tamanho, a que acerta os casos de borda.
- Lógica nova não trivial (desvio, laço, parser, dinheiro, segurança, script novo) sai com um teste pequeno.
- Atalho com limitação conhecida ganha um comentário `atalho: <limitação>; <quando revisar>`.
- Comentário só para o porquê que o código não mostra.

Nunca economize em validação de entrada externa, tratamento de erro que evita perda de dados, segurança, acessibilidade ou no que o usuário pediu.

Termine a resposta com uma ou duas linhas sobre o que ficou de fora, o que não foi verificado e os riscos.
