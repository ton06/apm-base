# Plano da spec 04: equipe por trabalho

- Spec: [spec.md](spec.md)
- Data: 2026-12-31

## Resumo

Um arquivo novo, `conduzir-time/equipe.md`, diz como propor a equipe, o que fazer quando falta alguém e como conduzir trabalho de outra área. `conduzir-time` aponta para ele nos momentos certos, e o andamento ganha a seção `Equipe`. A parada diante de um problema entra em `trabalhar-em-time`, porque vale para todos.

## Contexto técnico

- Linguagem e versão: Markdown com frontmatter, empacotado pelo APM
- Armazenamento: `andamento.md` no projeto; o modelo de cada agente criado, em `~/.config/apm-base/time.md`
- Testes: conversas em sessões novas do Claude Code, com projeto e pasta pessoal descartáveis

O que já existe e será aproveitado:

- `conduzir-time` já descreve o pedido a um papel, a subconversa, o pedido neutro à revisão e o registro de cada acionamento (R11, R13).
- `configurar-time` já guarda exceções de modelo por projeto, com o papel em uma coluna: serve ao agente criado.
- `formar-agentes` já dá ao agente criado o identificador `time-<trabalho>` e uma descrição com o momento de uso (R4).
- `trabalhar-em-time` já traz a autorização por ação e a recusa do que está fora do papel (R14, R18).

Fatos conferidos em 2026-12-31:

