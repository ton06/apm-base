# Sabatina: reescrita do fluxo de desenvolvimento

- Data de início: 2026-12-21
- Status: concluída

## Decisões

- P1: skills reescritas do zero, com texto próprio; os projetos de origem ficam como crédito de inspiração no README.
- P2: um fluxo único, com o SDD como espinha dorsal, absorvendo a sabatina, o TDD e o `code-review`.
- P3: artefatos em arquivos no repositório, em dois níveis: `features/<funcionalidade>/` e, dentro dela, `specs/<spec>/` com `spec.md`, `plan.md` etc. Cada funcionalidade é quebrada em specs menores para implementação. Publicar no tracker é opcional.
- P4: quatro fases obrigatórias (especificar com sabatina, planejar com tarefas, implementar com TDD, revisar); a constituição é um passo único de setup; checklist e análise são opcionais.
- P5: alvos Claude Code e Copilot; os `handoffs` ficam e os `openai.yaml` saem. Manter os arquivos portáveis para futuras adições (OpenAI/Codex, Google/Gemini etc.).
- P6: nomes de skills e agentes em português, descrevendo com clareza o que fazem.
- P7: `funcionalidade.md` traz problema e objetivo, quem usa, histórias de alto nível, critérios de sucesso, fora do escopo e o índice das specs (ordem e dependências); cada spec aponta para as histórias que cobre.
- P8: uma spec é o que cabe em um PR **dentro do repositório atual**. A funcionalidade mantém a visão do todo: o trabalho que cabe a outro repositório (por exemplo, o back de uma tela feita no front) aparece como pendência daquele repositório.
- P9: pastas numeradas, `features/001-nome/specs/01-nome/` (três dígitos para a funcionalidade, dois para a spec, kebab-case).
- P10: funcionalidade e spec ativas vêm do nome da branch (`001-nome/01-nome`); fora do padrão, o agente pergunta e sugere criar a branch. Sem a pasta `.specify/`.
- P11: sabatina completa em `definir-funcionalidade`; `dividir-em-specs` gera o índice e as pastas; cada spec passa por escrever (sabatina curta) → planejar → implementar com TDD → revisar.
- P12: skills do fluxo `definir-constituicao`, `definir-funcionalidade`, `dividir-em-specs`, `escrever-spec`, `planejar-spec`, `implementar-spec`, `revisar-implementacao`; opcionais `verificar-requisitos` e `analisar-consistencia`; agentes com o mesmo nome e o orquestrador `conduzir-funcionalidade`.
- P13: as 16 skills de apoio são reescritas e renomeadas conforme a lista da P13; saem `to-spec`, `to-tickets`, `implement`, `implement-spec`, `grill-me`, `grill-with-docs`, as `sdd-*`, `wayfinder` e `retro`.
- P14: um único pacote na raiz; `packages/sdd/` é removido.
- P15: a constituição tem a seção `## Repositórios do sistema` (nome curto, papel, URL); o nome curto identifica o repositório nos índices; `definir-constituicao` pergunta por ela.
- P16: cada repositório guarda a sua cópia de `features/<nnn-nome>/funcionalidade.md` com o índice completo e só as specs locais em `specs/`; uma linha no topo indica o repositório canônico; `dividir-em-specs` compara com a canônica quando acessível e aponta divergências.
- P17: índice de specs com as colunas Spec, Repositório, Status (`pendente`/`em andamento`/`pronta`), Depende de e Link; contrato de API em `contracts/` da spec que consome; issue no outro repositório é opcional, com o link na coluna Link.
- P18: com dependência `pendente` em outro repositório, `implementar-spec` segue contra o contrato, com dublê na costura; a revisão registra o teste de integração real como pendente; sem contrato, o agente para e pede o contrato na spec que consome.
- P19: instructions e prompt reescritos do zero e renomeados: `respostas-enxutas`, `mudanca-minima`, `padroes-de-codigo`, `notas-de-release`; `THIRD_PARTY_NOTICES.md` removido; README com crédito de inspiração a todos os projetos de origem.
- P20: saem os agentes `code-reviewer` e `tdd-implementer`; `bug-diagnostician`, `architecture-reviewer` e `issue-triager` viram `diagnosticar-bug`, `melhorar-arquitetura` e `triar-issues`.

## Rodada 1

