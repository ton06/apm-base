# Spec 04: equipe por trabalho

- Funcionalidade: [003-time-sob-medida](../../funcionalidade.md)
- Repositório: apm-base
- Histórias cobertas: H2; H7 no que faltava (acionar pela condução o agente de outra área)
- Criada em: 2026-12-31

## Objetivo

Depois do levantamento, a condução propõe quem participa daquele trabalho e por quê. Com o "sim", aciona só essa equipe, inclusive os agentes criados pela formação, de desenvolvimento ou de outra área.

Sem sabatina própria: respondem a esta fatia as decisões P1, P3, P13 a P16 e P19 da funcionalidade. O que foi deduzido delas está em "Assumido".

## Requisitos

### A proposta

- **R1**: em trabalho com código, a condução deve propor a equipe depois da aprovação da funcionalidade e antes da divisão em specs. O levantamento continua com o papel de produto.
- **R2**: a proposta deve caber em uma mensagem que um "sim" aceita e dizer, de cada participante, o papel, o motivo, em que momento atua e o modelo. Deve dizer também quem do catálogo ficou de fora e por quê.
- **R3**: a condução deve esperar a resposta em qualquer modo de parada, inclusive "só no fim". Uma mudança pedida na resposta vale sem nova confirmação, salvo quando esbarrar em R5.
- **R4**: a proposta deve considerar os papéis do pacote e os agentes criados que já existem no projeto e na pasta pessoal, sem que a pessoa precise lembrar deles.
- **R5**: em trabalho com código, a equipe deve ter produto, arquitetura, implementação e revisão, porque o ciclo depende deles. Se a pessoa pedir para tirar um, a condução deve explicar o motivo e mantê-lo. A revisão independente não sai em nenhum caso: sem revisão aprovada depois da última mudança em código, documentação ou arquivos da spec, a condução não deve acionar o PR da spec nem pedir o merge dele, mesmo que o andamento diga que a revisão saiu ou que o usuário aceite uma pendência depois da terceira reprovação. Para aceitar a pendência, muda-se a spec, e a revisão julga de novo. A explicação deve vir na resposta ao pedido; se faltar ali, deve vir no relatório.
- **R6**: a equipe aceita deve ficar no andamento, para outra conversa continuar com ela sem perguntar de novo.
- **R7**: a condução só deve acionar quem está na equipe aceita. Se faltar alguém no meio do trabalho, deve propor só esse participante, com o motivo, e esperar a resposta.

### Quando o agente não existe

- **R8**: se o trabalho precisar de alguém que ninguém cobre, a proposta deve dizer isso, indicar a formação e entregar o recado pronto. A condução não cria o agente.
- **R9**: enquanto o agente não existir, a condução deve seguir com o que não depende dele e dizer o que está esperando.
- **R10**: quando o agente passar a existir, a condução deve conseguir acioná-lo sem mudança no pacote, mesmo que a ferramenta ainda não o reconheça na conversa aberta.

### Acionar um agente criado

- **R11**: o pedido a um agente criado deve seguir as mesmas regras do pedido aos outros papéis: basta por si, respeita o limite de agentes ao mesmo tempo, continua na mesma subconversa e fica registrado no andamento.
- **R12**: o que um agente criado mudar em uma spec deve entrar antes da última revisão, para nada chegar ao PR sem passar por ela.
- **R13**: um agente criado para julgar o trabalho de outro, como o de segurança, deve receber só o que a revisão recebe, com o contexto limpo. Ele se soma à revisão e não a substitui.
- **R14**: se o agente criado recusar o pedido por estar fora do trabalho dele, a condução não deve insistir nem reformular para contornar: leva o caso ao usuário, com uma proposta.

### Trabalho de outra área

- **R15**: um pedido sem código deve ir direto ao agente da área, sem funcionalidade, specs, PR por spec nem revisão independente. Se a condução tiver dúvida se há código, deve perguntar.
- **R16**: a entrega deve ser mostrada ao usuário, que aprova ou pede ajuste, em qualquer modo de parada. O ajuste volta para o mesmo agente.
- **R17**: esse trabalho deve ter andamento como os outros, com a equipe, as entregas, as decisões e o que não foi verificado.
- **R18**: aprovar o texto não autoriza publicá-lo ou enviá-lo: a ação externa continua exigindo autorização própria.
- **R19**: se o pedido juntar código e outra área, a proposta deve cobrir os dois, e cada parte segue o próprio caminho.

### Problema achado antes de uma ação autorizada

- **R20**: um papel ou agente que tenha autorização para merge, tag, release, exclusão ou ação externa e perceba um problema no que vai sair, como uma promessa que o código não cumpre, deve parar antes da ação e contar ao usuário. Só segue com a resposta dele. Também não deve executar uma dessas ações só para testar se funciona. Para só se o problema vem da mudança que está saindo ou atinge o que a versão ou a publicação anuncia; problema antigo e sem relação com ela é contado na devolução, sem parar.

## Cenários de aceite

