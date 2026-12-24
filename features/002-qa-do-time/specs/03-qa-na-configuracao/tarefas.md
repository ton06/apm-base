# Tarefas da spec 03: QA na configuração

- Plano: [plan.md](plan.md)

Formato: `- [ ] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

O teste de cada comportamento é um caso em sessão nova, montado como na seção "Teste em uso" do plano. Projeto, pasta pessoal e simulador ficam em pasta temporária e não entram no commit.

## Preparação

- [ ] T01 Projeto de exemplo, cópia com o pacote de `46ffbb9`, pastas pessoais por caso e Agentrove simulado — pasta temporária
- [ ] T02 Trava de segurança: sessão só de leitura vê a pasta temporária e a persona do simulador; guardar cópia do `time.md` real e da lista de personas reais, para comparar no fim — pasta temporária
- [ ] T03 (A1 a A14) Teste: escrever o pedido, o estado inicial e a conferência de cada caso — pasta temporária
- [ ] T04 (A1, A5, A11) Teste: rodar com o pacote de `46ffbb9` e anotar o "antes" — este arquivo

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

- [ ] T11 (R4, R5, A5) Time de cinco papéis e pedido de trabalho, três vezes
- [ ] T12 Só se T11 falhar: acrescentar "ou faltar nela algum papel" à condição da proposta, avisando a condução por causa da spec 02, e repetir T11 — `.apm/skills/conduzir-time/SKILL.md`
- [ ] T13 (R1, R2, R10, A1, A2, A3) Time novo, aceite e fornecedor único
- [ ] T14 (R3, A4) QA no fornecedor da implementação, por escolha e pelo uso do reserva
- [ ] T15 (R4, R6, R10, A6) Aceite do papel que faltava: `diff` só com linhas do QA e cinco personas idênticas
- [ ] T16 (R5, R7, A7, A8, A9) QA configurado em outra ferramenta, atualização das personas e troca de um modelo
- [ ] T17 (R8, A10) Autorização de merge sem proposta; usar um PR simulado, sem remoto real
- [ ] T18 (R9, R11, A11, A12) Recusa, acionamento sem persona e retomada em outra conversa
- [ ] T19 (R12, R5, R10, A13, A14) Alice alheia e personas de cinco papéis sem configuração
- [ ] T20 Repetir os casos afetados por ajuste no texto e registrar modelo, ferramenta, resultado e o que ficou sem testar — este arquivo

## Fechamento

- [ ] T21 Conferir que o `time.md` real e as personas reais não mudaram
- [ ] T22 Portões da constituição: `apm install`, `apm compile` e `apm install` em projeto limpo, `apm audit`, links e varredura de dados sensíveis no diff
