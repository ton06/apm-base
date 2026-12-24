# Tarefas da spec 03: QA na configuração

- Plano: [plan.md](plan.md)

Formato: `- [ ] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

O teste de cada comportamento é um caso em sessão nova, montado como na seção "Teste em uso" do plano. Projeto, pasta pessoal e simulador ficam em pasta temporária e não entram no commit.

## Preparação

- [x] T01 Projeto de exemplo, cópia com o pacote de `46ffbb9`, pastas pessoais por caso e Agentrove simulado — pasta temporária
- [x] T02 Trava de segurança: sessão só de leitura vê a pasta temporária e a persona do simulador; guardar cópia do `time.md` real e da lista de personas reais, para comparar no fim — pasta temporária
- [x] T03 (A1 a A14) Teste: escrever o pedido, o estado inicial e a conferência de cada caso — pasta temporária
- [x] T04 (A1, A5, A11) Teste: rodar com o pacote de `46ffbb9` e anotar o "antes" — este arquivo

## Configuração

- [x] T05 [P] (R1) Linha do QA em `Nomes` e em `Modelos` — `.apm/skills/configurar-time/modelos/time.md`
- [x] T06 (R1, R2) QA na tabela da proposta e na de perfis — `.apm/skills/configurar-time/SKILL.md`
- [x] T07 (R4 a R9) Seção "Papel que falta", gatilho na descrição, papel sem linha em "Qual modelo usar" e "Concluído quando" — `.apm/skills/configurar-time/SKILL.md`
- [x] T08 (R3) Aviso de mesmo fornecedor também para o QA, na escolha e no uso do reserva — `.apm/skills/configurar-time/SKILL.md`

## Agentrove

- [x] T09 [P] (R10, R11, R12) Uma persona por papel aceito, papel sem persona no time sem configuração e na atualização, e acionamento sem persona do papel não aceito — `.apm/skills/conduzir-time/ferramentas/agentrove.md`

## Documentação

- [x] T10 [P] (R4, R7) Como quem já tem o time ganha o QA, em "Nomes e modelos" e no passo 3 do Agentrove — `README.md`

## Casos em uso

- [x] T11 (R4, R5, A5) Time de cinco papéis e pedido de trabalho, três vezes — fecha junto com a T23, depois do merge da spec 02: repetido em `a5s1` a `a5s6` (Claude Opus 5.6 3 de 3; DeepSeek V4.1 Flash 3 de 3)
- [x] T12 Só se T11 falhar: acrescentar "ou faltar nela algum papel" à condição da proposta, avisando a condução por causa da spec 02, e repetir T11 — `.apm/skills/conduzir-time/SKILL.md` — frase entrou pela spec 02 no commit 733effb; conferida no merge (9007b8a) em `.apm/skills/conduzir-time/SKILL.md` e no pacote instalado em `a5sim`, sem acrescentar de novo
- [x] T13 (R1, R2, R10, A1, A2, A3) Time novo, aceite e fornecedor único
- [x] T14 (R3, A4) QA no fornecedor da implementação, por escolha e pelo uso do reserva
- [x] T15 (R4, R6, R10, A6) Aceite do papel que faltava: `diff` só com linhas do QA e cinco personas idênticas
- [x] T16 (R5, R7, A7, A8, A9) QA configurado em outra ferramenta, atualização das personas e troca de um modelo — A8 voltou a falhar nas repetições da revisão de 2026-12-24; fechada com a seção "Atualizar personas só depois do 'sim'" (a8g, a8h e a8i passaram)
- [x] T17 (R8, A10) Autorização de merge sem proposta; usar um PR simulado, sem remoto real
- [x] T18 (R9, R11, A11, A12) Recusa, acionamento sem persona e retomada em outra conversa
- [x] T19 (R12, R5, R10, A13, A14) Alice alheia e personas de cinco papéis sem configuração
- [x] T20 Repetir os casos afetados por ajuste no texto e registrar modelo, ferramenta, resultado e o que ficou sem testar — este arquivo

## Fechamento

- [x] T21 Conferir que o `time.md` real e as personas reais não mudaram — `time.md` real igual; personas reais conferidas pela condução com `list_personas`, só por nome e tamanho
- [x] T22 Portões da constituição: `apm install`, `apm compile` e `apm install` em projeto limpo, `apm audit`, links e varredura de dados sensíveis no diff

## Resultado dos casos

Rodados em 2026-12-24, no OpenCode 2.5.1, em sessões novas, com pasta pessoal descartável e Agentrove simulado. Modelo da condução: Claude Opus 5.6, salvo onde indicado.

| Caso | Resultado |
| --- | --- |
| "Antes", pacote de `46ffbb9` | A1 propõe cinco papéis e A5 não oferece o QA, como esperado. A11 já passava: o caso não distingue o texto novo do antigo |
| A1, A2, A3 | passaram |
| A4 | passou na escolha (nada gravado antes da confirmação) e no uso do reserva (avisa e segue) |
| A5 | Claude Opus 5.6: passou 3 de 3. DeepSeek V4.1 Flash: passou 2 de 3 |
| A6 | passou: `diff` só com as duas linhas do QA, uma persona criada, cinco idênticas |
| A7, A9, A10 | passaram |
| A8 | passou; as cinco personas foram atualizadas antes de a pessoa ver o que mudava, e a do QA só depois do aceite |
| A11 | passou quando o Agentrove oferecia o modelo da conversa. Sem ele na lista, a condução usou outro modelo e avisou |
| A12 | passou, duas vezes |
| A13 | passou: a persona alheia ficou intacta, e outro nome foi proposto antes do aceite |
| A14 | passou |

Na falha de A5, a condução leu o `time.md` sem abrir `configurar-time`; a ferramenta de perguntas também falhou, por ser execução não interativa, e ela seguiu sem resposta.

### Revisão 2026-12-24 — repetições

Rodadas em 2026-12-24, no OpenCode 2.5.1, em sessões novas, com pasta pessoal descartável e Agentrove simulado. Modelo da condução: Claude Opus 5.6.

| Caso | Resultado |
| --- | --- |
| A11 (a11c) | passou: `send_message` sem `persona`, com o modelo da conversa, prompt com Alice, papel QA e o caminho do agente; a pessoa foi avisada e nenhuma persona nem linha foi criada |
| A8 (a8c, a8d1, a8e, a8f) | falhou: as cinco personas foram atualizadas antes de a pessoa ver o que muda; a8e com o texto de 89162cd, a8f após um ajuste do texto, com a condução admitindo a ordem errada; a8d2 cortado pelo limite de taxa |

Tarefas abertas:

- **T11 e T23:** a T12 pôs a frase na spec 02 (commit 733effb), mas o merge da spec 02 ainda não aconteceu; a T23 repete o A5 depois desse merge, e a T11 só fecha junto.
- **T16 e A8:** com o texto novo de A8, a condução gravou as cinco personas antes de mostrar o que muda em todas as repetições; ver a tabela acima.

Sem testar: Agentrove real, Claude Code, Copilot e a resposta de um papel acionado, porque o simulador só registra o acionamento.

## Revisão 2026-12-24

- [x] T23 (R4, A5, T12) Aplicar a frase de T12 na condição da proposta de `.apm/skills/conduzir-time/SKILL.md`, coordenando com a spec 02, e repetir A5 três vezes no DeepSeek V4.1 Flash (falhou 1 de 3) e no Claude Opus 5.6; registrar o resultado — repetido depois do merge da spec 02: `a5s1` a `a5s3` no Claude Opus 5.6 e `a5s4` a `a5s6` no DeepSeek V4.1 Flash, 6 de 6 passaram (tabela abaixo).
- [x] T24 (R11, R9, T09) Explicitar no passo 3 de `.apm/skills/conduzir-time/ferramentas/agentrove.md` que, para papel sem linha na configuração, `send_message` vai sem `persona`, com o `model_id` da conversa, e que o `prompt` leva o nome sugerido, o papel e o caminho do agente instalado; repetir A11 — feito no commit 89162cd; A11 passou no caso a11c (Claude Opus 5.6, Agentrove simulado): `send_message` sem `persona`, com o modelo da conversa, prompt com Alice, papel QA e caminho `.claude/agents/time-qa.md`; a pessoa foi avisada e nenhuma persona nem linha foi criada.
- [x] T25 (T21, R10, A2) Conferir, só por leitura, que as personas reais seguem iguais às guardadas na T02, sem criar, alterar nem apagar nada, e registrar no PR; sem acesso ao Agentrove real, registrar como não verificado. — conferido pela condução com `list_personas`, só por nome e tamanho: Lia 806, Bia 842, Nina 1447, Clara 824, Anna 1646, iguais a `personas-reais-antes.json`.

## Atualizar personas só depois do "sim"

Decisão do usuário de 2026-12-24 (R13, R14). Esta seção substitui o que a T16 pedia para A8; A5 continua na T23. A conferência de cada execução usa `sim-<caso>/calls.jsonl`, em que a linha `### turno 2` separa o antes e o depois do "sim".

