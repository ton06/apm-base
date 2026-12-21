---
name: prototipar
description: "Constrói um protótipo descartável para responder a uma pergunta de design antes de investir na solução definitiva: um protótipo de lógica (estado, regras, algoritmo) rodando no terminal, ou um protótipo de interface com variações lado a lado. Use quando o usuário quiser testar se um modelo de estado ou uma regra faz sentido, comparar opções de UI, ou explorar uma ideia sem compromisso."
---

# Prototipar

Um protótipo responde **uma pergunta**. Escreva a pergunta antes de escrever código ("o fluxo de estados do pedido cobre o cancelamento parcial?"), e o protótipo termina quando ela tiver resposta.

## Regras

- **Descartável de verdade.** Fica em `prototipos/<nome>/` (ou na pasta temporária combinada), fora do código de produção, e não é importado por ele.
- **Velocidade acima de qualidade.** Sem testes formais, sem tratamento de erro completo, sem abstração. Só o necessário para a pergunta.
- **Dados falsos e visíveis.** Use valores inventados, com nomes que deixam claro que são falsos.
- **Ao final, registre a resposta**, não o código: o que se aprendeu, a decisão que isso permite e o que o protótipo **não** provou. Se a decisão for de arquitetura, chame `modelar-dominio` para virar ADR.

## Protótipo de lógica

Para estado, regras de negócio, algoritmos e integrações.

1. Modele o mínimo: os tipos, as transições, a regra.
2. Exponha num laço interativo de terminal ou num script com cenários nomeados, que imprime o estado a cada passo.
3. Rode os cenários com o usuário e procure o caso que quebra o modelo.

## Protótipo de interface

Para layout, fluxo e interação.

1. Use a stack de front do projeto, se houver, ou um único HTML com CSS e JS embutidos.
2. Faça **de duas a quatro variações** da mesma tela, lado a lado ou alternáveis por um seletor fixo na página, com diferenças reais (não só cor).
3. Use o conteúdo real ou realista: textos longos, listas vazias, erros.
4. Peça ao usuário para escolher e dizer por quê. A escolha, e o motivo, é o resultado.
