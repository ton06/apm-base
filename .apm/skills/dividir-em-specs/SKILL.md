---
name: dividir-em-specs
description: "Divide uma funcionalidade em specs, cada uma do tamanho de um PR dentro de um único repositório, preenche o índice de specs de funcionalidade.md (repositório, status, dependências, links) e cria as pastas das specs deste repositório. Use depois de definir-funcionalidade, quando o escopo mudar ou para sincronizar a cópia local com o repositório canônico."
---

# Dividir em specs

A spec é a unidade de entrega: o que cabe em **um PR, em um repositório**. A funcionalidade guarda a visão do todo, inclusive o que é trabalho de outros repositórios.

## Antes de começar

1. Descubra a funcionalidade pela branch (`NNN-nome/...`). Fora desse padrão, pergunte qual é e sugira a branch `NNN-nome/funcionalidade`.
2. Leia `features/NNN-nome/funcionalidade.md` e `docs/constituicao.md`, principalmente a seção `## Repositórios do sistema`.
3. **Sincronize com a canônica.** Se este não é o repositório canônico e a versão canônica estiver acessível, compare as duas. Mostre as diferenças ao usuário e pergunte qual lado vale antes de seguir. Nunca sobrescreva em silêncio.

## Como dividir

- **Fatia vertical dentro do repositório.** Cada spec entrega algo que pode ser testado e revisado sozinho, atravessando as camadas *deste* repositório. "Tela de carrinho com total calculado" é uma spec; "componentes do carrinho" e "estilos do carrinho" não são.
- **Um repositório por spec.** Trabalho que precisa de mudança em dois repositórios vira duas specs, uma em cada, ligadas por `Depende de`. O repositório pode estar fora da lista da constituição: use o nome dele no índice, siga em frente e sugira acrescentá-lo à lista.
- **Cada spec cobre histórias.** Toda spec cita as histórias (`H1`, `H2`) que atende, e toda história é coberta por pelo menos uma spec.
- **A ordem segue as dependências.** O número da spec (`01`, `02`, ...) é único na funcionalidade inteira, em todos os repositórios, e segue a ordem em que o trabalho pode começar.
- **Contrato entre repositórios.** Quando uma spec consome uma API de outra spec, anote isso: o contrato será escrito em `contracts/` da spec que consome.

Proponha a divisão ao usuário como uma tabela, antes de gravar. Uma spec que parece não caber em um PR é dividida de novo.

## Gravar

1. Preencha a tabela `## Specs` de `funcionalidade.md`:

   | Spec | Repositório | Status | Depende de | Link |
   | --- | --- | --- | --- | --- |
   | 01-api-carrinho (H1) | api | pendente | | |
   | 02-tela-carrinho (H1) | web | pendente | 01 | |

   - **Status**: `pendente`, `em andamento` ou `pronta`. O status `concluída` é só da funcionalidade inteira.
   - **Link**: issue ou PR, quando houver; o do PR entra no fechamento da spec (`descrever-pr`). Para specs de outros repositórios, ofereça criar a issue lá pelo issue tracker configurado (veja `configurar-repositorio`); é opcional.

2. Crie só as pastas das specs **deste** repositório: `features/NNN-nome/specs/NN-nome/`, vazias por enquanto. Specs de outros repositórios ficam apenas no índice.

3. Mude o status da funcionalidade para `em andamento`.

## Concluído quando

- [ ] Toda história é coberta por pelo menos uma spec, e toda spec tem um único repositório.
- [ ] As dependências não formam ciclo.
- [ ] As pastas locais existem e batem com o índice.
- [ ] As divergências com a cópia canônica foram resolvidas ou registradas.
- [ ] O usuário sabe qual spec começar e que a branch dela é `NNN-nome/NN-nome`.
