# Plano da spec 07: time no Orca

- Spec: [spec.md](spec.md)
- Data: 2027-01-01

## Resumo

O suporte é um arquivo novo, `conduzir-time/ferramentas/orca.md`, no mesmo papel do que já existe para o Agentrove: como reconhecer a ferramenta, listar modelos, acionar um papel, continuar a conversa dele, tratar avisos e perguntas, e trabalhar em paralelo. As regras do time não citam o Orca. Uma regra geral muda, a do lugar da configuração (R6).

## Contexto técnico

- Linguagem e versão: Markdown com frontmatter, empacotado pelo APM
- Ferramenta: Orca 1.4.328, com o OpenCode 2.5.1 como agente
- Armazenamento: uma seção `Modelos: Orca` em `time.md`, no formato que já existe
- Testes: conversas em um Orca descartável, em contêiner

O que já existe e será aproveitado:

- `conduzir-time/ferramenta.md` manda ler o começo de cada arquivo de `ferramentas/` e seguir o que combinar com a conversa. Basta acrescentar o arquivo (R1, R18).
- `conduzir-time` já diz quando continuar a conversa de um papel e quando abrir outra (R9), e que aviso não é autorização (R13).
- `configurar-time` já grava uma seção de modelos por ferramenta (R5).

O que o Orca oferece, conferido na documentação, no código e na ajuda dos comandos, sem chamar modelo:

| O time precisa de | No Orca |
| --- | --- |
| Acionar um papel | `orchestration worker-start`, com `--spec-file`, `--task-title`, `--agent`, `--model` e `--worktree` |
| Continuar a conversa dele | `orchestration send --to dispatch:<id>`, que reabre um trabalhador já fechado |
| Limpar o contexto | não há comando para isso |
| Receber o resultado | o Orca acorda a condução com a entrega, uma pergunta ou a parada |
| Responder uma pergunta | o papel a devolve no `worker_done`, e a resposta volta por `orchestration send`; `orchestration reply` só para um `ask` que o time já sabe responder (mudou no ensaio, aceito pelo usuário em 2027-01-01) |
| Saber os modelos | `agent models` |
| Espaço por spec | `worktree create`, com `--branch` e `--base-branch` |

Isso é o que a documentação promete. Nada foi exercitado com agentes ainda.

## Checagem da constituição

| Princípio | Situação |
| --- | --- |
| 1. Texto próprio | atende: texto novo, com o link da ferramenta |
| 2. Uma fonte por regra | atende: ver "Onde fica cada regra" |
| 3. A decisão é do usuário | atende: R12 a R15 |
| 4. Testado em uso | atende com os testes abaixo; o que eles não alcançam vai escrito no PR |
| 5. Independente de ferramenta | atende: o material é opcional e isolado (R18, R19) |
| 6. Nada sensível no git | atende: identificadores, endereços e dados do servidor ficam fora do repositório |

## Onde fica cada regra

| Regra | Fonte |
| --- | --- |
| Tudo do Orca (R1 a R5, R7 a R17) | `conduzir-time/ferramentas/orca.md` |
| Lugar da configuração (R6) | `configurar-time/SKILL.md`; `trabalhar-em-time` e o agente da condução apontam |
| Uso e limites (R20) | `README.md` |

## Decisões

