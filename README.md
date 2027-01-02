# apm-base

Pacote [APM](https://github.com/microsoft/apm) com um fluxo de **desenvolvimento orientado a especificação** e skills e agentes para **desenvolver e sustentar aplicações**, tudo em português do Brasil.

## Instalação

Em um repositório que já tenha `apm.yml` (crie com `apm init`):

```bash
apm install ton06/apm-base#v0.7.0
apm compile   # gera AGENTS.md e CLAUDE.md com as instructions sempre ativas
apm install   # retira as cópias de .claude/rules/ que o AGENTS.md passou a carregar
```

Por que três comandos:

- **Primeiro `apm install`:** implanta as skills, os agentes, o prompt e as instructions. Para o Claude, as instructions vão para `.claude/rules/`; para o Copilot, para `.github/instructions/`.
- **`apm compile`:** gera o `AGENTS.md`, com as instructions de `applyTo: "**"`, e um `CLAUDE.md` que o importa. Ele é necessário para Codex, Gemini e outros harnesses sem regras nativas.
- **Segundo `apm install`:** percebe que o `AGENTS.md` já carrega as instructions e remove as cópias de `.claude/rules/`. Sem ele, o Claude Code recebe as instructions duas vezes.

Limitação conhecida: o Copilot lê tanto `.github/instructions/` quanto o `AGENTS.md`, então nele as instructions sempre ativas aparecem duas vezes. Na versão testada (APM 1.0.0), nenhuma opção do `apm compile` evita isso quando o alvo inclui o Copilot.

Os arquivos implantados (`.agents/`, `.claude/`, `.github/agents|instructions|prompts/`, `AGENTS.md`, `CLAUDE.md`) não devem ser versionados no repositório consumidor; a skill `configurar-repositorio` acrescenta as linhas ao `.gitignore`. Versione `apm.yml`, `apm.lock.yaml` e `.apm/`.

Não edite o `AGENTS.md` nem o `CLAUDE.md` à mão: o `apm compile` regenera os dois arquivos. Para regras do próprio repositório, crie uma instruction em `.apm/instructions/`.

Depois, rode a skill `configurar-repositorio` uma vez e, em seguida, `definir-constituicao`.

## O fluxo

```mermaid
flowchart LR
  K[definir-constituicao] --> F[definir-funcionalidade] --> D[dividir-em-specs]
  D --> E[escrever-spec] --> P[planejar-spec] --> I[implementar-spec] --> R[revisar-implementacao]
  R -- tarefas novas --> I
  R --> Z[descrever-pr]
  Z -- próxima spec --> E
  E -.-> V[verificar-requisitos]
  P -.-> A[analisar-consistencia]
```

Uma **funcionalidade** é uma capacidade inteira do produto e pode envolver vários repositórios. Ela é dividida em **specs**, cada uma do tamanho de um PR em um único repositório.

```text
docs/
  constituicao.md                 princípios, portões de qualidade, repositórios do sistema
  sabatinas/                      perguntas e decisões das sabatinas avulsas
features/
  001-checkout/
    funcionalidade.md             problema, histórias, critérios, índice de specs (todos os repositórios)
    sabatina.md
    andamento.md                  o que o time fez e o próximo passo (só com time-conducao)
    specs/
      02-tela-carrinho/           só as specs deste repositório
        spec.md                   requisitos R… e cenários de aceite A…
        plan.md
        contracts/                contrato com a spec de outro repositório
        tarefas.md
        checklists/
```

- **Spec ativa pela branch:** `001-checkout/02-tela-carrinho`. O trabalho de definição da funcionalidade usa `001-checkout/funcionalidade`.
- **Vários repositórios:** cada repositório guarda uma cópia de `funcionalidade.md` com o índice completo e indica qual é o repositório canônico. O índice mostra o status das specs de outros repositórios. Quando a dependência ainda está pendente, a implementação segue contra o contrato, com um dublê.
- **Sabatinas em arquivo:** toda sabatina grava as perguntas, as recomendações, as respostas e as decisões em Markdown. Você pode responder no próprio arquivo.

## Agentes

| Agente | Propósito |
| --- | --- |
| [`conduzir-funcionalidade`](.apm/agents/conduzir-funcionalidade.agent.md) | Orquestra o fluxo e indica a próxima etapa |
| [`definir-constituicao`](.apm/agents/definir-constituicao.agent.md) | Constituição do projeto |
| [`definir-funcionalidade`](.apm/agents/definir-funcionalidade.agent.md) | Sabatina e `funcionalidade.md` |
| [`dividir-em-specs`](.apm/agents/dividir-em-specs.agent.md) | Índice de specs e pastas |
| [`escrever-spec`](.apm/agents/escrever-spec.agent.md) | `spec.md` da fatia |
| [`planejar-spec`](.apm/agents/planejar-spec.agent.md) | Plano, contratos e tarefas |
| [`implementar-spec`](.apm/agents/implementar-spec.agent.md) | Implementação com TDD |
| [`revisar-implementacao`](.apm/agents/revisar-implementacao.agent.md) | Revisão contra a spec e os padrões |
| [`verificar-requisitos`](.apm/agents/verificar-requisitos.agent.md) | Checklist da escrita da spec (opcional) |
| [`analisar-consistencia`](.apm/agents/analisar-consistencia.agent.md) | Análise somente leitura (opcional) |
| [`diagnosticar-bug`](.apm/agents/diagnosticar-bug.agent.md) | Bugs difíceis, falhas intermitentes, desempenho |
| [`melhorar-arquitetura`](.apm/agents/melhorar-arquitetura.agent.md) | Oportunidades de aprofundar módulos |
| [`triar-issues`](.apm/agents/triar-issues.agent.md) | Triagem de issues e PRs |

Os agentes do fluxo declaram `handoffs` para a etapa seguinte. No Copilot eles aparecem como botões; nos outros harnesses, peça a próxima etapa pelo nome.

### Papéis do time

Além dos agentes por etapa, há sete por papel. Cada um recusa o que é de outro papel e segue as regras comuns da skill `trabalhar-em-time`.

| Papel | Agente | Nome sugerido | Cuida de |
| --- | --- | --- | --- |
| Condução | [`time-conducao`](.apm/agents/time-conducao.agent.md) | Nina | Recebe o pedido, aciona os outros papéis e entrega o relatório |
| Produto | [`time-produto`](.apm/agents/time-produto.agent.md) | Lia | Constituição, funcionalidade e perguntas |
| Arquitetura | [`time-arquitetura`](.apm/agents/time-arquitetura.agent.md) | Clara | Divisão, specs e planos |
| Implementação | [`time-implementacao`](.apm/agents/time-implementacao.agent.md) | Bia | Código, testes e bugs |
| Revisão | [`time-revisao`](.apm/agents/time-revisao.agent.md) | Vera | Falhas, com independência de quem implementou |
| QA | [`time-qa`](.apm/agents/time-qa.agent.md) | Alice | Exerce o publicado pela tela e registra os achados |
| Formação | [`time-formacao`](.apm/agents/time-formacao.agent.md) | Íris | Cria agentes, adapta os papéis ao projeto e avalia o time com você, fora do ciclo de entrega |

O QA só entra depois do merge e do fim do deploy. A condução o aciona; para conferir algo já publicado, chame-o diretamente.

**Um pedido, o time inteiro:** no Claude Code, rode `claude --agent time-conducao` e diga o que quer construir. A condução pergunta quando deve parar e quantos agentes podem trabalhar ao mesmo tempo, aciona cada papel e só faz merge com a sua autorização. Depois do levantamento, propõe a equipe daquele trabalho, com o motivo de cada um, e espera o seu "sim". Depois do merge, ela acompanha o deploy e aciona o QA; sem deploy, registra que a etapa foi pulada, e sem tela ou ferramenta, avisa e espera a sua resposta. O andamento fica em `features/NNN-nome/andamento.md`, e outra conversa pode continuar dali.

**Nomes e modelos:** na primeira vez, a condução propõe um nome, um modelo e um reserva para cada papel, com os modelos que a sua ferramenta oferece; um "sim" aceita tudo. Depois, basta pedir: "troque o modelo da revisão", "a implementação agora se chama Olga" ou "só neste projeto, use outro modelo na arquitetura". As escolhas ficam em `~/.config/apm-base/time.md`, fora do repositório, ou na pasta de `XDG_CONFIG_HOME`, se a pessoal não aceitar gravação. No Claude Code, a escolha por papel é da família do modelo, não da versão exata ([documentação](https://code.claude.com/docs/en/sub-agents#choose-a-model)).

**Quem já tem o time:** ao começar ou retomar um trabalho, se faltar um papel na configuração (o QA, por exemplo, para quem configurou antes dele existir), a condução propõe o que falta junto das perguntas de início; um "sim" aceita. O que já estava gravado não muda. O mesmo acontece quando você pede para ver, mudar ou atualizar o time.

**Personalidade de quem conduz:** peça "seja mais bem-humorada" ou "fale de um jeito mais formal", e "volte à personalidade original" para desfazer. Vale só para a condução e só muda o tom: as autorizações, a revisão e o relatório continuam iguais.

**No Agentrove:** cada papel vira uma persona da sua conta e trabalha em um sub-thread próprio por funcionalidade, com o modelo dele.

1. Instale o pacote na pasta do projeto **dentro do Agentrove**. Os arquivos implantados não vão para o git, então um clone novo chega sem eles. Se o `apm` não existir lá, peça a um agente que o instale em um ambiente próprio: `python3 -m venv ~/.local/apm && ~/.local/apm/bin/pip install apm-cli`. Para agentes do OpenCode, inclua `opencode` em `targets`, no `apm.yml`.
2. Abra uma conversa nova, para as skills serem carregadas: "quero montar o time de agentes do apm-base".
3. Aceite ou mude a proposta. A condução cria as personas; as suas outras personas não são tocadas. Depois de atualizar o pacote, peça "atualize as personas do time": ela mostra o que muda e espera o seu "sim" antes de atualizar as personas e de criar a do papel que falta na configuração.
4. Abra outra conversa, escolha a persona da condução e o modelo dela, e faça o pedido. O seletor de persona fica abaixo da caixa de mensagem; no celular, em **Persona**, ao tocar no nome do modelo. Escrever o nome dela no texto não a seleciona.

As tarefas de um papel continuam no mesmo sub-thread. A revisão, o QA e um agente criado para julgar abrem um a cada julgamento, porque o Agentrove não limpa o contexto e eles precisam começar do zero. Converse só com a condução; a exceção é a formação, quando você quiser criar um agente ou mudar o time do projeto. Agentes do Claude e do Codex rodam ali com permissão total de execução. Os do OpenCode pedem autorização para parte dos comandos, e a condução libera só o que já cabe na tarefa. Em todos, merge, tag, release e exclusão dependem da sua autorização por regra do time, e não por um bloqueio da ferramenta: proteja a branch principal se quiser essa garantia.

Testado em uma instância real (v0.1.104) com agentes do OpenCode e modelos de três fornecedores: uma funcionalidade pequena, do pedido ao merge, um agente por vez. Specs em paralelo e a continuação das tarefas no mesmo sub-thread só foram testadas em um Agentrove simulado. O QA (Alice) e o ciclo pós-deploy foram exercitados em um Agentrove simulado, com `gh` e deploy falsos; o Agentrove real, o Claude Code e o Copilot não foram testados.

**No Orca:** cada papel trabalha em um trabalhador próprio, que aparece na tela com o nome e a tarefa dele, no modelo que você escolheu.

1. **Na máquina em que o Orca roda** (o seu computador ou o servidor), instale `git`, o agente (como o OpenCode), o `apm` e, para abrir PRs, o `gh` com login. O `git` precisa de autor e de acesso ao remoto. Em um contêiner, confira também se existe o comando `ps`: sem ele, o Orca não reconhece os trabalhadores.
2. Na pasta do projeto, rode `apm install`. Para o OpenCode, inclua `opencode` em `targets`, no `apm.yml`.
3. Com o OpenCode, rode `opencode service start` cada vez que a máquina ou o contêiner iniciar, antes de abrir conversas. Sem esse serviço, reabrir um trabalhador fechado pode fazer outras conversas em andamento rodarem em dobro. O sinal é a conversa dizer que o servidor reiniciou: confira os trabalhadores na tela e feche o repetido.
4. Abra no Orca uma conversa nova no projeto, com o modelo da condução, e comece por: "Siga o agente time-conducao." Depois faça o pedido.

O Orca acorda a condução quando um papel entrega ou pergunta; converse só com ela. Ele não avisa quando a cota do modelo acaba: se um papel demorar, pergunte à condução, que confere e troca para o reserva. Se ela mesma parar por isso, abra outra conversa com outro modelo e peça: "Siga o agente time-conducao e retome a funcionalidade NNN." Mande a antiga não agir mais, porque ela volta quando a cota voltar. Um modelo de outro provedor na condução evita que tudo pare junto. Por padrão, ele roda os agentes sem pedir permissão: mude isso em Settings → Agents → Permissions se preferir. Merge, tag, release e exclusão dependem da sua autorização por regra do time, e não por um bloqueio da ferramenta: proteja a branch principal. Com specs em paralelo, cada uma ganha um espaço de trabalho. Se a pasta pessoal não aceitar gravação, defina no Orca outra pasta para os espaços do projeto.

Testado em um Orca descartável (servidor 1.4.328, em contêiner), com agentes do OpenCode 2.5.1, o glm-5.3 e `gh` falso: proposta do time, perguntas, reprovação e nova revisão, duas specs em paralelo, trabalhador fechado no meio, modelo fora da lista e pedido de merge. Depois, em um projeto real, do pedido até a versão publicada; as correções que saíram desse uso foram testadas com o DeepSeek v4.1 Flash. Não foram testados o aplicativo de mesa, outros agentes (Claude Code, Codex) dentro do Orca e o QA.

**Condução como bot, no Orca (opcional):** um contato fixo na barra lateral, com a lista **Needs you** das decisões que esperam por você. Em uma conversa do projeto, escreva: "Siga o agente time-conducao. Quero a condução como bot." Ela entrega os passos da tela e o texto para colar; só você pode criar o bot. Use um por projeto. As regras, a revisão e as autorizações são as mesmas, e o andamento continua no repositório, então dá para alternar com uma conversa comum. Responder em **Needs you** vale como responder na conversa, inclusive para autorizar o merge. Desligue **Memory upkeep** na engrenagem do bot, como dizem os passos: no teste, essa rotina gravou uma permissão dada para um pedido só como se fosse permanente. Se houver **Look around**, que procura sugestões sozinho, desligue também. Os dois rodam sem você pedir e gastam a cota do modelo. Quem você incluir em **Who can ask** comanda o bot com o seu acesso. Testado no mesmo Orca descartável, com o OpenCode e o DeepSeek v4.1 Flash, em correções pequenas; outros agentes, o aplicativo de mesa e uma funcionalidade inteira não foram testados.

**Criar um agente:** rode `claude --agent time-formacao` e diga de quem você precisa: "quero alguém que escreva a documentação" ou "um agente para os textos de marketing". A formação pergunta só o que falta, mostra uma ficha (trabalho, o que nunca faz, voz, quando usar e onde fica) e grava depois do seu "sim". O agente fica em `.apm/agents/`, versionado com o projeto, ou na sua pasta pessoal, se você preferir. Para usá-lo, abra uma conversa com ele ou faça o pedido à condução, que o inclui na equipe quando o trabalho precisa dele. No Agentrove, ele não ganha persona.

**Mudar o time em um projeto:** peça à formação "neste projeto, a implementação também atualiza o changelog", "tire o QA" ou "o time-dev assume a implementação". Ela mostra o antes e o depois e grava só com o seu "sim", em `docs/time.md`, que vai para o git e vale para todos no projeto; os arquivos do pacote não mudam. O QA pode sair. Produto, arquitetura e implementação podem ser trocados por um agente criado que assuma o papel inteiro. Condução, revisão e formação ficam, e nenhuma mudança dispensa a sua autorização nem a revisão. Para voltar atrás, peça para desfazer. A formação também altera e remove agentes criados; remover pede a sua autorização para cada um.

**Avaliar o time:** pergunte à formação "o que dá para melhorar no time?". Ela lê só os registros do repositório, como o andamento, as revisões e os bugs em `issues/`, e nunca as conversas. Responde com até cinco propostas, cada uma com a evidência citada, ou diz que não há nada a propor. Também aponta agentes criados que nunca foram usados. Nada é gravado: você escolhe o que segue, e cada mudança ainda espera o seu "sim".

**Correção de bug:** peça à condução. A mudança não precisa de spec, mas também só vira PR depois da revisão, que confere se o bug deixou de acontecer. Se o bug está no GitHub ou no GitLab, o PR o fecha no merge.

**Trabalho sem código:** peça à condução um texto de divulgação ou uma proposta, por exemplo. Ela aciona o agente da área, mostra a entrega e espera a sua aprovação, sem specs nem revisão independente. Publicar ou enviar é outra autorização.

**Ações externas:** nenhum papel publica, envia mensagem, gasta dinheiro ou usa dados de clientes sem a sua autorização para aquela ação; eles preparam o rascunho. Dados de clientes não vão para o git nem são guardados para uso posterior: você os informa a cada pedido. É uma regra do time, e não um bloqueio da ferramenta.

**Um papel só:** abra uma conversa com ele, por exemplo `claude --agent time-revisao`. Chame a revisão sempre em uma conversa nova, para ela não carregar o raciocínio de quem implementou. No Copilot, os papéis são instalados, mas ainda não foram testados.

## Skills

O fluxo usa as nove skills de mesmo nome dos agentes por etapa. As skills de apoio são:

| Skill | Propósito |
| --- | --- |
| [`sabatinar`](.apm/skills/sabatinar/SKILL.md) | Perguntas em rodadas, com recomendação, registradas em arquivo |
| [`conduzir-time`](.apm/skills/conduzir-time/SKILL.md) | Condução do time: ritmo, acionamento, reprovações, andamento e relatório |
| [`configurar-time`](.apm/skills/configurar-time/SKILL.md) | Nome, modelo e reserva de cada papel do time, por conversa |
| [`formar-agentes`](.apm/skills/formar-agentes/SKILL.md) | Cria um agente por conversa, muda, troca ou tira papéis e agentes em um projeto e avalia o time |
| [`trabalhar-em-time`](.apm/skills/trabalhar-em-time/SKILL.md) | Regras comuns dos papéis `time-*`: nome, limites, autorizações e devolução |
| [`testar-pela-tela`](.apm/skills/testar-pela-tela/SKILL.md) | Exerce o publicado pela tela e registra as falhas como bug |
| [`desenvolver-com-tdd`](.apm/skills/desenvolver-com-tdd/SKILL.md) | Ciclo vermelho, verde, refatora |
| [`diagnosticar-bug`](.apm/skills/diagnosticar-bug/SKILL.md) | Reprodução, redução, hipóteses, instrumentação, correção |
| [`projetar-modulos`](.apm/skills/projetar-modulos/SKILL.md) | Vocabulário de módulos profundos e costuras |
| [`modelar-dominio`](.apm/skills/modelar-dominio/SKILL.md) | Glossário e ADRs |
| [`prototipar`](.apm/skills/prototipar/SKILL.md) | Protótipos descartáveis de lógica ou de interface |
| [`pesquisar`](.apm/skills/pesquisar/SKILL.md) | Pesquisa em fontes primárias, registrada em arquivo |
| [`descrever-pr`](.apm/skills/descrever-pr/SKILL.md) | Descrição de PR com resumo visual, evidências e risco; fecha a spec no índice |
| [`criar-assistente-manual`](.apm/skills/criar-assistente-manual/SKILL.md) | Script interativo para os passos que só uma pessoa pode fazer |
| [`proteger-git`](.apm/skills/proteger-git/SKILL.md) | Hook do Claude Code que bloqueia git destrutivo |
| [`escrever-para-agentes`](.apm/skills/escrever-para-agentes/SKILL.md) | Como escrever skills, agentes, instructions e AGENTS.md |
| [`triar-issues`](.apm/skills/triar-issues/SKILL.md) | Estados de triagem e briefing para implementação |
| [`melhorar-arquitetura`](.apm/skills/melhorar-arquitetura/SKILL.md) | Relatório de candidatos e decisão (invocada pelo usuário) |
| [`passar-bastao`](.apm/skills/passar-bastao/SKILL.md) | Documento para continuar o trabalho em outra sessão (invocada pelo usuário) |
| [`configurar-repositorio`](.apm/skills/configurar-repositorio/SKILL.md) | Tracker, rótulos, glossário e ADRs (invocada pelo usuário) |
| [`modo-ultraenxuto`](.apm/skills/modo-ultraenxuto/SKILL.md) | Compressão máxima das respostas (invocada pelo usuário) |

## Instructions e prompt

| Primitiva | Propósito |
| --- | --- |
| [`respostas-enxutas`](.apm/instructions/respostas-enxutas.instructions.md) | Respostas curtas no chat, sem perder fatos técnicos; "modo normal" desliga |
| [`mudanca-minima`](.apm/instructions/mudanca-minima.instructions.md) | A menor mudança que resolve a tarefa inteira, sem cortar segurança nem testes |
| [`padroes-de-codigo`](.apm/instructions/padroes-de-codigo.instructions.md) | Regras gerais para qualquer alteração de código |
| [`notas-de-release`](.apm/prompts/notas-de-release.prompt.md) | Notas de release desde uma referência do git |

## Testar localmente

```bash
apm install --target copilot,claude
apm compile
apm install
apm audit
```

Faça commit de `apm.yml`, `apm.lock.yaml` e `.apm/`. Os consumidores instalam a partir de `.apm/`, não das pastas implantadas.

## Inspiração

O texto deste pacote é original. As ideias vêm destes projetos, a quem fica o crédito:

- [mattpocock/skills](https://github.com/mattpocock/skills): sabatina em árvore de decisões, TDD em fatias verticais, módulos profundos, diagnóstico de bugs e triagem.
- [github/spec-kit](https://github.com/github/spec-kit): desenvolvimento orientado a especificação, com constituição, spec, plano e tarefas.
- [JuliusBrussee/caveman](https://github.com/JuliusBrussee/caveman): respostas enxutas que preservam a carga técnica.
- [DietrichGebert/ponytail](https://github.com/DietrichGebert/ponytail): a menor mudança completa.
- [humanlayer/humanlayer](https://github.com/humanlayer/humanlayer): resumos visuais na descrição de mudanças.
- [Dr. Eggbot](https://openbot.run/marketplace/agents/openbot-curated-agent-dr-eggbot): um agente que projeta outros agentes.

## Licença

[MIT](LICENSE).
