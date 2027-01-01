# Andamento: <NNN-nome>

- Pedido: <só em trabalho sem código: o que o usuário pediu, em uma frase>
- Paradas: <a cada etapa | só nas decisões | só no fim>
- Agentes ao mesmo tempo: <número>
- Situação: <em andamento | esperando o usuário: motivo | concluída>
- Próximo passo: <papel e tarefa>

## Equipe

Quem o usuário aceitou para este trabalho. Agente que falta entra como "a criar". Em trabalho com código, as quatro primeiras linhas ficam sempre: complete-as, sem apagar nenhuma. Em trabalho sem código, apague as quatro. Em correção sem spec, deixe só quem participa dela: implementação, revisão e, se houver publicação, QA. Papel trocado no projeto leva o substituto na linha dele: "<nome> (implementação, por `time-<trabalho>`)".

| Quem | Por quê | Quando atua | Modelo |
| --- | --- | --- | --- |
| <nome> (produto) | <motivo> | <momento> | <modelo> |
| <nome> (arquitetura) | <motivo> | <momento> | <modelo> |
| <nome> (implementação) | <motivo> | <momento> | <modelo> |
| <nome> (revisão) | <motivo> | depois de cada implementação, antes do PR | <modelo> |
| <nome> (<QA ou time-trabalho>) | <motivo> | <momento> | <modelo> |

De fora: <papel e motivo>

## Tarefas

Uma linha por acionamento, na ordem. Em `Resultado`, só o fato e o commit, porque a revisão lê este arquivo. `Devoluções` conta quantas vezes a spec já voltou da revisão para a implementação.

| Nº | Spec | Papel | Tarefa | Modelo | Resultado | Devoluções |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | <NN-nome ou —> | <papel ou time-trabalho> | <em poucas palavras> | <nome do modelo; "da conversa" só se não souber> | <em curso, ou o resultado e o arquivo> | 0 |

## QA

Uma linha por spec com merge. Em `Resultado`, quantos cenários passaram, falharam e não foram exercidos, ou "pulado" e o motivo. Sem endereço interno nem dado sensível.

| Spec | Deploy | Resultado | Bugs |
| --- | --- | --- | --- |
| <NN-nome> | <em curso, sucesso, falhou ou não há, com o link> | <resultado> | <links, ou nenhum> |

## Decisões do usuário

- <AAAA-MM-DD>: <decisão ou autorização, com o que ela cobre>

## Avisos já dados

Recursos que faltam na ferramenta e que o usuário já sabe. Sem nenhum, omita a seção.

- <ferramenta>: <o que falta e o que foi feito no lugar>

## Assumidas

Recomendações do time adotadas sem resposta do usuário.

- <decisão> — motivo: <...>; onde está: <arquivo>

## Não verificado

- <o que ninguém rodou ou confirmou, e como conferir>
