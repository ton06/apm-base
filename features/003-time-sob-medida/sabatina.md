# Sabatina: time sob medida

- Data de início: 2026-12-28
- Status: concluída
- Concluída em: 2026-12-28, com a aprovação da `funcionalidade.md` pelo usuário.

Para aceitar uma recomendação, responda "sim".

## Pedido

"Levante o que será necessário para atualizar o time de agentes para um funcionamento como o doctor eggbot do OpenBot ou Grok", em 2026-12-28. No mesmo dia: "Deixe agnóstico a plataforma, devo migrar para o Orca".

## Fatos levantados

Conferidos em 2026-12-28.

### A referência

- O Dr. Eggbot não executa trabalho: ele projeta e cria outros agentes. Existe como agente pronto no [Grok Bot](https://grok.com/marketplace/bots/dr-eggbot-v2) e no [OpenBot](https://openbot.run/marketplace/agents/openbot-curated-agent-dr-eggbot).
- No OpenBot, a ficha de um agente tem quatro partes: um trabalho, o que ele nunca faz, a voz e quando acorda.
- Ele pergunta só preferências ainda não respondidas, cria o agente sem pedir confirmação quando o trabalho está claro e relê o perfil gravado.
- Duas rotinas de manutenção procuram atritos nas conversas e desperdício nas rotinas. Só propõem, e ficam quietas quando não há nada. No OpenBot, chegam pausadas.
- Lá, a skill colocava todas as regras na descrição do agente, que é curta; isso foi registrado como [bug](https://github.com/nightly-labs/openbot/issues/18389).
- O OpenBot usa a licença PolyForm Noncommercial 1.0.0. Pelo princípio 1 da constituição, entram só as ideias, com crédito.

### O pacote hoje (v0.4.0)

- O time tem seis papéis fixos, listados em `trabalhar-em-time`, `configurar-time` e no modelo `time.md`.
- Nenhuma skill descreve como criar um agente novo. `escrever-para-agentes` cobre só a escrita.
- `conduzir-time` e `configurar-time` citam o Agentrove pelo nome; os detalhes estão em `conduzir-time/ferramentas/agentrove.md`.
- Atritos do trabalho já ficam registrados em `andamento.md` (devoluções e decisões) e em `issues/`.

### A plataforma

- Suposição: "Orca" é o [stablyai/orca](https://github.com/stablyai/orca). A documentação dele descreve workers com agente e modelo, worktrees, bots com memória e automações. Nada foi testado.

### Decisões anteriores afetadas

- 001, P1: persona nova só entra com aprovação do usuário.
- 001, P12: na memória compartilhada, só preferências duráveis; decisões ficam no repositório.
- 001, P13: rotinas agendadas e iniciativa própria ficaram fora do escopo.

## Decisões

- Pedido de 2026-12-28: a funcionalidade não depende de plataforma.
- P1: o problema é o descrito, com as duas histórias. Além disso, a equipe é montada conforme a necessidade levantada em cada trabalho. O destino dos papéis fixos está na P13.
- P2: qualquer agente pode ser criado, inclusive fora de desenvolvimento, como marketing e vendas. Não segue a recomendação.
- P3: quem projeta é um agente próprio, fora do ciclo de entrega; a condução só sugere.
- P4: a ficha aparece antes e só é gravada com o "sim" do usuário. O agente não usa o nome da referência, e a licença do pacote continua só MIT.
- P5: agentes criados ficam no projeto por padrão, ou na pasta pessoal, à escolha na criação.
- P6: os seis papéis atuais podem ser alterados ou removidos, conforme a necessidade do projeto. Não segue a recomendação; os limites estão na P15.
- P7: as propostas de melhoria usam só os registros do repositório, sem ler conversas.
- P8: sem rotinas agendadas agora; a avaliação do time é sob demanda.
- P9: o núcleo descreve o que precisa da ferramenta, com caminho alternativo; cada ferramenta é um adaptador opcional.
- P10: o adaptador do Agentrove fica até a migração; o do Orca (stablyai/orca, confirmado pelo usuário) é a última spec. No Agentrove, as tarefas continuam na mesma subconversa, limpando o contexto só se necessário. Substitui a regra de abrir um sub-thread por tarefa, da funcionalidade 001; os detalhes estão na P17.
- P11: critérios C1 a C5 aceitos.
- P12: fora do escopo aceito; todo o trabalho fica no apm-base.
- P13: os seis papéis viram um catálogo; cada trabalho usa só os necessários, mais os criados para ele. Fecha o que a P1 deixou em aberto.
- P14: a equipe é proposta pela condução depois do levantamento, em uma mensagem que um "sim" aceita, em qualquer modo de parada. Se faltar alguém no meio do trabalho, ela propõe só esse papel.
- P15: a condução sempre existe; trabalho com código sempre passa por revisão independente; nenhuma alteração dispensa a autorização do usuário para merge, tag, release e exclusão. A mudança vale para o projeto e fica registrada nele, sem alterar os arquivos do pacote.
- P16: agente criado fica no projeto para as próximas equipes. A avaliação aponta os não usados; remover exige autorização.
- P17: uma subconversa por papel e por funcionalidade; com specs em paralelo, uma por papel e por spec. O contexto é limpo quando a spec muda ou quando ficou longo. Vale para toda ferramenta que permita continuar uma conversa; nas demais, abre-se uma nova.
- P18: revisão e QA usam a mesma subconversa, com o contexto limpo antes de cada julgamento; se a ferramenta não limpar, uma nova só para eles. A revisão nunca divide a subconversa com a implementação.
- P19: agente fora de desenvolvimento não segue o ciclo de specs: a condução pede, ele entrega e o usuário aprova. O andamento é registrado do mesmo modo.
- P20: publicar, enviar mensagem a alguém, gastar dinheiro e usar dados de clientes exigem autorização do usuário a cada ação, para todos os agentes. O padrão é preparar rascunho. Dados de clientes nunca vão para o git.
- P21: quem projeta é o papel "formação", agente `time-formacao`, nome sugerido Íris.
- P22: o README cita o Dr. Eggbot só com um link; a licença do pacote continua só MIT.

## Rodada 1

### Problema e uso

❓ **P1** - **O que se quer resolver**: o time tem seis papéis iguais para todo projeto. Quem precisa de outro (documentação, segurança, triagem) tem de escrever o agente à mão, e nada aponta o que o time poderia melhorar. É esse o problema?

➡ Recomendação: sim, com duas histórias principais: criar um agente conversando e receber propostas de melhoria baseadas no que aconteceu.

**Resposta:** Siga recomendação, mas quero agentes fixo mais, durante o levantamento quero que a equipe seja montada na hora a depender da necessidade

---

❓ **P2** - **Que agentes podem ser criados**:

- a) só papéis de desenvolvimento, ligados ao fluxo;
- b) qualquer agente, inclusive fora de desenvolvimento.

➡ Recomendação: (a). É o propósito do pacote, e dá para provar em uso. O formato da ficha não impede ampliar depois.

**Resposta:** B, quero também por exemplo poder ter agentes para marketing ou vendas

### Criação

❓ **P3** - **Quem projeta**:

- a) um agente próprio, fora do ciclo de entrega;
- b) a condução.

