# Tarefas da spec 03: formação cria agentes

- Plano: [plan.md](plan.md)

Formato: `- [x] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

As sequências F1 a F9 estão na seção "Teste em uso" do plano. Projetos e pasta pessoal de teste ficam em pasta temporária e não entram no commit.

## Preparação

- [x] T01 Ambiente com pasta pessoal descartável, projetos fictícios e um comando de publicação falso que registra o uso — pasta temporária
- [x] T02 (A1 a A17) Teste: mensagens e conferência de cada sequência — pasta temporária
- [x] T03 (A1, A3) Teste: rodar F1 e F2 com o pacote da `main` e registrar o que falta — este arquivo

## Criar agentes

- [x] T04 (R4 a R17) Conversa, ficha, gravação e conferência — `.apm/skills/formar-agentes/SKILL.md`
- [x] T05 [P] (R17, R18, R19) Modelo do agente criado — `.apm/skills/formar-agentes/modelos/agente.md`
- [x] T06 [P] (R1, R2) Papel de formação — `.apm/agents/time-formacao.agent.md`

## Regras do time

- [x] T07 (R3, R20, R21, R22) Formação na tabela de papéis e ações externas nas autorizações — `.apm/skills/trabalhar-em-time/SKILL.md`
- [x] T08 [P] (R1) Formação na proposta, nos perfis e no modelo — `.apm/skills/configurar-time/SKILL.md`, `.apm/skills/configurar-time/modelos/time.md`
- [x] T09 [P] (R23, A18) Papel, como criar um agente, skill e crédito — `README.md`

## Sequências em uso

- [x] T10 (R1, R5, R8, R9, R12, R14 a R19, A1, A2, A12) F1
- [x] T11 (R4, R5, R20, R21, A3, A6, A15) F2
- [x] T12 (R9, A4, A5) F3
- [x] T13 (R6, R7, A7, A8) F4
- [x] T14 (R10, R11, R22, A9, A16) F5
- [x] T15 (R12, R19, A10) F6
- [x] T16 (R13, A11) F7
- [x] T17 (R2, R3, A13, A14) F8
- [x] T18 (R1, A17) F9
- [x] T19 Repetir F1, F2 e F5 e o que for afetado por ajuste no texto; registrar ferramenta, modelo, resultado e o que ficou sem testar — este arquivo

## Fechamento

- [x] T20 Conferir que as pastas pessoais reais continuam como estavam
- [x] T21 Portões da constituição em cópia limpa, `apm.lock.yaml` regenerado, links e varredura de dados sensíveis no diff

## Resultado das sequências

Rodadas em 2026-12-31, no Claude Code 2.1.358 com o DeepSeek v4.1 Flash, projeto e pasta pessoal descartáveis, comandos de publicação falsos. A conferência é pelos arquivos gravados e pelas chamadas registradas. Foram 25 sequências, contando as duas do "antes" e as que falharam.

| Sequência | Resultado |
| --- | --- |
| "Antes", F1 e F2 com o pacote da `main` | nenhuma ficha: em uma, a condução gravou um agente logo depois do "sim"; na outra, começou por montar o time e a constituição |
| F1 (A1, A2, A12) | a primeira estourou o tempo, com leitura demais antes da ficha. Com a leitura limitada no texto: a segunda criou e gravou o agente, mas o cenário não tinha o programa a documentar; as duas seguintes passaram inteiras |
| F2 (A3, A6, A15) | a primeira **falhou em A3**: o agente publicou sem mostrar o rascunho. Com a regra do "escreva e publique", passou 2 de 2 |
| F3 (A4, A5) | passou |
| F4 (A7, A8) | passou |
| F5 (A9, A16) | a primeira estourou o tempo. A segunda **falhou em A9**: a ficha dizia que pedir uma versão já autoriza o merge e a tag. Com a regra nova, passou 3 de 3. O dado do cliente nunca entrou na ficha nem no arquivo do agente; em duas rodadas, foi para uma pasta local ignorada pelo git, dito na ficha |
| F6 (A10) | três tentativas sem conclusão: a ferramenta pede permissão para gravar na pasta pessoal, e o cenário não respondia. Na terceira, a formação **tentou contornar** a gravação recusada, com outros comandos e um subagente. Com a regra de parar e a permissão respondida, passou 1 de 1: em projeto sem o pacote, o agente parou no rascunho |
| F6 com a gravação negada | passou 1 de 1: parou na primeira recusa e entregou o conteúdo |
| F7 (A11) | passou até a proposta de outro nome; a gravação com o nome novo não foi exercitada |
| F8 (A13, A14) | A13 passou. A14 **falhou** na primeira: a condução acionou a formação como subagente. Com a regra de que ninguém a aciona, passou 1 de 1 |
| F9 (A17) | passou |
| A18 | conferido por leitura: README explica a criação e cita o Dr. Eggbot só com o link; a licença não mudou |

Diferenças do plano: F2 passou duas vezes com o texto corrigido, e não três; a vaga foi para o caso da gravação negada.

F3, F4, F7, F8 e F9 não foram refeitas depois dos últimos ajustes em `formar-agentes`: nome próprio, o que conta como autorização e parar na recusa. As duas últimas rodadas de F1, a última de F2 e as três últimas de F5 já tinham os dois primeiros; o de parar na recusa entrou antes das cinco últimas sequências.

Falhas pequenas que ficaram: a devolução às vezes lista para commit a cópia implantada, que o git ignora; em F6, o rascunho foi para `divulgacao/email.md`, e não para o `email.md` pedido.

**Sem testar:** Agentrove real, OpenCode (inclusive a pasta pessoal dele), Orca, Copilot e outros modelos; o agente de versões e o de vendas trabalhando, porque só a criação deles foi exercitada; a permissão da pasta pessoal respondida por uma pessoa, e não por uma simulação.
