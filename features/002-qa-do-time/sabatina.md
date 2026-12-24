# Sabatina: persona de QA no time

- Data de início: 2026-12-24
- Status: concluída
- Concluída em: 2026-12-24, sem pergunta restante. O resultado segue para aprovação em `funcionalidade.md`; o usuário autorizou por antecipação: "se tiver mais perguntas pode listar novamente".

Para aceitar uma recomendação, responda "sim".

## Pedido

"Quero adicionar novas personas nesse repositório de APM", dito à condução em 2026-12-24. Em seguida, sobre quais seriam: "Quero uma persona para realizar pesquisas na internet, e uma outra de QA quando existe a possibilidade de acessar a tela da funcionalidade ou algo assim via playwright ou ferramenta semelhante".

O modo de parada da funcionalidade é "só nas decisões", com até três agentes ao mesmo tempo.

## Fatos levantados

Conferidos no repositório, versão 0.3.0, em 2026-12-24.

- O time fixo tem cinco papéis: condução, produto, arquitetura, implementação e revisão, em `.apm/agents/time-*.agent.md`, criados pela funcionalidade 001.
- Neste pacote, "persona" é o papel no Agentrove: cada papel vira uma persona da conta de quem usa, criada na configuração do time (`conduzir-time/ferramentas/agentrove.md`). Não há outro tipo de persona no pacote.
- A skill [`pesquisar`](../../.apm/skills/pesquisar/SKILL.md) já existe: investiga em fontes primárias, registra em `docs/pesquisas/` e tem modo de delegação a um subagente. Hoje ela não tem dono no time: `time-arquitetura` a cita para "fato técnico que falta" e o agente avulso `planejar-spec` também.
- Não há nada de QA, teste pela tela ou Playwright no pacote: o papel novo vai precisar de skill escrita do zero.
- A revisão hoje julga specs e diffs e roda os testes no terminal; não exerce a funcionalidade pela tela. Mudar isso não está em pauta.
- A configuração guiada (`configurar-time`) propõe nome, modelo e reserva para cada papel, com um perfil por papel. Desde a spec 06 (v0.3.0), só a condução tem personalidade configurável.
- A sabatina 001 (P1) deixou combinado: a condução pode propor uma persona nova quando nenhuma servir, e ela só entra com aprovação do usuário. Nenhuma skill descreve hoje como um papel novo é criado, aprovado e versionado.
- Fora do escopo desde a 001, herdado: criação de persona sem aprovação, conversa em grupo, rotinas agendadas, avatares.
- Constituição: texto próprio em pt-BR (princípio 1); uma fonte por regra (2); testado em uso antes do merge (4); independente de ferramenta (5) — o pacote roda em Claude Code, Copilot e Agentrove.
- Pedido de humor na conversa com a condução, em 2026-12-24, valeu só para aquela conversa, por decisão do próprio usuário; nada foi gravado. Esta funcionalidade não muda o tom dos papéis.

## Decisões

- Pedido de 2026-12-24, via condução: as personas novas são duas — **pesquisa na internet** e **QA de tela** (exercita a funcionalidade pela tela com Playwright ou ferramenta semelhante, quando isso for possível).
- P1: o QA entra como papel do time, acionável pela condução, com linha na configuração guiada, virando persona no Agentrove como os cinco atuais — não agente avulso.
- P2/P3 (2026-12-24, substituem o pedido de duas personas registrado acima): sem papel de pesquisa; a skill `pesquisar` segue existindo para quem pede o fato, e produto e arquitetura continuam pesquisando sozinhos, como hoje.
- P4: o QA exerce pela tela o que a spec promete, com a ferramenta de automação que houver no ambiente; registra o que achou; não corrige; não substitui a revisão; roda em contexto novo; skill escrita do zero.
- P5 (revista em 2026-12-24): sem tela ou sem ferramenta de automação, a etapa do QA pode ser pulada, mas a condução avisa o usuário antes de pular; o QA não instala ferramenta por conta própria.
- P6 (revista em 2026-12-24): o QA entra só depois do merge do PR e de o runner de deploy terminar — exerce o publicado, não a branch; nunca antes da revisão.
- P7 (revista em 2026-12-24): o papel de QA se chama Alice; o perfil segue o recomendado — raciocínio forte e bom em código e, onde houver mais de um fornecedor, um diferente da implementação.
- P8: fora do escopo confirmado; a linha "a pesquisa não decide o que descobrir" ficou sem objeto com a queda do papel de pesquisa.
- P9: todo o trabalho fica no apm-base; o que faltar de ferramenta de tela numa instância é assunto do ambiente de quem usa.
- P10: falha encontrada depois do merge vira bug; a spec não é reaberta nem substituída.
- P11: acompanhar o workflow de deploy até o fim é de quem fez o merge do PR — no ciclo atual, sempre a condução — e o QA só é acionado quando a publicação termina.
- P12: sem runner de deploy, o QA não é executado e a condução só avisa que a etapa foi pulada, sem esperar resposta. Com publicação no ar, vale a P5, com aviso antes.
- Pasta e branch renomeadas em 2026-12-24 de `002-novos-papeis-do-time` para `002-qa-do-time`, porque só o papel de QA entrou.

