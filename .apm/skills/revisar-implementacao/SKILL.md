---
name: revisar-implementacao
description: "Revisa a implementação de uma spec (ou qualquer diff desde uma branch, tag ou commit) em dois eixos independentes: aderência à spec e às tarefas, e aderência aos padrões do repositório e à constituição. Acrescenta ao tarefas.md o que falta e registra dependências externas pendentes. Use quando o usuário pedir revisão, antes de abrir um PR ou depois de implementar-spec."
---

# Revisar a implementação

A revisão olha a mudança por dois eixos que não se misturam, porque um código pode seguir todos os padrões e ainda assim não fazer o que a spec pediu, e vice-versa.

## Defina o que revisar

- **Base**: a branch principal, ou o ponto que o usuário indicar. Calcule o diff com `git diff <base>...HEAD` e liste os arquivos com `git diff --stat`.
- **Spec**: pela branch `NNN-funcionalidade/NN-spec`. Sem spec, use o bug ou o pedido que originou a mudança, indicado por quem chamou: veja [Mudança sem spec](#mudança-sem-spec). Sem nenhum dos dois, revise só o eixo de padrões e diga isso no relatório.

## Eixo 1: spec

Leia `spec.md`, `plan.md`, `tarefas.md` e `contracts/`. Para cada requisito e cenário de aceite, classifique:

- **atendido**: existe código e teste que o comprovam (cite o arquivo e o teste);
- **parcial**: falta um caso, um erro ou uma borda;
- **ausente**: não há código;
- **contradiz**: o código faz algo diferente do pedido;
- **não pedido**: código que nenhuma spec pede (candidato a remoção).

Confira também se a implementação respeita os contratos e se as tarefas marcadas `[x]` estão de fato feitas.

### Mudança sem spec

O bug ou o pedido faz o papel da spec. Confira, com evidência:

- o que ele descreve deixou de acontecer, ou passou a acontecer: reproduza o caso;
- existe um teste que falharia sem a mudança;
- nada fora do assunto dele mudou.

Não há `tarefas.md`: o que falta vai numerado no relatório, sem criar arquivo.

## Eixo 2: padrões

Leia `docs/constituicao.md`, `AGENTS.md`/`CLAUDE.md`, as instructions do repositório e o código vizinho de cada arquivo alterado. Aponte:

- violações da constituição ou dos portões de qualidade;
- desvios das convenções que o código ao redor segue;
- bugs prováveis: tratamento de erro ausente, borda não coberta, condição de corrida, vazamento de dado;
- código a mais: abstração, opção ou dependência que ninguém pediu;
- testes frágeis ou que não testam comportamento.

Cada apontamento leva arquivo e linha, o problema e a correção sugerida. Separe **bloqueia** de **sugestão**. Nada de elogio genérico nem de comentário de estilo que o linter já cobre.

Os dois eixos podem rodar em paralelo, em subagentes com contexto limpo, cada um recebendo só o diff e os documentos do seu eixo.

## O que nunca foi executado

Os testes não alcançam tudo. Procure no diff o que ainda não rodou nenhuma vez: passos de workflow que só disparam na branch principal ou em uma tag, scripts interativos, migrações, tratamento de falha externa, builds de produção.

Para cada um, faça um ensaio sem efeito externo: rode o próprio passo extraído do arquivo, com comandos falsos no lugar dos que publicam ou gravam, em um caso que deve passar e em um que deve falhar. O ensaio usa uma pasta temporária e dados descartáveis. O que não der para ensaiar vai para o relatório como **não executado**, com o motivo e como conferir depois.

## Registrar o que falta

Mudança sem spec não tem `tarefas.md`: o que falta vai só no relatório, e nunca no `tarefas.md` de outra spec.

Se houver itens **parcial**, **ausente**, **contradiz** ou apontamentos que bloqueiam, acrescente ao fim de `tarefas.md` uma seção `## Revisão AAAA-MM-DD` com as novas tarefas (continuando a numeração), cada uma citando o requisito ou o apontamento. Se a spec já estava `pronta` no índice de `funcionalidade.md`, volte o status para `em andamento`. Não edite a spec, o plano nem o código.

Para dependências de outro repositório ainda servidas por dublê, registre na mesma seção que o teste de integração real continua pendente e com qual spec.

## Relatório

1. Veredito em uma linha: **pronto para PR**, **pronto com pendências externas** ou **precisa de ajustes**.
2. Tabela do eixo spec (requisito, situação, evidência).
3. Lista do eixo padrões, primeiro o que bloqueia.
4. O que foi ensaiado e o que continua **não executado**.
5. Tarefas acrescentadas, se houver, e o próximo passo: `implementar-spec` para elas, ou `descrever-pr` se estiver pronto.

## Concluído quando

- [ ] Todo requisito e cenário tem uma situação com evidência.
- [ ] Todo apontamento tem arquivo, linha e correção.
- [ ] Todo trecho que os testes não alcançam foi ensaiado ou aparece como não executado.
- [ ] O que falta está em `tarefas.md`, e só lá; sem spec, está no relatório.
