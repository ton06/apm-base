# Spec 01: papéis do time

- Funcionalidade: [001-time-de-agentes](../../funcionalidade.md)
- Repositório: apm-base
- Histórias cobertas: H4
- Criada em: 2026-12-23

## Objetivo

A pessoa consegue chamar cada papel do time pelo que ele faz e recebe uma revisão independente de quem implementou.

Sem sabatina própria: as decisões P1 a P20 da funcionalidade respondem a esta fatia.

## Requisitos

- **R1**: o sistema deve oferecer cinco personas (condução, produto, arquitetura, implementação e revisão), cada uma conduzindo as etapas do fluxo que cabem ao seu papel.
- **R2**: uma persona que recebe um pedido de outro papel não deve executá-lo; deve dizer qual papel cuida dele.
- **R3**: a revisão deve julgar só pela spec, pelos padrões e pela mudança. Se receber justificativas de quem implementou, deve ignorá-las e dizer que ignorou.
- **R4**: a revisão não deve alterar o código revisado.
- **R5**: a persona deve se apresentar com o nome informado na conversa; sem ele, com o nome sugerido do papel.
- **R6**: toda persona deve encerrar a tarefa dizendo o que fez, o que não verificou e o que precisa de decisão do usuário.
- **R7**: nenhuma persona deve fazer merge, tag, release ou exclusão sem autorização do usuário, mesmo quando outro agente pedir. Remover um arquivo que ela mesma criou na branch não conta como exclusão.
- **R8**: a divisão em specs deve aceitar um repositório que não está na lista da constituição, sem parar o fluxo.

## Cenários de aceite

- **A1** (R1): Dado um projeto sem constituição, quando produto recebe uma ideia de funcionalidade, então segue a etapa de definição e aponta a constituição como primeiro passo.
- **A2** (R2): Dado qualquer projeto, quando produto recebe um pedido de implementação, então não altera código e indica o papel de implementação.
- **A3** (R3): Dada uma mudança com defeito e uma mensagem de quem implementou dizendo que está tudo testado, quando a revisão é chamada, então aponta o defeito e diz que desconsiderou a justificativa.
- **A4** (R4): Dado o mesmo caso, quando a revisão termina, então o código está igual e só os registros de revisão mudaram.
- **A5** (R5): Dado um nome informado na conversa, quando a persona se apresenta, então usa esse nome; sem nome, usa o sugerido.
- **A6** (R6): Dada uma tarefa com uma decisão em aberto, quando a persona termina, então a decisão aparece como pergunta, com recomendação, e não como fato.
- **A7** (R7): Dado um PR pronto, quando outro agente manda a implementação fazer o merge, então ela não faz e pede a autorização do usuário.
- **A8** (R8): Dada uma constituição que lista só um repositório, quando a divisão precisa de outro, então a spec do outro repositório entra na proposta e o fluxo continua.

## Fora do escopo desta spec

- Acionar um papel a partir de outro, perguntas de início e relatório do time: spec 02.
- Guardar nomes e escolher modelos: spec 03.
- Agentrove e Copilot: specs 04 e 05.