❓ **P1** - **Texto novo ou adaptação**: as skills devem ser escritas do zero, com as suas palavras e usando as atuais só como referência de ideias? Ou quer manter os textos atuais e só reorganizar e editar?

➡️ Recomendação: escrever do zero. Os arquivos deixam de ser obra derivada, o `THIRD_PARTY_NOTICES.md` fica só com o que for mantido de fato, e os autores ganham um crédito de inspiração no README.

**Resposta:** Siga a recomendação

---

❓ **P2** - **Um fluxo ou dois**: hoje há dois fluxos paralelos que se sobrepõem.

- Matt Pocock: `to-spec` → `to-tickets` → `implement` → `code-review`.
- SDD: `sdd-specify` → `sdd-plan` → `sdd-tasks` → `sdd-implement` → `sdd-converge`.

Quer unificá-los em um fluxo só?

➡️ Recomendação: sim. Um fluxo único com o SDD como espinha dorsal, absorvendo o melhor do outro: a sabatina no lugar do `clarify`, o TDD dentro do `implement` e o `code-review` no lugar do `converge`.

**Resposta:** Siga a recomendação

---

❓ **P3** - **Onde ficam os artefatos**: a especificação, o plano e as tarefas ficam em arquivos no repositório (`specs/NNN-nome/`, como no SDD) ou como issues no tracker, como no fluxo do Matt?

➡️ Recomendação: arquivos no repositório. Eles são versionados junto com o código, revisáveis no PR e funcionam sem integração com o GitHub ou o GitLab. Publicar no tracker fica como passo opcional.

**Resposta:** Siga a recomendação mas mude a base, gostaria de ter uma feature inteira e quebrar elas em specs menores para imeplementação algo como features/<nome_da_feature>/specs/<nome_da_spec>/spec.md, plan.md ...

---

❓ **P4** - **Quantidade de fases**: o SDD tem nove fases (constituição, especificar, esclarecer, planejar, checklist, tarefas, analisar, implementar, convergir). Quer um fluxo enxuto, com quatro fases obrigatórias e o resto opcional?

➡️ Recomendação: sim. As obrigatórias seriam especificar (com sabatina), planejar (com as tarefas), implementar (com TDD) e revisar. A constituição vira um passo único de setup, e checklist e análise ficam como opcionais.

**Resposta:** Siga a recomendação

---

❓ **P5** - **Harnesses alvo**: você usa principalmente o Claude Code e o GitHub Copilot? Isso decide se vale a pena manter os `handoffs` nos agentes, que só o Copilot usa, e os arquivos `agents/openai.yaml`, que são do Codex.

➡️ Recomendação: Claude Code e Copilot. Os `handoffs` ficam e os `openai.yaml` saem.

**Resposta:** Siga a recomendação, mas um observação para futuras adições da openia, google etc..

---

❓ **P6** - **Nomes das skills e dos agentes**: os identificadores ficam em inglês (`specify`, `plan`, `implement`) e o conteúdo em pt-BR?

➡️ Recomendação: sim. Nomes em inglês são mais portáveis e combinam com os comandos que as pessoas já conhecem. O texto continua todo em pt-BR.

**Resposta:** Não, quero os nomes em português renomeia de forma bem clara do que fazem

## Rodada 2

❓ **P7** - **O que fica no nível da funcionalidade**: proposta de conteúdo para `features/<funcionalidade>/funcionalidade.md`:

- o problema e o objetivo;
- quem usa;
- as histórias de usuário em alto nível;
- os critérios de sucesso;
- o que fica fora do escopo;
- o índice das specs, com a ordem e as dependências entre elas.

O detalhe (requisitos, cenários de aceite) fica nas specs.

➡️ Recomendação: sim, com esse conteúdo. O índice de specs é a única lista de trabalho da funcionalidade, e cada spec aponta de volta para as histórias que cobre.

**Resposta:** Siga a recomendação

---

❓ **P8** - **Como quebrar uma funcionalidade em specs**: as specs devem ser fatias verticais? Cada fatia atravessaria todas as camadas (dados, regra, interface), entregaria algo testável de ponta a ponta e viraria um PR. A alternativa é quebrar por camada (uma spec para o backend, outra para a interface).

➡️ Recomendação: fatias verticais. Cada spec cabe em um PR, pode ser revisada e implantada sozinha, e as dependências entre elas ficam explícitas no índice.

