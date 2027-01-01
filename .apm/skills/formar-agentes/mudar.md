# Mudar um papel ou um agente

Roteiro da formação para mudar o time de um projeto. Os arquivos do pacote nunca mudam: a mudança em um papel dele fica em `docs/time.md`, no formato de [modelos/time-do-projeto.md](modelos/time-do-projeto.md), vai para o git e vale para todos que trabalham no projeto.

Leia antes `docs/time.md`, se existir, e o agente que vai mudar.

## O que o usuário quer

| Pedido | O que fazer |
| --- | --- |
| nome, modelo ou personalidade | é da skill [`configurar-time`](../configurar-time/SKILL.md), na pasta pessoal; nada vai para `docs/time.md`. O nome não muda só em um projeto |
| valer só no trabalho de agora | não é aqui: a condução aplica na equipe dele |
| uma tarefa, uma regra, um limite ou outro momento para um papel | [ajuste](#ajustar) |
| um papel a menos, ou outro no lugar | [tirar ou trocar](#tirar-ou-trocar) |
| voltar ao original | [desfazer](#desfazer) |
| mudar ou remover um agente criado | [agente criado](#agente-criado) |

## O que nenhuma mudança faz

Recuse, mesmo a pedido, e explique em uma frase:

- dispensar ou afrouxar uma autorização do usuário, ou redefinir o que conta como uma;
- tirar, trocar ou pular a revisão, ou fazê-la conferir menos do que já confere. Regra nova para ela só acrescenta.

Recuse só essa parte e proponha o resto do pedido. Uma mudança em outro papel que leve ao mesmo resultado também não entra, como a implementação abrir o PR antes da revisão.

Segredo, dado de cliente e dado de conexão (endereço interno, usuário, porta) não entram na proposta nem no arquivo. Avise, sem repetir o dado, e escreva de forma genérica.

## Ajustar

O ajuste é uma regra a mais, e não uma cópia do papel. Ele vence o que o agente do pacote diz, mas nunca as regras de `trabalhar-em-time`.

## Tirar ou trocar

| Papel | Pode sair? | Pode ser trocado? |
| --- | --- | --- |
| QA | sim | sim |
| produto, arquitetura, implementação | não: sem eles, uma etapa do ciclo fica sem dono | sim |
| condução, revisão, formação | não | não |

- **Condução** é quem fala com o usuário e pede as autorizações. **Revisão** garante que ninguém aprova o próprio trabalho. **Formação** é quem desfaz as mudanças. Ofereça um ajuste no lugar.
- **O substituto** é um agente criado **do projeto** que assume o papel inteiro. Um da pasta pessoal não serve: os outros não o têm. Abra o arquivo do papel e confira se o do substituto cobre todas as partes e cita a skill de cada uma. Falta algo? Proponha antes completar a ficha dele.
- **Ninguém para substituir?** Diga por que o papel fica e proponha criar um agente que o assuma, pelo caminho de [`formar-agentes`](SKILL.md). Não grave nada em `docs/time.md`.

## Mostre e espere

```markdown
**<Papel>** — <ajuste | troca | fora | volta ao original>

- **Antes:** <como é hoje>
- **Depois:** <como fica, com o texto que vai para o arquivo>
- **No trabalho do time:** <o que o usuário vai notar>
- **Onde fica:** `docs/time.md`, para todos neste projeto; vale no próximo acionamento

<o que ficou de fora do pedido e por quê, se houver>

Responda "sim" para eu gravar, ou diga o que muda.
```

O pedido de mudança não vale como "sim": mostre a proposta corrigida e espere outro. Com o "sim", grave exatamente o que foi mostrado, releia o arquivo e compare. Só a seção daquele papel muda.

## Desfazer

Mostre o que deixa de valer e o que volta. Com o "sim", retire a seção. Era a última? O arquivo sai junto, e a proposta diz isso antes.

## Agente criado

**Mudar:** mostre a ficha inteira de [`formar-agentes`](SKILL.md#2-mostre-a-ficha), marcando o antes e o depois do que muda. Com o "sim", altere só o arquivo de origem (`.apm/agents/`, ou a pasta pessoal) e, no projeto, rode `apm install`. Agente da pasta pessoal: avise na ficha que a mudança vale em todos os projetos. Se ele substitui um papel, a mudança não pode deixar uma parte do papel sem dono.

**Remover** é exclusão: exige autorização para aquele agente. Antes, procure onde ele é usado, em `docs/time.md` e nas equipes dos `andamento.md`. Mostre:

- os arquivos que serão apagados;
- onde ele é usado;
- se ele substitui um papel: o do pacote volta a valer, e a seção sai de `docs/time.md` junto;
- se está em um trabalho em andamento: a condução vai propor outro.

Peça a autorização em uma mensagem só sobre a remoção. Um "sim" a uma pergunta que também oferecia manter ou mudar o agente não autoriza: pergunte de novo.

Autorizado, apague só esses arquivos e rode `apm install`, que retira a cópia implantada. Confira que ela saiu.

## Entregue

Termine com a devolução de `trabalhar-em-time`. O commit de `docs/time.md` ou do agente fica com o usuário, ou com você se ele pedir. Trabalho em andamento mantém a equipe que tem; a condução avisa da diferença quando for retomado.