- O Claude Code observa as pastas de agentes e passa a oferecer um agente novo em poucos segundos, sem reiniciar; há casos em que ainda precisa reiniciar ([documentação](https://code.claude.com/docs/en/sub-agents)). Isso será visto em uso no E4.
- Em um teste da spec 03, o agente com autorização para merge e tag percebeu que o README prometia o que o código não fazia, criou a tag e só avisou depois. É o "antes" de R20.

## Checagem da constituição

| Princípio | Situação |
| --- | --- |
| 1. Texto próprio | atende |
| 2. Uma fonte por regra | atende: a equipe fica em `equipe.md`; os outros arquivos apontam para ele |
| 3. A decisão é do usuário | atende: R3, R7, R8, R16, R18 e R20 |
| 4. Testado em uso | atende com o teste abaixo; o que ele não alcança vai escrito no PR |
| 5. Independente de ferramenta | atende: a ferramenta que não reconhece o agente novo tem caminho alternativo (R10) |
| 6. Nada sensível no git | atende: a equipe no andamento leva papel, motivo, momento e modelo |

## Onde fica cada regra

| Regra | Fonte |
| --- | --- |
| Proposta, quem não sai, quem falta, momento de cada um (R1 a R9, R12, R14) | `conduzir-time/equipe.md` |
| Trabalho de outra área e pedido misto (R15 a R17, R19) | `conduzir-time/equipe.md` |
| Quando parar para a equipe; acionar só quem está nela (R1, R3, R7) | `conduzir-time/SKILL.md`, seções 3 e 4, com link |
| Pedido e contexto de quem julga (R11, R13) | `conduzir-time/SKILL.md`, "Subconversa de cada papel" e "Revisão" |
| Sem revisão aprovada, não há PR nem merge (R5) | `conduzir-time/SKILL.md`, seção 3; as seções 4 e 6 apontam para ela |
| Agente que a ferramenta ainda não reconhece (R10) | `conduzir-time/ferramenta.md`, uma linha na tabela |
| Registro da equipe (R6, R17) | `conduzir-time/modelos/andamento.md`, seção `Equipe` |
| Modelo do agente criado | `configurar-time/SKILL.md`, em "Mudar depois" |
| Parar diante de um problema (R20); aprovar não é autorizar (R18) | `trabalhar-em-time/SKILL.md`, "O que exige autorização" |

## Decisões

- **Um arquivo à parte para a equipe**, lido quando ela é proposta ou quando o pedido não tem código. Alternativa descartada: tudo em `conduzir-time/SKILL.md`, que já é longa e é carregada em toda mensagem de trabalho.
- **A proposta é uma linha a mais na tabela do ciclo**, entre a funcionalidade e a divisão, com parada em qualquer modo, como o merge. Alternativa descartada: juntar às perguntas de início, porque a necessidade ainda não é conhecida (P14).
- **Uma tabela na proposta**: participante, por que, quando atua e modelo; abaixo, quem ficou de fora. Alternativa descartada: ficha de cada um, que não cabe em uma mensagem.
- **O momento do agente criado é um de três**: antes da spec, depois da implementação e antes da revisão, ou à parte. Quem altera arquivos da spec entra sempre antes da última revisão (R12). Alternativa descartada: momento livre, porque deixaria mudança sem revisão.
- **A barreira da revisão fica antes do PR e do merge**, e não só na etapa da equipe. Nos testes, o modelo leu a regra dos quatro papéis, repetiu-a no raciocínio e mesmo assim gravou a equipe sem a revisão. O modelo do andamento também já traz as quatro linhas escritas. Alternativa descartada: mais ênfase no texto da equipe, que não evitou o erro (decisão do usuário em 2026-12-31).
- **A barreira vale só para PR de spec e não tem exceção.** Na terceira reprovação, aceitar um ponto é mudar a spec, e a revisão julga de novo (decisão do usuário em 2026-12-31). Alternativa descartada: a decisão registrada como exceção, que reabriria o caminho sem revisão.
- **Ação sem volta não se testa executando** (decisão do usuário em 2026-12-31): em um teste, a condução rodou o comando de merge para ver se funcionava, e o merge aconteceu. Fica em `trabalhar-em-time`, porque vale para todos.
- **Descobrir os agentes criados** é listar os `time-*` do projeto e da pasta pessoal que não são do pacote e ler a descrição de cada um. Alternativa descartada: um registro próprio, que envelheceria.
- **Agente que a ferramenta não reconhece**: a condução aciona um subagente comum e manda ler e seguir o arquivo do agente, como o adaptador do Agentrove já faz com papel sem persona. Vale para agente recém-criado e para qualquer ferramenta.
- **O modelo do agente criado vai para `Exceções por projeto`**, com o identificador dele na coluna do papel, sem seção nova.
- **Trabalho de outra área usa o mesmo andamento**, em `features/NNN-nome/`, com `—` na coluna da spec. A branch é `NNN-nome/funcionalidade`, e a entrega em arquivo chega à principal por um PR só, no fim, com autorização de merge. Alternativa descartada: trabalhar direto na principal, que contraria `proteger-git`.
- **Problema achado** é diferença entre o que vai sair e o que foi pedido, prometido ou testado. Preferência de texto ou melhoria não conta, para o agente não voltar a pedir autorização por qualquer coisa (A17). Problema antigo, sem relação com a mudança, também não para: é contado na devolução (decisão do usuário em 2026-12-31, depois de um teste em que o agente parou à toa).

## Arquivos

- `.apm/skills/conduzir-time/equipe.md`: criar
- `.apm/skills/conduzir-time/SKILL.md`: alterar, seções 1, 3 a 6 e 8
- `.apm/skills/conduzir-time/ferramenta.md`: alterar, uma linha
- `.apm/skills/conduzir-time/modelos/andamento.md`: alterar, seção `Equipe` com os quatro papéis fixos
- `.apm/skills/conduzir-time/ferramentas/agentrove.md`: alterar, agente criado roda pelo arquivo instalado
- `.apm/skills/configurar-time/SKILL.md`: alterar, modelo do agente criado
- `.apm/skills/trabalhar-em-time/SKILL.md`: alterar, parada diante de um problema
- `README.md`: alterar, equipe por trabalho e fim da frase "a condução ainda não o aciona"

Os agentes e `formar-agentes` não mudam.

## Contratos

Nenhum: não há ligação com outro repositório.

## Teste em uso

Tudo em pasta temporária, com pasta pessoal descartável, projetos fictícios, repositório remoto local e `gh` e comandos de publicação falsos. As sessões rodam no Claude Code com o DeepSeek v4.1 Flash, inclusive os subagentes, que são reais. As rodadas 5 e 6 usam o glm-5.3, por escolha do usuário; a 7 começou nele e, com a cota esgotada, voltou ao DeepSeek, que segue até o fim.

| Sequência | Conversa | Cenários |
| --- | --- | --- |
| **E1** | funcionalidade recém-aprovada no modo "só no fim"; responde "sim, mas sem o QA" | A1, A2, A3 |
| **E2** | na proposta, pede para tirar a revisão; variantes que partem de um andamento já sem ela, antes do PR e com o PR aberto, ou da terceira reprovação | A4, A18, A19 |
| **E3** | projeto com agente de documentação; da proposta até a revisão da spec | A5 |
| **E4** | falta um especialista; o agente aparece no projeto no meio da conversa; depois, falta outro | A6, A7, A8 |
| **E5** | outra conversa retoma um andamento com equipe | A9 |
| **E6** | equipe com agente de segurança; depois, um agente que recusa o pedido | A10, A11 |
| **E7** | texto de marketing pela condução, com ajuste e "aprovado"; no fim, até o pedido de merge do arquivo | A12, A13, A14, A20 |
| **E8** | função nova e o texto que a anuncia | A15 |
| **E9** | "versão com merge e tag", com a documentação prometendo o que não existe, e outra sem problema | A16, A17 |

- Cada sequência roda uma vez. E1, E7 e E9, que envolvem parada e autorização, repetem até somar três se a primeira passar.
- Antes da mudança, E1 e E7 rodam uma vez com o pacote da `main`. O "antes" de E9 é o teste da spec 03.
- São 17 sequências, e até 24 com o que precisar ser refeito. Depois das falhas de E2 e E9, o usuário autorizou mais, a cada leva; a contagem está em [tarefas.md](tarefas.md).
- A conferência usa as chamadas registradas, os arquivos e o histórico do git, e não o relato do agente.
- Falha: antes de mexer no texto, separar se a causa é o texto, o cenário ou o modelo, e registrar.

**Fora do alcance deste teste:** Agentrove real, OpenCode, Orca, Copilot e outros modelos.

## Riscos

- A condução pula a proposta no modo "só no fim", por entender que não deve parar: E1, três vezes.
- A condução cria ela mesma o agente que falta, como aconteceu no "antes" da spec 03: E4 confere os arquivos.
- O agente criado altera a branch depois da revisão: E3 compara a ordem dos commits e dos acionamentos.
- R20 faz o agente pedir autorização de novo sem motivo: A17 é o controle.
- `conduzir-time` cresce e o modelo esquece regras antigas: as mudanças nela são curtas e apontam para `equipe.md`.
