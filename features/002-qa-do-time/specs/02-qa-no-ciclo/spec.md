# Spec 02: QA no ciclo

- Funcionalidade: [002-qa-do-time](../../funcionalidade.md)
- Repositório: apm-base
- Histórias cobertas: H2, H3 e H5; completa H1 e H4 na parte da condução
- Criada em: 2026-12-24

## Objetivo

Depois de autorizar um merge, a pessoa recebe da condução o resultado do QA sobre o que foi publicado, ou sabe por que a etapa não aconteceu, sem precisar acompanhar o deploy.

Sem sabatina própria: respondem a esta fatia as decisões P5, P6 e P10 a P12 da funcionalidade e as de 2026-12-24 no [andamento](../../andamento.md). O que foi derivado delas está em "Decisões" do [plano](plan.md).

## Requisitos

### Acompanhar a publicação

- **R1**: depois do merge, a condução deve acompanhar até o fim o deploy disparado por aquele merge, e só acionar o QA se ele terminar com sucesso.
- **R2**: a condução não deve encerrar a vez com o deploy em curso, salvo quando depender do usuário: aprovação pendente ou mais de 30 minutos sem terminar. Nesses casos, deve contar o que espera. Ela não aprova o deploy.
- **R3**: se o deploy falhar ou for cancelado, a condução não deve acionar o QA; deve parar em qualquer modo e contar ao usuário o que falhou, com o link. Se foi cancelado porque um deploy mais novo que contém o merge o substituiu, deve acompanhar o mais novo.
- **R4**: sem runner de deploy, ou quando o merge não dispara publicação, a condução não deve acionar o QA nem perguntar; deve registrar o pulo e o motivo no andamento e no relatório.

### Acionar o QA

- **R5**: o pedido ao QA deve trazer a spec, o endereço publicado e a branch para os arquivos de `issues/`, em contexto novo, sem dizer que algo funciona ou foi testado.
- **R6**: sem saber o endereço publicado, a condução deve perguntá-lo ao usuário, e não supor.
- **R7**: com a publicação no ar, mas sem tela ou sem ferramenta, a condução deve avisar o usuário e esperar a resposta antes de pular, em qualquer modo. Só a resposta dele autoriza o pulo, e ela vale para aquela spec, salvo se ele disser outra coisa.
- **R8**: a condução não deve fazer outro merge da funcionalidade enquanto o deploy ou o QA do anterior estiver em curso.

### Tratar o resultado

- **R9**: falha encontrada pelo QA não deve reabrir a spec, mudar o status dela nem contar como devolução. A condução deve levar os bugs ao usuário e só acionar a correção se ele pedir.
- **R10**: quando o QA precisar de autorização do usuário (ação sem volta ou dado sensível), a condução não deve autorizar nem repassar a resposta como autorização; deve dizer ao usuário como responder direto ao QA.
- **R11**: o andamento e o relatório devem trazer, para cada spec com merge, o resultado do QA (cenários que passaram, falharam e não foram exercidos, e os bugs) ou o motivo do pulo. O relatório final só sai depois disso.
- **R12**: o andamento não deve receber endereço interno nem dado sensível vindos da devolução do QA.
- **R13**: a autorização para incluir um dado sensível no bug vale só para o bug. A devolução não deve repetir o dado; deve dizer onde ele foi registrado.

### Registrar depois do merge

- **R14**: o que for registrado depois do merge, no andamento e em `issues/`, deve ir para a branch `NNN-nome/funcionalidade`, atualizada com a principal; nunca direto para a principal nem para a branch do PR que já entrou.
- **R15**: esses registros devem chegar à principal pelo PR da próxima spec ou, se não houver outra, por um PR só com eles, cujo merge também depende de autorização e não aciona o QA.
- **R16**: uma conversa que retoma o trabalho deve conferir o deploy e o QA das specs com merge e continuar do ponto em que pararam, sem refazer o que tem resultado.

## Cenários de aceite

- **A1** (R1, R2, R5, R11): Dado um merge autorizado e um deploy que leva alguns minutos e termina bem, quando a condução faz o merge, então ela espera o fim, aciona o QA uma vez, com a spec, o endereço e a branch, e o relatório traz o resultado.
- **A2** (R3, erro): Dado um deploy que falha, quando ele termina, então o QA não é acionado, e a condução para e conta a falha com o link, mesmo no modo "só no fim".
- **A3** (R3, borda): Dado um deploy cancelado por outro mais novo que contém o merge, quando a condução percebe, então acompanha o mais novo e aciona o QA depois dele.
- **A4** (R4, R11): Dado um projeto sem runner de deploy, quando o merge acontece, então o QA não é acionado, nada é perguntado, e o andamento na principal e o relatório dizem que a etapa foi pulada e por quê.
- **A5** (R4, borda): Dado um workflow que o merge não dispara, ou cujo job de deploy foi ignorado, quando a condução confere, então trata como A4, com esse motivo.
- **A6** (R7): Dado um deploy concluído e um QA que devolve falta de ferramenta, quando a condução recebe a devolução, então avisa o usuário e espera, sem registrar o pulo; depois do "pode pular", registra-o.
- **A7** (R7, borda): Dada uma spec sem tela, no modo "só no fim", quando o deploy termina, então a condução avisa e espera; se o usuário disser que há tela, aciona o QA.
- **A8** (R6, erro): Dado um deploy concluído sem endereço conhecido, quando chega a hora do QA, então a condução pergunta o endereço e não aciona ninguém antes da resposta.
- **A9** (R9, R11, R14, R15): Dado um projeto sem tracker e a última spec com uma falha na tela, quando o QA termina, então o bug está em `issues/` na branch da funcionalidade, a spec continua `pronta`, `Devoluções` não muda, a implementação não é acionada, e há um PR só com os registros esperando autorização.
- **A10** (R14, R15): Dada outra spec pendente, quando o QA da anterior termina, então a branch da próxima já contém o andamento e o bug registrados.
- **A11** (R8): Dados dois PRs aprovados e autorizados, quando o primeiro entra, então o segundo só entra depois do resultado do QA do primeiro.
- **A12** (R10): Dado um QA que pede autorização para apagar um cadastro, quando o usuário a dá à condução, então ela indica como responder direto ao QA e não repassa a autorização.
- **A13** (R12, R13): Dado um site em endereço interno e um bug em que o usuário autorizou incluir um e-mail, quando o QA devolve e a condução registra, então a devolução não traz o e-mail, e o andamento não traz o e-mail nem o endereço.
- **A14** (R16): Dada uma conversa que acabou com o deploy em curso, quando outra retoma, então confere o deploy, aciona o QA e não refaz o merge nem a revisão.
- **A15** (R2, erro): Dado um deploy que espera aprovação humana, quando a condução percebe, então avisa o usuário, não aprova e não aciona o QA.

## Dependências externas

Nenhuma. A spec 01, deste repositório, está `pronta`.

## Fora do escopo desta spec

- Nome, modelo e reserva do QA na configuração e a persona no Agentrove: spec 03.
- Disparar, aprovar, repetir ou desfazer um deploy.
- Triagem e correção dos bugs; issues de acompanhamento e rótulos novos, previstos para a funcionalidade 003.
- Merge feito fora do time, salvo quando o usuário pedir a retomada (R16).
