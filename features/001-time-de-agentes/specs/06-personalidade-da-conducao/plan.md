# Plano da spec 06: personalidade da condução

- Spec: [spec.md](spec.md)
- Data: 2026-12-24

## Resumo

Uma seção nova em `~/.config/apm-base/time.md` guarda a personalidade. `configurar-time` a altera, e `trabalhar-em-time` manda a condução usá-la no lugar do traço que vem no agente.

## Checagem da constituição

| Princípio | Situação |
| --- | --- |
| 1. Texto próprio | atende |
| 2. Uma fonte por regra | atende: como mudar fica em `configurar-time`; como usar, em `trabalhar-em-time` |
| 3. A decisão é do usuário | atende: R3 e R4 |
| 4. Testado em uso | A1 a A5 no Claude Code; A6 em Agentrove simulado |
| 5. Independente de ferramenta | atende: só a persona é do Agentrove, e fica no arquivo dele |
| 6. Nada sensível no git | atende: a escolha é pessoal e fica fora do repositório |

## Decisões

- **Seção opcional.** Sem ela, vale o traço do agente. Quem já tem o arquivo não precisa mudar nada.
- **Não entra na proposta inicial.** Ela já pede nomes e modelos; a personalidade muda só quando a pessoa pede.
- **Só o tom.** Alternativa descartada: gravar o texto do usuário sem filtro, porque uma frase como "não pergunta nada" passaria por cima das autorizações.

## Arquivos

- `.apm/skills/configurar-time/SKILL.md` e `modelos/time.md`: alterar
- `.apm/skills/trabalhar-em-time/SKILL.md`: alterar
- `.apm/agents/time-conducao.agent.md`: alterar
- `.apm/skills/conduzir-time/ferramentas/agentrove.md`: alterar
- `README.md`: alterar

## Riscos

- Uma personalidade falante pode alongar as respostas ou esconder um aviso. As partes da devolução continuam obrigatórias, e A2 confere.
