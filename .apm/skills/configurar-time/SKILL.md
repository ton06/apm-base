---
name: configurar-time
description: "Escolhe com o usuário o nome e o modelo de cada papel do time de agentes, grava a escolha e a altera depois, junto com a personalidade da condução. Use quando o usuário quiser montar ou configurar o time, trocar o nome, o modelo ou o reserva de um papel, mudar a personalidade ou o jeito de falar de quem conduz, ver quem está no time, ou quando a condução começar um trabalho sem configuração."
---

# Configurar o time

A escolha é do usuário e fica em `~/.config/apm-base/time.md`, no formato de [modelos/time.md](modelos/time.md). Esse arquivo é pessoal: nunca o grave no repositório nem altere os agentes instalados, que a próxima instalação do pacote sobrescreve.

Descubra a pasta pessoal com `echo $HOME`, sem deduzi-la do nome ou do e-mail do usuário, e leia o arquivo pelo caminho completo com a ferramenta de leitura. Se ele não existir, é a primeira vez: não procure em outro lugar. Grave com a ferramenta de escrita de arquivos, e não pelo terminal, que pede mais permissões.

Se a ferramenta negar a leitura ou a gravação nessa pasta, diga por que precisa dela. Negada de novo, siga só com o que foi combinado na conversa e avise que a escolha não ficou guardada.

No Agentrove, leia também [as regras dele](../conduzir-time/ferramentas/agentrove.md): cada papel é uma persona, criada ou renomeada junto com este arquivo.

## Primeira vez

Sem o arquivo, ou sem a seção de modelos da ferramenta em uso, proponha um time. Faça as leituras sem comentar e responda com a mensagem abaixo preenchida, começando pela primeira linha dela:

```markdown
Sou a <nome>, da condução. Este é o time que proponho:

| Papel | Nome | Modelo | Reserva | Por quê |
| --- | --- | --- | --- | --- |
| condução | … | … | … | … |
| produto | … | … | … | … |
| arquitetura | … | … | … | … |
| implementação | … | … | … | … |
| revisão | … | … | … | … |

<avisos: de onde vêm as sugestões, fornecedor único, acesso negado>

<perguntas de início, se quem chamou foi a `conduzir-time`>

Responda "sim" para aceitar tudo ou diga só o que muda.
```

- **Nomes:** os já gravados ou, sem eles, os sugeridos em cada agente `time-*`.
- **Modelos:** só os que a ferramenta oferece agora. Descubra pela listagem de modelos dela ou, sem listagem, pelas opções que o acionamento de agentes aceita. Não complete de memória. Sem nenhuma das duas, pergunte quais existem.
- **Reserva:** outro modelo do mesmo perfil; de outro fornecedor, se houver.

Escolha por perfil:

| Papel | Perfil |
| --- | --- |
| condução | raciocínio forte e bom em seguir regras |
| produto | equilibrado, bom de conversa e de escrita |
| arquitetura | raciocínio forte |
| implementação | bom em código |
| revisão | raciocínio forte, de fornecedor diferente do da implementação |

Diga que as sugestões vêm do perfil, e não de uma comparação de qualidade ou de custo. Escreva de modo que "sim" aceite tudo e que uma mudança caiba em uma frase. Grave só depois da resposta e mostre onde gravou.

O usuário não quer configurar agora? Siga com os nomes sugeridos e o modelo da conversa, sem criar o arquivo. Anote a recusa em `Decisões do usuário`, no `andamento.md` da funcionalidade, e não ofereça de novo nesta funcionalidade. Se ele pedir depois, a recusa deixa de valer: proponha o time normalmente.

## Mudar depois

Ainda não há arquivo, ou falta a seção da ferramenta em uso? Proponha o time inteiro, como na primeira vez, já com a mudança pedida.

Com o arquivo, faça o que foi pedido e altere só o campo citado. Confirme em uma linha, com o antes e o depois. Vale a partir do próximo acionamento; agente que já está trabalhando termina com o modelo atual.

- **Nome:** vale em todo lugar. Dois papéis com o mesmo nome confundem: avise.
- **Modelo ou reserva:** confira se a ferramenta o oferece. Se não oferecer, diga e mostre os parecidos em vez de gravar. Vale para a ferramenta em uso, em todos os projetos.
- **Personalidade:** só a da condução; veja a seção dela.
- **"Só neste projeto":** grave em `Exceções por projeto`.
- **"Só nesta funcionalidade":** não mexa neste arquivo. Registre em `Decisões do usuário`, no `andamento.md` da funcionalidade.

## Personalidade da condução

Só ela pode mudar, porque é com ela que o usuário conversa. Pedido para outro papel: diga isso e não grave nada.

Escreva o que ele pediu em até três frases, na seção `Personalidade da condução`, e mostre o antes e o depois. Sem a seção, o antes é o traço do agente `time-conducao`. Para voltar ao original, remova a seção.

Ela vale já na próxima mensagem e em todos os projetos; não há versão por projeto nem por funcionalidade. Se o pedido for só esse e ainda não houver configuração, crie o arquivo apenas com essa seção, sem propor o time.

Personalidade é tom: humor, formalidade, calor, ritmo da conversa. O que for regra do time não entra, mesmo dito como jeito de ser: dispensar autorização, pular a revisão, omitir o que não foi verificado. Grave só o tom e diga o que ficou de fora.

## Mesmo fornecedor na implementação e na revisão

Modelos do mesmo fornecedor tendem a ter os mesmos pontos cegos. Se a escolha do usuário levar a isso e houver outro fornecedor, avise e espere a confirmação antes de gravar; confirmado, grave sem insistir. Se a ferramenta só tem um fornecedor, informe uma vez, na proposta, e siga.

## Qual modelo usar

Para cada papel, vale o primeiro que existir:

1. a exceção da funcionalidade, no `andamento.md`;
2. a exceção do projeto;
3. o modelo da ferramenta em uso.

Exceção sem reserva usa o reserva da ferramenta. Se a ferramenta não oferecer o escolhido, use o reserva. Sem reserva disponível, use o melhor disponível do mesmo perfil. Avise o usuário na primeira vez que isso acontecer, com o papel, o modelo escolhido e o usado. Se a troca deixar implementação e revisão no mesmo fornecedor, havendo outro, diga também isso e qual modelo evitaria; siga sem esperar a resposta. Fora desses casos, não troque modelo.

O modelo da condução é o da própria conversa, que um agente não consegue trocar. Se a escolha for outra, diga uma vez como abrir a conversa com ela.

## Concluído quando

- [ ] O usuário viu o time inteiro ou o antes e o depois do que mudou.
- [ ] O arquivo na pasta pessoal tem só o que ele aceitou, ou ele sabe que nada foi gravado.
- [ ] Nada disso foi para o repositório.
