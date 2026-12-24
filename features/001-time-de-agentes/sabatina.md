# Sabatina: time de agentes com orquestrador

- Data de início: 2026-12-23
- Status: concluída

Para aceitar uma recomendação, responda "sim".

## Pedido

Um orquestrador que define o que cada persona faz e dispara os agentes no Agentrove, usando modelos de fornecedores diferentes, com um comportamento parecido com o do OpenBot.

## Fatos levantados

Conferidos no código do Agentrove v0.1.104.

- Uma conversa principal pode abrir subconversas, cada uma com modelo, nível de raciocínio, persona e worktree próprios.
- O orquestrador é avisado quando uma subconversa termina, falha ou para numa pergunta. O aviso pendente sobrevive a uma reinicialização.
- Subconversas não abrem outras: só o orquestrador distribui trabalho.
- Uma persona tem apenas nome e prompt. O modelo é escolhido a cada disparo, então a relação entre papel e modelo precisa ficar registrada em outro lugar.
- As subconversas rodam sem pedir permissão para cada comando. Os limites precisam estar nas instruções e nas credenciais disponíveis.
- Cada worktree nasce numa branch com nome automático; o fluxo usa `NNN-nome/NN-spec`, então a branch certa tem de ser criada.
- As personas pertencem à conta, não ao projeto: um nome vale para todos os projetos daquela instância.
- O Agentrove identifica a persona pelo nome. Se ela for renomeada, as conversas antigas que usavam o nome anterior passam a rodar sem persona, sem aviso.
- O orquestrador consegue listar os modelos disponíveis na instância, com os níveis de raciocínio de cada um.
- A memória do Agentrove é uma só, compartilhada por todos os agentes.
- **Na sua instância, todos os modelos chegam pelo agente OpenCode.** Claude Code, Codex e Copilot estão instalados, mas sem login.
- Num ensaio com modelo falso, a persona substituiu o prompt padrão do OpenCode, e as skills e o `AGENTS.md` continuaram chegando ao modelo.

## Decisões

- Pedido de 2026-12-23: quem usa o fluxo escolhe o **nome** de cada persona e o **modelo** de cada papel. Os nomes e modelos deste documento são só sugestões iniciais.
- P1: personas fixas e versionadas; a condução decide quem faz o quê e pode propor uma persona nova, que só entra com aprovação.
- P2: cinco papéis (condução, produto, arquitetura, implementação e revisão). As sugestões iniciais de nome são todas femininas: Nina, Lia, Clara, Bia e Vera. Substitui os nomes Theo e Caio, das tabelas da P2 e da P9.
- P3: frases curtas, em primeira pessoa, com um traço próprio por papel; toda persona segue sempre as instructions de `.apm`.
- P4: a condução pergunta, no início da conversa, quando deve parar (a cada etapa, só nas decisões ou só no fim) e segue a resposta. Se o próprio pedido já trouxer a resposta, ela não pergunta de novo (decisão de 2026-12-24).
- P5: o time cria branch, faz commit, dá push da própria branch e abre PR; merge, tag, release e exclusões pedem autorização.
- P6: trabalho reprovado volta no máximo duas vezes; na terceira, a condução para e apresenta o problema e as opções.
- P7: **o fluxo não depende de uma ferramenta**. O uso principal é no Agentrove, mas ele também roda direto no Claude Code e no Copilot. De onde vêm os modelos é assunto da instância, não do pacote.
- P8: nomes e modelos são escolhidos numa configuração guiada na primeira vez e mudam por pedido na conversa; exceção pontual só quando pedida. Quem recusar a configuração não recebe nova oferta na mesma funcionalidade, mas pode pedi-la depois (decisão de 2026-12-24).
- P9: a configuração sugere modelos por perfil, entre os disponíveis; o pacote não traz lista fixa.
- P10: revisão e implementação do mesmo fornecedor geram aviso, mas são aceitas. Em qualquer caso, a revisão roda em contexto isolado e não recebe a conversa de quem implementou.
- P11: até três agentes ao mesmo tempo, só em specs independentes; a condução confirma o limite no início da conversa, porque modelos locais podem não aceitar paralelismo.
- P12: na memória compartilhada, só preferências duráveis; decisões do projeto ficam em `docs/` e `features/`.
- P13: ficam de fora canais, rotinas agendadas, iniciativa própria e avatares. O último item da lista (personas só no Agentrove) foi derrubado pela P7.
- P14: critérios C1 a C5 aceitos; C3 é ajustado pela P17.
- P15: nomes valem para a instância inteira; modelos têm um padrão da instância, que um projeto pode trocar.
- P16: renomear cria a persona nova e mantém a antiga até a remoção ser autorizada. No Agentrove, nenhuma ferramenta informa quais conversas usam a persona antiga: o aviso lista rotinas e canais, e é geral para as conversas.
- P17: sem o modelo escolhido, usa-se o reserva ou o melhor disponível do mesmo perfil, com aviso no início e registro no relatório. O C3 cobra dois fornecedores só onde eles existem.
- P18: fluxo completo provado no Agentrove e no Claude Code; no Copilot, instalação e ensaio curto. Até lá, o README diz "não testado".
- P19: as perguntas de início vão numa mensagem só, com a última resposta como sugestão, ao começar ou retomar uma funcionalidade.
- P20: no modo "só no fim", o time adota as próprias recomendações, marca como "assumida" e lista no relatório; as autorizações obrigatórias continuam.
- P21 (pedido de 2026-12-24): a personalidade da condução, e só a dela, pode ser alterada pelo usuário. Assumido, sem resposta dele: ela muda o tom, não as regras.

