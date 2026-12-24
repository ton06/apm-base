# Funcionalidade 001: time de agentes com orquestração

- Repositório canônico: apm-base
- Status: em andamento
- Criada em: 2026-12-23

## Problema

O fluxo do pacote é seguido por um agente só, com um modelo só. Quem usa precisa chamar cada etapa, esperar e chamar a próxima. O mesmo agente que implementa também revisa, com o próprio raciocínio ainda no contexto, e tende a não ver os próprios erros. Quem tem acesso a vários modelos não consegue aproveitar o melhor de cada um.

Sem mudança, o fluxo continua dependendo de uma pessoa para conduzir cada passo.

## Quem usa

- **Quem desenvolve com vários modelos:** faz um pedido e quer acompanhar um time, não operar cada agente.
- **Outras pessoas, nos próprios repositórios:** instalam o pacote e montam o time delas, sem herdar nomes, modelos nem repositórios de quem o mantém.
- **Quem usa uma ferramenta só** (Claude Code ou Copilot): quer o mesmo time com os modelos que tem.

## Papéis

| Papel | O que faz | Nome sugerido |
| --- | --- | --- |
| Condução | distribui, acompanha e relata; é com quem o usuário fala | Nina |
| Produto | problema, histórias e perguntas para o usuário | Lia |
| Arquitetura | divisão em specs, specs e planos | Clara |
| Implementação | código e correção de bugs | Bia |
| Revisão | procura falhas e não corrige | Vera |

O papel é fixo; o nome e o modelo são escolha de quem usa.

## Histórias de usuário

- **H1** (prioridade 1): como usuário, quero fazer um único pedido à condução, para que ela divida o trabalho, acione cada papel e me entregue o resultado.
- **H2** (prioridade 1): como usuário, quero escolher o nome e o modelo de cada papel numa configuração guiada, e mudar depois com um pedido, para montar o time do meu jeito.
- **H3** (prioridade 1): como usuário, quero dizer no início da conversa quando o time deve parar e quantos agentes podem trabalhar ao mesmo tempo, para controlar o ritmo e respeitar os limites dos meus modelos.
- **H4** (prioridade 1): como usuário, quero que a revisão seja feita por um agente isolado de quem implementou, para receber uma opinião independente.
- **H5** (prioridade 2): como usuário, quero usar o mesmo time no Agentrove, no Claude Code e no Copilot, para não depender de uma ferramenta.
- **H6** (prioridade 2): como usuário, quero um relatório do que cada papel fez, com qual modelo e o que não foi verificado, para confiar no resultado.
- **H7** (prioridade 2): como usuário, quero que uma falha repetida chegue a mim com as opções, para o time não ficar girando em falso.
- **H8** (prioridade 3): como usuário, quero mudar a personalidade de quem conduz, para conversar com alguém do meu jeito.

## Regras do time

- Toda persona segue as instructions do pacote e aponta para as skills, sem repetir os passos.
- A condução só troca um modelo pelo reserva ou quando o usuário pede.
- O time pode criar branch, fazer commit, dar push da própria branch e abrir PR. Merge, tag, release e exclusões pedem autorização em qualquer modo.
- Trabalho reprovado volta no máximo duas vezes para quem fez.
- Só specs independentes andam em paralelo, até três por vez.
- O time funciona em qualquer repositório. A lista de repositórios da constituição orienta para onde vai cada spec, mas não impede nenhuma etapa.
- No modo sem paradas, o time adota as próprias recomendações e marca cada uma como "assumida".
- Sem o modelo escolhido, entra o reserva ou o melhor disponível do mesmo perfil, com aviso.
- Decisões do projeto ficam em `docs/` e `features/`; a memória da ferramenta guarda só preferências duráveis.

## Critérios de sucesso

- **C1**: com um único pedido à condução, o time entrega uma funcionalidade pequena, com PR aberto, num projeto de exemplo.
- **C2**: o usuário só é chamado nos pontos que escolheu no início, nas autorizações obrigatórias e na falha repetida.
- **C3**: a revisão nunca recebe a conversa de quem implementou. Onde há mais de um fornecedor, trabalham modelos de pelo menos dois.
- **C4**: ao final, um relatório mostra quem fez o quê, com qual modelo, o que foi assumido e o que não foi verificado.
- **C5**: trocar o nome ou o modelo de um papel leva um único pedido, vale a partir da tarefa seguinte e não exige editar arquivo do pacote.

## Fora do escopo

- Conversa em grupo entre agentes: o acompanhamento passa pela condução.
- Rotinas agendadas e iniciativa própria antes de prazos: dependem de cada ferramenta.
- Avatares e perfil visual: o Agentrove não oferece.
- Criação de personas sem aprovação do usuário.
- Configurar de onde vêm os modelos: é assunto da instância.

## Specs

| Spec | Repositório | Status | Depende de | Link |
| --- | --- | --- | --- | --- |
| 01-papeis-do-time (H4) | apm-base | pronta | | [PR #5](https://github.com/ton06/apm-base/pull/5) |
| 02-conducao-do-time (H1, H3, H6, H7) | apm-base | pronta | 01 | [PR #6](https://github.com/ton06/apm-base/pull/6) |
| 03-configurar-time (H2) | apm-base | pronta | 02 | [PR #7](https://github.com/ton06/apm-base/pull/7) |
| 04-time-no-agentrove (H1, H2, H5) | apm-base | pronta | 03 | [PR #8](https://github.com/ton06/apm-base/pull/8) |
| 05-time-no-copilot (H5) | apm-base | pendente | 03 | |
| 06-personalidade-da-conducao (H8) | apm-base | pronta | 04 | [PR #10](https://github.com/ton06/apm-base/pull/10) |

O que cada spec entrega:

- **01**: as cinco personas, utilizáveis uma a uma, e a revisão isolada de quem implementou. Inclui dizer nas skills que a lista de repositórios orienta e não bloqueia.
- **02**: a condução, com as perguntas de início, a distribuição, o acompanhamento, as falhas e o relatório.
- **03**: a configuração guiada de nomes e modelos e a troca por pedido.
- **04**: a criação das personas no Agentrove e o disparo de cada agente com o seu modelo.
- **05**: os ajustes para o Copilot. Nenhum agente é executado no Copilot por enquanto, por decisão de 2026-12-23; a spec espera a liberação do teste.
- **06**: a personalidade da condução, mudada por pedido, sem mexer nos outros papéis.