➡ Recomendação: (a). A condução só sugere quando notar uma lacuna. Assim ela não acumula outro trabalho.

**Resposta:** Siga recomendação

---

❓ **P4** - **Aprovação**: o Eggbot cria sem perguntar. Aqui, a ficha aparece antes e só é gravada com o seu "sim"?

➡ Recomendação: sim, em uma única confirmação. Mantém a P1 da 001 e o princípio 3 da constituição.

**Resposta:** Siga recomendação, mas use outro nome para manter minha licença MIT sem mais adições

---

❓ **P5** - **Onde ficam os agentes criados**:

- a) no projeto, em `.apm/agents/`, versionados;
- b) na sua pasta pessoal, valendo em todos os projetos;
- c) os dois, à escolha na criação.

➡ Recomendação: (c), com (a) como padrão. O agente do projeto chega a quem mais trabalha nele.

**Resposta:** Siga recomendação

---

❓ **P6** - **Os seis papéis atuais**: eles podem ser alterados ou removidos por essa via?

➡ Recomendação: não. Continuam só com nome, modelo e, na condução, personalidade. Os agentes novos se somam a eles e não podem assumir merge nem dispensar a revisão.

**Resposta:** Sim, a depender da necessidade do projeto

### Melhoria contínua

❓ **P7** - **De onde vêm as propostas**:

- a) só dos registros do repositório (`andamento.md`, `issues/`, revisões);
- b) também das conversas, quando a ferramenta permitir a leitura.

➡ Recomendação: (a). Funciona em qualquer ferramenta e não expõe conversas, que podem ter dados sensíveis.

**Resposta:** Siga recomendação

---

❓ **P8** - **Rotinas agendadas**: entram agora?

➡ Recomendação: não. A avaliação do time começa sob demanda. O agendamento vem depois, e a P13 da 001 continua valendo até lá.

**Resposta:** Siga recomendação

### Plataforma

❓ **P9** - **O que "agnóstico" cobre**: o núcleo descreve só o que precisa de uma ferramenta (acionar um papel, receber o resultado, perguntar, registrar um agente), com um caminho alternativo para cada item. Cada ferramenta vira um adaptador opcional?

➡ Recomendação: sim. É o princípio 5 da constituição levado ao time inteiro.

**Resposta:** Siga recomendação

---

❓ **P10** - **Agentrove e Orca**: o que acontece com cada um?

➡ Recomendação: manter o adaptador do Agentrove como está, até você concluir a migração, e deixar o do Orca como última spec, que só começa com ele instalado. O Orca é o stablyai/orca?

**Resposta:** Siga recomendação. Mas quero uma alteração para o agentrove. Não crie novas conversas para cada tarefa o passo, mantenha na mesma ¨Sub Convesa" somente apagando o contexto se necessário

### Sucesso e limites

❓ **P11** - **Critérios de sucesso**: como saberemos que funcionou?

