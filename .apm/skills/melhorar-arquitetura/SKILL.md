---
name: melhorar-arquitetura
description: "Examina o código em busca de oportunidades de aprofundar módulos (interfaces menores, mais localidade, costuras para teste) e entrega um relatório HTML com candidatos priorizados; depois discute o candidato escolhido com o usuário. Use quando o usuário quiser melhorar a arquitetura, reduzir acoplamento, facilitar testes ou deixar o código mais navegável para agentes."
disable-model-invocation: true
---

# Melhorar a arquitetura

Use o vocabulário de `projetar-modulos` (módulo, interface, profundidade, costura, adaptador, localidade, alavancagem) em todo o relatório.

## 1. Explore

Percorra o código com subagentes de leitura, cada um em uma área. Procure:

- módulos rasos: repassadores, wrappers finos, interfaces tão grandes quanto a implementação;
- conhecimento espalhado: o mesmo formato, regra ou limite em vários lugares;
- mudanças sem localidade: `git log --name-only` mostrando arquivos que sempre mudam juntos;
- código difícil de testar: muitos dublês por teste, ou trechos sem teste por falta de costura;
- dependências de terceiros vazando para o código de negócio.

Leia `GLOSSARY.md` e os ADRs, se existirem: uma decisão registrada não é candidata, a menos que o contexto dela tenha mudado.

## 2. Relatório

Grave `docs/arquitetura/AAAA-MM-DD-candidatos.html`, um HTML único, sem dependências externas, legível impresso. Para cada candidato (de três a oito):

- nome curto e área do código, com caminhos;
- o problema, com a evidência (trecho, contagem, histórico de mudanças);
- o formato aprofundado proposto: a interface nova, em código, e o que fica escondido atrás dela;
- o ganho: localidade, testes que ficam possíveis, código removido;
- o custo e o risco da migração;
- uma nota de prioridade de 1 a 5, com o motivo.

Ordene pela prioridade. Mostre ao usuário o caminho do arquivo e a lista resumida.

## 3. Discuta o escolhido

Quando o usuário escolher um candidato, chame `sabatinar` e `modelar-dominio`. Percorra: restrições, quem chama hoje, a interface final (projete duas vezes, como em `projetar-modulos`), o que fica atrás da costura, quais testes sobrevivem e quais mudam, e a ordem da migração.

A decisão final vira ADR. A execução vira funcionalidade (`definir-funcionalidade`) ou uma spec isolada, conforme o tamanho.
