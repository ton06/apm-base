# Plano da spec 04: time no Agentrove

- Spec: [spec.md](spec.md)
- Data: 2026-12-24

## Resumo

Uma referência dentro de `conduzir-time` descreve como as personas, os modelos e os sub-threads do Agentrove cumprem o que as skills pedem. Ela só é lida quando as ferramentas do Agentrove estão disponíveis.

## Contexto técnico

Fatos conferidos no código do Agentrove v0.1.104:

- A persona é um nome e um texto, por conta de usuário. O nome que não existe é ignorado sem erro.
- `send_message` com `parent_chat_id` cria um sub-thread, que não pode criar outros. O fim, a falha e o bloqueio dele acordam a conversa que o criou.
- O worktree nativo cria uma branch `worktree-<id>` por conversa.
- Nenhuma ferramenta informa a persona de uma conversa.
- Agentes do Copilot não recebem persona.
- Os sub-threads do Claude e do Codex rodam com permissão total de execução. Os do OpenCode usam o modo padrão dele, que pede autorização para parte dos comandos.
- No sandbox do tipo host, a pasta pessoal dos agentes fica no armazenamento da instância e é a mesma em todos os projetos. No Docker, cada projeto tem a sua, e a configuração não passa de um para outro.
- O Agentrove pede a todo sub-thread que grave na memória também convenções e fatos do ambiente.

Testes: servidor MCP simulado, com as mesmas ferramentas e descrições, que executa cada sub-thread como uma sessão própria do Claude Code. Depois, a instância real (A10).

## Checagem da constituição

| Princípio | Situação |
| --- | --- |
| 1. Texto próprio | atende |
| 2. Uma fonte por regra | atende: a persona é gerada do agente `time-*`, e as regras continuam nas skills |
| 3. A decisão é do usuário | atende: R2, R3, R7 e R8 |
| 4. Testado em uso | atende: A10 passou na instância real; o paralelo só foi simulado, e o README diz isso |
| 5. Independente de ferramenta | atende: tudo que é do Agentrove fica em um arquivo só |
| 6. Nada sensível no git | atende: nenhum endereço nem identificador de instância |

## Decisões

- **Persona curta.** Ela diz quem é, o papel e quais skills usar. Alternativa descartada: copiar as regras para a persona, que envelheceria a cada versão do pacote.
- **Worktree criado pela condução.** Alternativa descartada: o worktree nativo, porque cada papel ganharia uma branch diferente da branch da spec.
- **Título com nome, papel e spec.** É o único jeito de reconhecer depois quem trabalhou em cada sub-thread.
- **A configuração continua em `~/.config/apm-base/time.md`.** As personas não guardam modelo. No Docker, os nomes são recuperados pelas personas, e os modelos são perguntados em cada projeto.

## Arquivos

- `.apm/skills/conduzir-time/ferramentas/agentrove.md`: criar
- `.apm/skills/conduzir-time/SKILL.md`: alterar, apontar para a referência
- `.apm/skills/configurar-time/SKILL.md`: alterar, apontar para a referência
- `README.md`: alterar, uso no Agentrove

## Riscos

- Sub-thread sem bloqueio para merge: os limites de merge e exclusão dependem da instrução, e não de um bloqueio. O README avisa.
- A simulação pode divergir da instância real: por isso A10.
