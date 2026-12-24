# Plano da spec 01: papéis do time

- Spec: [spec.md](spec.md)
- Data: 2026-12-23

## Resumo

Cinco agentes curtos, um por papel, que apontam para as skills existentes. As regras comuns ao time ficam em uma skill nova, `trabalhar-em-time`. Duas skills existentes passam a dizer que a lista de repositórios não bloqueia.

## Contexto técnico

- Linguagem e versão: Markdown com frontmatter, empacotado pelo APM 1.0.0
- Frameworks e bibliotecas relevantes: Claude Code (execução) e Copilot (só implantação)
- Armazenamento: nenhum
- Testes: sessões novas do Claude Code em um projeto de exemplo temporário, com a persona ativa

## Checagem da constituição

| Princípio | Situação |
| --- | --- |
| 1. Texto próprio | atende |
| 2. Uma fonte por regra | atende: regras comuns só em `trabalhar-em-time`; passos só nas skills do fluxo |
| 3. A decisão é do usuário | atende: R6 e R7 |
| 4. Testado em uso | atende: um caso por cenário |
| 5. Independente de ferramenta | atende: só `name` e `description` no frontmatter |
| 6. Nada sensível no git | atende |

## Decisões

- **Arquivos com nome do papel** (`time-revisao`), não da persona. Alternativa descartada: `vera.agent.md`, porque o nome é escolha de cada pessoa.
- **Agentes novos, sem mexer nos treze atuais.** Alternativa descartada: transformar os atuais em personas, porque eles são por etapa e um papel cobre várias.
- **Regras comuns em uma skill.** Alternativa descartada: repetir em cada agente, porque viola o princípio 2.
- **A revisão não edita por instrução, não por bloqueio de ferramenta.** Alternativa descartada: campo `tools`, porque os nomes mudam de ferramenta para ferramenta (princípio 5).

## Arquivos

- `.apm/skills/trabalhar-em-time/SKILL.md`: criar, regras comuns do time
- `.apm/agents/time-{conducao,produto,arquitetura,implementacao,revisao}.agent.md`: criar
- `.apm/skills/definir-constituicao/SKILL.md` e `modelos/constituicao.md`: alterar, lista informativa
- `.apm/skills/dividir-em-specs/SKILL.md`: alterar, repositório fora da lista
- `README.md`: alterar, seção do time e tabelas

## Riscos

- A persona ignora a skill comum: os casos A5, A6 e A7 mostram, porque essas regras só existem nela.
- Nomes parecidos com os agentes por etapa confundem a escolha automática: as descrições dizem "papel do time"; conferir que um pedido comum continua chamando a skill da etapa.
