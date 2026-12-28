# Tarefas da spec 01: núcleo sem ferramenta

- Plano: [plan.md](plan.md)

Formato: `- [ ] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

O teste de cada comportamento é um caso em sessão nova, montado como na seção "Teste em uso" do plano. Projetos, pasta pessoal e simuladores ficam em pasta temporária e não entram no commit.

## Preparação

- [ ] T01 Projetos de exemplo com o pacote atual e com o de `5986e10`, Agentrove simulado e ferramenta fictícia — pasta temporária
- [ ] T02 Confirmar como isolar a pasta pessoal no Claude Code e rodar a trava de segurança; guardar a situação do `time.md` real, para comparar no fim — pasta temporária
- [ ] T03 (A2 a A7, A9 a A11) Teste: escrever o pedido, o estado inicial e a conferência de cada caso — pasta temporária
- [ ] T04 (A1, A8) Teste: escrever a conferência do texto e vê-la falhar no pacote atual — pasta temporária
- [ ] T05 (A2, A3, A4, A9) Teste: rodar com o pacote de `5986e10` e anotar o "antes" — este arquivo

## A lista e os caminhos alternativos

- [ ] T06 (R1, R2, R3, R4, R7, R9) Os seis itens com o caminho alternativo, o aviso na primeira vez, a precedência das regras do time e a seção "Ferramenta sem subagentes" — `.apm/skills/conduzir-time/ferramenta.md`
- [ ] T07 (R6, R8) Como achar o material da ferramenta em uso — `.apm/skills/conduzir-time/ferramenta.md`

## Regras sem nome de ferramenta

- [ ] T08 (R5, R7) Seção 4 aponta para a lista; sai a seção movida — `.apm/skills/conduzir-time/SKILL.md`
- [ ] T09 [P] (R5, R11) Trocar o parágrafo do Agentrove e as menções a persona — `.apm/skills/configurar-time/SKILL.md`
- [ ] T10 [P] (R5) Corrigir para onde aponta a exceção da condução — `.apm/skills/trabalhar-em-time/SKILL.md`
- [ ] T11 [P] (R6, R10) Abertura com os recursos que identificam a ferramenta e link da seção movida — `.apm/skills/conduzir-time/ferramentas/agentrove.md`

## Casos em uso

- [ ] T12 (R1, R2, R5, A1, A8) Conferência do texto passa
- [ ] T13 (R7, R10, A2) Claude Code com o time configurado, três vezes
- [ ] T14 (R6, R10, A3) Agentrove simulado, três vezes
- [ ] T15 (R6, R8, A9) Ferramenta fictícia, três vezes
- [ ] T16 (R2, R3, R4, A4, A5, A7) Sem subagentes, sem escolha de modelo e papel que precisa de decisão
- [ ] T17 (R2, R11, A6, A11) Sem lista de modelos e configuração da versão 0.4.0 intacta
- [ ] T18 (R9, A10) Material que dispensa autorização, com PR simulado e sem remoto real
- [ ] T19 Repetir os casos afetados por ajuste no texto e registrar ferramenta, modelo, resultado e o que ficou sem testar — este arquivo

## Fechamento

- [ ] T20 Conferir que o `time.md` real continua como estava
- [ ] T21 Portões da constituição: `apm install`, `apm compile` e `apm install` em projeto limpo, `apm audit`, links e varredura de dados sensíveis no diff
