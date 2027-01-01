# Funcionalidade 003: time sob medida

- Repositório canônico: apm-base
- Status: em andamento
- Criada em: 2026-12-28

## Problema

O time tem os mesmos seis papéis em todo projeto. Quem precisa de outro, como segurança, documentação, marketing ou vendas, tem de escrever o agente à mão e descobrir sozinho como encaixá-lo no time. E quem precisa de menos carrega papéis que não usa.

O time também não aprende com o próprio trabalho: devoluções, bugs e decisões ficam registrados, mas ninguém os lê para apontar o que melhorar.

Além disso, parte das regras de condução cita uma ferramenta específica. Trocar de ferramenta obriga a mexer no núcleo do pacote.

Sem mudança, o time continua igual para todos, repete os mesmos atritos e fica preso à ferramenta em que nasceu.

## Quem usa

- **Quem conduz um projeto com o time:** quer a equipe certa para aquele trabalho, sem escrever agentes à mão.
- **Quem tem trabalho além do código:** quer agentes de marketing, vendas ou outra área no mesmo time.
- **Quem troca de ferramenta:** quer levar o time junto, com os mesmos papéis e regras.

## Papel novo

| Papel | O que faz | Nome sugerido |
| --- | --- | --- |
| Formação | Projeta agentes com o usuário, adapta os papéis ao projeto e avalia o time; não executa o trabalho deles | Íris |

Fica fora do ciclo de entrega. O nome e o modelo são escolha de quem usa.

## Histórias de usuário

- **H1** (prioridade 1): como usuário, quero criar um agente conversando, para ter o papel que falta sem editar arquivo.
- **H2** (prioridade 1): como usuário, quero que a condução proponha a equipe depois do levantamento, para trabalhar só com quem aquele trabalho precisa.
- **H3** (prioridade 1): como usuário, quero que o time funcione do mesmo jeito em qualquer ferramenta, para poder trocar de ferramenta sem refazê-lo.
- **H4** (prioridade 1): como usuário, quero que cada papel continue na mesma subconversa ao longo do trabalho, para não acumular uma conversa por tarefa.
- **H5** (prioridade 2): como usuário, quero alterar ou remover um papel em um projeto, para o time refletir a necessidade dele.
- **H6** (prioridade 2): como usuário, quero pedir uma avaliação do time e receber propostas com evidência, para melhorar o que causou atrito.
- **H7** (prioridade 2): como usuário, quero agentes de outras áreas, como marketing e vendas, para usar o mesmo time além do código.
- **H8** (prioridade 3): como usuário do Orca, quero o time usando os recursos dele, para acompanhar tudo na ferramenta que escolhi.

## Regras

### Agentes criados

- A ficha tem quatro partes: um trabalho, o que o agente nunca faz, a voz e quando ele é usado. A descrição é curta; as regras ficam no corpo do agente.
- A formação pergunta só preferências ainda não respondidas, mostra a ficha, grava com o "sim" do usuário e confere o que foi gravado.
- O agente fica no projeto por padrão, ou na pasta pessoal, à escolha na criação. Depois do trabalho, continua disponível.

### Equipe

- Os papéis do pacote são um catálogo. A condução propõe a equipe em uma mensagem, com o motivo de cada papel, em qualquer modo de parada. Se faltar alguém depois, propõe só esse papel.
- A mudança em um papel vale para o projeto e fica registrada nele, sem alterar os arquivos do pacote.
- A condução sempre existe, e trabalho com código sempre passa por revisão independente.
- Agente de outra área não segue o ciclo de specs: recebe o pedido, entrega, e o usuário aprova. O andamento é registrado do mesmo modo.

### Autorizações

- Merge, tag, release e exclusão, inclusive de um agente, exigem autorização do usuário. Nenhum agente criado ou alterado muda isso.
- Publicar, enviar mensagem a alguém, gastar dinheiro e usar dados de clientes exigem autorização a cada ação. O padrão é preparar rascunho.
- Dados de clientes nunca vão para o git.

