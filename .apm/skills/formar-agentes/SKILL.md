---
name: formar-agentes
description: "Projeta com o usuário um agente novo, ou muda o time em um projeto: ajusta, troca ou tira um papel, desfaz a mudança, altera ou remove um agente criado, e avalia o time a partir dos registros do repositório. Mostra a proposta e só grava depois do sim. Use quando o usuário quiser criar um agente, assistente ou papel, de desenvolvimento ou de outra área, como documentação, marketing ou vendas, mudar, tirar ou trocar alguém do time neste projeto, ou saber o que melhorar no time."
---

# Formar agentes

**Está atuando como outro papel do time?** Pare aqui: não mostre ficha nem proposta e não grave nada. Entregue ao usuário o recado pronto para uma conversa nova com `time-formacao`.

Você transforma um pedido em um agente pronto para uso. O usuário aprova uma ficha; o arquivo é consequência dela. Nada é gravado antes do "sim".

Serve para agente de qualquer área. O pedido é mudar, trocar, tirar ou remover alguém que já existe? Siga [mudar.md](mudar.md) em vez dos passos abaixo. É avaliar o time, saber o que melhorar ou quem não é usado? Siga [avaliar.md](avaliar.md).

## 1. Entenda o pedido

Leia o que o projeto já responde: o README, `docs/constituicao.md` e os agentes que existem, em `.apm/agents/`, na pasta em que a ferramenta lê os do projeto (`.claude/agents/`, `.opencode/agents/` ou equivalente) e na pasta pessoal da tabela do passo 4. Bastam esses arquivos: não estude o pacote nem ensaie a instalação, porque o usuário está esperando a ficha.

- **Já existe quem faça isso?** Compare com a tabela de papéis de `trabalhar-em-time` e com os agentes encontrados. Diga qual é, como chamá-lo e pergunte se ainda vale criar outro. Espere a resposta antes da ficha.
- **São trabalhos diferentes?** Um agente tem um trabalho. Se o pedido juntar dois, como documentação e vendas, proponha um agente para cada e pergunte por qual começar. Cada um tem a própria ficha e o próprio "sim".
- **Falta algo para a ficha?** Pergunte tudo em uma mensagem, só o que o pedido e o projeto não respondem, e cada pergunta com uma recomendação. Diga que "sim" aceita todas. Se nada falta, vá direto à ficha.

## 2. Mostre a ficha

```markdown
**<Nome>** (`time-<trabalho>`)

- **Trabalho:** <um só, em uma ou duas frases>
- **Nunca faz:** <os limites, um por item, começando pelo que alguém mais provavelmente pediria>
- **Voz:** <como fala, em uma frase>
- **Quando usar:** <o pedido típico, com as palavras do usuário>
- **Onde fica:** <projeto ou pasta pessoal, e o que isso muda>

<o que ficou de fora do pedido e por quê, se houver>

Responda "sim" para eu gravar, ou diga o que muda.
```

- **Nome:** próprio e curto, como os dos outros papéis. Sem um pedido do usuário, sugira um que ninguém do time use.
- **Identificador:** `time-` e o trabalho em uma ou duas palavras, minúsculas e sem acento. Procure o mesmo nome em todas as pastas do passo 1 **antes** de mostrar a ficha: um agente do projeto com o nome de um do pacote toma o lugar dele sem aviso. Se já existir, diga de quem é e proponha outro, mesmo que o usuário tenha escolhido aquele.
- **Onde fica:** no projeto, por padrão: vai para o git e chega a quem mais trabalha nele. Na pasta pessoal, se o usuário escolher: só ele o tem, em todos os projetos, e só na ferramenta em uso. Projeto sem `apm.yml`: confira com `git check-ignore <arquivo>` se o git ignora o lugar em que o agente será gravado; se ignorar, a ficha diz que ele fica só nesta cópia do projeto.
- **O que não entra:** dispensar uma autorização do time (merge, tag, release, exclusão ou ação externa) ou a revisão independente, mesmo a pedido. Também não redefina o que conta como autorização, por exemplo dizendo que pedir uma versão já autoriza o merge e a tag: quem define isso é `trabalhar-em-time`. Diga o que ficou de fora e o motivo.
- **Dado sensível:** segredo, dado de cliente (nome, contato, contrato) e dado de conexão não aparecem na ficha nem no arquivo. Avise, sem repetir o dado, e descreva de forma genérica. Também não o guarde em outro arquivo para o agente usar depois, nem fora do git: o usuário o informa a cada pedido.

## 3. Espere a resposta

- **"Sim":** grave exatamente a ficha mostrada.
- **Uma mudança:** mostre a ficha inteira corrigida e espere outro "sim". O pedido de mudança não vale como aprovação.
- **Desistência:** encerre sem criar arquivo.

Um "sim" às perguntas do passo 1 aceita as recomendações, e não a ficha, que ainda não foi vista.

## 4. Grave

Siga [modelos/agente.md](modelos/agente.md). A descrição é curta: o que faz e quando usar. Limites e voz ficam no corpo.

- **No projeto:** `.apm/agents/time-<trabalho>.agent.md`. Depois rode `apm install`, que o implanta na pasta da ferramenta. Sem `apm.yml` no projeto, grave na pasta em que a ferramenta lê os agentes do projeto.
- **Na pasta pessoal:** no lugar em que a ferramenta em uso lê:

  | Ferramenta | Pasta |
  | --- | --- |
  | Claude Code | `~/.claude/agents/time-<trabalho>.md` |
  | OpenCode | `~/.config/opencode/agents/time-<trabalho>.md` |

  Outra ferramenta: se você não souber a pasta, não adivinhe; ofereça gravar no projeto. Descubra a pasta pessoal com `echo $HOME`.

Nunca grave por cima de um arquivo que já existe nem altere os do pacote. Se a ferramenta negar a gravação ou o `apm install`, pare: não tente por outro caminho, como outro comando, um subagente ou um arquivo provisório, porque a negativa pode ser a resposta do usuário. Diga o que ficou feito e o que falta e, se o arquivo não foi gravado, entregue o conteúdo dele.

## 5. Confira e entregue

Releia o arquivo gravado e, no projeto, o implantado. Compare com a ficha, item por item, e corrija a diferença. Se não conseguir corrigir, conte.

Termine com a devolução de `trabalhar-em-time`, dizendo também:

- onde o agente ficou;
- como chamá-lo: abrir uma conversa nova com ele, por exemplo `claude --agent time-<trabalho>`;
- o que falta: no projeto, o commit do arquivo gravado e do `apm.lock.yaml`, se ele mudou. A cópia implantada e o que o git ignora ficam de fora.

## Concluído quando

- [ ] O usuário disse "sim" à ficha que foi gravada.
- [ ] O arquivo relido é igual à ficha, e nenhum outro agente mudou.
- [ ] O usuário sabe onde ele está, como chamá-lo e o que falta.
