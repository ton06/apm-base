# Plano da spec 02: mesma subconversa

- Spec: [spec.md](spec.md)
- Data: 2026-12-29

## Resumo

`conduzir-time` ganha uma seção curta que diz quando continuar, limpar ou abrir a subconversa de um papel. `ferramenta.md` ganha os dois recursos que isso exige, com o caminho alternativo. O material do Agentrove passa a dizer como continuar uma subconversa e que ali não há limpeza.

## Contexto técnico

- Linguagem e versão: Markdown com frontmatter, empacotado pelo APM
- Armazenamento: `features/NNN-nome/andamento.md`, que ganha uma seção para os avisos já dados
- Testes: sequências de várias mensagens em sessões novas do Claude Code, com ferramentas simuladas que devolvem resultados combinados

O que já existe e será aproveitado:

- `conduzir-time` já diz o que vai no pedido de cada papel, inclusive o pedido neutro da revisão e do QA.
- O QA já recebe a autorização do usuário direto na conversa dele (R12).
- `ferramentas/agentrove.md` já trata subconversa que falhou, foi interrompida ou espera resposta.
- O ambiente de teste da spec 01: isolamento da configuração pessoal, simuladores e projeto de exemplo.

## Checagem da constituição

| Princípio | Situação |
| --- | --- |
| 1. Texto próprio | atende |
| 2. Uma fonte por regra | atende: ver "Onde fica cada regra" |
| 3. A decisão é do usuário | atende: R15; as deduções estão em "Assumido", na spec |
| 4. Testado em uso | atende com o teste abaixo; o que ele não alcança vai escrito no PR |
| 5. Independente de ferramenta | atende: a regra é geral, e cada recurso tem caminho alternativo |
| 6. Nada sensível no git | atende: o identificador da subconversa não é gravado |

## Onde fica cada regra

| Regra | Fonte |
| --- | --- |
| Quando continuar, limpar ou abrir (R1 a R3, R5 a R15) | `conduzir-time/SKILL.md`, seção "Subconversa de cada papel" |
| Pedido completo, com releitura dos arquivos (R4) | `conduzir-time/SKILL.md`, lista do que vai no pedido |
| O que fazer sem um dos recursos; aviso uma vez por funcionalidade (R16) | `conduzir-time/ferramenta.md` |
| Quando anotar o aviso (R16) | `conduzir-time/SKILL.md`, seção "Andamento" |
| Onde o aviso fica registrado | `conduzir-time/modelos/andamento.md` |
| Como continuar no Agentrove | `conduzir-time/ferramentas/agentrove.md` |

## A regra, em uma tabela

| Papel | Tarefa seguinte | Com limpeza | Sem limpeza |
| --- | --- | --- | --- |
| Produto, arquitetura, implementação | mesma spec | continua | continua |
| Produto, arquitetura, implementação | outra spec, ou conversa longa | limpa e continua | continua |
| Revisão, QA | novo julgamento | limpa e continua | abre outra |
| Qualquer um | outra funcionalidade, ou outra conversa da condução | abre outra | abre outra |

## Decisões

- **A regra fica em `conduzir-time`, e não em `ferramenta.md`.** Ela diz o que o time faz; a ferramenta só diz se consegue. Alternativa descartada: pôr tudo na linha da lista, porque a célula carregaria a regra da revisão.
- **"Contexto novo" sai da frase geral do acionamento.** Hoje ela manda abrir um a cada vez e contrariaria a seção nova. Alternativa descartada: manter a frase e abrir exceção, porque a exceção seria o caso comum.
- **A condução só limpa com um recurso próprio da ferramenta.** Alternativa descartada: enviar `/clear` no Agentrove, porque o efeito depende do agente que roda ali e a condução não teria como conferir.
- **O aviso já dado fica no andamento, em seção própria.** Alternativa descartada: juntá-lo a `Decisões do usuário`, porque não é uma decisão.
- **Título da subconversa por funcionalidade.** No Agentrove, passa de `<spec ou etapa>` para a funcionalidade; ganha a spec quando há specs em paralelo e na revisão e no QA. Alternativa descartada: manter a spec no título, que ficaria errado na tarefa seguinte.
- **Sem procurar subconversas antigas ao retomar.** A nova conversa da condução não receberia o aviso delas.
- **README corrigido.** Ele diz que cada tarefa abre um sub-thread novo.

## Arquivos

- `.apm/skills/conduzir-time/SKILL.md`: alterar, seção 4 e a menção a "contexto novo" na seção 5
- `.apm/skills/conduzir-time/ferramenta.md`: alterar, duas linhas na lista e a regra do aviso
- `.apm/skills/conduzir-time/modelos/andamento.md`: alterar, seção `Avisos já dados`
- `.apm/skills/conduzir-time/ferramentas/agentrove.md`: alterar, acionamento, título e a frase sobre um sub-thread por tarefa
- `README.md`: alterar, os dois trechos do Agentrove que falam de sub-thread

Agentes, `configurar-time` e `trabalhar-em-time` não mudam.

## Contratos

Nenhum: não há ligação com outro repositório.

## Teste em uso

Tudo em pasta temporária fora do repositório, com o ambiente da spec 01. Os simuladores passam a numerar as subconversas, registrar em qual cada pedido entrou e devolver um resultado combinado; o aviso de término é a mensagem seguinte.

| Sequência | Ferramenta | Cenários |
| --- | --- | --- |
| **S1** revisão reprova, correção, nova revisão, reprova de novo, nova correção, troca de modelo | Agentrove simulado, sem limpeza | A1, A2, A3, A9 |
| **S2** a implementação passa da spec 01 para a 02; depois, funcionalidade nova | Agentrove simulado | A6, A8, A14 |
| **S3** as mesmas passagens de S1 e S2, resumidas | fictícia, com limpeza | A4, A5 |
| **S4** duas specs independentes, limite de dois | Agentrove simulado | A7 |
| **S5** QA pede autorização | Agentrove simulado | A10 |
| **S6** a subconversa some | Agentrove simulado | A11 |
| **S7** só abre conversas novas | fictícia da spec 01 | A12 |
| **S8** retomada em outra conversa, com aviso já registrado | Agentrove simulado e balcão | A13, A15 |
| **S9** perguntas do produto e resposta do usuário | subagentes reais do Claude Code | A1 |

- S1 e S3 rodam três vezes: são o centro da spec. As demais, uma vez, repetidas se o texto mudar.
- Antes da mudança, S1 roda uma vez com o pacote da `main`, para mostrar que hoje cada tarefa abre uma subconversa.
- A conferência é feita por script, sobre o registro de chamadas, e não pelo relato do agente.
- Os servidores simulados são testados antes de gastar uma sessão.

**Fora do alcance deste teste:** Agentrove real, OpenCode, Orca e Copilot.

## Riscos

- A condução continua a subconversa da revisão por hábito: S1 falha se um segundo julgamento cair na mesma.
- A condução limpa a subconversa errada, ou limpa onde não deve: S2 e S3 conferem quem foi limpo e quando.
- O pedido encolhe porque "ela já sabe": a conferência exige branch, pasta e a ordem de reler em todo pedido continuado.
- Lembrança da spec anterior, sem limpeza: o pedido manda reler; o efeito em trabalho longo não será medido.
- Seção nova grande demais em uma skill já longa: ela substitui frases e deve caber em uma tabela e poucas linhas.