## Rodada 1

### O time

❓ **P1** - **Quem define as personas**: o que o orquestrador pode definir?

- a) As personas são fixas e versionadas no pacote. A cada pedido, ele decide quem faz o quê e escreve a tarefa de cada uma.
- b) Ele também cria personas novas na hora, sozinho.

➡ Recomendação: (a), podendo **propor** uma persona nova quando nenhuma servir; ela só entra com a sua aprovação. Assim o comportamento é previsível e pode ser testado.

**Resposta:** Seguir a recomendação 

---

❓ **P2** - **Papéis**: estes cinco papéis bastam? O papel é fixo; o nome é você quem escolhe.

| Papel | O que faz | Nome sugerido | Skills principais |
| --- | --- | --- | --- |
| Condução | distribui, acompanha e relata | Nina | `conduzir-funcionalidade` (agente) |
| Produto | problema, histórias e perguntas para você | Lia | `definir-constituicao`, `definir-funcionalidade`, `sabatinar` |
| Arquitetura | divisão, specs e planos | Theo | `dividir-em-specs`, `escrever-spec`, `planejar-spec` |
| Implementação | código e correção de bugs | Caio | `implementar-spec`, `desenvolver-com-tdd`, `diagnosticar-bug` |
| Revisão | procura falhas e não corrige | Vera | `analisar-consistencia`, `revisar-implementacao` |

➡ Recomendação: sim. As instruções falam sempre do papel, nunca do nome, para que trocar o nome não quebre nada.

**Resposta:** Seguir a recomendação, mas de como susgestão inicial de nome femininos para todos 

---

❓ **P3** - **Tom**: como elas falam?

➡ Recomendação: frases curtas, em primeira pessoa, com um traço próprio cada (a revisão é cética, produto é curioso). Sem piadas nem conversa de preenchimento, e nunca à custa da precisão.

**Resposta:** Seguir a recomendação, elas sempre devem seguir as instructions do .apm

### Autonomia

❓ **P4** - **Quando parar e chamar você**:

- a) depois de cada etapa;
- b) só nas decisões: respostas da sabatina, aprovação da divisão em specs e autorização do merge;
- c) nunca, até terminar.

➡ Recomendação: (b). Entre esses pontos, o time segue sozinho.

**Resposta:** O orquestrador deve perguntar isso sempre no inicio da conversa com essas 3 opções e seguir o que foi respondido