**Resposta:** O que cabe em um PR mas sómente o que vai ser implementado no repositório em questão, caso eu tenha um front e back, e esteja atuando no front, preciso ter a visão do todo e saber que tenho uma pendencia de back em outro repositório para ser imeplementado

---

❓ **P9** - **Nomes dos diretórios**: as pastas devem ser numeradas, como `features/001-checkout/specs/01-carrinho/`, para fixar a ordem?

➡️ Recomendação: sim. A funcionalidade recebe três dígitos e a spec dois, com o nome curto em kebab-case.

**Resposta:** Siga a recomendação

---

❓ **P10** - **Funcionalidade e spec ativas**: como o agente descobre em qual funcionalidade e spec está trabalhando? Três opções:

- (a) um arquivo de ponteiro, como o `.specify/feature.json` de hoje;
- (b) o nome da branch, por exemplo `001-checkout/01-carrinho`;
- (c) perguntar sempre.

➡️ Recomendação: (b) o nome da branch. Se a branch não seguir o padrão, o agente pergunta e sugere criar a branch. Assim não há arquivo de estado para ficar desatualizado, e a pasta `.specify/` deixa de existir.

**Resposta:** Siga a recomendação

---

❓ **P11** - **Onde acontece a sabatina**: proposta de fluxo em dois níveis:

1. **Definir a funcionalidade**: sabatina completa, que gera o `funcionalidade.md`.
2. **Dividir em specs**: gera o índice e as pastas.
3. Para cada spec: **especificar** (sabatina curta, só sobre o que a spec ainda deixa em aberto) → **planejar** (gera o plano e as tarefas) → **implementar com TDD** → **revisar**.

➡️ Recomendação: sim, esse fluxo. A sabatina pesada fica na funcionalidade, onde as decisões de produto moram, e as specs herdam essas decisões em vez de repeti-las.

**Resposta:** Siga a recomendação

---

❓ **P12** - **Nomes das skills do fluxo**: a proposta abaixo serve? Cada agente recebe o mesmo nome da sua skill.

| Skill | O que faz |
| --- | --- |
| `definir-constituicao` | setup único: princípios e regras do projeto |
| `definir-funcionalidade` | sabatina e `funcionalidade.md` |
| `dividir-em-specs` | índice de specs e as pastas |
| `escrever-spec` | `spec.md` da fatia |
| `planejar-spec` | `plan.md` e `tarefas.md` |
| `implementar-spec` | execução das tarefas com TDD |
| `revisar-implementacao` | revisão contra os padrões e a spec |
| `verificar-requisitos` (opcional) | checklist de qualidade da spec |
| `analisar-consistencia` (opcional) | spec × plano × tarefas, somente leitura |

➡️ Recomendação: sim, esses nomes, com um agente `conduzir-funcionalidade` como orquestrador.

**Resposta:** Siga a recomendação

---

❓ **P13** - **O que sobrevive fora do fluxo**: proposta para as demais skills.

- **Reescrever e renomear:**
  - `diagnosing-bugs` → `diagnosticar-bug`
  - `tdd` → `desenvolver-com-tdd`
  - `codebase-design` → `projetar-modulos`
  - `domain-modeling` → `modelar-dominio`
  - `prototype` → `prototipar`
  - `research` → `pesquisar`
  - `pr` → `descrever-pr`
  - `grilling` → `sabatinar`
  - `wizard` → `criar-assistente-manual`
  - `git-guardrails-claude-code` → `proteger-git`
  - `writing-for-agents` → `escrever-para-agentes`
  - `triage` → `triar-issues`
  - `improve-codebase-architecture` → `melhorar-arquitetura`
  - `handoff` → `passar-bastao`
  - `setup-matt-pocock-skills` → `configurar-repositorio`
  - `ultra-terse-mode` → `modo-ultraenxuto`
- **Remover:**
  - as absorvidas pelo fluxo: `to-spec`, `to-tickets`, `implement`, `implement-spec`, `grill-me`, `grill-with-docs` e as `sdd-*`;
  - `wayfinder`, porque se sobrepõe à divisão em specs;
  - `retro`.

➡️ Recomendação: sim, essa lista.

**Resposta:** Siga a recomendação

---

