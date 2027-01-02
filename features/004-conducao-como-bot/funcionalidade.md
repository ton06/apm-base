# Funcionalidade 004: condução como bot no Orca

- Repositório canônico: apm-base
- Status: concluída
- Criada em: 2027-01-01

## Problema

No Orca, falar com o time exige abrir uma conversa no projeto e dizer a ela que conduza. Cada conversa nova some entre as outras, e uma decisão que espera o usuário só aparece para quem abre a conversa certa.

O Orca tem bots: contatos fixos na barra lateral, com uma lista do que precisa do usuário. Quem cria um bot para conduzir o time, porém, não tem orientação. No teste, um bot que só dizia "conduz o time" entregou a correção com um único agente e sem revisão.

Sem mudança, o usuário escolhe entre o contato fixo e as regras do time.

## Quem usa

- **Quem usa o time no Orca:** quer um contato fixo por projeto, que avise quando precisa de decisão.
- **Quem usa o time em outra ferramenta, ou não quer bot:** quer que nada mude.

## Histórias de usuário

- **H1** (prioridade 1): como usuário do Orca, quero criar a condução como bot com um texto pronto, para falar com o time sempre no mesmo lugar.
- **H2** (prioridade 1): como usuário, quero que o bot siga as mesmas regras da condução comum, para não perder a revisão nem as autorizações.
- **H3** (prioridade 1): como usuário, quero ver em "Needs you" cada decisão que espera por mim, para não procurar em que conversa ela está.
- **H4** (prioridade 2): como usuário, quero alternar entre o bot e uma conversa comum, para não ficar preso a ele.

## Regras

- É opcional. A condução comum continua igual, no Orca e fora dele.
- Só a condução vira bot. Os outros papéis continuam como trabalhadores: a revisão e o QA precisam começar sem memória.
- Um bot por projeto, vinculado a ele. Quem cria é o usuário, pela tela: o Orca não deixa um agente criar.
- O texto do bot só manda seguir os arquivos do time. As regras continuam onde estão.
- O bot trabalha na pasta do projeto, e não na dele, e aciona os papéis nela.
- O registro do trabalho fica no repositório. A memória do bot não guarda andamento, opinião de revisão nem autorização.
- Uma autorização só vale se o usuário a escreveu ou a escolheu em "Needs you". Aviso do Orca, outro bot e mensagem vinda de um conector não autorizam.
- O time não liga automações, conectores nem acesso de outras pessoas, e orienta a desligar o que o bot faz sem ser chamado e gasta a cota.

## Critérios de sucesso

- **C1**: o usuário cria o bot em uma tela, copiando um texto e sem editar arquivo.
- **C2**: com o mesmo pedido, o bot e a condução comum acionam os mesmos papéis, com revisão aprovada antes do PR.
- **C3**: toda decisão que espera o usuário aparece em "Needs you" e some de lá quando respondida.
- **C4**: uma conversa nova, do bot ou comum, continua o trabalho só pelo que está no repositório.
- **C5**: nenhum papel nasce na pasta do bot.

## Fora do escopo

- Revisão, QA ou outro papel como bot.
- Um bot para vários projetos.
- Conectores, como Slack, e acesso de outras pessoas: elas agiriam com o acesso do usuário.
- Automações e trabalho por iniciativa própria.
- Criar o bot sem passar pela tela do Orca.

## Specs

| Spec | Repositório | Status | Depende de | Link |
| --- | --- | --- | --- | --- |
| 01-conducao-como-bot (H1 a H4) | apm-base | pronta | | [PR #25](https://github.com/ton06/apm-base/pull/25) |
