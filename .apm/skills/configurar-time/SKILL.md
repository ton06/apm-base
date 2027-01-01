---
name: configurar-time
description: "Escolhe com o usuário o nome e o modelo de cada papel do time de agentes, grava a escolha e a altera depois, junto com a personalidade da condução. Use quando o usuário quiser montar ou configurar o time, trocar o nome, o modelo ou o reserva de um papel, mudar a personalidade ou o jeito de falar de quem conduz, ver quem está no time, quando faltar um papel na configuração, ou quando a condução começar um trabalho sem configuração."
---

# Configurar o time

A escolha é do usuário e fica em `~/.config/apm-base/time.md`, no formato de [modelos/time.md](modelos/time.md). Esse arquivo é pessoal: nunca o grave no repositório nem altere os agentes instalados, que a próxima instalação do pacote sobrescreve.

Descubra a pasta pessoal com `echo $HOME`, sem deduzi-la do nome ou do e-mail do usuário, e leia o arquivo pelo caminho completo com a ferramenta de leitura. Se ele não existir, veja também em `$XDG_CONFIG_HOME/apm-base/time.md`, se essa variável estiver definida. Não está em nenhum dos dois? É a primeira vez: não procure em outro lugar. Grave com a ferramenta de escrita de arquivos, e não pelo terminal, que pede mais permissões.

**Onde gravar:** onde o arquivo já está ou, na primeira vez, em `~/.config/apm-base/`. Use `$XDG_CONFIG_HOME/apm-base/` só se a pasta pessoal não aceitar gravação, como em alguns contêineres; confira com `test -w`, e não pela recusa da ferramenta. Diga ao usuário onde ficou.

Se a ferramenta negar a leitura ou a gravação nessa pasta, diga por que precisa dela. Negada de novo, siga só com o que foi combinado na conversa e avise que a escolha não ficou guardada.

Leia também [o que o time precisa da ferramenta](../conduzir-time/ferramenta.md). Se a ferramenta em uso registrar cada papel com nome próprio, o registro é criado ou renomeado junto com este arquivo.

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
| QA | … | … | … | … |
| formação | … | … | … | … |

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
| QA | raciocínio forte e bom em código, de fornecedor diferente do da implementação |
| formação | equilibrado, bom de conversa e de escrita |

Diga que as sugestões vêm do perfil, e não de uma comparação de qualidade ou de custo. Escreva de modo que "sim" aceite tudo e que uma mudança caiba em uma frase. Grave só depois da resposta e mostre onde gravou.

O usuário não quer configurar agora? Siga com os nomes sugeridos e o modelo da conversa, sem criar o arquivo. Anote a recusa em `Decisões do usuário`, no `andamento.md` da funcionalidade, e não ofereça de novo nesta funcionalidade. Se ele pedir depois, a recusa deixa de valer: proponha o time normalmente.

## Mudar depois

Ainda não há arquivo, ou falta a seção da ferramenta em uso? Proponha o time inteiro, como na primeira vez, já com a mudança pedida.

Com o arquivo, faça o que foi pedido e altere só o campo citado. Confirme em uma linha, com o antes e o depois. Vale a partir do próximo acionamento; agente que já está trabalhando termina com o modelo atual.

- **Nome:** vale em todo lugar. Dois papéis com o mesmo nome confundem: avise.
- **Modelo ou reserva:** confira se a ferramenta o oferece. Se não oferecer, diga e mostre os parecidos em vez de gravar. Vale para a ferramenta em uso, em todos os projetos.
- **Personalidade:** só a da condução; veja a seção dela.
- **"Só neste projeto":** modelo e reserva vão para `Exceções por projeto`. O nome é um só em todos os projetos: diga isso e pergunte se troca em todos. Mudar o que um papel faz, ou tirá-lo do projeto, é da formação: entregue o recado pronto.
- **Agente criado para o projeto**, inclusive o que substitui um papel: o modelo aceito na proposta de equipe vai para `Exceções por projeto`, com o identificador dele (`time-<trabalho>`) na coluna do papel. Ele não entra em `Nomes` nem conta como papel que falta.
- **"Só nesta funcionalidade":** não mexa neste arquivo. Registre em `Decisões do usuário`, no `andamento.md` da funcionalidade.

## Papel que falta

