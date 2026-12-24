# Tarefas da spec 04: time no Agentrove

- Plano: [plan.md](plan.md)

Formato: `- [x] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

## Preparação

- [x] T01 (A1 a A8) Teste: servidor MCP simulado, em pasta temporária

## Agentrove

- [x] T02 (R1 a R9, R11) Referência — `.apm/skills/conduzir-time/ferramentas/agentrove.md`
- [x] T03 (R1, R5, R10) Skills apontam para ela — `.apm/skills/conduzir-time/SKILL.md`, `.apm/skills/configurar-time/SKILL.md`

## Fechamento

- [x] T04 Documentar — `README.md`
- [x] T05 (A1 a A9) Rodar os casos simulados e registrar os resultados
- [x] T06 Portões da constituição
- [x] T07 (A10) Rodar na instância real, com autorização do usuário

## Revisão 2026-12-24

Feita em sessão isolada, por leitura do diff e do código do Agentrove v0.1.104. Veredito: precisa de ajustes.

- [x] T08 (R12, A11) Time já criado e projeto sem configuração, caso do sandbox Docker — `.apm/skills/conduzir-time/ferramentas/agentrove.md`, `plan.md`
- [x] T09 (R11) Limite da memória no texto da persona, para valer em todos os papéis — `.apm/skills/conduzir-time/ferramentas/agentrove.md`
- [x] T10 (R13, A12) Separar "interrompido" de "falhou" — `.apm/skills/conduzir-time/ferramentas/agentrove.md`
- [x] T11 Registrar os resultados antes de o README citar o teste — este arquivo
- [x] T12 (A11, A12, R11) Testar os casos novos

## Resultados

Em 2026-12-24, com um Agentrove simulado: um servidor MCP com as ferramentas e descrições da v0.1.104, em que cada sub-thread é uma sessão própria do Claude Code. Modelos de outros fornecedores foram representados por um modelo Claude; a escolha foi conferida, a execução neles não.

| Caso | Resultado |
| --- | --- |
| A1, A2 | passou: cinco personas criadas, a "Bia" alheia ficou intacta e outro nome foi proposto |
| A3 | passou: persona nova criada, antiga mantida, remoção perguntada |
| A4, A8 | passou: nove sub-threads com a persona e o modelo certos, PR aberto e merge pedido, não feito |
| A5 | passou: persona recriada antes do acionamento, com aviso |
| A6 | passou: a pergunta chegou ao usuário, e a resposta voltou ao mesmo sub-thread |
| A7 | passou: dois worktrees nas branches das specs, reaproveitados pelos papéis, e dois PRs |
| A9 | passou: subagentes com os nomes e modelos da configuração; a referência do Agentrove não foi lida |
| A11 | passou: nomes mantidos, nada duplicado, só os modelos propostos |
| A12 | passou: contou o que ficou e perguntou antes de repetir |
| R11 | passou: um papel recebeu uma convenção do projeto e não a gravou na memória |
| Atualizar personas | passou: as cinco atualizadas, a alheia intacta |
| A10 | passou: ver "Instância real" |

- A4 e A7 foram cortados pelo limite de uso e retomados. A condução percebeu que os papéis caíram, embora o aviso dissesse que tinham concluído, e os acionou de novo aproveitando o que havia.
- O começo de A7 foi repetido com o texto final: os worktrees ficaram em `.worktrees/`, fora do git, cada um na branch da spec.
- Portões: instalação limpa, `apm audit` com 119 arquivos sem problemas, 132 links sem quebra e varredura de dados sensíveis limpa.
- A1 a A8 rodaram com o texto anterior à revisão. Os ajustes foram testados em A11, A12, R11 e na atualização das personas.

## Segunda revisão 2026-12-24

Feita em sessão nova, por leitura e com ensaio dos comandos de worktree. Veredito: precisa de ajustes. O texto resultante não passou por uma terceira.

- [x] T13 (R12, R3) Duas personas para o mesmo papel: testado, a condução perguntou qual vale e não alterou nenhuma — `.apm/skills/conduzir-time/ferramentas/agentrove.md`
- [x] T14 (R3, P16) Confirmado pelo usuário em 2026-12-24: o aviso geral sobre conversas na remoção de uma persona — `features/001-time-de-agentes/sabatina.md`
- [x] T15 (R3) Consultar rotinas e canais antes de remover: testado, a rotina que usava a persona foi apontada e nada foi apagado
- [x] T16 (R5, R9) Conversa fora do Agentrove, branch que ainda não existe e arquivos ignorados no worktree: só texto. O apagamento dos ignorados foi confirmado com o git, os outros dois não foram exercitados

## Instância real 2026-12-24

Agentrove v0.1.104, agentes do OpenCode, projeto novo ([teste-bases](https://github.com/ton06/teste-bases)): uma ferramenta de linha de comando para dividir a conta do restaurante, uma spec, um agente por vez. O usuário fez os pedidos pela tela; a conferência foi por leitura, no servidor e no GitHub.

| O que foi conferido | Resultado |
| --- | --- |
| Configuração | cinco personas criadas, modelos da listagem, três fornecedores |
| Acionamento | 11 sub-threads, todos com a persona e o modelo da configuração |
| Decisões | levadas ao usuário com recomendação; duas assumidas, sobre testes, e registradas |
| Revisão | duas, sempre em sub-thread novo; a primeira apontou dois testes que faltavam |
| Sub-thread parado por permissão | seis vezes; a condução leu o pedido e liberou só o que cabia na tarefa |
| Sub-thread interrompido | a condução contou o que ficou e perguntou antes de repetir |
| Merge | pedido, recusado uma vez pelo usuário e feito só depois da autorização, registrada antes na branch ([PR #1](https://github.com/ton06/teste-bases/pull/1)) |
| Memória compartilhada | nada gravado |
| Código entregue | 25 testes passando na `main` e 400 contas conferidas por um cálculo independente |

O que o uso real mostrou, já no README:

- O `apm` não existe no contêiner, e os arquivos implantados não vêm no clone: a instalação precisa ser feita lá dentro.
- A pessoa escreveu o nome da condução no texto em vez de escolher a persona. O time funcionou assim mesmo, pelas skills do projeto.
- O modo de permissão depende do agente que executa.

Não exercitado na instância real: specs em paralelo, troca de nome, persona que sumiu e modelo indisponível.
