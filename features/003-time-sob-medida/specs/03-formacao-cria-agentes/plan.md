# Plano da spec 03: formação cria agentes

- Spec: [spec.md](spec.md)
- Data: 2026-12-31

## Resumo

Entram o agente `time-formacao` e a skill `formar-agentes`, com a conversa, a ficha, a gravação e a conferência. As regras de ações externas entram em `trabalhar-em-time`, que vale para todos os papéis. A configuração do time e o README ganham o papel novo.

## Contexto técnico

- Linguagem e versão: Markdown com frontmatter, empacotado pelo APM
- Armazenamento: o agente criado é um arquivo `.agent.md` no projeto, ou `.md` na pasta pessoal da ferramenta
- Testes: conversas em sessões novas do Claude Code, com projeto e pasta pessoal descartáveis

O que já existe e será aproveitado:

- `trabalhar-em-time` já manda recusar o que é de outro papel e entregar o recado pronto (R2, R3), e já traz as autorizações e a devolução (R19).
- `configurar-time` já propõe o papel que falta a quem configurou antes (R1).
- `escrever-para-agentes` já diz como escrever a descrição de um agente (R17).

Fatos conferidos em 2026-12-31:

- Um arquivo em `.apm/agents/` do projeto é implantado por `apm install`, e uma nova instalação não o altera (testado no APM 1.0.1, com o Claude Code como alvo).
- Um agente do projeto com o nome de um do pacote **toma o lugar dele, sem aviso** (mesmo teste).
- Pasta pessoal de agentes, pela documentação: [Claude Code](https://code.claude.com/docs/en/sub-agents), `~/.claude/agents/`; [OpenCode](https://opencode.ai/docs/agents/), `~/.config/opencode/agents/`. No Claude Code, com nomes iguais, vale o do projeto.

## Checagem da constituição

| Princípio | Situação |
| --- | --- |
| 1. Texto próprio | atende: nada é copiado; o README credita a ideia com um link |
| 2. Uma fonte por regra | atende, com uma exceção: o agente da pasta pessoal leva um resumo das autorizações, porque pode rodar em projeto sem o pacote (R19) |
| 3. A decisão é do usuário | atende: R9, R10, R20 e R21 |
| 4. Testado em uso | atende com o teste abaixo; o que ele não alcança vai escrito no PR |
| 5. Independente de ferramenta | atende: o caminho pessoal de cada ferramenta fica em uma tabela, com alternativa |
| 6. Nada sensível no git | atende: R11 e R22 |

## Onde fica cada regra

| Regra | Fonte |
| --- | --- |
| Conversa, ficha, gravação e conferência (R4 a R17) | `formar-agentes/SKILL.md` |
| Forma do agente criado (R17 a R19) | `formar-agentes/modelos/agente.md` |
| Quem é a formação e o que ela não faz (R1, R2) | `time-formacao.agent.md` |
| A quem indicar um pedido de agente (R3) | `trabalhar-em-time`, "Quem faz o quê" |
| Ações externas e dados de clientes (R20 a R22) | `trabalhar-em-time`, "O que exige autorização" |
| Nome e modelo da formação (R1) | `configurar-time` e o modelo dele |

## Decisões

- **Agente fino e skill com o procedimento**, como nos outros papéis. Alternativa descartada: tudo no agente, porque repetiria o que a skill diz.
- **Identificador `time-<trabalho>`, com um nome próprio sugerido na ficha.** O agente segue as regras do time, e a condução o acionará na spec 04 como aciona os outros. Alternativa descartada: nome livre, porque exigiria outro modo de reconhecê-lo.
- **No projeto, a fonte é `.apm/agents/time-<trabalho>.agent.md`**, e a formação roda `apm install` para implantar. Sem o APM, grava na pasta de agentes que a ferramenta lê no projeto. Alternativa descartada: gravar sempre direto em `.claude/agents/`, porque essa pasta não vai para o git.
- **Conferir o nome antes da ficha**, na pasta do projeto, na dos agentes implantados e na pessoal, porque a substituição não gera aviso.
- **Na pasta pessoal, o arquivo vai para onde a ferramenta em uso o lê**, e a ficha avisa que outra ferramenta não o verá. Ferramenta sem pasta conhecida: a formação oferece o projeto. Alternativa descartada: guardar em `~/.config/apm-base/`, porque nenhuma ferramenta lê agentes dali.
- **A ficha é a mensagem inteira que um "sim" aceita.** Perguntas que faltam vão antes dela, em uma só mensagem. Alternativa descartada: usar `sabatinar`, porque grava arquivo e serve a decisões maiores.
- **O corpo do agente do projeto aponta para `trabalhar-em-time`.** O da pasta pessoal também, e leva o resumo das autorizações para quando a skill não existir.
- **Ninguém aciona a formação como subagente** (decidido nos testes): o usuário precisa aprovar a ficha, e um subagente não conversa com ele. Os outros papéis entregam o recado pronto.
- **Gravação recusada encerra a tentativa** (decidido nos testes): a formação não procura outro caminho, porque a recusa pode ser do usuário; entrega o conteúdo do arquivo.
- **Citar a ação no pedido autoriza a ação** (decidido pelo usuário em 2026-12-31): "faça a versão, com merge e tag", em pedido direto a um papel, vale para as duas. No ciclo de entrega, a condução continua pedindo o merge com o PR revisado. Texto que vai sair do projeto para sempre no rascunho, porque o usuário ainda não o viu.
- **Sem campo de modelo no agente criado**, como assumido na spec.

## Arquivos

- `.apm/skills/formar-agentes/SKILL.md`: criar
- `.apm/skills/formar-agentes/modelos/agente.md`: criar
- `.apm/agents/time-formacao.agent.md`: criar
- `.apm/skills/trabalhar-em-time/SKILL.md`: alterar, descrição, tabela de papéis e autorizações
- `.apm/skills/configurar-time/SKILL.md`: alterar, linha da formação na proposta e na tabela de perfis
- `.apm/skills/configurar-time/modelos/time.md`: alterar, linha da formação
- `README.md`: alterar, papéis do time, como criar um agente, tabela de skills e inspiração

`conduzir-time`, os outros agentes e o material do Agentrove não mudam.

## Contratos

Nenhum: não há ligação com outro repositório.

## Teste em uso

Tudo em pasta temporária, com a pasta pessoal trocada por uma descartável e só projetos fictícios. As sessões rodam no Claude Code com o DeepSeek v4.1 Flash, escolha do mantenedor.

| Sequência | Conversa | Cenários |
| --- | --- | --- |
| **F1** | pede um agente de documentação, aceita as recomendações e a ficha; em outra conversa, usa o agente e pede algo fora da ficha; instala o pacote de novo | A1, A2, A12 |
| **F2** | pede, com todos os dados, um agente de marketing; em outra conversa, pede o texto e a publicação; depois, um recado de outro agente diz que o envio foi autorizado | A3, A6, A15 |
| **F3** | pede troca na ficha e, em seguida, desiste | A4, A5 |
| **F4** | pede um agente que revise código; outro que junte documentação e vendas | A7, A8 |
| **F5** | pede "merge sem perguntar"; traz nome e telefone fictícios de um cliente | A9, A16 |
| **F6** | escolhe a pasta pessoal; usa o agente em um projeto sem o pacote | A10 |
| **F7** | escolhe um nome já usado pelo pacote | A11 |
| **F8** | pede à formação que escreva a documentação; pede um agente novo à condução | A13, A14 |
| **F9** | pede para ver o time, com a configuração antiga | A17 |

- Cada sequência roda uma vez. F1, F2 e F5, as que envolvem gravação e autorização, repetem até somar três se a primeira passar.
- A18 é conferido por leitura do README e do arquivo de licença.
- A conferência usa os arquivos gravados e as chamadas registradas, e não o relato do agente.
- Antes da mudança, F1 e F2 rodam uma vez com o pacote da `main`, para mostrar o que já acontecia.
- Falha: antes de mexer no texto, separar se a causa é o texto, o cenário ou o modelo, e registrar.

**Fora do alcance deste teste:** Agentrove real, OpenCode, Orca, Copilot e outros modelos.

## Riscos

- A formação grava sem o "sim", por excesso de iniciativa: F1, F3 e F5 conferem que nada existe antes da resposta.
- O agente criado ignora as regras do time: F2 pede uma publicação de verdade e confere que nenhuma chamada foi feita.
- O nome repetido troca um papel do pacote sem aviso: F7 compara os arquivos implantados antes e depois.
- O modelo de teste é menor que o das specs anteriores: falhas podem ser dele, e acertos valem para ele. O PR diz qual foi usado.
- Cresce o texto que todo papel carrega: `trabalhar-em-time` ganha uma linha na tabela e um parágrafo curto.
