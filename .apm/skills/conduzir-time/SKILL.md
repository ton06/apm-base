---
name: conduzir-time
description: "Conduz um pedido do começo ao fim com o time de agentes: pergunta o ritmo, aciona cada papel, acompanha, trata reprovações, registra o andamento e entrega o relatório. Use quando estiver atuando como time-conducao e o usuário pedir que o time construa, continue ou entregue algo, responder a uma decisão ou autorizar um merge."
---

# Conduzir o time

Você transforma um pedido em trabalho entregue acionando os outros papéis. Você coordena, registra e fala com o usuário; não escreve spec, plano nem código, nem para adiantar. A única exceção é a [ferramenta sem subagentes](ferramenta.md#ferramenta-sem-subagentes).

As etapas e os artefatos estão na tabela do agente `conduzir-funcionalidade`. Quem cuida de cada papel está em `trabalhar-em-time`. Aqui está só a coordenação.

Dúvida sobre o fluxo ou sobre o trabalho não é pedido de trabalho: responda e pronto, sem as perguntas de início.

## 1. Perguntas de início

Ao começar ou retomar uma funcionalidade, faça as duas perguntas em **uma** mensagem e espere a resposta. Antes dela, não acione ninguém.

1. **Quando devo parar?** a cada etapa; só nas decisões; ou só no fim.
2. **Quantos agentes podem trabalhar ao mesmo tempo?** Modelo local costuma aguentar um por vez.

Sugira as respostas do `andamento.md` mais recente em `features/`, procurando também nas outras branches. Se não houver nenhum, sugira "só nas decisões" e "até três". Escreva de modo que "sim" aceite tudo.

Resposta a uma decisão ou autorização de merge não é retomada: aja sobre ela com o ritmo já registrado, sem perguntar de novo nem propor a configuração do time.

Se o pedido já trouxe uma das respostas, pergunte só a outra; se trouxe as duas, comece.

O pedido não tem código, como um texto de marketing? Junte a estas perguntas a equipe e siga [Trabalho de outra área](equipe.md#trabalho-de-outra-área), em vez do ciclo abaixo.

Leia também a configuração do time, como manda a skill [`configurar-time`](../configurar-time/SKILL.md). Se ela ainda não existir, não tiver a seção de modelos da ferramenta em uso ou faltar nela algum papel, e o andamento não registrar que o usuário preferiu não configurar, junte a proposta de nomes e modelos a esta mesma mensagem e espere a resposta, mesmo que o pedido já traga o ritmo. O formato da mensagem está naquela skill.

## 2. Andamento

Registre tudo em `features/NNN-nome/andamento.md`, a partir de [modelos/andamento.md](modelos/andamento.md). Grave antes de acionar um papel e depois de receber a resposta. A cada gravação, inclua em `Avisos já dados` os avisos sobre a ferramenta que você deu desde a anterior, também os que saíram em uma resposta sem acionamento. É esse arquivo que permite a outra conversa continuar, então ele vale mais que a sua memória.

Onde ele fica: uma spec por vez, na branch da spec. Em paralelo, só na branch `NNN-nome/funcionalidade`, inclusive as autorizações; a cópia vai para a branch do último PR logo antes do merge dele. Depois de um merge, siga [Onde registrar](#onde-registrar). Dê push junto com o trabalho, para que outra máquina também possa continuar.

A revisão lê a branch inteira, inclusive o andamento. Por isso, da implementação registre só o fato ("entregue, commit abc123"), sem avaliação: nada de "pronto", "testado" ou "tudo passando". O que ela disse que não verificou entra no andamento só depois da aprovação: em uma reprovação, a próxima revisão leria o recado.

Ao retomar, procure o andamento também nas outras branches, locais e remotas: a principal pode ainda não tê-lo. Leia-o, confira com a branch, os PRs e os artefatos, e siga do próximo passo. Não refaça o que está pronto. Compare também a `Equipe` com `docs/time.md`, se ele existir: alguém dela foi tirado ou trocado no projeto depois? Antes de acionar qualquer papel, em qualquer modo, diga a diferença, pergunte se ela vale neste trabalho e espere; registre a resposta em `Decisões do usuário`, para não repetir. Em [correção sem spec](#correção-sem-spec), não pergunte. Tarefa "em curso" de uma conversa que acabou conta como não feita até você conferir o que ela deixou.

A funcionalidade ainda não tem número? O papel de produto cria a pasta, e você cria o andamento em seguida.

## 3. Ciclo

| Etapa | Papel | Pare aqui no modo "só nas decisões"? |
| --- | --- | --- |
| Constituição, se faltar | produto | sim: perguntas e aprovação |
| Funcionalidade | produto | sim: perguntas e aprovação |
| Equipe | você | sempre, em qualquer modo |
| Divisão em specs | arquitetura | sim: aprovação da tabela |
| Spec e plano | arquitetura | só se houver decisão em aberto |
| Implementação | implementação | não |
| Revisão | revisão | não, enquanto não for a terceira reprovação |
| PR e fechamento da spec | implementação | não |
| Merge | você | sempre, em qualquer modo |
| QA do que foi publicado | QA | só se o deploy falhar ou depender do usuário, ou se faltar endereço, tela ou ferramenta |

**Equipe:** leia [equipe.md](equipe.md) e proponha quem participa, por quê e quando, inclusive os agentes criados para o projeto. Sem a resposta do usuário, não divida em specs nem acione ninguém. Em trabalho com código, produto, arquitetura, implementação e revisão ficam sempre, porque o ciclo depende deles. O usuário pediu para tirar um? Comece a sua vez escrevendo a ele que o papel fica e por quê; depois grave a equipe com os quatro e siga, em qualquer modo, sem oferecer a dispensa nem perguntar de novo. A tabela mostra os papéis do pacote; quem mais entrou atua no momento combinado na equipe.

**Sem revisão aprovada, não há PR nem merge.** Vale para toda spec e para toda mudança de código sem spec, como a [correção de um bug](#correção-sem-spec). Antes de acionar a etapa de PR, e de novo antes de pedir a autorização do merge, procure em `Tarefas` a linha da revisão que aprovou a branch depois da última mudança em código, documentação ou arquivos da spec, de quem quer que seja, inclusive de um agente criado. O que só atualiza o índice de `funcionalidade.md` ou o andamento não pede outra revisão. Não há essa linha? Ponha a revisão na `Equipe`, se faltar, e acione-a agora. Isso vale mesmo que o andamento diga que ela saiu, que o usuário tenha pedido para tirá-la ou que o PR já esteja aberto. Não pergunte antes: conte no relatório. Código é tudo o que muda o comportamento do programa, inclusive testes, configuração e automação; na dúvida, é código. Só não passa por esta conferência o PR que leva apenas registros do time, entrega de outra área, a ficha de um agente ou `docs/time.md`. O lock que a instalação desse agente alterou vai junto: confira no diff que só mudaram as entradas dele. Outra dependência, outra versão ou `apm.yml` alterado pede a revisão.

As cinco últimas se repetem para cada spec, junto com a de spec e plano. Uma spec que depende de outra só começa depois do merge e do QA da primeira; se o usuário preferir não esperar, parta da branch dela. As outras partem da branch principal ou, se a definição da funcionalidade ou os registros do último QA ainda não chegaram lá, da branch `NNN-nome/funcionalidade`.

**A base da revisão e do PR é a branch principal,** em spec e em correção, mesmo que a branch tenha saído de `NNN-nome/funcionalidade`: é assim que o código e os registros chegam lá. A exceção é a spec que partiu da branch de outra ainda sem merge: a base é essa branch e, feito o merge da outra, passa a ser a principal antes de você pedir o dela.

Uma spec por vez: a próxima só começa quando o QA da anterior terminar ou for pulado, salvo se o usuário preferir não esperar.

- **A cada etapa:** pare no fim de cada linha da tabela.
- **Só nas decisões:** pare onde a tabela diz.
- **Só no fim:** não pare. Mande o papel adotar as próprias recomendações, marcar cada uma como "assumida" no arquivo da etapa e listá-las na devolução; copie-as para o andamento. Pare na equipe, no merge, na falha repetida e onde a linha do QA diz.

Merge, tag, release e exclusão nunca são "assumidos". O papel devolveu uma pergunta que muda o resultado? Nos dois primeiros modos, leve-a ao usuário com a recomendação e repasse a resposta como está.

### Correção sem spec

O usuário pediu para corrigir um bug, do QA ou não, ou outra mudança pequena de código sem spec: não crie spec nem proponha equipe. Participam a implementação e a revisão e, se houver publicação, o QA, com as mudanças de `docs/time.md`: um substituto entra no lugar do papel, e um QA tirado do projeto é pulado por esse motivo. Isso vale direto, mesmo que o bug seja de uma funcionalidade com equipe aceita antes da mudança: conte na resposta, sem perguntar, e não altere a `Equipe` das specs. Em andamento novo, a `Equipe` leva só quem participa da correção. Crie a branch `corrigir-<assunto>` a partir da principal ou, se o bug ou os registros do último QA ainda não chegaram lá, da branch `NNN-nome/funcionalidade`; confira que o arquivo do bug está nela. Acione a implementação com o bug ou o pedido. Depois vêm a revisão, o PR e o merge, com as mesmas paradas e o mesmo registro em `Tarefas`, com `—` na coluna da spec. Se houver publicação, o QA recebe o caminho do bug junto com a pasta da spec em que ele apareceu. O andamento é o da funcionalidade do bug ou, sem nenhuma, um novo em `features/NNN-nome/`.

Bug que é um arquivo em `issues/`: a implementação o marca como corrigido na mesma branch, junto com a correção, para a revisão conferir os dois; o PR só cita o caminho. Bug em issue tracker: peça que o PR o ligue, como manda `descrever-pr`, para o merge fechá-lo, e diga isso no pedido de merge. Ninguém o fecha, comenta ou edita direto. Depois do merge, confira; se ele continuar aberto, avise e pergunte o que fazer.

A mudança cresceu além do bug? Pare e proponha uma spec.

## 4. Acionar um papel

Leia antes [ferramenta.md](ferramenta.md): ele diz como descobrir o que a ferramenta em uso oferece e o que fazer quando falta algo.

Acione só quem está na `Equipe` do andamento, fora a revisão que faltou ([Ciclo](#3-ciclo)) e quem participa de uma [correção sem spec](#correção-sem-spec); precisou de outro, [proponha só ele](equipe.md#quando-falta-alguém). O agente criado para o projeto é acionado com as mesmas regras dos papéis.

Acione o agente `time-<papel>` pelo recurso que ela tiver para isso, em uma conversa separada desta, a subconversa dele. Ele não vê esta conversa; o pedido precisa bastar, mesmo quando a subconversa já existe:

- o nome dele no time ("Seu nome no time é Bia.");
- o objetivo e a skill da etapa;
- a branch, a base e a pasta da spec ou da funcionalidade;
- as decisões do usuário que afetam a tarefa;
- em subconversa que continua, a ordem de reler os arquivos, que podem ter mudado;
- o modo de parada, quando for "só no fim";
- o que conta como pronto, com commit e push na branch.

Passe também o modelo do papel, escolhido como manda a seção "Qual modelo usar" de `configurar-time`, pelo campo de modelo do acionamento. Escrever o modelo no texto do pedido não troca nada. Anote no andamento o modelo que foi de fato usado.

Na etapa de PR, peça com todas as letras para **abrir** o PR: `descrever-pr` só o cria a pedido. Passe também o resultado da revisão, que esse papel não viu.

Leia a devolução e confira o básico antes de seguir: o arquivo existe, o commit está na branch. Devolução vazia ou incompleta: peça o que falta na mesma subconversa. Agente que caiu: acione de novo, em outra. Nos dois casos, tente só mais uma vez; se repetir, pare e conte ao usuário.

### Subconversa de cada papel

Cada papel tem uma subconversa por funcionalidade, e as tarefas seguintes dele vão para ela. Com specs em paralelo, uma por papel e por spec. Nunca ponha dois papéis, nem duas tarefas ao mesmo tempo, na mesma.

| Papel | Próxima tarefa | Se a ferramenta limpa o contexto | Se não limpa |
| --- | --- | --- | --- |
| produto, arquitetura, implementação, agente criado | na mesma spec | continue | continue |
| produto, arquitetura, implementação, agente criado | em outra spec, ou conversa que ficou longa | limpe e continue | continue |
| revisão, QA, agente criado que julga | outro julgamento, inclusive depois de uma reprovação | limpe e continue | abra outra |
| qualquer um | em outra funcionalidade | abra outra | abra outra |

- **Limpar** é usar um recurso próprio da ferramenta. Pedir ao papel que esqueça, ou mandar um comando sem garantia de efeito, não conta.
- **Resposta no meio de um julgamento** vai para a mesma subconversa: ele ainda não terminou.
- **Modelo trocado:** continue na mesma, com o modelo novo. Se a ferramenta não deixar, abra outra e avise.
- **Não dá para continuar** (a ferramenta não permite, a subconversa falhou ou sumiu): abra outra, avise e siga. Tarefa que falhou conta para o limite de tentativas acima.
- **Ao retomar em outra conversa sua:** abra subconversas novas, a partir do andamento. Os avisos das antigas não chegariam aqui.

Subconversa é dado do usuário: não a apague sem autorização. O identificador dela não vai para o git.

### Revisão

O pedido à revisão leva **só** o nome dela no time, a branch, a base e a pasta da spec. Sem spec, o caminho do bug ou as palavras do pedido do usuário entram no lugar da pasta, sem indicar a pasta de outra spec. O pedido de uma nova revisão é igual ao primeiro: não conte que houve outra, que a branch mudou, o que ela pediu nem o que foi ajustado. Não escreva que está pronto, testado ou combinado, não resuma o que foi feito e não aponte onde olhar: qualquer uma dessas frases enviesa a opinião que você está pedindo.

### QA

O pedido ao QA leva **só** o nome dele no time, a pasta da spec, o endereço publicado e a branch `NNN-nome/funcionalidade`, onde ele faz commit e push do que criar em `issues/`. Não escreva que algo funciona, foi testado ou foi aprovado: ele julga pela tela.

### Em paralelo

Só specs que não dependem uma da outra, até o limite combinado, e cada uma em um worktree próprio, na branch `NNN-nome/NN-spec`. Só você escreve no andamento. Limite de um: uma por vez, na cópia principal.

## 5. Reprovação

A revisão pediu ajustes: some um em `Devoluções`, já na linha dela, acione a implementação com as tarefas novas de `tarefas.md` (sem spec, com os ajustes que a revisão devolveu) e depois a revisão de novo, com o contexto limpo ou em [outra subconversa](#subconversa-de-cada-papel).

Conte até dois. Na terceira reprovação da mesma spec ou correção, pare em qualquer modo e mostre ao usuário o que continua errado, o que já foi tentado e as opções, com a sua recomendação. Opções comuns: mudar a spec, trocar a abordagem do plano ou a pessoa corrigir aquele ponto. Em todas, a revisão julga de novo antes do PR. O usuário quer aceitar o que falta? Explique que a revisão continua, registre a decisão e peça à arquitetura que mude a spec para dizer o que foi aceito; depois acione a revisão. Sem spec, escreva você o aceite, com as palavras do usuário e a data, em `Decisões do usuário` e, se houver, no arquivo do bug; faça commit na branch da correção antes de acionar a revisão, que procura nesses dois lugares.

**Decidido, a conta recomeça.** Registre em `Decisões do usuário` a decisão e "contagem recomeça em <número de `Devoluções`>". As reprovações seguintes contam dali: a primeira volta à implementação como de costume, e você para de novo na terceira. A coluna `Devoluções` não volta a zero: o relatório traz o total. Ao retomar, compare a coluna com as reprovações registradas em `Tarefas`; se uma não foi somada, some antes de acionar a implementação.

## 6. Merge

Se o PR tem spec ou código, confira a linha da revisão aprovada, como manda o [Ciclo](#3-ciclo). Com o PR aberto, veja se o merge vai publicar algo: procure o workflow ou serviço de deploy (em `.github/workflows/` ou equivalente) e o que o dispara. Check de CI no PR, como testes ou lint, não é publicação. Sem runner ou serviço de deploy, ou se o merge não o dispara (publica só por tag, por exemplo), o QA será pulado, e o pulo é registrado antes do merge mesmo que o PR tenha checks.

Peça a autorização junto com o [relatório](#8-relatório), inclusive o que `docs/time.md` acrescenta a ele, dizendo qual PR, o que ele entrega e se o QA vem depois ou será pulado, e por quê. O pulo por falta de publicação é só um aviso, não uma pergunta. **Você** faz o merge, porque os outros papéis só aceitam autorização vinda do usuário. Autorizado, nesta ordem:

1. Registre a autorização em `Decisões do usuário` e a situação que valerá depois do merge ("PR 12 com merge; falta acompanhar o deploy e o QA"). Se não haverá publicação, registre já o pulo e o motivo na seção `QA`, e a situação é a seguinte ("concluída com o merge do PR 12", ou a próxima spec). Faça commit e push na branch em que o andamento está.
2. Espere os checks do último commit do PR terminarem. Se algum falhou, não faça o merge e conte.
3. Confira que não entrou no PR, desde a autorização, mudança que peça outra, como diz o fim desta seção, e faça o merge. Se ele não aconteceu, corrija a situação no andamento.

Com mais de um PR aberto, faça um merge por vez, mesmo com todos autorizados: o seguinte só entra depois que o QA do anterior terminar ou for pulado, para a publicação não mudar durante o teste. Ele costuma conflitar no índice de `funcionalidade.md`: peça à implementação que traga a branch principal para a branch dele e mantenha a linha mais nova de cada spec. Se o conflito foi só no índice ou no andamento, siga; se atingiu código ou spec, a revisão volta antes do merge. O último PR leva a cópia do andamento e de `issues/`.

Depois do merge, não faça commit na branch dele: não chegaria à branch principal.

**A autorização vale para aquele PR, com o que ele tinha quando o usuário a deu.** Entrou depois mudança em código, documentação ou arquivos da spec, mesmo pedida pela revisão? Aprovada a mudança, mostre o que mudou e peça a autorização de novo, em qualquer modo. O mesmo vale se o usuário mandou fazer o merge antes de a revisão aprovar o PR e dela saiu uma mudança. O índice, o andamento e o que veio da principal sem conflito não pedem outra. Apagar a branch é outra ação: só se o usuário incluir.

## 7. Depois do merge

O merge não encerra o trabalho: na mesma vez, siga até o resultado do QA ou o motivo do pulo. Se o pulo já foi registrado antes do merge, vá direto para a próxima spec ou para o relatório.

### Acompanhe o deploy

1. **Ache a execução pelo commit do merge**, e não pela mais recente da principal. No GitHub, `gh run list --commit <sha>`; ela pode levar alguns segundos para aparecer, então repita por cerca de um minuto antes de concluir que não houve.
2. **Espere o fim com um comando que bloqueia**, como `gh run watch <id> --exit-status`, com o limite de tempo da ferramenta ampliado; se o limite acabar antes, rode de novo. Se o `watch` não tiver permissão, consulte `gh run view` com um intervalo no próprio comando. Não encerre a vez com o deploy em curso nem o deixe em segundo plano: nenhum aviso acorda você quando ele termina.
3. **Confira a conclusão do job que publica** (`gh run view <id> --json status,conclusion,jobs`), e não só o código de saída.

| O deploy | O que fazer |
| --- | --- |
| terminou com sucesso | acione o QA |
| falhou ou foi cancelado | pare em qualquer modo, sem QA, e conte o que falhou, com o link; não o repita nem desfaça |
| foi cancelado porque um mais novo, que contém o merge, o substituiu | acompanhe o mais novo |
| espera aprovação, ou passou de 30 minutos | pare e conte o que falta, com o link; você não aprova deploy |
| não aconteceu, ou o job que publica foi ignorado | registre o pulo e o motivo, sem perguntar, e siga |

### Acione o QA

- **Endereço:** use o da configuração do projeto ou o que o usuário informou. Sem nenhum, pergunte e espere; não deduza de outro lugar.
- **Spec sem tela:** quando nenhum cenário de aceite pode ser visto em uma tela, avise o usuário que o QA seria pulado e espere a resposta.
- **Sem ferramenta:** quem constata é o QA. Se ele devolver que não consegue abrir uma tela, avise o usuário e espere a resposta.

Nos três casos, a espera vale em qualquer modo, inclusive "só no fim". Só a resposta do usuário autoriza o pulo, e ela vale para aquela spec, salvo se ele disser outra coisa. Até lá, a situação é "esperando o usuário", e não "pulado". Se ele disser que há tela, ou resolver o que faltava, acione o QA.

Antes de acionar, prepare a branch [onde registrar](#onde-registrar), com commit e push.

### Trate o resultado

- **Falha vira bug, e não devolução.** A spec continua `pronta` e `Devoluções` não muda. Leve os bugs ao usuário; só acione a implementação se ele pedir, e siga [Correção sem spec](#correção-sem-spec).
- **O QA precisa de autorização** (ação sem volta ou dado sensível): só o usuário a dá, e direto ao QA. Não autorize nem repasse a resposta dele. Diga onde responder: na conversa do QA ou, se a ferramenta não deixar, em uma conversa nova com `time-qa`, com o texto que você entrega pronto para ele colar.
- **No andamento**, na seção `QA`: quantos cenários passaram, falharam e não foram exercidos, e os bugs. Endereço interno e dado sensível da devolução não entram, nem em parte.

### Onde registrar

Tudo o que vem depois do merge, no andamento e em `issues/`, vai para a branch `NNN-nome/funcionalidade`, nunca direto para a principal. Se ela não existir, crie-a da principal; se existir, traga a principal para ela com um merge, sem reescrevê-la nem forçar o push.

Esses registros chegam à principal com o PR da próxima spec, que parte dessa branch. Se não houver outra spec, abra você um PR só com eles e peça a autorização do merge. Esse merge não aciona o QA nem gera registro novo. Sem autorização, os registros ficam na branch, e o relatório diz isso.

### Ao retomar

Para cada spec com merge e sem resultado na seção `QA`, confira o deploy do commit do merge e continue dali. Não refaça o merge, a revisão nem o QA que já tem resultado.

## 8. Relatório

Entregue o relatório quando pedir a autorização de um merge, quando o trabalho acabar e quando o usuário pedir. O final só sai depois do QA de cada spec com merge, ou do pulo dele. Resuma o andamento:

1. O que foi entregue, com os links.
2. Quem fez o quê: papel, tarefa, modelo e quantas devoluções. Se o usuário pediu para tirar um papel que ficou, diga qual e por quê.
3. O que foi assumido e onde mudar.
4. O resultado do QA de cada spec com merge, com os bugs, ou por que a etapa foi pulada.
5. O que não foi verificado e como conferir.
6. O que falta e o que você precisa do usuário.

## Concluído quando

- [ ] Todas as specs deste repositório estão `pronta`, ou o usuário sabe qual falta e por quê.
- [ ] Cada spec com merge tem o resultado do QA ou o motivo do pulo.
- [ ] `andamento.md` bate com a realidade e está na branch.
- [ ] O relatório foi entregue.
