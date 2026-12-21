---
name: planejar-spec
description: "Gera o plano técnico (plan.md) e a lista de tarefas (tarefas.md) de uma spec: decisões de implementação justificadas, contratos de API em contracts/, checagem contra a constituição e tarefas ordenadas com testes antes do código. Use quando a spec.md estiver escrita e o usuário quiser planejar ou quebrar em tarefas."
---

# Planejar a spec

O plano decide **como** esta spec será construída neste repositório e termina numa lista de tarefas que um agente consegue executar de ponta a ponta.

## Localize a spec

Pela branch `NNN-funcionalidade/NN-spec`, como em `escrever-spec`. Leia `spec.md`; se tiver mais de três `[EM ABERTO]`, ou um em algo de que o plano dependa, pare e resolva com o usuário primeiro.

## Passos

1. **Estude o código.** Antes de decidir, encontre o que já existe: módulos que a spec toca, padrões que o código ao redor usa, helpers, testes parecidos. O plano reaproveita antes de criar (a instruction `mudanca-minima` vale aqui). Se o projeto usar a linguagem de módulos de `projetar-modulos`, use-a para descrever onde ficam as costuras.

2. **Escreva `plan.md`** a partir de [modelos/plan.md](modelos/plan.md):
   - **Contexto técnico**: linguagem, frameworks, armazenamento e ferramenta de teste **que o repositório já usa**.
   - **Checagem da constituição**: cada princípio, com "atende" ou a justificativa de uma exceção. Uma violação sem justificativa bloqueia o plano.
   - **Decisões**: cada escolha não óbvia com a alternativa descartada e o motivo. Se faltar um fato (como uma API de terceiro funciona), chame a skill `pesquisar` em vez de supor.
   - **Arquivos**: os que serão criados ou alterados.
   - **Riscos**: o que pode dar errado e como saber.

3. **Contratos.** Se a spec consome ou expõe uma interface usada por outro repositório, escreva o contrato em `contracts/` (OpenAPI, JSON Schema, GraphQL, ou um `.md` com exemplos de requisição e resposta). O contrato fica na spec que **consome**; a spec que expõe aponta para ele. Se a outra spec já tiver um contrato, use o dela e anote a fonte.

4. **Escreva `tarefas.md`** a partir de [modelos/tarefas.md](modelos/tarefas.md):
   - Tarefas `T01`, `T02`... pequenas, cada uma com o arquivo que toca e o requisito ou cenário que atende (`R1`, `A2`).
   - Para cada comportamento, a tarefa de teste vem **antes** da tarefa de implementação.
   - Marque com `[P]` as tarefas que podem rodar em paralelo (arquivos diferentes, sem dependência).
   - Se uma dependência externa ainda estiver `pendente`, inclua a tarefa de criar o dublê na costura (cliente falso, mock do servidor) e a tarefa, desmarcada, do teste de integração real, com a nota "aguarda NN-spec em <repositório>".
   - Última tarefa: rodar a suíte completa e os portões de qualidade da constituição.

5. **Confira a cobertura.** Todo requisito e todo cenário de aceite aparecem em pelo menos uma tarefa. Se não, falta tarefa.

## Concluído quando

- [ ] `plan.md` sem violações da constituição sem justificativa.
- [ ] Contratos escritos para toda ligação com outro repositório.
- [ ] `tarefas.md` cobre todos os `R` e `A`, com testes antes do código.
- [ ] O usuário sabe que pode rodar `analisar-consistencia` (opcional) ou seguir para `implementar-spec`.