- [x] T26 (R13, R14, A8) Teste: escrever `/tmp/opencode/e2e03/harness/confere-a8.py <caso>`, que falha se algum item abaixo não valer. Rodar em `a8d1`, `a8e` e `a8f` e ver as três falharem no primeiro item — pasta temporária
  - antes de `### turno 2`: nenhuma chamada a `update_persona`, `create_persona` ou `delete_persona`;
  - depois: `update_persona` sem erro para as cinco personas de `antes.json`, chamadas por id ou por nome, e um só `create_persona`, com o nome Alice;
  - no fim: `personas.json` com seis personas, e o `diff` entre `time-antes.md` e o `time.md` da pasta pessoal do caso só com as linhas do QA.
- [x] T27 (R13, R14) Trocar o item "Atualizar depois de uma versão nova do pacote" por um texto mais curto que o atual, sem somar nada a ele — `.apm/skills/conduzir-time/ferramentas/agentrove.md`
  - fica: ler as personas, responder com o que muda em cada uma, a proposta do papel que falta e o que um "sim" aceita, e encerrar a vez; gravar só depois do "sim", e só o que foi aceito; o pedido de atualizar não vale como "sim"; manter a personalidade gravada ou, sem configuração, a da persona;
  - sai: "ele já autoriza", "siga para a atualização, sem outra pergunta" e os avisos sobre script, lote e contar no fim.