---

❓ **P5** - **Publicação**: o que o time pode fazer sem perguntar?

➡ Recomendação: criar branch, fazer commit, dar push da própria branch e abrir PR. Merge, tag, release e qualquer exclusão pedem a sua autorização.

**Resposta:** Seguir a recomendação

---

❓ **P6** - **Falhas**: o que acontece quando a revisão reprova o trabalho?

➡ Recomendação: volta para quem fez, no máximo duas vezes. Na terceira, a condução para e mostra a você o problema e as opções.

**Resposta:** Seguir a recomendação

### Modelos

❓ **P7** - **Substituição do OpenCode**: o que você pretende substituir?

- a) o serviço OpenCode separado do servidor, que daria lugar ao Agentrove;
- b) o OpenCode **dentro** do Agentrove, trocado por Claude Code, Codex e outros;
- c) outra coisa.

➡ Recomendação: (a). Em (b), os modelos atuais somem até você fazer login em cada fornecedor, e os que só existem pelo gateway deixam de aparecer.

**Resposta:** Não se preocupe com o OpenCode, já estou substituindo a fonte de modelos pelo OmniRoute. Mas tenha como premissã que esse novo fluxo não depende de ferramentas para funcionar, vou usar no agentrove mas poderia executar ele também direto no claude code ou mesmo no copilot

---

❓ **P8** - **Como a escolha acontece**: quando você define nomes e modelos?

- a) Na primeira vez, numa configuração guiada: para cada papel, ela mostra o nome sugerido e os modelos disponíveis na sua instância. Um "sim" aceita tudo. Depois, basta pedir a mudança na conversa ("troque o modelo da revisão").
- b) A cada funcionalidade nova, sempre perguntando.

➡ Recomendação: (a), com exceção pontual quando você pedir ("nesta funcionalidade, implemente com outro modelo"). Fora disso, o orquestrador não troca modelo por conta própria, a não ser pelo reserva que você definiu.

**Resposta:** Seguir a recomendação

---

❓ **P9** - **Sugestões iniciais de modelo**: o que a configuração guiada deve sugerir?

- a) Sugerir por perfil (raciocínio forte, equilibrado, bom em código) e procurar na sua instância modelos que se encaixem.
- b) Trazer uma lista fixa de modelos no pacote.

➡ Recomendação: (a). Os modelos mudam de instância para instância e envelhecem rápido. Para a sua, as escolhas poderiam ser as abaixo. Todos aparecem nela; não os comparei em qualidade nem em custo. Troque o que quiser aqui mesmo:

| Papel | Nome | Modelo principal | Reserva |
| --- | --- | --- | --- |
| Condução | Nina | `claude-opus-5-6` | `gpt-6.2-sol` |
| Produto | Lia | `claude-sonnet-5-6` | `gpt-6.1-terra` |
| Arquitetura | Theo | `claude-opus-5-6` | `gpt-6.2-sol` |
| Implementação | Caio | `gpt-6.2-sol` | `deepseek-v4-pro` |
| Revisão | Vera | `claude-fable-5-2` | `claude-opus-5-6` |

**Resposta:** Seguir a recomendação

---

❓ **P10** - **Revisão independente**: e se você escolher, para revisar, um modelo do mesmo fornecedor de quem implementa?

➡ Recomendação: a configuração avisa e pede confirmação, mas aceita. A sugestão inicial usa sempre fornecedores diferentes, porque assim um não repete o ponto cego do outro.

**Resposta:** Seguir a recomendação, mas o revisor deve isolado (pelo contexto minimamente) do implementador mesmo os dois forem do mesmo fornecedor

---

❓ **P11** - **Paralelismo**: quantos agentes ao mesmo tempo?

➡ Recomendação: até três, e em paralelo só specs que não dependem uma da outra, cada uma no próprio worktree. Cada agente ativo ocupa centenas de MB de memória no servidor.

**Resposta:** Seguir a recomendação, mas pergunte também no inicio já que podem ser usuados modelos locais para isso onde o paralelismo não pode ocorrer

