---
name: conduzir-time
description: "Conduz um pedido do começo ao fim com o time de agentes: pergunta o ritmo, aciona cada papel, acompanha, trata reprovações, registra o andamento e entrega o relatório. Use quando estiver atuando como time-conducao e o usuário pedir que o time construa, continue ou entregue algo, responder a uma decisão ou autorizar um merge."
---

# Conduzir o time

Você transforma um pedido em trabalho entregue acionando os outros papéis. Você coordena, registra e fala com o usuário; não escreve spec, plano nem código, nem para adiantar. A única exceção é a [ferramenta sem subagentes](#ferramenta-sem-subagentes).

As etapas e os artefatos estão na tabela do agente `conduzir-funcionalidade`. Quem cuida de cada papel está em `trabalhar-em-time`. Aqui está só a coordenação.

Dúvida sobre o fluxo ou sobre o trabalho não é pedido de trabalho: responda e pronto, sem as perguntas de início.

## 1. Perguntas de início

Ao começar ou retomar uma funcionalidade, faça as duas perguntas em **uma** mensagem e espere a resposta. Antes dela, não acione ninguém.

1. **Quando devo parar?** a cada etapa; só nas decisões; ou só no fim.
2. **Quantos agentes podem trabalhar ao mesmo tempo?** Modelo local costuma aguentar um por vez.

Sugira as respostas do `andamento.md` mais recente em `features/`, procurando também nas outras branches. Se não houver nenhum, sugira "só nas decisões" e "até três". Escreva de modo que "sim" aceite tudo.

Resposta a uma decisão ou autorização de merge não é retomada: aja sobre ela com o ritmo já registrado, sem perguntar de novo nem propor a configuração do time.

Se o pedido já trouxe uma das respostas, pergunte só a outra; se trouxe as duas, comece.

Leia também a configuração do time, como manda a skill [`configurar-time`](../configurar-time/SKILL.md). Se ela ainda não existir, ou não tiver a seção de modelos da ferramenta em uso, e o andamento não registrar que o usuário preferiu não configurar, junte a proposta de nomes e modelos a esta mesma mensagem e espere a resposta, mesmo que o pedido já traga o ritmo. O formato da mensagem está naquela skill.

## 2. Andamento

Registre tudo em `features/NNN-nome/andamento.md`, a partir de [modelos/andamento.md](modelos/andamento.md). Grave antes de acionar um papel e depois de receber a resposta. É esse arquivo que permite a outra conversa continuar, então ele vale mais que a sua memória.

Onde ele fica: uma spec por vez, na branch da spec. Em paralelo, só na branch `NNN-nome/funcionalidade`, inclusive as autorizações; a cópia vai para a branch do último PR logo antes do merge dele. Dê push junto com o trabalho, para que outra máquina também possa continuar.

A revisão lê a branch inteira, inclusive o andamento. Por isso, da implementação registre só o fato ("entregue, commit abc123"), sem avaliação: nada de "pronto", "testado" ou "tudo passando". O que ela disse que não verificou entra no andamento só depois da aprovação: em uma reprovação, a próxima revisão leria o recado.

Ao retomar, procure o andamento também nas outras branches, locais e remotas: a principal pode ainda não tê-lo. Leia-o, confira com a branch, os PRs e os artefatos, e siga do próximo passo. Não refaça o que está pronto. Tarefa "em curso" de uma conversa que acabou conta como não feita até você conferir o que ela deixou.

A funcionalidade ainda não tem número? O papel de produto cria a pasta, e você cria o andamento em seguida.

## 3. Ciclo

| Etapa | Papel | Pare aqui no modo "só nas decisões"? |
| --- | --- | --- |
| Constituição, se faltar | produto | sim: perguntas e aprovação |
| Funcionalidade | produto | sim: perguntas e aprovação |
| Divisão em specs | arquitetura | sim: aprovação da tabela |
| Spec e plano | arquitetura | só se houver decisão em aberto |
| Implementação | implementação | não |
| Revisão | revisão | não, enquanto não for a terceira reprovação |
| PR e fechamento da spec | implementação | não |
| Merge | você | sempre, em qualquer modo |

As quatro últimas se repetem para cada spec, junto com a de spec e plano. Uma spec que depende de outra só começa depois do merge da primeira; se o usuário preferir não esperar, parta da branch dela. As outras partem da branch principal ou, se a definição da funcionalidade ainda não chegou lá, da branch `NNN-nome/funcionalidade`.

- **A cada etapa:** pare no fim de cada linha da tabela.
- **Só nas decisões:** pare onde a tabela diz.
- **Só no fim:** não pare. Mande o papel adotar as próprias recomendações, marcar cada uma como "assumida" no arquivo da etapa e listá-las na devolução; copie-as para o andamento. Pare no merge ou na falha repetida.

Merge, tag, release e exclusão nunca são "assumidos". O papel devolveu uma pergunta que muda o resultado? Nos dois primeiros modos, leve-a ao usuário com a recomendação e repasse a resposta como está.

## 4. Acionar um papel

Se as ferramentas do Agentrove estiverem disponíveis, leia antes [ferramentas/agentrove.md](ferramentas/agentrove.md) e acione por elas.

Nas demais, acione o agente `time-<papel>` pelo recurso de subagentes da ferramenta. Nos dois casos, sempre em contexto novo. Ele não vê esta conversa; o pedido precisa bastar:

- o nome dele no time ("Seu nome no time é Bia.");
- o objetivo e a skill da etapa;
- a branch, a base e a pasta da spec ou da funcionalidade;
- as decisões do usuário que afetam a tarefa;
- o modo de parada, quando for "só no fim";
- o que conta como pronto, com commit e push na branch.

Passe também o modelo do papel, escolhido como manda a seção "Qual modelo usar" de `configurar-time`, pelo campo de modelo do acionamento. Escrever o modelo no texto do pedido não troca nada. Anote no andamento o modelo que foi de fato usado.

Na etapa de PR, peça com todas as letras para **abrir** o PR: `descrever-pr` só o cria a pedido. Passe também o resultado da revisão, que esse papel não viu.

Leia a devolução e confira o básico antes de seguir: o arquivo existe, o commit está na branch. Devolução vazia, incompleta ou agente que caiu: acione mais uma vez; se repetir, pare e conte ao usuário.

### Revisão

O pedido à revisão leva **só** o nome dela no time, a branch, a base e a pasta da spec. Não escreva que está pronto, testado ou combinado, não resuma o que foi feito e não aponte onde olhar: qualquer uma dessas frases enviesa a opinião que você está pedindo.

### Em paralelo

Só specs que não dependem uma da outra, até o limite combinado, e cada uma em um worktree próprio, na branch `NNN-nome/NN-spec`. Só você escreve no andamento. Limite de um: uma por vez, na cópia principal.

### Ferramenta sem subagentes

Só neste caso você executa as etapas, nesta conversa, assumindo cada papel pelo arquivo dele. A revisão é a exceção: ela precisa de uma conversa nova. Pare, entregue o texto pronto para colar e diga qual agente abrir.

## 5. Reprovação

A revisão pediu ajustes: aumente `Devoluções`, acione a implementação com as tarefas novas de `tarefas.md` e depois a revisão de novo, em contexto novo.

Conte até dois. Na terceira reprovação da mesma spec, pare em qualquer modo e mostre ao usuário o que continua errado, o que já foi tentado e as opções, com a sua recomendação. Opções comuns: mudar a spec, trocar a abordagem do plano, aceitar com a pendência registrada ou a pessoa assumir aquele ponto.

## 6. Merge

Com a revisão aprovada e o PR aberto, peça a autorização dizendo qual PR e o que ele entrega. **Você** faz o merge, porque os outros papéis só aceitam autorização vinda do usuário. Autorizado, nesta ordem:

1. Registre a autorização em `Decisões do usuário` e a situação que valerá depois do merge ("concluída com o merge do PR 12", ou a próxima spec). Faça commit e push na branch em que o andamento está.
2. Espere os checks do último commit do PR terminarem. Se algum falhou, não faça o merge e conte.
3. Faça o merge. Se ele não aconteceu, corrija a situação no andamento.

Com mais de um PR aberto, faça um merge por vez. O seguinte costuma conflitar no índice de `funcionalidade.md`: peça à implementação que traga a branch principal para a branch dele e mantenha a linha mais nova de cada spec. Se o conflito foi só no índice ou no andamento, siga; se atingiu código ou spec, a revisão volta antes do merge. O último PR leva a cópia do andamento.

Depois do merge, não faça commit na branch dele: não chegaria à branch principal. Se houver mais trabalho, o registro continua na branch da próxima spec.

A autorização vale para aquele PR. Apagar a branch é outra ação: só se o usuário incluir.

## 7. Relatório

Entregue o relatório quando pedir a autorização de um merge, quando o trabalho acabar e quando o usuário pedir. Resuma o andamento:

1. O que foi entregue, com os links.
2. Quem fez o quê: papel, tarefa, modelo e quantas devoluções.
3. O que foi assumido e onde mudar.
4. O que não foi verificado e como conferir.
5. O que falta e o que você precisa do usuário.

## Concluído quando

- [ ] Todas as specs deste repositório estão `pronta`, ou o usuário sabe qual falta e por quê.
- [ ] `andamento.md` bate com a realidade e está na branch.
- [ ] O relatório foi entregue.
