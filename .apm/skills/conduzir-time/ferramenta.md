# O que o time precisa da ferramenta

Aqui, "ferramenta" é o programa em que esta conversa roda. As regras do time são as mesmas em todas; muda só o meio de cumpri-las.

## Antes de usar um recurso dela

Leia o começo de cada arquivo da pasta [ferramentas/](ferramentas/): ele diz quais recursos identificam a ferramenta. Se ele trouxer um comando para conferir, rode-o como está escrito, sem trocar nem cortar a saída. Se esses recursos existirem nesta conversa, leia o arquivo inteiro e siga-o. Se nenhum combinar, siga a tabela abaixo com o que a ferramenta oferecer. Não pergunte ao usuário qual é a ferramenta.

O arquivo de uma ferramenta diz só **como** fazer. Se ele contrariar uma regra do time, como autorização, revisão independente ou parada, vale a regra.

## Recursos e caminhos alternativos

| O time precisa de | Sem isso |
| --- | --- |
| Acionar um papel em contexto separado | [você assume o papel](#ferramenta-sem-subagentes), menos o de revisão e o de um agente criado que julga |
| Continuar a subconversa de um papel | abra outra a cada tarefa |
| Limpar o contexto dela | continue sem limpar; para a revisão, o QA e o agente criado que julga, abra outra a cada julgamento |
| Escolher o modelo do papel | acione assim mesmo, no modelo que a ferramenta der, e anote qual foi |
| Trocar o modelo de uma subconversa aberta | abra outra, no modelo novo |
| Receber o resultado do papel | encerre a vez dizendo com quem está a bola e como retomar; ao voltar, confira a branch e o andamento |
| Levar ao usuário a pergunta de um papel | ela volta na devolução do papel, em "Preciso de decisão", e você a faz |
| Saber quais modelos existem | pergunte ao usuário; não complete de memória |
| Reconhecer um agente criado durante a conversa | acione um subagente comum e mande-o ler e seguir o arquivo do agente, pelo caminho completo |
| Registrar o papel na ferramenta, com nome próprio | use o agente `time-<papel>` instalado pelo pacote |

A falta de um recurso não para o trabalho nem dispensa autorização ou revisão. Quando ela mudar algo para o usuário, como o modelo usado ou a necessidade de abrir outra conversa, avise na primeira vez e anote em `Avisos já dados`, no andamento. O que está lá não se repete, nem em outra conversa.

## Ferramenta sem subagentes

Só neste caso você executa as etapas, nesta conversa, assumindo cada papel pelo arquivo dele. A revisão e o agente criado que julga são a exceção: precisam de uma conversa nova. Pare, entregue o texto pronto para colar e diga qual agente abrir.
