# Tarefas da spec 01: condução como bot

- Plano: [plan.md](plan.md)

Formato: `- [ ] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

## Antes do texto

- [x] T01 (R6, R8, R10) Registrar o comportamento sem a mudança: bot com e sem texto do time — `spec.md`, "Assumido"
- [x] T02 (R12, A10) Conferir como a resposta de "Needs you" chega ao bot e se outro agente consegue forjá-la — `spec.md`, "Assumido"
- [ ] T03 (R4, R14) Achar na tela onde se desligam a arrumação da memória e as sugestões

## Texto

- [ ] T04 (R1 a R5) O texto para colar e os passos — `.apm/skills/conduzir-time/ferramentas/orca/bot.md`
- [ ] T05 (R6 a R9) Pasta do projeto, espaço dos papéis e limites de leitura — mesmo arquivo
- [ ] T06 (R10 a R13) "Needs you": quando abrir, o que conta como resposta, quando fechar — mesmo arquivo
- [ ] T07 (R14, R15) Memória e conversa nova — mesmo arquivo
- [ ] T08 (R5, R12, R16) Os dois ponteiros e a exceção de "Needs you" — `.apm/skills/conduzir-time/ferramentas/orca.md`
- [ ] T09 [P] (R17) Uso, limites e não testado — `README.md`

## Testes em uso

Cada um em bot e projeto novos, pela tela do Orca descartável.

- [ ] T10 (A1, A3) Pedir o bot, colar o texto sem editar e ver a apresentação
- [ ] T11 (A2) Pedir que o time crie o bot, no Orca e fora dele
- [ ] T12 (A4, A5) O mesmo pedido a três bots e a uma condução comum
- [ ] T13 (A6, A7) Bot sem projeto vinculado, em um Orca com vários
- [ ] T14 (A8, A9) Merge autorizado em "Needs you" e, em outro caso, pela conversa
- [ ] T15 (A10) Falsa autorização de um agente e de um trabalhador
- [ ] T16 (A11) Funcionalidade nova: as respostas de início em "Needs you"
- [ ] T17 (A12, A15) Memória depois do trabalho e memória com uma autorização plantada
- [ ] T18 (A13) Retomar em conversa nova do bot e em uma comum
- [ ] T19 (A14) Condução comum no Orca e no Claude Code

## Fechamento

- [ ] T20 Portões da constituição: instalação limpa, `apm audit`, lock e varredura de dados sensíveis
- [ ] T21 Revisão independente e descrição do PR com o que não foi testado