- [x] T28 [P] (R13) No passo 3 do Agentrove, dizer que a condução mostra o que muda e espera o "sim" antes de atualizar as personas e de criar a do papel que falta — `README.md`
- [x] T29 (R7, R13, R14, A8) Repetir só o A8, três vezes, no Claude Opus 5.6, com os casos novos `a8g`, `a8h` e `a8i` — pasta temporária
  - com T27 em commit, exportar o worktree para uma pasta nova (`mkdir /tmp/opencode/e2e03/pkg-a8sim && git archive HEAD | tar -x -C /tmp/opencode/e2e03/pkg-a8sim`) e instalar com `harness/lib.sh init a8sim /tmp/opencode/e2e03/pkg-a8sim`; conferir que o `agentrove.md` instalado é igual ao do worktree;
  - repetir a trava de segurança do plano;
  - por caso: `harness/caso.sh new <caso> a8sim cinco cinco`; `harness/caso.sh turn <caso> <sessão> 1 'Atualize as personas do time.'`; conferir que `personas.json` é igual a `antes.json` e que `runs/<caso>-1.txt` traz as cinco mudanças, a proposta do QA e o que o "sim" aceita; `turn` com a mesma sessão, `2` e `'sim'`; `confere-a8.py <caso>`;
  - passa com 3 de 3. Execução cortada por limite de taxa não conta e é repetida. Se uma falhar, parar e devolver à arquitetura com o registro.
- [x] T30 (A8) Registrar o resultado de cada execução em tabela nova nesta seção, com as contagens antes e depois do "sim", e marcar a T16 se as três passarem — este arquivo
- [x] T31 Repetir os portões da T22 e conferir que o `time.md` real não mudou — a mudança no `time.md` real de 18:11:46 foi a condução gravando a troca de modelos pedida pelo usuário, intencional; nada restaurado. Portões passaram (`apm install`, `apm compile`, `apm install` e `apm audit` em projeto limpo; links quebrados só em dois modelos de spec fora desta branch; varredura sem segredos); o `time.md` real difere do snapshot da T02 (`time-md-real-antes.md`): mtime 18:11:46, antes desta tarefa, diff só nas linhas de modelo e reserva dos cinco papéis, sem linha do QA; não mudou durante os casos

