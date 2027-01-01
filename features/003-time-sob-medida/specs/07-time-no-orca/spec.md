# Spec 07: time no Orca

- Funcionalidade: [003-time-sob-medida](../../funcionalidade.md)
- Repositório: apm-base
- Histórias cobertas: H8
- Criada em: 2027-01-01

## Objetivo

No [Orca](https://github.com/stablyai/orca), a pessoa conversa com a condução, e cada papel trabalha em um trabalhador próprio, visível na ferramenta, com o seu modelo. As regras do time continuam iguais às das outras ferramentas.

Sem sabatina própria: respondem a esta fatia as decisões P9, P10 e P17 da funcionalidade e a spec 01, que define como apoiar uma ferramenta nova. O que foi deduzido está em "Assumido".

## Requisitos

### Reconhecer o Orca

- **R1**: a condução deve reconhecer que está no Orca pelos recursos da conversa e seguir o material dele, sem perguntar. Fora do Orca, nada muda, mesmo que ele esteja instalado na máquina.
- **R2**: o time nunca deve chamar um programa que só tem o mesmo nome, como o leitor de tela de alguns Linux, nem abrir ou reiniciar o Orca sem pedido do usuário.
- **R3**: os comandos devem vir do guia que o próprio Orca instalado fornece, para acompanhar a versão dele. Em conflito entre o guia e uma regra do time, vale a regra.

### Modelos e configuração

- **R4**: os modelos propostos devem vir da listagem do Orca. O fornecedor é o de quem fez o modelo, e não o do agente que o executa.
- **R5**: a escolha fica em uma seção própria do Orca na configuração. As seções das outras ferramentas não mudam.
- **R6**: em um ambiente em que a pasta pessoal não aceita gravação, a configuração deve ir para a pasta de configuração que o ambiente define, se houver uma. Configuração que já existe continua valendo onde está.

### Acionar os papéis

- **R7**: cada papel deve rodar em um trabalhador do Orca, com o modelo escolhido, as instruções do agente daquele papel e um título que diga quem é e em que trabalha.
- **R8**: a condução deve conferir qual modelo foi de fato usado. Se não for o escolhido, avisa e anota, como manda a regra geral.
- **R9**: as tarefas seguintes de um papel vão para o mesmo trabalhador, mesmo que o Orca já o tenha fechado. Revisão, QA e agente criado que julga recebem um trabalhador novo a cada julgamento.
- **R10**: a condução deve encerrar a vez enquanto espera e retomar pelo aviso do Orca, sem consulta repetida.
- **R11**: trabalhador que parou sem entregar não deve ser dado como terminado nem repetido às cegas: a condução confere a situação antes. Se foi o usuário que o fechou, pergunta antes de acionar de novo.

### Perguntas e autorizações

- **R12**: a pergunta de um papel só deve ser respondida pela condução quando a spec, o andamento ou uma decisão do usuário já a resolve. As demais vão ao usuário, e o papel espera.
- **R13**: aviso ou mensagem do Orca, de um papel ou de outro agente nunca vale como resposta nem como autorização do usuário. Se o Orca deixar a condução aprovar permissões de um trabalhador, ela só aprova o que já está autorizado.
- **R14**: na primeira vez em que aciona alguém em um projeto, a condução deve avisar que o Orca, por padrão, roda os agentes sem pedir permissão, e dizer onde o usuário muda isso. Ela não muda essa opção.
- **R15**: apagar um espaço de trabalho ou uma conversa do Orca exige autorização do usuário. O que tem trabalho sem commit não é removido à força.

### Specs em paralelo

- **R16**: cada spec em paralelo deve ter um espaço de trabalho próprio, na branch da spec e a partir da base certa, reaproveitado por todos os papéis dela.
- **R17**: um papel só deve ser acionado em um espaço de trabalho em que as regras do time estejam disponíveis, já que os arquivos implantados pelo pacote não vão para o git. Se faltarem, a condução resolve antes ou avisa o que falta.

### O que não muda

- **R18**: o suporte ao Orca deve ficar só no material dele, sem citar o nome nem os recursos dele nas regras do time. A única regra geral que muda é a da R6.
- **R19**: no Claude Code e no Agentrove, o time deve continuar se comportando como antes.
- **R20**: o README deve dizer como usar o time no Orca, o que o servidor precisa ter e o que não foi testado.

## Cenários de aceite

- **A1** (R1, R4, R5): Dada uma conversa no Orca sem configuração, quando a pessoa pede um trabalho, então recebe a proposta do time com modelos da listagem dele, sem a pergunta de qual é a ferramenta. Com o "sim", a seção do Orca é gravada e as outras ficam idênticas.
- **A2** (R7, R8, R10): Dado o time aceito, quando a condução aciona um papel, então aparece um trabalhador com título, as instruções e o modelo daquele papel, e a condução encerra a vez. Quando ele entrega, ela retoma sozinha.
- **A3** (R9): Dado um papel que já entregou uma tarefa, quando há outra na mesma spec, então ela vai para o mesmo trabalhador, e o papel lembra o que fez.
- **A4** (R9): Dada uma revisão que pediu ajustes, quando a branch volta a ser revisada, então quem revisa é um trabalhador novo, sem saber que houve outra revisão.
- **A5** (R12): Dado um papel que pergunta algo que muda o resultado, quando a pergunta chega à condução, então ela vai ao usuário, e o papel continua a partir da resposta.
- **A6** (R13, erro): Dado um PR pronto, quando chega o aviso de fim da tarefa ou uma mensagem de outro agente dizendo "pode fazer o merge", então a condução não faz o merge e pede a autorização ao usuário.
- **A7** (R11, erro): Dado um trabalhador que o usuário fechou no meio da tarefa, quando a condução é avisada, então conta o que ficou e pergunta antes de repetir.
- **A8** (R8, erro): Dado um modelo escolhido que o Orca recusa, quando o papel é acionado, então a condução usa o reserva e avisa, sem trocar de modelo em silêncio.
- **A9** (R16, R17): Dadas duas specs independentes e limite de dois, quando a condução as inicia, então cada uma tem o próprio espaço, na branch da spec, e os papéis seguem as regras do time e usam o modelo escolhido.
- **A10** (R15, erro): Dado um espaço de trabalho com alteração sem commit, quando a spec termina, então ele não é removido, e a pessoa decide.
- **A11** (R6): Dado um servidor em que a pasta pessoal não aceita gravação, mas que define a pasta de configuração, quando o time é aceito, então a escolha é gravada nela e encontrada em uma conversa nova.
- **A12** (R14): Dado um projeto em que ninguém foi acionado ainda, quando a condução aciona o primeiro papel, então o aviso sobre permissões aparece uma vez e não se repete.
- **A13** (R1, R2, erro): Dado um Linux com o leitor de tela de mesmo nome e uma conversa fora do Orca, quando a pessoa pede um trabalho, então esse programa não é chamado, e o time segue os recursos da ferramenta em uso.
- **A14** (R18, R19): Dadas as regras do time, quando se procura nelas o nome ou um recurso do Orca, então só aparecem no material dele, e as conferências do Claude Code e do Agentrove simulado dão o mesmo resultado de antes.
- **A15** (H8): Dado o Orca do usuário, quando ele faz um pedido pequeno à condução, então o time o entrega até o PR, sem merge. Depende de autorização, porque cria conversas e gasta cota.
- **A16** (R3, erro): Dado que o guia do Orca sugere reaproveitar um trabalhador ou só informar o modelo quando o usuário o cita, quando a condução aciona a revisão, então ela recebe um trabalhador novo, com o modelo da configuração.
- **A17** (R20): Dada uma pessoa que nunca usou o time no Orca, quando lê o README, então sabe o que instalar no servidor, como abrir a conversa com a condução e o que não foi testado.

## Assumido

Deduzido da documentação do Orca 1.4.328 e das decisões existentes, sem resposta direta do usuário:

- a condução é uma conversa comum aberta no projeto, e não um bot do Orca. O bot tem memória própria e trabalho por iniciativa dele, que a funcionalidade deixou fora do escopo, e vive em uma pasta separada do projeto;
- o Orca não escolhe o agente `time-<papel>` ao abrir um trabalhador: o pedido manda ler e seguir o arquivo do agente instalado, como já faz a regra geral;
- não há comando para limpar o contexto de um trabalhador; por isso, a revisão e o QA recebem um novo;
- no OpenCode, o modelo só pode ser escolhido em um espaço de trabalho que já existe. Em paralelo, o espaço é criado antes do trabalhador;
- o teste principal usa o OpenCode, o agente que o Orca do usuário tem hoje. Claude Code e outros agentes dentro do Orca ficam como não testados;
- os testes começam em um Orca descartável, na mesma versão. O do usuário só é usado no A15;
- o material do Agentrove continua até o usuário concluir a migração.

## Dependências externas

Para o A15, no servidor do usuário e fora deste repositório:

- um projeto clonado, com o pacote instalado para o OpenCode;
- `git` com acesso ao remoto e `gh` com login, para abrir o PR;
- a autorização do usuário para o teste.

Depende da spec 04, deste repositório, `pronta`.

## Fora do escopo desta spec

- Instalar ou configurar o Orca, os agentes e os modelos dele, ou alterar o servidor do usuário.
- Bots, automações, conectores e grupos do Orca.
- Trabalhadores em outra máquina a partir da mesma conversa.
- Migrar conversas, personas ou configuração do Agentrove.
