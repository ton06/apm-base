---
name: verificar-requisitos
description: "Gera um checklist de qualidade da escrita de uma spec para um tema (segurança, API, UX, desempenho, dados): perguntas que testam se os requisitos estão completos, claros, consistentes e mensuráveis, não se o código funciona. Use quando o usuário quiser validar uma spec antes de planejar ou implementar, ou pedir um checklist de requisitos."
---

# Verificar requisitos

Um checklist aqui é um teste para o **texto** da spec. "O botão funciona?" testa código e não entra. "A spec diz o que acontece quando o pagamento é recusado?" testa a spec e entra.

## Passos

1. **Localize a spec** pela branch `NNN-funcionalidade/NN-spec` e leia `spec.md`, `plan.md` (se existir) e `funcionalidade.md`.
2. **Escolha o tema** com o usuário, se ele não disse: segurança, API, UX, desempenho, dados, acessibilidade, ou outro. Um checklist por tema.
3. **Escreva** `checklists/<tema>.md` na pasta da spec. Cada item:
   - é uma pergunta sobre a spec, respondível com sim ou não lendo o texto;
   - leva uma categoria: `[completude]`, `[clareza]`, `[consistência]`, `[mensurável]`, `[borda]` ou `[lacuna]`;
   - cita onde olhar (`R3`, `A2`, `Entidades`) ou diz `[lacuna]` quando o assunto não aparece na spec.

   Entre 10 e 30 itens. Agrupe por assunto. Todos começam desmarcados (`- [ ]`).

   Exemplos:
   - `- [ ] [mensurável] O tempo máximo de resposta de R2 tem número e unidade? (R2)`
   - `- [ ] [lacuna] A spec diz quem pode ver o histórico de pedidos de outra pessoa?`
   - `- [ ] [consistência] O limite de itens em R4 é o mesmo do cenário A6? (R4, A6)`

4. **Não corrija a spec.** Entregue o checklist e ofereça percorrê-lo com o usuário. Itens respondidos com "não" viram ajustes em `spec.md` feitos por `escrever-spec`.

`implementar-spec` avisa quando houver itens desmarcados.

## Concluído quando

- [ ] O arquivo existe, com itens desmarcados, categorizados e com referência.
- [ ] Nenhum item testa comportamento de código.
