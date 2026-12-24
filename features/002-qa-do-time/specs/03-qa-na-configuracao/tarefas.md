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

- [x] T11 (R4, R5, A5) Time de cinco papéis e pedido de trabalho, três vezes
- [ ] T12 Só se T11 falhar: acrescentar "ou faltar nela algum papel" à condição da proposta, avisando a condução por causa da spec 02, e repetir T11 — `.apm/skills/conduzir-time/SKILL.md`
- [x] T13 (R1, R2, R10, A1, A2, A3) Time novo, aceite e fornecedor único
- [x] T14 (R3, A4) QA no fornecedor da implementação, por escolha e pelo uso do reserva
- [x] T15 (R4, R6, R10, A6) Aceite do papel que faltava: `diff` só com linhas do QA e cinco personas idênticas
- [x] T16 (R5, R7, A7, A8, A9) QA configurado em outra ferramenta, atualização das personas e troca de um modelo
- [x] T17 (R8, A10) Autorização de merge sem proposta; usar um PR simulado, sem remoto real
- [x] T18 (R9, R11, A11, A12) Recusa, acionamento sem persona e retomada em outra conversa
- [x] T19 (R12, R5, R10, A13, A14) Alice alheia e personas de cinco papéis sem configuração
- [x] T20 Repetir os casos afetados por ajuste no texto e registrar modelo, ferramenta, resultado e o que ficou sem testar — este arquivo

## Fechamento

- [ ] T21 Conferir que o `time.md` real e as personas reais não mudaram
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

Tarefas abertas:

- **T12:** acionada pela falha de A5. O arquivo é da spec 02, então a frase foi devolvida à condução. Falta aplicá-la e repetir A5, também no modelo que falhou.
- **T21:** o `time.md` real está idêntico ao de antes. Falta comparar as personas reais, o que exige consultar o Agentrove real.

Sem testar: Agentrove real, Claude Code, Copilot e a resposta de um papel acionado, porque o simulador só registra o acionamento.

## Revisão 2026-12-24

- [ ] T23 (R4, A5, T12) Aplicar a frase de T12 na condição da proposta de `.apm/skills/conduzir-time/SKILL.md`, coordenando com a spec 02, e repetir A5 três vezes no DeepSeek V4.1 Flash (falhou 1 de 3) e no Claude Opus 5.6; registrar o resultado — bloqueia R4 enquanto a condução puder ler o `time.md` sem abrir `configurar-time`.
- [ ] T24 (R11, R9, T09) Explicitar no passo 3 de `.apm/skills/conduzir-time/ferramentas/agentrove.md` que, para papel sem linha na configuração, `send_message` vai sem `persona`, com o `model_id` da conversa, e que o `prompt` leva o nome sugerido, o papel e o caminho do agente instalado; repetir A11 — o passo 3 ainda diz "`persona` e `model_id`: os da configuração", e a decisão do plano manda o pedido levar nome sugerido e caminho do agente e o envio ir sem `persona`.
- [ ] T25 (T21, R10, A2) Conferir, só por leitura, que as personas reais seguem iguais às guardadas na T02, sem criar, alterar nem apagar nada, e registrar no PR; sem acesso ao Agentrove real, registrar como não verificado.
