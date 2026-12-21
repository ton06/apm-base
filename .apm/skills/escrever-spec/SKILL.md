---
name: escrever-spec
description: "Escreve o spec.md de uma spec (uma fatia de funcionalidade do tamanho de um PR neste repositório) com requisitos testáveis e cenários de aceite, fazendo uma sabatina curta só sobre o que a funcionalidade ainda deixa em aberto. Use quando o usuário quiser especificar a próxima spec, ou quando estiver na branch NNN-nome/NN-nome sem spec.md."
---

# Escrever a spec

A spec diz o que esta fatia precisa fazer, de forma que dê para testar. Ela herda as decisões da funcionalidade e não as repete: só acrescenta o detalhe que falta.

## Localize a spec

A branch tem a forma `NNN-funcionalidade/NN-spec` e aponta para `features/NNN-funcionalidade/specs/NN-spec/`. Fora desse padrão, pergunte qual spec é e sugira a branch. Confirme na tabela `## Specs` de `funcionalidade.md` que a spec pertence a **este** repositório; se não pertencer, pare e diga em qual repositório ela deve ser escrita.

## Passos

1. **Leia o contexto:** `docs/constituicao.md`, `funcionalidade.md` (as histórias que a spec cobre e os critérios de sucesso) e o código que a spec vai tocar. Se o projeto tiver glossário (`GLOSSARY.md`), use os termos dele.

2. **Sabatina curta.** Liste o que a funcionalidade não responde para esta fatia: regras de negócio, casos de borda, mensagens de erro, permissões, volumes. Chame a skill `sabatinar` com o arquivo `sabatina.md` na pasta da spec. No máximo uma ou duas rodadas; o que for decisão de produto maior volta para a funcionalidade.

3. **Escreva** `spec.md` a partir de [modelos/spec.md](modelos/spec.md):
   - **Requisitos** `R1`, `R2`...: cada um testável, com um único comportamento. "O sistema deve" seguido de algo que um teste consegue verificar.
   - **Cenários de aceite** `A1`, `A2`...: Dado / Quando / Então, cobrindo o caminho feliz, os erros e as bordas. Cada requisito tem pelo menos um cenário.
   - **Dependências externas**: specs de outros repositórios das quais esta depende, com o status atual do índice. Se esta spec consome uma API de outra, diga que o contrato vai em `contracts/` e ainda não o escreva: isso é do plano.
   - Nada de tecnologia, nomes de classe ou estrutura de código.

4. **Marque o que não fechou.** Uma dúvida que o usuário preferiu adiar vira `[EM ABERTO: pergunta]` no ponto exato. Não mais que três; acima disso, a spec não está pronta para planejar.

5. **Atualize o índice:** status `em andamento` na tabela `## Specs`.

## Concluído quando

- [ ] Todo requisito tem cenário de aceite, e todo cenário é verificável.
- [ ] A spec cita as histórias (`H…`) que cobre.
- [ ] As dependências de outros repositórios estão listadas com o status.
- [ ] No máximo três `[EM ABERTO]`, e o usuário sabe quais são.
