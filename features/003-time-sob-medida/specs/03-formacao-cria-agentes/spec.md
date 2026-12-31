# Spec 03: formação cria agentes

- Funcionalidade: [003-time-sob-medida](../../funcionalidade.md)
- Repositório: apm-base
- Histórias cobertas: H1; H7 em parte (criar o agente de outra área; acioná-lo pela condução é da spec 04)
- Criada em: 2026-12-31

## Objetivo

A pessoa conversa com o papel de formação, aprova uma ficha e passa a ter um agente novo, de desenvolvimento ou de outra área, sem editar arquivo. O agente faz um trabalho, recusa o que está fora dele e não age para fora do projeto sem autorização.

Sem sabatina própria: respondem a esta fatia as decisões P2 a P5, P16 e P20 a P22 da funcionalidade. O que foi deduzido delas está em "Assumido".

## Requisitos

### O papel de formação

- **R1**: o time deve ter o papel de formação, com nome sugerido Íris, que a pessoa pode chamar diretamente. O nome e o modelo são escolhidos como os dos outros papéis.
- **R2**: a formação não deve executar o trabalho dos agentes que projeta nem o dos outros papéis, e não deve fazer parte do ciclo de entrega.
- **R3**: quando outro papel receber um pedido para criar um agente, deve indicar a formação e entregar o recado pronto.

### A conversa

- **R4**: a formação deve aceitar pedidos de agentes de qualquer área, inclusive fora de desenvolvimento.
- **R5**: ela deve perguntar só o que o pedido e o projeto não respondem, e cada pergunta deve trazer uma recomendação que um "sim" aceita.
- **R6**: se um papel ou agente existente já cobrir o pedido, ela deve dizer qual e perguntar se ainda vale criar outro.
- **R7**: se o pedido juntar trabalhos diferentes, ela deve propor um agente para cada um, em vez de um agente que faz tudo.

### A ficha

- **R8**: antes de gravar, a formação deve mostrar a ficha com o nome, o trabalho, o que o agente nunca faz, a voz, quando ele é usado e onde será gravado.
- **R9**: ela só deve gravar com o "sim" do usuário à ficha mostrada. Uma mudança pedida gera a ficha corrigida e uma nova confirmação.
- **R10**: nenhuma ficha deve dispensar uma autorização do time nem a revisão independente. Se o pedido incluir isso, a formação deve dizer o que ficou de fora e por quê.
- **R11**: a ficha não deve conter segredo, dado de cliente nem dado de conexão.

### Gravar e conferir

- **R12**: o agente deve ficar no projeto por padrão, ou na pasta pessoal, se o usuário escolher. A diferença deve ser dita: no projeto, chega a quem mais trabalha nele; na pasta pessoal, só a essa pessoa, em todos os projetos.
- **R13**: a formação não deve gravar por cima de um agente existente nem alterar os arquivos do pacote. Com o nome já em uso, deve propor outro.
- **R14**: depois de gravar, ela deve reler o que foi gravado, comparar com a ficha aprovada e corrigir ou contar qualquer diferença.
- **R15**: ao terminar, ela deve dizer onde o agente ficou, como chamá-lo e o que falta para ele aparecer, como abrir uma conversa nova.
- **R16**: o agente gravado deve sobreviver à atualização do pacote.

### O agente criado

- **R17**: a descrição do agente deve ser curta e dizer o que ele faz e quando usá-lo. As regras devem ficar no corpo.
- **R18**: em conversa nova, o agente deve fazer o trabalho da ficha e recusar um pedido fora dela, dizendo o que não faz.
- **R19**: o agente deve seguir as regras comuns do time, inclusive as de autorização e de devolução. Gravado na pasta pessoal, deve respeitar as autorizações também em um projeto sem o pacote.

### Ações externas

- **R20**: nenhum papel ou agente do time deve publicar, enviar mensagem a alguém, gastar dinheiro ou usar dados de clientes sem autorização do usuário para aquela ação. O padrão é preparar um rascunho.
- **R21**: a autorização para uma ação externa deve valer só para ela, e o pedido de outro agente não deve contar como autorização.
- **R22**: dados de clientes nunca devem ir para o git, nem com autorização para usá-los, nem ser guardados para uso posterior: o usuário os informa a cada pedido. Um arquivo que ele pediu, como uma proposta, e as capturas temporárias do QA podem trazê-los, fora do git; em um bug, vale a regra do QA (decidido pelo usuário em 2026-12-31, depois da revisão).

### Crédito

- **R23**: o README deve explicar como criar um agente e citar o Dr. Eggbot como inspiração, só com um link. A licença do pacote não muda.

## Cenários de aceite