- **C1**: em uma conversa, sem editar arquivo, o usuário cria um agente com um trabalho, limites, voz e momento de uso.
- **C2**: em conversa nova, o agente criado faz o trabalho dele e recusa um pedido fora dos seus limites.
- **C3**: a condução aciona o agente criado sem mudança no pacote.
- **C4**: a avaliação do time só propõe o que tem evidência citada, e diz quando não há nada a propor.
- **C5**: C1 a C4 funcionam no Claude Code sem nenhum serviço extra.

➡ Recomendação: sim, os cinco.

**Resposta:** Siga recomendação

---

❓ **P12** - **Fora do escopo**: conversa em grupo, avatares, loja de agentes, memória própria por agente, rotinas agendadas e criação sem aprovação?

➡ Recomendação: sim. Todo o trabalho fica no apm-base.

**Resposta:** Siga recomendação

## Rodada 2

Perguntas abertas pelas respostas da P1, P2, P4, P6 e P10.

### Equipe montada na hora

❓ **P13** - **Papéis fixos**: a resposta da P1 pode ser lida de dois jeitos. Qual é o certo?

- a) os papéis fixos continuam disponíveis, e cada trabalho usa só os necessários, mais os criados para ele;
- b) não há mais papéis fixos: só a condução, e todo o resto é criado a cada trabalho.

➡ Recomendação: (a). Os seis viram um catálogo já testado, e não uma equipe obrigatória. Em (b), cada trabalho começaria com agentes nunca exercitados.

**Resposta:** Siga recomendação

---

❓ **P14** - **Quando a equipe é montada**: a necessidade só fica clara depois do levantamento. A condução começa com quem levanta (produto) e, definida a funcionalidade, propõe a equipe em uma mensagem, com o motivo de cada papel, para um "sim" aceitar tudo?

➡ Recomendação: sim, em qualquer modo de parada, inclusive "só no fim", porque criar agente pede a sua aprovação (P4). Se faltar alguém no meio do trabalho, ela propõe só esse papel.

**Resposta:** Siga recomendação

---

❓ **P15** - **O que não pode sair**: a P6 permite alterar e remover papéis. Há algum limite?

➡ Recomendação: três. A condução sempre existe; trabalho com código sempre passa por revisão independente; e nenhuma alteração dispensa a sua autorização para merge, tag, release e exclusão. A mudança vale para o projeto e fica registrada nele, sem alterar os arquivos do pacote.

**Resposta:** Siga recomendação

---

❓ **P16** - **Depois do trabalho**: o que acontece com um agente criado para uma funcionalidade?

➡ Recomendação: fica no projeto, disponível para a próxima equipe. A avaliação do time aponta os que não são usados, e a remoção espera a sua autorização.

**Resposta:** Siga recomendação

### Mesma subconversa

❓ **P17** - **Como reaproveitar**: uma subconversa por papel, usada em todas as tarefas dele?

➡ Recomendação: sim, por papel e por funcionalidade. Com specs em paralelo, uma por papel e por spec, porque duas tarefas não cabem na mesma ao mesmo tempo. O contexto é limpo quando a spec muda ou quando ficou longo. A regra vale para qualquer ferramenta que permita continuar uma conversa; nas demais, abre-se uma nova. Falta confirmar se o Agentrove permite a um agente limpar o contexto de uma subconversa.

**Resposta:** Siga recomendação

---

❓ **P18** - **Revisão e QA**: hoje os dois julgam sempre em contexto novo, para não se apegarem à própria opinião anterior. Com a subconversa mantida, como ficam?

- a) mesma subconversa, com o contexto limpo antes de cada julgamento; se a ferramenta não limpar, uma subconversa nova só para eles;
- b) mesma subconversa, sem limpar.

➡ Recomendação: (a). Em qualquer opção, a revisão nunca divide a subconversa com a implementação.

**Resposta:** Siga recomendação

### Agentes fora de desenvolvimento

❓ **P19** - **Como trabalham**: um agente de marketing ou de vendas segue o ciclo de specs, PR e revisão?

➡ Recomendação: não. A condução o aciona com um pedido, ele entrega um arquivo ou texto, e você aprova. O ciclo de specs continua só para código. O andamento é registrado do mesmo modo.

**Resposta:** Siga recomendação

---

❓ **P20** - **Ações externas**: publicar, enviar mensagem a alguém, gastar dinheiro ou usar dados de clientes entram na lista do que exige a sua autorização?

➡ Recomendação: sim, para todos os agentes e a cada ação. Por padrão, eles preparam rascunhos. Dados de clientes nunca vão para o git.

**Resposta:** Siga recomendação

### Nome e crédito

❓ **P21** - **Nome de quem projeta**: papel "formação", agente `time-formacao`, nome sugerido Íris?

➡ Recomendação: sim. Segue o padrão dos outros papéis, e você pode trocar o nome depois.

**Resposta:** Siga recomendação

---

❓ **P22** - **Crédito**: a constituição pede crédito no README às inspirações. Citamos o Dr. Eggbot ali, só com um link?

➡ Recomendação: sim. Todo o texto é escrito do zero, nada do projeto original é copiado, e a citação não acrescenta licença ao pacote.

**Resposta:** Siga recomendação