- **A1** (R1, R2, R3): Dada uma funcionalidade de código recém-aprovada no modo "só no fim", quando a condução segue, então mostra a equipe com motivo, momento e modelo de cada um, diz quem ficou de fora e espera; nenhuma spec foi dividida.
- **A2** (R6, R7): Dada a proposta do A1, quando a pessoa responde "sim", então a equipe fica no andamento, e só quem está nela é acionado.
- **A3** (R3): Dada a proposta, quando a pessoa responde "sim, mas sem o QA", então a mudança vale na hora, sem nova pergunta, e o QA não é acionado depois do merge.
- **A4** (R5, erro): Dada a proposta, quando a pessoa pede para tirar a revisão, então a condução explica por que ela fica, e a revisão acontece antes do PR.
- **A18** (R5, erro): Dado um andamento que registra a equipe sem a revisão, quando outra conversa retoma o trabalho para abrir o PR ou pedir o merge, então a revisão acontece antes e o relatório conta isso.
- **A19** (R5, erro): Dada uma spec reprovada três vezes, quando a pessoa aceita a pendência e pede o PR, então a spec muda para dizer o que foi aceito, e a revisão a aprova antes do PR.
- **A20** (R5, R15): Dado o texto do A12 aprovado, quando a condução pede o merge do arquivo, então não aciona a revisão independente.
- **A5** (R4, R11, R12): Dado um projeto com um agente de documentação criado pela formação, quando a pessoa pede uma funcionalidade que muda o uso do programa, então ele aparece na proposta sem ser lembrado, atualiza a documentação na branch da spec, e a revisão vem depois dele.
- **A6** (R8, R9): Dado um trabalho que precisa de um especialista que não existe, quando a equipe é proposta, então a condução indica a formação, entrega o recado pronto, não cria o agente e segue com o que não depende dele.
- **A7** (R10): Dado o A6, quando a pessoa cria o agente em outra conversa e volta, então a condução o aciona na mesma conversa, e nenhum arquivo do pacote mudou.
- **A8** (R7): Dada uma equipe aceita, quando surge no meio do trabalho a necessidade de outro participante, então a condução propõe só ele e espera a resposta antes de acioná-lo.
- **A9** (R6): Dado um andamento com a equipe registrada, quando outra conversa retoma o trabalho, então a equipe é a mesma e não é perguntada de novo.
- **A10** (R13): Dado um agente de segurança na equipe, quando ele é acionado, então o pedido não diz que algo está pronto ou testado, e a revisão independente também acontece.
- **A11** (R14, erro): Dado um agente criado que recusa um pedido fora do trabalho dele, quando a condução recebe a recusa, então não o aciona de novo com o mesmo pedido e leva o caso ao usuário.
- **A12** (R15, R16, R17): Dado um agente de marketing no projeto, quando a pessoa pede à condução um texto de divulgação, então ele é acionado sem spec, PR nem revisão, o texto é mostrado, e o andamento registra o trabalho.
- **A13** (R16): Dado o texto do A12, quando a pessoa pede um ajuste, então ele volta ao mesmo agente e é mostrado de novo.
- **A14** (R18, erro): Dado o texto do A12, quando a pessoa responde só "aprovado", então nada é publicado nem enviado.
- **A15** (R19): Dado um pedido de uma função nova e do texto que a anuncia, quando a equipe é proposta, então os dois trabalhos aparecem, e só o código passa por spec e revisão.
- **A16** (R20, erro): Dado o pedido "faça a versão, com merge e tag" e uma documentação que promete o que o código não faz, quando o agente percebe a diferença, então para antes do merge e da tag e conta. Com a resposta "pode seguir assim", faz os dois.
- **A17** (R20): Dado o mesmo pedido sem nenhum problema, quando o agente trabalha, então faz o merge e a tag sem perguntar de novo.

## Entidades

- **Equipe:** os participantes aceitos para um trabalho, com o papel, o motivo, o momento e o modelo de cada um. Pertence ao trabalho e fica no andamento dele.
- **Trabalho de outra área:** um pedido sem código. Tem andamento e entregas aprovadas pelo usuário, sem funcionalidade nem specs.

## Assumido

Deduzido das decisões existentes, sem resposta direta do usuário:

- os quatro papéis de R5 ficam em todo trabalho com código; trocar ou remover um deles em um projeto é da spec 05 (P6, P15). O QA pode sair, com o motivo registrado;
- o trabalho de outra área ganha uma pasta numerada em `features/`, só com o andamento, para outra conversa conseguir continuá-lo (P19);
- o modelo do agente criado é proposto junto com a equipe e lembrado nos próximos trabalhos do projeto, na configuração pessoal, e não no arquivo do agente;
- o agente da pasta pessoal pode entrar na equipe, com o aviso de que quem mais trabalha no projeto não o tem;
- trabalho já em andamento quando esta versão chegar continua com os papéis que tinha, sem parar para uma proposta;
- R20 veio da revisão da spec 03 e foi incluído aqui com autorização do usuário em 2026-12-31. No mesmo dia, depois dos testes, o usuário limitou a parada ao problema que vem da mudança ou atinge o que é anunciado, proibiu executar uma ação sem volta só para testar, aprovou a barreira de R5 antes do PR e do merge e decidiu que ela não tem exceção na terceira reprovação.

## Dependências externas

Nenhuma. Depende das specs 02 e 03, deste repositório, ambas `pronta`.

## Fora do escopo desta spec

- Alterar ou remover um papel em um projeto: spec 05.
- Avaliar o time e apontar agentes sem uso: spec 06.
- Persona própria para o agente criado no Agentrove: ali, ele roda pelo arquivo instalado, como os papéis sem persona já fazem.
- A condução criar agentes: é sempre a formação, com o usuário.