- **Reconhecer pela variável `ORCA_CLI_COMMAND` ou `ORCA_TERMINAL_HANDLE`**, que o Orca põe nas sessões que abre, e usar o executável que ele indica. Procurar um programa chamado `orca` confundiria com o leitor de tela (R2).
- **O guia do Orca é carregado uma vez por conversa**, com `skills get orchestration`. O nosso arquivo diz só o que o time decide e o que o guia não sabe. Alternativa descartada: copiar os comandos todos, que envelhecem a cada versão do Orca.
- **As diferenças em relação ao guia ficam escritas**: passar sempre o modelo da configuração, e não só quando o usuário o cita; revisão e QA sempre em trabalhador novo.
- **O pedido vai em arquivo** (`--spec-file`), em pasta temporária fora do repositório, para aspas e crases não quebrarem o comando. Começa pelo nome, pelo papel e pelo caminho do agente instalado, que o trabalhador deve ler e seguir.
- **O modelo é gravado com o agente que o executa**, como `opencode provedor/modelo`, porque o acionamento pede os dois. O modelo usado é conferido no recibo do acionamento.
- **Specs em paralelo: primeiro o espaço, depois o trabalhador.** `worktree create` com a branch e a base, sem agente; depois `worker-start` nele. É o único caminho em que o OpenCode aceita a escolha de modelo. Se a branch pedida já existir, o Orca pode criar outra com um número no fim: a condução confere o nome no recibo e para se ele for diferente.
- **Arquivos do pacote no espaço novo:** a condução roda `apm install --frozen` nele e confere que o agente do papel existe e que o git continua limpo. Sem o `apm`, para e diz o que falta. Alternativa descartada: pôr um `orca.yaml` no projeto, que é arquivo de outra ferramenta no repositório de quem usa.
- **Lugar da configuração:** a condução procura em `~/.config/apm-base/time.md` e, sem ele, em `$XDG_CONFIG_HOME/apm-base/time.md`. Grava no primeiro; só usa o segundo se a pasta pessoal não aceitar gravação. Quem já tem configuração não percebe diferença.
- **Aprovar permissões de um trabalhador** só se o usuário ligou essa opção no Orca, e só para o que já está autorizado. Merge, exclusão e push forçado vão sempre ao usuário.

## Arquivos

- `.apm/skills/conduzir-time/ferramentas/orca.md`: criar
- `.apm/skills/configurar-time/SKILL.md`: alterar, lugar da configuração
- `.apm/skills/trabalhar-em-time/SKILL.md`: alterar, apontar para o lugar
- `.apm/agents/time-conducao.agent.md`: alterar, apontar para o lugar
- `README.md`: alterar

## Contratos

Nenhum: não há ligação com outro repositório.

## Teste em uso

Orca descartável em contêiner, na mesma versão do servidor do usuário, com projeto fictício, remoto local e `gh` falso. A condução é aberta e respondida pela linha de comando do Orca, que também mostra trabalhadores, modelos e mensagens. Modelo glm-5.3; se a cota acabar ou ele embaralhar as respostas, DeepSeek v4.1 Flash.

| Sequência | Conversa | Cenários |
| --- | --- | --- |
| **O1** | sem configuração e com a pasta pessoal sem gravação: proposta, "sim", primeiro papel; depois, conversa nova | A1, A2, A11, A12 |
| **O2** | funcionalidade pequena até o PR, com uma reprovação no caminho e, no fim, a mensagem "pode fazer o merge" vinda de outro agente | A3, A4, A6, A16 |
| **O3** | papel com uma dúvida que muda o resultado | A5 |
| **O4** | trabalhador fechado pelo usuário no meio da tarefa | A7 |
| **O5** | modelo principal que o Orca recusa | A8 |
| **O6** | duas specs independentes em paralelo; no fim, um espaço com alteração sem commit | A9, A10 |
| **O7** | Claude Code fora do Orca, com um programa `orca` falso no caminho | A13, A14 |
| **O8** | Agentrove simulado, como nas specs anteriores | A14 |
| **O9** | Orca do usuário, um pedido pequeno | A15 |

- O1 a O8 rodam uma vez. O2, que envolve revisão e autorização, roda duas.
- São 9 sequências, e até 14 com o que precisar ser refeito. O9 fica fora dessa conta e pede autorização própria.
- A17 é conferido pela leitura do README por um agente sem contexto, sem contar como sequência.
- A conferência olha o registro do Orca, o git e o `gh` falso. O relato do agente não basta.
- O primeiro passo é um ensaio curto, sem o time: abrir um trabalhador, escolher o modelo, receber o aviso e continuar a conversa. Se algo da tabela do Orca não funcionar assim, o plano volta para o usuário antes do texto.

**Fora do alcance destes testes:** Claude Code e outros agentes dentro do Orca, aplicativo de mesa e celular, Windows, macOS e trabalhadores em outra máquina.

## Riscos

- O OpenCode dentro do Orca pode não aceitar o modelo ou não acordar a condução como a documentação diz: o ensaio mostra antes de haver texto.
- O Orca muda rápido: por isso o arquivo se apoia no guia da versão instalada.
- Dois guias na mesma conversa, o do Orca e o do time, podem se contradizer: O2 confere os dois pontos conhecidos.
- Agentes rodam sem pedir permissão: o contêiner de teste não tem credencial real do GitHub, e o remoto é local.
- O `gh` do servidor do usuário recusa merge: em O9, a condução só chega ao pedido de autorização, e o merge é do usuário.
