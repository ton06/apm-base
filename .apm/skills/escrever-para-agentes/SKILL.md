---
name: escrever-para-agentes
description: "Orienta a escrita de textos que agentes vão ler e seguir: skills (SKILL.md), agentes, instructions, AGENTS.md e CLAUDE.md. Cobre a descrição que dispara a skill, a estrutura, o tamanho e as armadilhas comuns. Use ao criar ou editar uma skill, um agente ou uma instruction, ou ao mexer em AGENTS.md ou CLAUDE.md."
---

# Escrever para agentes

O leitor é um modelo que segue o texto ao pé da letra, carrega o texto inteiro no contexto e não pode perguntar o que você quis dizer.

## Escolha a primitiva certa

- **Instruction** (`.apm/instructions/*.instructions.md`, com `applyTo`): regra que vale **sempre** para certos arquivos ou para toda conversa. Curta, porque é carregada em todo turno.
- **Skill** (`.apm/skills/<nome>/SKILL.md`): procedimento que o agente carrega **quando precisa**. Pode ser longa e ter arquivos de apoio.
- **Agente** (`.apm/agents/<nome>.agent.md`): uma persona com foco, que usa uma ou mais skills. Fino: o procedimento fica na skill.
- **AGENTS.md / CLAUDE.md**: o que vale para o repositório inteiro e não é procedimento: comandos de build e teste, mapa de pastas, convenções. Em repositórios com APM, esses arquivos são gerados por `apm compile`: escreva uma instruction com `applyTo: "**"` em vez de editá-los.

## A descrição decide tudo

O agente só vê o `name` e a `description` de cada skill até decidir carregá-la. A descrição precisa dizer:

1. **o que a skill faz**, em uma frase concreta;
2. **quando usar**: "Use quando o usuário ...", com as palavras que o usuário de fato diria;
3. quando **não** usar, se houver confusão provável com outra skill.

Descrições vagas ("ajuda com testes") disparam errado ou não disparam. Skills que só o usuário deve chamar levam `disable-model-invocation: true` no frontmatter.

## Corpo da skill

- **Passos numerados** para procedimentos; **regras em lista** para critérios.
- **Imperativo e específico:** "rode `npm test`", não "considere verificar os testes".
- **Diga o critério de parada**: uma seção "Concluído quando" com itens verificáveis.
- **Explique o porquê das regras não óbvias**, em uma linha. O agente generaliza melhor uma regra com motivo.
- **Exemplos curtos** de bom e ruim valem mais que parágrafos de explicação.
- **Arquivos de apoio** (modelos, scripts, referências) ficam ao lado e são linkados por caminho relativo; o agente os lê só quando precisa.
- Não repita o que outra skill já diz: aponte para ela pelo nome.

## Armadilhas

- MAIÚSCULAS e "OBRIGATÓRIO" em excesso: o agente trata tudo como urgente e nada se destaca.
- Regras que se contradizem entre arquivos: o agente escolhe uma ao acaso.
- Instruções que dependem de contexto que o agente não tem ("como combinamos").
- Texto longo demais em instructions e em AGENTS.md: custa tokens em todo turno.

## Antes de entregar

Releia como se fosse o agente, sem o contexto da conversa: cada passo é executável? Cada termo está definido ou é óbvio? A descrição dispararia nos casos certos e só neles?
