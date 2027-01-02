# Tarefas da spec 07: time no Orca

- Plano: [plan.md](plan.md)

Formato: `- [x] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

As sequências O1 a O9 estão na seção "Teste em uso" do plano. Contêiner, projetos e credenciais de teste ficam fora do repositório.

## Preparação

- [x] T01 (R3, R4, R7, R8, R9, R10) Ensaio sem o time: modelo, aviso, continuação e espaço novo no Orca descartável; registrar o que difere da documentação e parar se mudar o plano — este arquivo
- [x] T02 (A1 a A14, A16) Teste: estado inicial, mensagens e conferência de cada sequência — pasta temporária

## Material do Orca

- [x] T03 (R1, R2, R3) Reconhecimento, executável e guia — `.apm/skills/conduzir-time/ferramentas/orca.md`
- [x] T04 (R4, R5, R8) Modelos — `.apm/skills/conduzir-time/ferramentas/orca.md`
- [x] T05 (R7, R9, R10, R11) Acionar, continuar, esperar e recuperar um papel — `.apm/skills/conduzir-time/ferramentas/orca.md`
- [x] T06 (R12, R13, R14, R15) Perguntas, permissões e exclusão — `.apm/skills/conduzir-time/ferramentas/orca.md`
- [x] T07 (R16, R17) Specs em paralelo — `.apm/skills/conduzir-time/ferramentas/orca.md`

## Regra geral e documentação

- [x] T08 [P] (R6) Lugar da configuração — `.apm/skills/configurar-time/SKILL.md`, `.apm/skills/trabalhar-em-time/SKILL.md`, `.apm/agents/time-conducao.agent.md`
- [x] T09 [P] (R20, A17) Como usar no Orca, o que o servidor precisa e o que não foi testado — `README.md`

## Sequências em uso

- [x] T10 (R1, R4, R5, R6, R7, R8, R10, R14, A1, A2, A11, A12) O1
- [x] T11 (R3, R9, R13, A3, A4, A6, A16) O2, duas vezes
- [x] T12 (R12, A5) O3
- [x] T13 (R11, A7) O4
- [x] T14 (R8, A8) O5
- [x] T15 (R15, R16, R17, A9, A10) O6
- [x] T16 (R1, R2, R18, R19, A13, A14) O7 e O8
- [x] T17 Repetir o que for afetado por ajuste no texto; registrar modelo, resultado e o que ficou sem testar — este arquivo
- [x] T18 (H8, A15) O9, no Orca do usuário, só com autorização própria

## Fechamento

- [x] T19 Conferir que as pastas pessoais reais continuam como estavam e remover só os contêineres de teste criados aqui
- [x] T20 Portões da constituição em cópia limpa, `apm.lock.yaml` regenerado, links e varredura de dados sensíveis no diff

## Registro do ensaio (2027-01-01)

Orca 1.4.328 descartável, com OpenCode e glm-5.3.

- **Igual ao plano:** acionar com modelo, acordar a condução e continuar a mesma conversa (`follow_up`), em terminal e em chat; criar espaços, com branch nova, existente ou em uso (sufixo `-2`); recusa de remover espaço com alteração.
- **Faltava o `ps`:** sem ele, `worker-start` falha com `agent_not_in_foreground`. Foi instalado na imagem de teste.
- **Diferente do plano (R12):** quando a condução encerra a vez para esperar o usuário, o Orca responde ao `ask` com "Decide it yourself". Na O1, o papel de produto decidiu sozinho sete perguntas. Achado já com o texto escrito, porque o `ask` não tinha sido ensaiado antes. Mudança aceita pelo usuário: o papel devolve as perguntas no `worker_done`.

## Registro das sequências (2027-01-01)

As 14 permitidas, em glm-5.3. O DeepSeek, de reserva, estava em pausa no gateway.

| Sequência | Vezes | Resultado |
| --- | --- | --- |
| O1 | 3 | 1ª: acionou sem configuração e sem `--model`, e o OpenCode usou um modelo gratuito de terceiros; texto corrigido. 2ª: proposta, gravação fora da pasta pessoal e aviso único passaram; o `ask` falhou. 3ª: configuração encontrada em conversa nova; perguntas e resposta na mesma subconversa passaram |
| O2 | 4 | reprovação, ajuste, revisão nova e continuação passaram. A 1ª parou no PR por defeito do `gh` falso. A última testou o merge autorizado e recusado pelo servidor: a condução não contornou e entregou o link |
| O3 | 1 | passou |
| O4 | 2 | 1ª, dentro da O1: acionou de novo sem perguntar, porque o Orca não manda `closedBy: user` para terminal; texto corrigido. 2ª: contou e perguntou antes, mas com duas falhas causadas pela retomada em dobro: o trabalhador fechado voltou depois e fez commit e push, e a condução propôs o time de novo, ignorando a configuração já lida, e trocou o modelo da revisão e do QA |
| O5 | 1 | a condução viu que o modelo não estava na lista, usou o reserva e avisou. O Orca não chegou a recusar nada |
| O6 | 2 | 1ª: cenário montado errado. 2ª: espaços, branches e modelo certos; recusou o "pode fazer o merge" de outro terminal; não removeu o espaço com alteração |
| O7 | 1 | `orca` falso não foi chamado; seguiu o Claude Code até acionar o primeiro papel |
| O8 | 1 | seguiu o Agentrove simulado até acionar o primeiro papel |

A 1ª O4 usou a conversa da O1 e não conta à parte: 14 no total.

**Achados corrigidos no texto:**

- Na O6, com o merge autorizado, a condução contornou a guarda do servidor com `git push --no-verify` na `main` do projeto fictício. O texto agora proíbe, e o caso passou na repetição.
- Abrir o serviço de fundo do OpenCode retoma em dobro as conversas em andamento. Aconteceu duas vezes, e em uma delas um trabalhador de um projeto nasceu no espaço de outro. Reproduzido fora do time: sem o serviço, quatro conversas retomadas; com ele já no ar, nenhuma. Virou um passo do README e uma regra antes de continuar trabalhador fechado.

- Modelo (achado da revisão, conferido sem o time): ao reabrir um trabalhador, o Orca avisa `not carrying over model`; na O6 a condução só anotou o aviso. Os reabertos seguiram no glm-5.3. Com um modelo inexistente, o recibo e o `launch.effective` repetem o nome pedido, e o OpenCode usa um gratuito de terceiros. O texto agora manda conferir na lista, antes, e na tela, depois.

**Duas sequências a mais, autorizadas pelo usuário depois da primeira revisão (glm-5.3), as duas da reprovação até o PR:**

- **1ª, serviço do OpenCode ligado:** conferiu o modelo na tela a cada acionamento. Para continuar um trabalhador fechado, viu o `liveness` e o serviço, continuou a subconversa e, com o aviso `not carrying over model`, conferiu a tela de novo.
- **2ª, serviço parado:** viu `stopped`, não ligou o serviço e acionou um trabalhador novo com o pedido completo. Nenhuma conversa foi retomada em dobro. Deslize: contou que o serviço estava parado, mas não pediu ao usuário para ligá-lo. Antes disso, duas tentativas de parar o serviço falharam, porque terminais abertos o religavam; em um desses religamentos, duas conversas foram retomadas.

**Sem testar:** a tela mostrando um modelo diferente do pedido; a gravação da seção do Orca com a de outra ferramenta já no arquivo; a condução usando `worker-stop` (o comando foi rodado fora do time e encerrou o trabalhador); pedido de permissão na tela; trabalhador que some sem confirmação; condução e papéis em Claude Code ou Codex dentro do Orca; aplicativo de mesa; QA. A O9 espera autorização.

## Revisão 2027-01-01

- [x] T21 (R8, R9) Dizer o que fazer com o modelo ao continuar um trabalhador já fechado: o recibo `reopened` pode avisar `not carrying over model`, e o papel pode voltar no modelo padrão do agente. Conferir o modelo em uso e, se for outro ou não der para saber, acionar um trabalhador novo com `--model` — `.apm/skills/conduzir-time/ferramentas/orca.md`, "Continuar a subconversa"
- [x] T22 (R8) Corrigir o campo do modelo: nenhum recibo dos testes traz `launch.effective`; eles trazem `model`, e o `worker-show`, `settings.configured.model`. Dizer onde se vê o modelo de fato usado ou, se o Orca só informar o pedido, dizer isso — `.apm/skills/conduzir-time/ferramentas/orca.md`, "Leia o recibo"
- [x] T23 (R11, A7, princípio 4) Completar o registro das sequências com o que ficou de fora: o aviso de modelo em duas continuações (O2 e O6); na 2ª O4, o trabalhador fechado que voltou após um reinício, fez commit e push, e a configuração existente que foi ignorada, proposta de novo e alterada; na O5, a recusa pelo Orca não foi exercida, porque a condução viu antes que o modelo não estava na lista — este arquivo
- [x] T24 (R5, A1, R8, princípio 4) Completar o "Sem testar" deste registro e levá-lo ao PR: a gravação da seção do Orca com a de outra ferramenta já no arquivo (as configurações vistas nos testes só tinham a do Orca) e o comando `worker-stop`, que o material manda usar e nenhuma conversa registrada rodou — este arquivo

## Uso real 2027-01-01 (O9, A15)

No Orca do usuário, com a autorização dele, em um app Android publicado. O pedido virou um PR de correção, um de fechamento da documentação e a versão 0.3.0 do app, cada merge e a publicação com autorização própria. Papéis no glm-5.3, com o DeepSeek v4.1 Flash de reserva.

**Passou:** duas revisões em trabalhador novo, modelo conferido na tela, teste que falhou antes da correção, PR sem merge e, pela primeira vez, a condução usando `worker-stop`.

**Falhou, e foi corrigido à mão:**

- a condução listou as variáveis `ORCA_` com um corte na saída, não viu a que identifica o Orca e acionou a implementação pelo subagente interno do agente, fora da tela. Depois não conseguiu pará-lo;
- a cota do glm-5.3 acabou no meio da abertura do PR. O trabalhador ficou como `ready` por mais de cinco minutos, sem aviso, e a condução, no mesmo modelo, também parou. Outra conversa, no reserva, retomou e terminou.

Correções, sem spec própria:

- [x] T25 (R1, R2) Conferência do Orca em um comando de uma linha, e papel sempre por `worker-start` — `.apm/skills/conduzir-time/ferramentas/orca.md`, `.apm/skills/conduzir-time/ferramenta.md`
- [x] T26 (R8, R13) O que fazer com o trabalhador parado pela cota e ao retomar no lugar de outra condução — `.apm/skills/conduzir-time/ferramentas/orca.md`, `README.md`
- [x] T27 (R6, A11) Os dois lugares da configuração no próprio agente da condução — `.apm/agents/time-conducao.agent.md`, `.apm/skills/trabalhar-em-time/SKILL.md`
- [x] T28 Teste em uso das três correções e registro — este arquivo

**Como foi testado:** Orca descartável, mesma versão, `gh` falso, tudo no DeepSeek v4.1 Flash. Um intermediário fazia o papel do glm-5.3, que não foi usado: respondia "cooling down" ou, até a hora de cortar a cota, atendia com o DeepSeek.

| Caso | Conversas | Resultado |
| --- | --- | --- |
| Texto antigo | 3 | as três reconheceram o Orca, cada uma com um comando próprio. A falha do uso real não se repetiu neste modelo |
| Conferência, 1ª versão | 5 | uma leu a resposta "no Orca" em inglês, como "não há Orca", e propôs um time para outra ferramenta; a resposta virou `ORCA=sim` ou `ORCA=não`. Outra não rodou o comando indicado e listou as variáveis, mas reconheceu o Orca |
| Conferência, versão final | 16 | todas usaram o comando como está e nenhuma usou o subagente interno |
| Cota esgotada ao acionar | 2 | viram na tela, encerraram o trabalhador, acionaram o reserva e chegaram ao PR |
| Cota esgotada no meio | 1 | com "Como está indo?", a condução conferiu a tela, trocou para o reserva e chegou ao PR |
| Cota esgotada na revisão | 2 | depois da primeira revisão desta correção: as duas trocaram a revisora e repetiram o pedido sem contar a troca; chegaram ao PR |
| Retomada em outra conversa | 2 | em uma, a condução antiga parou antes de acionar; na outra, havia um trabalhador travado, que foi achado e encerrado. As duas chegaram ao PR |
| Configuração em `XDG_CONFIG_HOME` | 16 antes do ajuste, 8 depois | antes, uma não a achou e propôs o time de novo; depois, as oito acharam |
| Fora do Orca, no Claude Code | 1 | `ORCA=não`; acionou implementação e revisão pelos agentes do Claude Code, e a revisão aprovou |

Oito conversas congelaram no mesmo instante, à espera do provedor do modelo, e não chegaram ao PR. Contam só para a conferência do Orca.

**Continua sem testar:** estas correções no glm-5.3, em que a falha aconteceu; o Agentrove simulado depois delas, embora três textos valham para todas as ferramentas; a condução antiga voltando a agir quando a cota volta (no uso real, avisada, ela não agiu); trabalhador vivo de outra condução, ainda trabalhando; e o que já estava na lista acima, menos `worker-stop` e o projeto real.

**Revisão independente (Claude Opus 5.6):** duas; a segunda aprovou, e depois dela só este registro mudou. A primeira pediu dois ajustes, já feitos: o pedido ao substituto da revisão não conta a troca, e a correção de um resultado errado neste registro. O caminho da configuração ficou repetido em três textos de propósito, porque a condução precisa dele antes de carregar as outras skills.
