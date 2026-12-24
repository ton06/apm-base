# Plano da spec 02: condução do time

- Spec: [spec.md](spec.md)
- Data: 2026-12-23

## Resumo

Uma skill nova, `conduzir-time`, descreve o ciclo da condução. O agente `time-conducao` passa a usá-la. O andamento de cada funcionalidade fica em `features/NNN-nome/andamento.md`, que serve de memória entre conversas e de relatório.

## Contexto técnico

- Linguagem e versão: Markdown com frontmatter, empacotado pelo APM 1.0.0
- Frameworks e bibliotecas relevantes: subagentes do Claude Code, acionados pelo nome do agente
- Armazenamento: um arquivo Markdown por funcionalidade
- Testes: sessões novas do Claude Code em projeto de exemplo, com remoto git local e `gh` falso

## Checagem da constituição

| Princípio | Situação |
| --- | --- |
| 1. Texto próprio | atende |
| 2. Uma fonte por regra | atende: as etapas continuam em `conduzir-funcionalidade` e nas skills; a nova skill só trata de coordenação |
| 3. A decisão é do usuário | atende: R4, R5 e R9 |
| 4. Testado em uso | atende: um caso por cenário |
| 5. Independente de ferramenta | atende: o texto fala em "acionar o agente"; R12 cobre quem não tem isso |
| 6. Nada sensível no git | atende: o andamento não guarda endereço nem credencial |

## Decisões

- **Um arquivo só para andamento e relatório.** Alternativa descartada: dois arquivos, porque o relatório repetiria o andamento.
- **O agente `conduzir-funcionalidade` continua.** Ele serve a quem quer conduzir etapa por etapa. Alternativa descartada: fundir os dois, porque mudaria o uso atual.
- **A condução faz o merge.** Os outros papéis recusam autorização repassada, e é ela quem conversa com a pessoa.
- **Quem implementa abre o PR** depois da aprovação da revisão, com `descrever-pr`.

## Arquivos

- `.apm/skills/conduzir-time/SKILL.md`: criar, ciclo da condução
- `.apm/skills/conduzir-time/modelos/andamento.md`: criar, modelo do registro
- `.apm/agents/time-conducao.agent.md`: alterar, usar a skill
- `README.md`: alterar, como pedir trabalho ao time

## Riscos

- A condução faz o trabalho em vez de delegar: conferir as ferramentas usadas na sessão principal.
- O recado à revisão leva opinião da implementação: conferir o texto exato do acionamento.
- Conversa longa perde o fio: o andamento é gravado antes e depois de cada acionamento.
