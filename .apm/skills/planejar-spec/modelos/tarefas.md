# Tarefas da spec NN: <nome>

- Plano: [plan.md](plan.md)

Formato: `- [ ] T01 [P] (R1, A1) descrição — caminho/do/arquivo`.
`[P]` marca tarefa paralelizável. Marque `[x]` ao concluir.

## Preparação

- [ ] T01 <ex.: criar a migração da tabela X> — `<caminho>`

## Comportamento: <R1 em poucas palavras>

- [ ] T02 (R1, A1) Teste: <o que o teste verifica> — `<caminho do teste>`
- [ ] T03 (R1) Implementação: <o mínimo para o teste passar> — `<caminho>`

## Dependências externas

- [ ] T04 Dublê de <NN-spec em repositório> conforme `contracts/<nome>` — `<caminho>`
- [ ] T05 Teste de integração real com <NN-spec em repositório> (aguarda a dependência ficar `pronta`)

## Fechamento

- [ ] T06 Rodar a suíte completa e os portões de qualidade da constituição