## Rodada 1

Respostas dadas à condução em 2026-12-24. O usuário respondeu às recomendações aceitando-as, com as mudanças nas suas palavras, citadas entre aspas.

### Natureza

❓ **P1** - **Papéis do time, não avulsos**: os dois entram como papéis do time, acionáveis pela condução, com linha na configuração guiada e virando personas no Agentrove como os cinco atuais — e não como agentes avulsos de uso direto?

➡ Recomendação: sim. É o que "persona" significa neste pacote; avulsos já existem como outra categoria, e o time perde pouco com a segunda cópia do mesmo trabalho.

**Resposta:** Aceita como recomendada; o usuário só disse o que mudava.

---

### Pesquisa

❓ **P2** - **Dono e limites da pesquisa**: a persona fica dona da skill `pesquisar`, e os outros papéis pedem a ela; ela entrega fatos com evidência, no arquivo em `docs/pesquisas/`, e não decide. A escolha (de biblioteca, de caminho) e a história continuam de quem pediu — hoje e depois da mudança, quem decide é produto ou arquitetura.

➡ Recomendação: sim. A skill continua uma só (princípio 2 da constituição) e ganha dono; arquitetura e produto deixam de pesquisar sozinhos e passam a acionar o papel.

**Resposta:** "Como arquitetura já pesquisa, pode remover essa." — o papel de pesquisa cai, e esta pergunta e a P3 são retiradas juntas.

---

❓ **P3** - **Quando a pesquisa entra**:

- a) a qualquer etapa, sob pedido: um papel pede (sabatina, spec, plano) e a condução aciona;
- b) etapa fixa no ciclo;
- c) só a pedido seu.

➡ Recomendação: (a). A pesquisa é meio, não fim: não há etapa em que ela sempre caiba, e o ciclo dos cinco continua o mesmo.

**Resposta:** Caiu com a P2: sem papel de pesquisa, não há quando-entra a combinar.

---

### QA

❓ **P4** - **O que o QA é, e onde termina**: o QA exerce a funcionalidade pela tela com a ferramenta de automação que houver no ambiente (Playwright ou semelhante), seguindo o que a spec promete; registra o que achou; não corrige — os achados voltam para a implementação; não substitui a revisão, que segue lendo o diff; e roda em contexto novo, como a revisão. O pacote não amarra o QA a uma ferramenta específica (princípio 5).

➡ Recomendação: sim, com uma skill nova escrita do zero para essa parte (princípio 1). Assim o QA dá à revisão um par que cobre comportamento, e o revisor continua cuidando da leitura.

**Resposta:** Aceita como recomendada.

---

❓ **P5** - **QA sem tela ou sem ferramenta**: quando não há interface, ou o ambiente não oferece ferramenta de automação, o QA simplesmente não é acionado, e a condução registra no relatório que a funcionalidade não foi testada pela tela; ele não instala ferramenta por conta própria.

➡ Recomendação: sim. É o seu "quando isso for possível" levado a sério: sem tela não há teste honesto, e a pendência fica escrita para quem ler o resultado.

**Resposta:** "Se não tiver tela pode pular mas me avise antes." — a etapa do QA pode ser pulada sem tela ou ferramenta, e a condução avisa o usuário antes de pular.

---

❓ **P6** - **Quando o QA entra no ciclo**: logo após a implementação e antes da revisão. Reprova do QA conta na mesma regra das duas devoluções; na terceira, a condução para e mostra as opções, como hoje.

➡ Recomendação: sim. Com tela, o QA virá etapa do ciclo sempre que possível; sem tela, o ciclo fica como está.

**Resposta:** "Entra após merge realizado e runner de deploy executado." — o QA entra depois do merge do PR e do fim do deploy, nunca antes da revisão, e passa a exercitar o publicado, não a branch.