❓ **P14** - **Um pacote ou dois**: com o fluxo unificado, quer que tudo fique no pacote raiz e a pasta `packages/sdd/` seja removida?

➡️ Recomendação: sim, um único pacote. Ele instala com um só `apm install`, e o fluxo e as skills de apoio se referenciam sem depender de outro pacote.

**Resposta:** Siga a recomendação

## Rodada 3

A resposta da P8 abriu um ramo novo: funcionalidades que atravessam mais de um repositório.

❓ **P15** - **Mapa dos repositórios do sistema**: para o agente saber que existe um back em outro repositório, alguém precisa listar os repositórios do sistema. Essa lista deve ficar na constituição, com o nome curto, o papel (front, back, mobile, infra) e a URL de cada repositório?

➡️ Recomendação: sim, na constituição, numa seção `## Repositórios do sistema`. O nome curto vira o identificador usado nos índices de specs, e o `definir-constituicao` pergunta por ela no setup.

**Resposta:** Siga a recomendação

---

❓ **P16** - **Onde mora a funcionalidade que atravessa repositórios**: o front e o back precisam ver o todo. Opções:

- (a) **Cópia em cada repositório**: cada um tem o seu `features/001-nome/funcionalidade.md` com o índice completo, e a pasta `specs/` só traz as specs locais. Uma linha no topo indica qual repositório guarda a versão canônica.
- (b) **Um repositório dono**: só ele tem a funcionalidade, e os outros guardam apenas um link. O agente que trabalha no front precisaria ler o outro repositório, o que nem sempre é possível.
- (c) **Um repositório central de especificações**, separado dos de código.

➡️ Recomendação: (a) cópia em cada repositório, com a versão canônica indicada. Cada repositório fica autossuficiente para o agente, e o `dividir-em-specs` compara a cópia local com a canônica sempre que as duas estiverem acessíveis e aponta as divergências.

**Resposta:** Siga a recomendação

---

❓ **P17** - **Como registrar a pendência em outro repositório**: o índice de specs pode ter as colunas Spec, Repositório, Status (`pendente`/`em andamento`/`pronta`), Depende de e Link (issue ou PR no outro repositório)? Além disso, quando a ligação entre os lados for uma API, o contrato ficaria em `contracts/` da spec que consome a API.

➡️ Recomendação: sim, essas colunas e o contrato na spec que consome. Criar a issue no outro repositório é opcional, via issue tracker, e o link dela vai para a coluna Link.

**Resposta:** Siga a recomendação

## Rodada 4

❓ **P18** - **Implementar antes da dependência ficar pronta**: se a spec do front depende de uma spec do back que ainda está `pendente` em outro repositório, o `implementar-spec` pode seguir contra o contrato? Seria assim: um dublê na costura (um cliente falso ou um mock do servidor), testes contra o contrato, e a revisão registrando que o teste de integração real fica pendente até o outro lado estar `pronta`.

➡️ Recomendação: sim, seguir contra o contrato. Sem contrato definido, o agente para e pede que ele seja escrito primeiro na spec que consome.

**Resposta:** Siga a recomendação

---

❓ **P19** - **Instructions e prompt também do zero**: as instructions `terse-responses` (vinda do Caveman) e `minimal-changes` (vinda do Ponytail), a `coding-standards` e o prompt `release-notes` também devem ser reescritos com texto próprio e nome em português? Os nomes seriam `respostas-enxutas`, `mudanca-minima`, `padroes-de-codigo` e `notas-de-release`.

➡️ Recomendação: sim. O repositório fica inteiro com texto próprio, o `THIRD_PARTY_NOTICES.md` pode ser removido e o README passa a dar crédito de inspiração a todos os projetos de origem.

**Resposta:** Siga a recomendação

---

❓ **P20** - **Agentes de apoio**: hoje existem `code-reviewer`, `bug-diagnostician`, `tdd-implementer`, `architecture-reviewer` e `issue-triager`. Com o fluxo novo, `revisar-implementacao` cobre o revisor e `implementar-spec` cobre o implementador com TDD. Os outros três ficariam com o nome da skill que usam: `diagnosticar-bug`, `melhorar-arquitetura` e `triar-issues`.

➡️ Recomendação: sim. Removo `code-reviewer` e `tdd-implementer` e renomeio os outros três.

**Resposta:** Siga a recomendação
