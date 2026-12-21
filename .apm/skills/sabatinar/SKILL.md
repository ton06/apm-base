---
name: sabatinar
description: "Entrevista o usuário em rodadas de perguntas numeradas, cada uma com uma resposta recomendada, até fechar todas as decisões de um plano, ideia ou design, registrando perguntas, respostas e decisões em um arquivo Markdown. Use quando o usuário pedir para ser sabatinado ou questionado, quando quiser pôr um plano à prova, ou quando outra skill pedir uma sabatina."
---

# Sabatinar

O objetivo é chegar a um entendimento compartilhado sem nenhuma decisão tomada em silêncio.

## Árvore de decisões

Pense no assunto como uma árvore: cada decisão abre outras que dependem dela. A cada rodada, pergunte **tudo o que já pode ser perguntado**, ou seja, as decisões cujos pré-requisitos estão resolvidos. Uma pergunta que depende de outra ainda aberta espera a próxima rodada.

- **Fatos não são perguntas.** O que está no código, na documentação ou no ambiente, você descobre sozinho (ou com um subagente). Pergunte só o que é decisão do usuário.
- **Toda pergunta traz recomendação.** Escreva a pergunta de forma que "sim" aceite a recomendação.
- **Respostas abrem ramos.** Uma resposta com ressalva ou uma escolha diferente da recomendada pode criar perguntas novas. Elas entram na próxima rodada.

## Arquivo da sabatina

Toda sabatina vive em um arquivo, para que o usuário possa responder com calma e as decisões sobrevivam à conversa.

- **Onde:** `docs/sabatinas/AAAA-MM-DD-<tema>.md`, a menos que a skill que chamou indique outro caminho (por exemplo, `features/NNN-nome/sabatina.md`). Se o arquivo já existir, continue nele.
- **Cada rodada** é escrita no arquivo **e** mostrada no chat, junto com o caminho do arquivo.
- **Respostas:** o usuário responde no chat ou preenchendo `**Resposta:**` no arquivo. Se ele disser que respondeu no arquivo, leia o arquivo.
- **Depois de cada rodada,** grave as respostas e acrescente à seção `## Decisões` uma linha por decisão fechada, citando a pergunta (`P4: ...`).
- **Numeração contínua:** a rodada 2 continua de onde a 1 parou, então `P7` identifica uma única pergunta no arquivo.
- **Nada se apaga.** Uma decisão revista ganha uma linha nova dizendo qual ela substitui.

Formato:

```markdown
# Sabatina: <tema>

- Data de início: AAAA-MM-DD
- Status: em andamento | concluída

## Decisões

- P1: <decisão em uma linha>

## Rodada 1

❓ **P1** - **<título>**: <pergunta, com as opções quando houver>

➡️ Recomendação: <resposta recomendada e o motivo>

**Resposta:**

---

❓ **P2** - ...
```

## Encerramento

A sabatina termina quando não sobra pergunta: todo ramo visitado, todo fato levantado. Mostre o resumo das decisões e peça ao usuário que confirme o entendimento. **Não aja com base na sabatina antes dessa confirmação.** Confirmado, marque `Status: concluída`.
