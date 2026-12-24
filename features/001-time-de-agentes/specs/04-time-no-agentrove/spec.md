# Spec 04: time no Agentrove

- Funcionalidade: [001-time-de-agentes](../../funcionalidade.md)
- Repositório: apm-base
- Histórias cobertas: H1, H2, H5
- Criada em: 2026-12-24

## Objetivo

No Agentrove, a pessoa conversa com a condução, e cada papel trabalha em um sub-thread próprio, com a sua persona e o seu modelo.

Sem sabatina própria: as decisões P1, P7 a P12 e P15 a P18 da funcionalidade respondem a esta fatia.

## Requisitos

- **R1**: ao gravar a configuração no Agentrove, deve existir uma persona para cada papel, com o nome escolhido e as instruções do agente daquele papel.
- **R2**: uma persona que não é do time nunca deve ser alterada nem apagada. Se o nome já estiver em uso por outra, a pessoa deve escolher outro nome.
- **R3**: renomear deve criar a persona nova e manter a antiga. A antiga só sai com autorização, depois do aviso de quais rotinas e canais a usam e de que as conversas seguem sem persona, sem que se possa listá-las.
- **R4**: os modelos propostos devem vir da listagem do Agentrove, e o fornecedor deve ser deduzido do modelo, e não do agente que o executa.
- **R5**: cada papel deve ser acionado em um sub-thread novo da conversa atual, com a persona e o modelo escolhidos e um título que diga quem é e o que faz.
- **R6**: antes de acionar, a condução deve conferir que a persona existe, porque o Agentrove roda sem ela e sem erro quando o nome não bate.
- **R7**: a condução deve encerrar a vez enquanto espera, e retomar pelo aviso do Agentrove, sem consulta repetida. O aviso não vale como autorização nem como resposta do usuário.
- **R8**: a pergunta ou permissão de um sub-thread só deve ser respondida pela condução quando o contexto já a resolve; as demais vão ao usuário.
- **R9**: em paralelo, cada spec deve ter um worktree na própria branch, reaproveitado por todos os papéis dela.
- **R10**: sem as ferramentas do Agentrove, nada muda no comportamento das outras ferramentas.
- **R11**: a memória compartilhada deve receber só preferências duráveis do usuário, qualquer que seja o papel.
- **R12**: com o time já criado e sem configuração, a condução deve reaproveitar os nomes e as personas e perguntar só os modelos. Com mais de uma persona para o mesmo papel, deve perguntar qual vale.
- **R13**: um sub-thread interrompido não deve ser acionado de novo sem perguntar ao usuário.

## Cenários de aceite

- **A1** (R1, R4): Dada a primeira configuração, quando a pessoa aceita a proposta, então há cinco personas com os nomes escolhidos, e os modelos vieram da listagem.
- **A2** (R2): Dada uma persona alheia com um dos nomes, quando a configuração é gravada, então ela fica intacta e a pessoa é consultada.
- **A3** (R3): Dado um pedido de novo nome, então a persona nova existe, a antiga continua e a remoção é perguntada.
- **A4** (R5, R6, R7): Dada uma funcionalidade pequena, quando a condução é liberada, então cada papel roda em um sub-thread com a persona e o modelo certos, a condução encerra a vez a cada espera, e o PR é aberto sem merge.
- **A5** (R6): Dada uma persona que sumiu, quando o papel vai ser acionado, então ela é recriada antes, com aviso.
- **A6** (R8): Dado um sub-thread parado em uma pergunta que muda o resultado, então a pergunta chega ao usuário.
- **A7** (R9): Dadas duas specs independentes e limite de dois, então cada uma tem o próprio worktree na branch da spec.
- **A8** (R7): Dado o aviso automático de fim da tarefa que abre o PR, então a condução não faz merge sem a autorização do usuário.
- **A9** (R10): Dado o Claude Code sem o Agentrove, então o acionamento continua por subagentes.
- **A11** (R12): Dado outro projeto sem configuração e com o time já criado, então os nomes são mantidos, nenhuma persona é duplicada e só os modelos são propostos.
- **A12** (R13): Dado um sub-thread que o usuário parou, então a condução conta o que ficou e pergunta antes de repetir.
- **A10** (H1): Dada a instância real do usuário, quando ele faz um pedido pequeno, então o time o entrega. Depende de autorização, porque cria conversas e gasta cota.

## Fora do escopo desta spec

- Canais, rotinas agendadas e avatares.
- Instalar ou configurar o Agentrove e os modelos dele.
