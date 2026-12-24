# Plano da spec 03: configurar o time

- Spec: [spec.md](spec.md)
- Data: 2026-12-24

## Resumo

Uma skill nova, `configurar-time`, propõe, grava e altera a configuração em `~/.config/apm-base/time.md`. A `conduzir-time` lê esse arquivo e passa nome e modelo a cada acionamento.

## Contexto técnico

- Linguagem e versão: Markdown com frontmatter, empacotado pelo APM 1.0.0
- Armazenamento: um arquivo Markdown na pasta pessoal
- Testes: sessões novas do Claude Code em projeto de exemplo, com pasta de configuração descartável

Fato conferido na [documentação do Claude Code](https://code.claude.com/docs/en/sub-agents#choose-a-model): o modelo passado por acionamento tem prioridade sobre o do arquivo do agente, mas só aceita apelido (`opus`, `sonnet`, `haiku`, `fable`), não o identificador completo.

## Checagem da constituição

| Princípio | Situação |
| --- | --- |
| 1. Texto próprio | atende |
| 2. Uma fonte por regra | atende: a escolha mora em um arquivo; a skill nova cuida dele e `conduzir-time` só o usa |
| 3. A decisão é do usuário | atende: R1, R5, R7 e R9 |
| 4. Testado em uso | atende: um caso por cenário |
| 5. Independente de ferramenta | atende: arquivo comum e uma seção de modelos por ferramenta |
| 6. Nada sensível no git | atende: a configuração fica fora do repositório |

## Decisões

- **Pasta pessoal, e não o repositório.** Alternativa descartada: `docs/time.md`, porque quem clonasse o projeto herdaria os nomes e modelos de outra pessoa.
- **Exceção por projeto no mesmo arquivo.** Alternativa descartada: um arquivo local por projeto, que exigiria mexer no `.gitignore` de cada um.
- **Modelos separados por ferramenta.** O mesmo modelo tem identificadores diferentes em cada uma.
- **Modelo passado no acionamento.** Alternativa descartada: gravar `model` nos agentes instalados, porque a próxima instalação do pacote apagaria a escolha.
- **O modelo da condução é o da conversa.** Um agente não troca o próprio modelo; a configuração guarda a escolha, e a condução avisa quando a conversa está em outro.

## Arquivos

- `.apm/skills/configurar-time/SKILL.md`: criar
- `.apm/skills/configurar-time/modelos/time.md`: criar, modelo do arquivo
- `.apm/skills/conduzir-time/SKILL.md`: alterar, usar nome e modelo
- `.apm/skills/trabalhar-em-time/SKILL.md`: alterar, de onde vem o nome
- `.apm/agents/time-conducao.agent.md`: alterar, atender pedidos de mudança no time
- `README.md`: alterar

## Riscos

- Ler ou gravar fora do repositório pode pedir permissão: a skill explica o motivo e segue sem configuração se for negada.
- O papel roda em outro modelo sem ninguém notar: o teste confere o modelo real na transcrição, não o relato.
