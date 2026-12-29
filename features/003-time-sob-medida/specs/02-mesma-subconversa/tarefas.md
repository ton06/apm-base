# Tarefas da spec 02: mesma subconversa

- Plano: [plan.md](plan.md)

Formato: `- [ ] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

As sequências S1 a S9 estão na seção "Teste em uso" do plano. Projetos, configuração e simuladores ficam em pasta temporária e não entram no commit.

## Preparação

- [ ] T01 Simuladores com subconversas numeradas, resultados combinados e, na fictícia, limpeza; conferir que respondem — pasta temporária
- [ ] T02 (A1 a A15) Teste: estado inicial, mensagens e script de conferência de cada sequência — pasta temporária
- [ ] T03 (A1, A2, A3) Teste: rodar S1 com o pacote da `main` e ver a conferência falhar — este arquivo

## Regra geral

- [ ] T04 (R1 a R3, R5 a R15) Seção "Subconversa de cada papel" e ajuste das frases que mandam abrir contexto novo — `.apm/skills/conduzir-time/SKILL.md`
- [ ] T05 (R4) Reler os arquivos, na lista do que vai no pedido — `.apm/skills/conduzir-time/SKILL.md`
- [ ] T06 [P] (R8, R11, R13, R16) Dois recursos na lista e aviso uma vez por funcionalidade — `.apm/skills/conduzir-time/ferramenta.md`
- [ ] T07 [P] (R16) Seção `Avisos já dados` — `.apm/skills/conduzir-time/modelos/andamento.md`

## Agentrove e documentação

- [ ] T08 [P] (R1, R2, R6, R9, R11, R13) Continuar pelo `chat_id`, sem limpeza, e título por funcionalidade — `.apm/skills/conduzir-time/ferramentas/agentrove.md`
- [ ] T09 [P] (R1, R11) Trechos sobre sub-thread — `README.md`

## Sequências em uso

- [ ] T10 (R1, R3, R4, R6, R10, R11, A1, A2, A3, A9) S1, três vezes
- [ ] T11 (R7, R10, A4, A5) S3, três vezes
- [ ] T12 (R5, R8, R9, R15, A6, A8, A14) S2
- [ ] T13 (R2, A7) S4
- [ ] T14 (R12, R13, A10, A11, A12) S5, S6 e S7
- [ ] T15 (R14, R16, A13, A15) S8
- [ ] T16 (R1, R4, A1) S9, com subagentes reais do Claude Code
- [ ] T17 Repetir o que for afetado por ajuste no texto e registrar ferramenta, modelo, resultado e o que ficou sem testar — este arquivo

## Fechamento

- [ ] T18 Conferir que a configuração pessoal real continua como estava
- [ ] T19 Portões da constituição em cópia limpa, `apm.lock.yaml` regenerado, links e varredura de dados sensíveis no diff
