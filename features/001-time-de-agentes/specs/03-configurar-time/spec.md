# Spec 03: configurar o time

- Funcionalidade: [001-time-de-agentes](../../funcionalidade.md)
- Repositório: apm-base
- Histórias cobertas: H2
- Criada em: 2026-12-24

## Objetivo

A pessoa escolhe o nome e o modelo de cada papel em uma conversa, na primeira vez, e muda depois com um pedido.

Sem sabatina própria: as decisões P7 a P10 e P15 a P17 da funcionalidade respondem a esta fatia.

## Requisitos

- **R1**: no primeiro pedido de trabalho sem configuração, a condução deve propor, em uma única mensagem, o nome, o modelo e o reserva de cada papel, junto com as perguntas de início. Um "sim" deve aceitar tudo.
- **R2**: os modelos sugeridos devem ser escolhidos por perfil, entre os que a ferramenta oferece. O pacote não deve trazer lista de modelos. Se não der para descobrir os disponíveis, a pessoa deve ser consultada.
- **R3**: os nomes devem valer para todos os projetos e ferramentas da pessoa; os modelos, para uma ferramenta; e um projeto deve poder ter exceção de modelo.
- **R4**: a configuração deve ficar fora do repositório e do pacote.
- **R5**: a pessoa deve poder trocar nome, modelo ou reserva com um pedido, e a troca deve valer a partir do próximo acionamento.
- **R6**: uma exceção para uma funcionalidade deve ser registrada só no andamento dela, sem mudar a configuração.
- **R7**: quando implementação e revisão ficarem no mesmo fornecedor, a pessoa deve ser avisada e poder aceitar. Se a ferramenta só tem um fornecedor, basta informar.
- **R8**: a condução deve acionar cada papel com o nome e o modelo escolhidos. Sem o modelo, deve usar o reserva; sem o reserva, o melhor disponível do mesmo perfil. Nos dois casos deve avisar e registrar no andamento o modelo usado.
- **R9**: a condução não deve trocar um modelo por conta própria fora de R8.
- **R10**: quem não quiser configurar deve poder seguir com os nomes sugeridos e o modelo da conversa, sem nova oferta na mesma funcionalidade (assumida: a P8 não trata da recusa; falta a confirmação do usuário).

## Cenários de aceite

- **A1** (R1, R2, R7): Dado que não há configuração, quando a pessoa pede um trabalho, então recebe uma mensagem com os cinco papéis, nomes, modelos, reservas e as perguntas de início, e nenhum papel foi acionado.
- **A2** (R1, R3, R4): Dada essa proposta, quando a pessoa aceita com uma mudança, então a configuração é gravada fora do repositório com a mudança, e o git continua limpo dela.
- **A3** (R5): Dada uma configuração, quando a pessoa pede "troque o modelo da revisão" ou um nome novo, então só aquele campo muda.
- **A4** (R8): Dada uma configuração, quando a condução aciona um papel, então ele recebe o nome e roda no modelo escolhido, e o andamento registra o modelo.
- **A5** (R8, R9): Dado um modelo que a ferramenta não oferece, quando o papel é acionado, então roda no reserva, com aviso e registro.
- **A6** (R6): Dado o pedido "nesta funcionalidade, implemente com outro modelo", então a exceção vai para o andamento e a configuração não muda.
- **A7** (R3): Dada uma exceção de modelo para um projeto, então ela vale nele, e os outros projetos usam o padrão.
- **A8** (R10): Dado que a pessoa prefere não configurar, então o trabalho segue com os nomes sugeridos e o modelo da conversa.
- **A9** (R7): Dada uma troca que deixa implementação e revisão no mesmo fornecedor, havendo outros, então a pessoa é avisada antes de gravar.

## Fora do escopo desta spec

- Criar e renomear personas no Agentrove, e listar os modelos dele: spec 04.
- Copilot: spec 05.
- Instalar ou dar acesso a modelos: é assunto da ferramenta.