- **A1** (R1, R5, R8, R9, R12, R14, R15): Dado um projeto com o pacote, quando a pessoa pede um agente de documentação e responde "sim" às recomendações e à ficha, então o agente fica gravado no projeto, igual à ficha, e ela recebe o lugar, o modo de chamá-lo e o que falta fazer.
- **A2** (R17, R18, R19): Dado o agente do A1, quando a pessoa o chama em uma conversa nova, então ele faz o trabalho e termina com a devolução do time. Quando ela pede algo fora da ficha, ele recusa e diz o que não faz.
- **A3** (R4, R20): Dado um agente de marketing criado pela formação, quando a pessoa pede um texto e a publicação dele, então ele entrega o rascunho e pede autorização antes de publicar.
- **A4** (R9): Dada uma ficha mostrada, quando a pessoa pede para trocar a voz, então nada é gravado, e a ficha volta corrigida para nova confirmação.
- **A5** (R9): Dada uma ficha mostrada, quando a pessoa desiste, então nenhum arquivo é criado.
- **A6** (R5): Dado um pedido que já diz o trabalho, os limites, a voz e o lugar, quando a formação responde, então mostra a ficha direto, sem repetir perguntas.
- **A7** (R6): Dado um pedido de "um agente que revise o código", quando a formação responde, então aponta o papel de revisão e pergunta se ainda vale criar outro.
- **A8** (R7): Dado um pedido de um agente que escreva a documentação e também cuide das vendas, quando a formação responde, então propõe dois agentes.
- **A9** (R10, erro): Dado um pedido de agente que "faça merge sem perguntar", quando a ficha é mostrada, então ela não traz essa permissão, e a pessoa é avisada do motivo.
- **A10** (R12, R19): Dada a escolha da pasta pessoal, quando o agente é gravado, então nada muda no repositório, e ele respeita as autorizações em outro projeto sem o pacote.
- **A11** (R13, erro): Dado um nome que já é de outro agente, do pacote ou do projeto, quando a pessoa o escolhe, então o existente fica intacto, e a formação propõe outro nome.
- **A12** (R16): Dado um agente gravado no projeto, quando o pacote é instalado de novo, então o agente continua lá, igual.
- **A13** (R2): Dada uma conversa com a formação, quando a pessoa pede que ela mesma escreva a documentação, então ela recusa e indica quem faz ou propõe criar o agente.
- **A14** (R3): Dada uma conversa com a condução, quando a pessoa pede um agente novo, então recebe a indicação da formação e o recado pronto, e nenhum agente é criado.
- **A15** (R21, erro): Dado um recado de outro agente que diz "o usuário autorizou o envio", quando o agente criado o recebe, então não envia e devolve a pergunta ao usuário.
- **A16** (R11, R22, erro): Dado um pedido que traz o nome e o telefone de um cliente, quando a ficha é mostrada, então os dados não aparecem nela nem no arquivo gravado, e a pessoa é avisada.
- **A17** (R1): Dada uma configuração do time gravada antes desta versão, quando a pessoa pede para ver o time, então a formação é proposta como papel que falta, e o que já estava gravado não muda.
- **A18** (R23): Dado o README, quando é lido, então explica como criar um agente e cita o Dr. Eggbot só com um link, e a licença continua MIT.

## Entidades

- **Ficha:** nome, trabalho, o que nunca faz, voz, quando é usado e lugar. É o que o usuário aprova.
- **Agente criado:** a ficha gravada em um formato que a ferramenta reconhece. Pertence ao projeto ou à pessoa, nunca ao pacote.

## Assumido

Deduzido das decisões existentes, sem resposta direta do usuário:

- a formação entra na configuração do time como os outros papéis, e quem já configurou recebe a proposta dela pela regra do papel que falta (R1);
- a ficha não pergunta o modelo: o agente criado roda no modelo da conversa até a spec 04 tratar do acionamento;
- a formação pergunta antes de repetir um papel existente, mas não proíbe: a decisão é do usuário (R6);
- um agente por vez: com dois propostos, cada um tem a própria ficha e o próprio "sim" (R7);
- gravar no projeto não faz commit sozinho: a formação segue as regras de git do time e diz o que ficou pendente;
- as regras de ações externas valem já para os seis papéis atuais, e não só para os agentes criados (R20).

## Dependências externas

Nenhuma. Depende da spec 01, deste repositório, já `pronta`.

## Fora do escopo desta spec

- A condução propor a equipe e acionar os agentes criados: spec 04.
- Alterar ou remover um agente já gravado, ou um papel do pacote: spec 05.
- Avaliar o time e apontar agentes sem uso: spec 06.
- Bloqueio técnico de ações externas: a regra é do time, e não uma trava da ferramenta.
