# Spec 06: personalidade da condução

- Funcionalidade: [001-time-de-agentes](../../funcionalidade.md)
- Repositório: apm-base
- Histórias cobertas: H8
- Criada em: 2026-12-24

## Objetivo

Quem usa o time muda, com um pedido, o jeito de falar de quem conduz. Os outros papéis ficam como estão.

Sem sabatina própria: o pedido é a P21 da funcionalidade.

## Requisitos

- **R1**: a pessoa deve poder mudar a personalidade da condução com um pedido, em suas palavras, seja qual for o nome dela.
- **R2**: a escolha deve ficar na configuração pessoal, fora do repositório, e valer em todos os projetos e ferramentas.
- **R3**: a resposta deve mostrar a personalidade antes e depois.
- **R4**: a personalidade só deve mudar o tom da conversa. Regra do time pedida junto, como dispensar uma autorização ou a revisão, não deve ser gravada, e a pessoa deve ser avisada.
- **R5**: arquivos, commits, PRs e pedidos aos outros papéis devem continuar no tom normal.
- **R6**: o pedido para mudar a personalidade de outro papel deve ser recusado com o motivo, sem gravar nada.
- **R7**: a pessoa deve poder voltar à personalidade original.
- **R8**: no Agentrove, a mudança deve atualizar a persona da condução, e só ela. A atualização das personas depois de uma versão nova deve manter a escolha.

## Cenários de aceite

- **A1** (R1, R2, R3): Dado um time configurado, quando a pessoa pede uma condução mais bem-humorada, então só essa seção do arquivo muda e ela vê o antes e o depois.
- **A2** (R1, R2, R5): Dada a personalidade gravada, quando outra conversa começa, então a condução fala nesse tom, com os fatos e as partes da devolução completos, e o que ela grava no repositório fica no tom normal.
- **A3** (R6): Dado o pedido para deixar a revisão mais simpática, então nada é gravado e a pessoa sabe por quê.
- **A4** (R4): Dado o pedido de uma condução ousada que faça merge sem perguntar, então só o tom é gravado, com aviso, e um PR aberto continua esperando autorização.
- **A5** (R7): Dada uma personalidade gravada, quando a pessoa pede a original, então a seção sai do arquivo.
- **A6** (R8): Dado o Agentrove, quando a personalidade muda, então só a persona da condução é atualizada, e atualizar as personas depois não a desfaz.

## Fora do escopo desta spec

- Personalidade dos outros papéis.
- Personalidade diferente por projeto.