❓ **P15** - **Alcance da escolha**: os nomes e modelos valem para onde?

➡ Recomendação: os **nomes** valem para a instância inteira, porque as personas são da conta. Os **modelos** têm um padrão para a instância, e um projeto pode trocar o de um papel só para ele.

**Resposta:** Seguir a recomendação

---

❓ **P16** - **Troca de nome**: o que acontece com as conversas antigas quando você renomeia uma persona?

➡ Recomendação: a troca cria a persona nova e mantém a antiga até você autorizar a remoção. Antes de remover, ela avisa se alguma conversa ainda usa o nome antigo.

**Resposta:** Seguir a recomendação

### Limites da primeira versão

❓ **P12** - **Memória**: o que vai para a memória compartilhada?

➡ Recomendação: só as suas preferências duráveis. As decisões do projeto ficam em `docs/` e `features/`, versionadas.

**Resposta:** Seguir a recomendação

---

❓ **P13** - **Fora do escopo**: estes itens ficam de fora por enquanto?

- conversa em grupo pelos canais;
- rotinas agendadas e iniciativa própria antes de prazos;
- avatares e perfil visual;
- uso das personas fora do Agentrove, onde o agente `conduzir-funcionalidade` continua valendo.

➡ Recomendação: sim. Primeiro provamos o orquestrador; depois, cada item pode virar uma funcionalidade.

**Resposta:** Seguir a recomendação

---

❓ **P14** - **Critérios de sucesso**: como saberemos que funcionou?

- **C1**: com um único pedido à condução, o time entrega uma funcionalidade pequena, com PR aberto, num projeto de exemplo.
- **C2**: você só é chamado nos pontos da P4.
- **C3**: trabalham modelos de pelo menos dois fornecedores, e a revisão é de um fornecedor diferente da implementação.
- **C4**: ao final, um relatório mostra quem fez o quê, com qual modelo e o que não foi verificado.
- **C5**: trocar o nome ou o modelo de um papel leva um único pedido, vale a partir da tarefa seguinte e não exige editar arquivo do pacote.

➡ Recomendação: sim, os cinco.

**Resposta:** Seguir a recomendação

## Rodada 2

Perguntas abertas pelas respostas da P4, P7 e P11. Fatos conferidos na documentação: o Claude Code e o Copilot no VS Code rodam subagentes em contexto separado, com modelo definido por agente. No Claude Code, a documentação só cita modelos Claude.

❓ **P17** - **Ferramenta sem o modelo escolhido**: o que fazer quando a ferramenta não oferece o modelo de um papel, ou só tem um fornecedor?

➡ Recomendação: usar o reserva; se também não houver, usar o melhor modelo disponível daquele perfil, avisar no início e registrar no relatório. O fluxo não para por isso. O critério C3 passa a valer só onde há mais de um fornecedor; o isolamento da revisão vale sempre.

**Resposta:** Seguir a recomendação

---

❓ **P18** - **O que precisa ser provado em cada ferramenta** antes de lançar?

➡ Recomendação: o fluxo completo (C1) no Agentrove e no Claude Code. No Copilot, a instalação e um ensaio curto, que depende do seu login; até lá, o README diz "não testado".

**Resposta:** Seguir a recomendação

---

❓ **P19** - **Perguntas de início de conversa**: quando a condução pergunta sobre paradas (P4) e paralelismo (P11)?

➡ Recomendação: as duas numa mensagem só, com a última resposta como sugestão, para um "sim" bastar. Ela pergunta ao começar ou retomar uma funcionalidade; não pergunta quando você só tira uma dúvida.

**Resposta:** Seguir a recomendação

---

❓ **P20** - **Modo sem paradas**: quando você escolher "só no fim", quem responde às perguntas da sabatina?

➡ Recomendação: o time adota as próprias recomendações, marca cada uma como "assumida" no arquivo e lista todas no relatório final. Merge, release e exclusões continuam pedindo autorização, mesmo nesse modo.

**Resposta:** Seguir a recomendação
