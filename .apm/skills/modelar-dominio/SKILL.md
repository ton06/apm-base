---
name: modelar-dominio
description: "Constrói e afina o modelo de domínio do projeto: o glossário (GLOSSARY.md) com os termos do negócio e as decisões de arquitetura registradas como ADRs. Use quando a conversa envolver a terminologia do código ou do negócio, quando um termo for ambíguo, ao criar ou editar GLOSSARY.md ou um ADR, ou quando outra skill pedir para registrar uma decisão."
---

# Modelar o domínio

O código, as specs e as conversas devem usar **a mesma palavra para a mesma coisa**. O glossário fixa as palavras; os ADRs fixam as decisões que não são óbvias lendo o código.

## Onde ficam

Veja a seção `## Configuração das skills`, gravada por `configurar-repositorio` e carregada no contexto como instruction. Sem configuração: `GLOSSARY.md` na raiz e ADRs em `docs/adr/`. Em monorepos, pode haver um glossário por contexto (`src/cobranca/GLOSSARY.md`); o mais próximo do código em questão vence.

Se os arquivos não existirem, **não sugira criá-los de antemão**. Crie no momento em que o primeiro termo ou a primeira decisão for de fato resolvido.

## Glossário

Formato de cada termo, em ordem alfabética: [modelos/glossario.md](modelos/glossario.md).

- Registre um termo quando ele tiver significado específico no negócio, ou quando a conversa revelar que duas pessoas o entendiam de formas diferentes.
- A definição diz o que a coisa **é** no negócio, não como está implementada.
- Sinônimos proibidos ficam listados no próprio termo ("não use: cliente, comprador"), para que o código e as specs convirjam.
- Quando o código usa um nome diferente do glossário, anote; a correção é uma decisão do time, não sua.

## ADRs

Registre uma decisão quando ela for difícil de reverter, surpreendente para quem chega, ou resultado de uma troca real entre alternativas. Formato: [modelos/adr.md](modelos/adr.md).

- Numere em sequência (`0001-titulo-curto.md`).
- Um ADR aceito não é reescrito. Uma mudança de rumo vira um ADR novo que **substitui** o anterior, e o anterior ganha o status `substituído por 00NN`.

## Durante uma sabatina

Quando chamada junto com `sabatinar`, fique atenta a termos vagos ou usados com dois sentidos. Pergunte qual é o certo, registre no glossário assim que a resposta vier e use o termo registrado no resto da conversa.
