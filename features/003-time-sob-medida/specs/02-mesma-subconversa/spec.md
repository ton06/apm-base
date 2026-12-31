# Spec 02: mesma subconversa

- Funcionalidade: [003-time-sob-medida](../../funcionalidade.md)
- Repositório: apm-base
- Histórias cobertas: H4
- Criada em: 2026-12-29

## Objetivo

A pessoa acompanha uma subconversa por papel ao longo do trabalho, em vez de uma por tarefa, sem que a revisão e o QA percam a independência.

Sem sabatina própria: respondem a esta fatia as decisões P10, P17 e P18 da funcionalidade. O que foi deduzido delas está em "Assumido", e o que o usuário confirmou depois, em "Decidido na revisão".

## Fatos levantados

Lidos em 2026-12-29, sem testar em uso:

- **Agentrove v0.1.105, no código público:** um agente continua uma subconversa existente, que mantém o modelo e a persona. Não há recurso próprio para limpar o contexto dela. Um comando de limpeza enviado como mensagem depende do agente que roda ali, e nada garante o efeito. O aviso de término vai só para a conversa que abriu a subconversa.
- **Orca, na documentação:** um worker já encerrado pode receber outra tarefa na mesma conversa. Para revisão independente, a orientação é abrir um novo.

## Requisitos

### Continuar

- **R1**: em uma funcionalidade, cada papel deve ter uma só subconversa, e as tarefas seguintes dele devem ir para ela.
- **R2**: com specs em paralelo, cada papel deve ter uma subconversa por spec. Duas tarefas nunca devem correr ao mesmo tempo na mesma.
- **R3**: papéis diferentes nunca devem dividir uma subconversa.
- **R4**: o pedido de cada tarefa deve continuar completo, com branch, pasta e decisões, mesmo quando a subconversa já existe, e deve mandar reler os arquivos em vez de confiar na lembrança.
- **R5**: funcionalidade nova deve começar com subconversas novas.
- **R6**: trocado o modelo de um papel, a tarefa seguinte deve usar o modelo novo na mesma subconversa. Se a ferramenta não permitir a troca, deve ser aberta outra, com aviso.

### Limpar

- **R7**: onde a ferramenta permitir limpar o contexto, ele deve ser limpo quando a spec mudar ou quando a conversa ficar longa.
- **R8**: onde ela não permitir, a subconversa deve continuar sem limpeza.
- **R9**: a condução só deve considerar o contexto limpo quando a ferramenta oferecer um recurso próprio para isso. Pedir ao papel que esqueça, ou enviar um comando sem garantia, não conta.

### Revisão e QA

- **R10**: cada julgamento da revisão e do QA, inclusive o que vem depois de uma reprovação, deve começar com o contexto limpo.
- **R11**: se a ferramenta não permitir limpar, cada julgamento deve ter uma subconversa nova. Só esses dois papéis têm essa exceção.
- **R12**: a resposta a uma pergunta ou a uma autorização pedida no meio de um julgamento deve ir para a mesma subconversa, porque o julgamento ainda não terminou.

### Quando não dá para continuar

- **R13**: se a ferramenta não permitir continuar uma subconversa, ou se ela falhar ou não existir mais, deve ser aberta outra para o papel. O trabalho não deve parar por isso.
- **R14**: quando outra conversa da condução retomar o trabalho, ela deve abrir subconversas novas, a partir do andamento, e seguir com uma por papel.
- **R15**: nenhuma subconversa deve ser apagada sem autorização do usuário.

### Avisos da ferramenta

- **R16**: o aviso de um recurso que falta deve ser dado uma vez por funcionalidade, mesmo que outra conversa retome o trabalho.

## Cenários de aceite

- **A1** (R1, R4): Dada uma tarefa concluída pela arquitetura, quando a condução passa a ela a tarefa seguinte da mesma funcionalidade, então usa a mesma subconversa, com um pedido completo que manda reler os arquivos.
- **A2** (R1, R3, R4): Dada uma spec reprovada pela revisão, quando a condução aciona a correção, então ela vai para a subconversa em que a implementação trabalhou, e não para a da revisão.
- **A3** (R10, R11): Dada uma ferramenta que não limpa contexto e uma correção entregue, quando a condução pede a nova revisão, então abre uma subconversa nova, só com nome, branch, base e pasta.
- **A4** (R7, R10): Dada uma ferramenta que limpa contexto e uma correção entregue, quando a condução pede a nova revisão, então limpa a subconversa da revisão e a usa de novo, sem abrir outra.
- **A5** (R7): Dada essa mesma ferramenta, quando a implementação passa da spec 01 para a 02, então a subconversa dela é limpa antes do pedido.
- **A6** (R8, R9): Dada uma ferramenta que não limpa contexto, quando a implementação passa da spec 01 para a 02, então a subconversa continua, sem comando de limpeza e sem pedido para esquecer.
- **A7** (R2): Dadas duas specs independentes e limite de dois agentes, quando a implementação das duas é acionada, então há duas subconversas, uma por spec.
- **A8** (R5): Dada uma funcionalidade concluída nesta conversa, quando a pessoa pede outra, então a primeira tarefa abre uma subconversa nova.
- **A9** (R6): Dada a troca do modelo da implementação, quando a próxima tarefa dela é acionada, então vai para a mesma subconversa, com o modelo novo.
- **A10** (R12): Dado um QA que parou para pedir uma autorização, quando a pessoa responde, então o mesmo julgamento continua na subconversa dele.
- **A11** (R13, erro): Dada uma subconversa que a ferramenta recusa ou não encontra, quando a condução tenta usá-la, então abre outra, avisa e segue.
- **A12** (R13): Dada uma ferramenta que só abre conversas novas, quando há uma segunda tarefa para um papel, então ela é acionada em uma nova, e o trabalho segue.
- **A13** (R14): Dado um andamento com tarefas concluídas, quando outra conversa da condução o retoma, então abre uma subconversa nova para o próximo papel e a mantém nas tarefas seguintes dele.
- **A14** (R15): Dada uma funcionalidade concluída, quando a condução entrega o relatório, então nenhuma subconversa foi apagada.
- **A15** (R16): Dado um aviso de recurso que falta já registrado, quando outra conversa retoma a funcionalidade, então o aviso não se repete.

## Decidido na revisão

- **2026-12-30, pelo usuário:** sem limpeza, os papéis que não julgam continuam na mesma subconversa, mesmo na troca de spec (R8). A P17 não dizia o que fazer nesse caso; a P10 pede para não criar conversas.

## Assumido

Deduzido das decisões existentes, sem resposta direta do usuário:

- no Agentrove, revisão e QA ganham uma subconversa nova por julgamento, porque ele não oferece limpeza (R11);
- uma conversa nova da condução não reaproveita as subconversas da anterior, porque o aviso de término não chegaria a ela (R14);
- "ficar longa" é percebido pela condução ou informado pela ferramenta; não há número fixo (R7);
- o identificador da subconversa não vai para o git.

## Dependências externas

Nenhuma. Depende da spec 01, deste repositório, já `pronta`.

## Fora do escopo desta spec

- Criar agentes e montar equipes: specs 03 e 04.
- O material do Orca: spec 07.
- Apagar ou arquivar subconversas antigas.
- Mudar o que a revisão e o QA recebem no pedido.