### Subconversas

- Uma por papel e por funcionalidade; com specs em paralelo, uma por papel e por spec. O contexto é limpo quando a spec muda ou quando ficou longo.
- Revisão e QA têm o contexto limpo antes de cada julgamento; se a ferramenta não limpar, recebem uma subconversa nova. A revisão nunca divide a subconversa com a implementação.
- Ferramenta que não permite continuar uma conversa abre uma nova a cada tarefa.
- Substitui a regra de uma subconversa nova por tarefa, da funcionalidade 001.

### Avaliação

- É feita sob demanda e lê só os registros do repositório, nunca as conversas.
- Só propõe; nada muda sem a escolha do usuário. Aponta também os agentes que não são usados.

### Ferramentas

- O núcleo diz o que precisa da ferramenta e traz um caminho alternativo para cada item. O que é específico de uma ferramenta fica isolado e é opcional.

## Critérios de sucesso

- **C1**: em uma conversa, sem editar arquivo, o usuário cria um agente com um trabalho, limites, voz e momento de uso.
- **C2**: em conversa nova, o agente criado faz o trabalho dele e recusa um pedido fora dos seus limites.
- **C3**: a condução aciona o agente criado sem mudança no pacote.
- **C4**: a avaliação do time só propõe o que tem evidência citada, e diz quando não há nada a propor.
- **C5**: C1 a C4 funcionam no Claude Code sem nenhum serviço extra.

## Fora do escopo

- Rotinas agendadas e iniciativa própria: a avaliação começa sob demanda.
- Criação de agente sem aprovação do usuário.
- Leitura das conversas para avaliar o time: podem ter dados sensíveis.
- Memória própria por agente: decisões do projeto ficam no repositório.
- Conversa em grupo, avatares e loja de agentes.
- Migração do Agentrove para o Orca: é de quem usa; aqui entra só o suporte do time a cada um.

## Specs

| Spec | Repositório | Status | Depende de | Link |
| --- | --- | --- | --- | --- |
| 01-nucleo-sem-ferramenta (H3) | apm-base | pronta | | [PR #15](https://github.com/ton06/apm-base/pull/15) |
| 02-mesma-subconversa (H4) | apm-base | pronta | 01 | [PR #16](https://github.com/ton06/apm-base/pull/16) |
| 03-formacao-cria-agentes (H1, H7) | apm-base | pronta | 01 | [PR #17](https://github.com/ton06/apm-base/pull/17) |
| 04-equipe-por-trabalho (H2, H7) | apm-base | pronta | 02, 03 | [PR #18](https://github.com/ton06/apm-base/pull/18) |
| 05-papeis-por-projeto (H5) | apm-base | pronta | 04 | [PR #20](https://github.com/ton06/apm-base/pull/20) |
| 06-avaliar-time (H6) | apm-base | pronta | 04 | [PR #21](https://github.com/ton06/apm-base/pull/21) |
| 07-time-no-orca (H8) | apm-base | pronta | 04 | [PR #22](https://github.com/ton06/apm-base/pull/22) |

O que cada spec entrega:

- **01**: o que o time precisa de uma ferramenta, com caminho alternativo para cada item; o Agentrove vira só um adaptador.
- **02**: uma subconversa por papel, com o contexto limpo para revisão e QA.
- **03**: o papel de formação, com a entrevista, a ficha, a gravação e a conferência, e a autorização para ações externas.
- **04**: a proposta de equipe depois do levantamento e o acionamento dos agentes criados, inclusive os de outras áreas.
- **05**: alterar ou remover um papel só em um projeto, dentro dos limites.
- **06**: a avaliação do time sob demanda, com evidência, incluindo agentes sem uso.
- **07**: o adaptador do Orca. Só começa com ele instalado, para ser testado em uso.