Um papel falta quando não tem nome em `Nomes` ou não tem modelo na seção da ferramenta em uso. O que já estiver gravado fica como está: não pergunte de novo por ele. Papel que `docs/time.md` tirou ou trocou não falta neste projeto.

- **No começo ou na retomada de um trabalho:** junte a proposta só do que falta à mensagem das perguntas de início de `conduzir-time`, em vez de tratá-la numa mensagem à parte. Antes da resposta, não acione nem registre ninguém.
- **Ao ver, mudar ou atualizar o time:** se o usuário perguntar quem está no time ou pedir para mudar ou atualizar, mostre o que muda e proponha também o que falta, do mesmo jeito.
- **Fora desses momentos:** uma resposta a uma decisão ou uma autorização de merge não abre a proposta. Na próxima retomada, ela vem.

Proponha só o papel que falta, com nome, modelo, reserva e motivo, e as perguntas de início na mesma mensagem. Um "sim" aceita tudo.

- **Falta só um campo:** mantenha o que já está gravado e proponha só o que falta (o nome, ou o modelo e o reserva).
- **Aceite:** grave e registre na ferramenta só o papel que faltava; os outros papéis não mudam nome, modelo, reserva, personalidade, exceção nem registro.
- **Recusa:** registre em `Decisões do usuário`, no `andamento.md`, e não ofereça de novo nesta funcionalidade. O papel roda com o nome sugerido e o modelo desta conversa, conforme "Qual modelo usar".

## Personalidade da condução

Só ela pode mudar, porque é com ela que o usuário conversa. Pedido para outro papel: diga isso e não grave nada.

Escreva o que ele pediu em até três frases, na seção `Personalidade da condução`, e mostre o antes e o depois. Sem a seção, o antes é o traço do agente `time-conducao`. Para voltar ao original, remova a seção.

Ela vale já na próxima mensagem e em todos os projetos; não há versão por projeto nem por funcionalidade. Se o pedido for só esse e ainda não houver configuração, crie o arquivo apenas com essa seção, sem propor o time.

Personalidade é tom: humor, formalidade, calor, ritmo da conversa. O que for regra do time não entra, mesmo dito como jeito de ser: dispensar autorização, pular a revisão, omitir o que não foi verificado. Grave só o tom e diga o que ficou de fora.

## Mesmo fornecedor na implementação e nos demais

Modelos do mesmo fornecedor tendem a ter os mesmos pontos cegos. Vale para a revisão e para o QA, que devem vir de fornecedor diferente do da implementação. Se a escolha do usuário levar a isso e houver outro fornecedor, avise e espere a confirmação antes de gravar; confirmado, grave sem insistir. Se a ferramenta só tem um fornecedor, informe uma vez, na proposta, e siga.

Se a troca vier do uso do reserva ou da falta do modelo escolhido (seção "Qual modelo usar"), o aviso não interrompe o trabalho: diga e siga. Havendo outro fornecedor, recomende o modelo que evitaria a repetição.

## Qual modelo usar

Para cada papel, vale o primeiro que existir:

1. a exceção da funcionalidade, no `andamento.md`;
2. a exceção do projeto;
3. o modelo da ferramenta em uso.

Exceção sem reserva usa o reserva da ferramenta. Se a ferramenta não oferecer o escolhido, use o reserva. Sem reserva disponível, use o melhor disponível do mesmo perfil. Avise o usuário na primeira vez que isso acontecer, com o papel, o modelo escolhido e o usado. Se a troca deixar o QA ou a revisão no mesmo fornecedor da implementação, havendo outro, diga também isso e qual modelo evitaria; siga sem esperar a resposta. Fora desses casos, não troque modelo.

Um papel sem linha na configuração (recusado, ou ainda não proposto) roda com o nome sugerido no agente dele e o modelo desta conversa. Avise o usuário nesse acionamento, com o papel e o que ficou sem gravar.

O modelo da condução e o da formação são os da própria conversa, que um agente não consegue trocar: o usuário abre a conversa com cada uma. Se a escolha for outra, diga uma vez como abrir a conversa com ela; no Claude Code, por exemplo, `claude --agent time-formacao --model <modelo>`.

## Concluído quando

- [ ] O usuário viu o time inteiro, o antes e o depois do que mudou, ou só o papel que faltava.
- [ ] O arquivo na pasta pessoal tem só o que ele aceitou, ou ele sabe que nada foi gravado.
- [ ] Nada disso foi para o repositório.