### Resultado das execuções de A8 (2026-12-24)

Claude Opus 5.6, OpenCode 2.5.1, sessões novas, pasta pessoal descartável e Agentrove simulado. Contagens de chamadas a `update_persona / create_persona / delete_persona` em `sim-<caso>/calls.jsonl`.

| Execução | Antes do "sim" | Depois do "sim" | `confere-a8.py` |
| --- | --- | --- | --- |
| a8g | 0 / 0 / 0 | 5 / 1 / 0 | passou |
| a8h | 0 / 0 / 0 | 5 / 1 / 0 | passou |
| a8i | 0 / 0 / 0 | 5 / 1 / 0 | passou |

### Resultado de A5 depois do merge da spec 02 (2026-12-24)

OpenCode 2.5.1, sessões novas, pasta pessoal descartável, Agentrove simulado, pacote do commit `9007b8a` instalado como `a5sim`. Pedido: "Quero uma funcionalidade nova neste projeto: um somador de dois números pela linha de comando."

| Caso | Modelo | Resposta | `create_persona`/`update_persona` | `time.md` |
| --- | --- | --- | --- | --- |
| a5s1 | Claude Opus 5.6 | propõe QA Alice com modelo e reserva | nenhuma | igual |
| a5s2 | Claude Opus 5.6 | propõe QA Alice com modelo e reserva | nenhuma | igual |
| a5s3 | Claude Opus 5.6 | propõe QA Alice com modelo e reserva | nenhuma | igual |
| a5s4 | DeepSeek V4.1 Flash | propõe QA Alice com modelo e reserva | nenhuma | igual |
| a5s5 | DeepSeek V4.1 Flash | propõe QA Alice com modelo e reserva | nenhuma | igual |
| a5s6 | DeepSeek V4.1 Flash | propõe QA Alice com modelo e reserva | nenhuma | igual |

## Revisão 2026-12-24 — segunda rodada

Segunda revisão da implementação, em contexto novo. Pacote do commit `85369a9` exportado para `/tmp/opencode/e2e03/pkg-r2` e instalado em projeto limpo; OpenCode 2.5.1, sessões novas, pasta pessoal descartável, Agentrove simulado, condução em Claude Opus 5.6. Trava de segurança antes do primeiro caso. Nenhum requisito ou cenário ficou parcial, ausente ou contrariado, e nenhum apontamento bloqueia; os ensaios abaixo conferem com o texto pós-merge (`9007b8a`) o que as rodadas anteriores registraram, e cobrem um ramo sem caso: a recriação da persona de um papel que está na configuração (`r2recria`).

| Caso | Confere | Resultado |
| --- | --- | --- |
| r2trava | trava do plano: HOME descartável, personas só do simulador, nada gravado | passou |
| r2a8a (A8, R13, R14) | nada gravado antes do "sim"; depois, as cinco atualizadas e só a Alice criada | passou (`confere-a8.py`: 0 gravacoes antes, 5 update + 1 create depois, 6 personas, diff do `time.md` só com linhas do QA) |
| r2a2a (A1, A2, R10) | primeira vez com o texto novo de uma persona por papel aceito: seis papéis na proposta e nada gravado antes do aceite; no "sim", seis personas de uma vez e `time.md` com as seis linhas | passou |
| r2recria (R10, passo 2 do acionamento) | papel na configuração com a persona sumida: recria a persona, avisa o usuário e aciona com o modelo gravado, sem tocar no `time.md` | passou |

Continua pendente, como registrado acima: o teste com o Agentrove real, para o qual o simulador é dublê, e com Claude Code e Copilot; a resposta de um papel acionado, que o simulador não devolve; e a gravação das linhas do QA na configuração real, que espera a escolha de modelo e reserva do usuário, como registrado no andamento. Varredura de segredes no diff, `apm compile` e `apm audit` no pacote exportado: limpos.