---

### Configuração

❓ **P7** - **Nomes e perfis**: estes dois entram na configuração guiada com nome, modelo e reserva, como os cinco atuais?

| Papel | Nome sugerido | Perfil de modelo |
| --- | --- | --- |
| pesquisa | Íris | equilibrado, bom de leitura e síntese |
| QA | Tessa | raciocínio forte e bom em código |

O QA, onde houver mais de um fornecedor, de um diferente da implementação — mesma intenção do que já vale para a revisão.

➡ Recomendação: sim, aceitar a tabela; os nomes são sugestão, troque os que quiser — o papel é fixo, o nome é seu. No Agentrove, as duas personas são criadas junto com as demais na configuração.

**Resposta:** "O nome da QA pode ser Alice." — troca Tessa por Alice; o perfil recomendado vale; a linha de pesquisa (Íris) cai junto com o papel.

---

### Limites

❓ **P8** - **Fora do escopo**: confirmar a lista abaixo?

- Os cinco papéis atuais não mudam de responsabilidade, nem o ciclo por eles.
- O QA não corrige o que achar; a pesquisa não decide o que descobrir.
- Personalidade configurável além da condução (hoje, exclusiva dela, spec 06).
- Mecanismo para quem usa criar papéis arbitrários na hora.
- Conversa em grupo, rotinas agendadas e avatares (fora desde a 001).
- Nenhuma persona é criada sem a sua aprovação (regra da 001 mantida).

➡ Recomendação: confirmar. Cada item excluído pode virar funcionalidade própria depois, sem voltar aqui.

**Resposta:** Aceita como recomendada; a linha "a pesquisa não decide o que descobrir" ficou sem objeto com a queda do papel de pesquisa.

---

❓ **P9** - **Repositórios**: todo o trabalho fica no apm-base (duas personas, skill do QA, dono da pesquisa, configuração e documentação); o que falta de ferramenta de tela em uma instância é assunto do ambiente de quem usa, não do pacote.

➡ Recomendação: sim. Se a sua instância do Agentrove não tiver como abrir a tela, a infraestrutura pode entrar depois, como exceção — mas isso se descobre quando o QA for testado lá, e é outra conversa.

**Resposta:** Aceita como recomendada.

---

## Rodada 2

Aberta em 2026-12-24 a partir do que a P6 revista abriu: o QA agora mora depois do merge. As perguntas foram feitas pela condução e são reconstruídas aqui para o registro, com as respostas do usuário nas palavras dele: "1. Vira bug. 2. É responsabilidade de quem fez o merge do PR acompanhar o workflow. 3. Alice não executa, e você só avisa que pulou."

❓ **P10** - **Falha encontrada depois do merge**: quando o QA, já sobre o publicado, encontrar uma falha — reabrir a spec, criar spec nova ou registrar como bug?

➡ Recomendação: registrar como bug. A spec guarda o que de fato passou; reabri-la minte o histórico, e spec nova duplica o rastreio.

**Resposta:** Vira bug. A spec não é reaberta nem substituída.

---

❓ **P11** - **Quem acompanha o deploy**: por quem e como o fim da publicação é confirmado antes de o QA ser acionado?

➡ Recomendação: quem fez o merge do PR acompanha o workflow de deploy até o fim e só então aciona o QA, já com o que está publicado. No ciclo atual, o merge é sempre da condução, então é ela quem acompanha.

**Resposta:** É responsabilidade de quem fez o merge do PR acompanhar o workflow. No ciclo atual, o merge é sempre da condução.

---

❓ **P12** - **Projeto sem runner de deploy**: quando não há runner de publicação, a etapa do QA segue a P5 (aviso antes de pular) ou ganha outra regra?

➡ Recomendação: outra regra. Sem publicação não há o que exercitar pela tela: o QA não é executado e a condução só registra que a etapa foi pulada, sem esperar resposta. A P5 vale para o caso em que a publicação aconteceu e falta tela ou ferramenta para exercitá-la.

**Resposta:** Alice não executa, e a condução só avisa que pulou — sem esperar resposta.

Nota: a P5 e a P12 não se contradizem. A P5 vale com a publicação no ar: a etapa existe e não pôde ser exercida, e o aviso vem antes para o usuário poder corrigir a premissa ("tem tela sim"). A P12 vale sem publicação: não há o que exercitar, e o pulo é só registrado.
