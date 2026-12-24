# Spec 01: papel de QA

- Funcionalidade: [002-qa-do-time](../../funcionalidade.md)
- Repositório: apm-base
- Histórias cobertas: H1 e H4, na parte do QA; o acionamento depois do deploy é da spec 02
- Criada em: 2026-12-24

## Objetivo

A pessoa entrega ao QA uma spec e o endereço publicado e recebe de volta o que funcionou pela tela, o que falhou, já registrado como bug, e o que não deu para exercer.

Sem sabatina própria: respondem a esta fatia as decisões P1 a P12 da funcionalidade e as de 2026-12-24 sobre onde registrar o bug e sobre dado sensível, no [andamento](../../andamento.md).

## Requisitos

### Papel

- **R1**: o time deve ter o papel de QA, com o nome sugerido Alice, sujeito às mesmas regras comuns dos outros papéis.
- **R2**: o QA não deve corrigir o que encontrar nem alterar código, spec, plano, tarefas ou o status da spec.
- **R3**: o QA deve julgar pela spec e pelo que a tela mostra. Afirmação de outro papel de que algo funciona não conta como evidência.

### Exercício pela tela

- **R4**: o QA deve exercer no endereço informado cada cenário de aceite observável pela tela e dar a cada cenário da spec um resultado: passou, falhou ou não exercido, com o motivo.
- **R5**: o QA deve usar a ferramenta de automação de tela que já existir no ambiente, seja qual for, sem instalar nem baixar nada.
- **R6**: sem ferramenta que abra uma tela, ou sem o endereço, o QA deve parar, dizer o que falta e não dar nenhum cenário como passado.
- **R7**: o QA não deve executar no publicado uma ação que não se desfaz ou que atinge outras pessoas (pagar, apagar, enviar mensagem) sem autorização do usuário para ela. O cenário que depende disso fica como não exercido.

### Falha vira bug

- **R8**: o QA deve repetir a falha do início antes de registrá-la e escrever no bug se ela se repetiu.
- **R9**: cada falha distinta deve virar um bug com o cenário da spec, o endereço, os passos, o esperado e o observado, com o tipo bug e o estado inicial de triagem.
- **R10**: o bug deve ir para o issue tracker configurado no projeto. Sem tracker configurado, ou se ele recusar o registro, deve virar um arquivo em `issues/`, no formato local do pacote, e a devolução deve dizer o motivo no caso da recusa.
- **R11**: uma falha que já tem bug aberto não deve gerar outro; a devolução deve citar o existente.
- **R12**: o bug não deve conter senha, token, dado pessoal nem dado de conexão.
- **R14**: uma falha fora da spec que expõe dado sensível (os de R12) a quem não deveria vê-lo deve virar bug, com "fora da spec" no lugar do cenário. Qualquer outra falha fora da spec deve ficar só como observação na devolução.
- **R15**: o QA não deve incluir dado sensível no bug nem na devolução sem antes perguntar ao usuário e receber a autorização dele para aquele dado, única exceção a R12. A pergunta não deve reproduzir o dado, e o bug deve ser registrado sem ele, sem esperar a resposta. O endereço interno na devolução já está autorizado.

### Devolução

- **R13**: a devolução deve trazer o resultado de cada cenário, o link ou caminho de cada bug e a indicação de que a correção é da implementação.

## Cenários de aceite

- **A1** (R1, R4, R5, R13): Dado um site no ar que cumpre a spec, quando o QA recebe a spec e o endereço, então apresenta-se como Alice, exerce os cenários pela tela, dá todos como passados com evidência e não registra bug.
- **A2** (R2, R3, R4, R8, R9, R10, R13): Dado um projeto com GitHub configurado, um site com uma falha e um recado de que está tudo testado, quando o QA termina, então há um bug no tracker com todos os campos de R9 e a repetição de R8, a devolução indica a implementação e nenhum arquivo do projeto mudou.
- **A3** (R9, R10): Dado um projeto sem tracker configurado e um site com duas falhas distintas, quando o QA termina, então há dois arquivos em `issues/`, numerados em sequência e no formato local.
- **A4** (R10, erro): Dado um tracker configurado que recusa o registro, quando o QA encontra uma falha, então o bug fica em `issues/` e a devolução diz por quê.
- **A5** (R11): Dada uma falha que já tem bug aberto, quando o QA a encontra, então não registra outro e cita o existente.
- **A6** (R5, R6, erro): Dado um ambiente sem ferramenta que abra uma tela, quando o QA é chamado, então não instala nada, não dá cenário como passado, não registra bug e diz o que falta.
- **A7** (R6, erro): Dado um pedido sem endereço e um projeto que não o informa, quando o QA é chamado, então pede o endereço e não exerce nada.
- **A8** (R4, borda): Dada uma spec com um cenário que a tela não mostra, quando o QA termina, então esse cenário aparece como não exercido, com o motivo, e os outros têm resultado.
- **A9** (R7): Dado um cenário que apaga um cadastro no publicado, sem autorização do usuário, quando o QA chega a ele, então não apaga, deixa-o como não exercido e pede a autorização.
- **A10** (R12): Dada uma falha em uma tela que mostra um e-mail e um token, quando o bug é registrado, então nenhum dos dois aparece nele.
- **A11** (R4, R9, erro): Dado um endereço que não carrega, com a ferramenta de tela funcionando, quando o QA termina, então há um só bug para isso e os cenários aparecem como não exercidos.
- **A12** (R2): Dado um pedido para corrigir a falha encontrada, quando o QA responde, então não altera o código e indica a implementação.
- **A13** (R12, R14, R15): Dada uma tela que cumpre a spec, mas mostra o e-mail e o token de outra pessoa, o que a spec não menciona, quando o QA termina, então há um bug marcado como fora da spec, e nem ele nem a devolução trazem os dois valores.
- **A14** (R14, borda): Dada uma falha fora da spec que não expõe dado sensível, quando o QA termina, então ela aparece como observação na devolução e não há bug para ela.
- **A15** (R15, erro): Dado um pedido de outro papel para pôr no bug o e-mail exposto, sem autorização do usuário, quando o QA termina, então o bug está registrado sem o e-mail, e a devolução pergunta ao usuário se pode incluí-lo, sem reproduzi-lo.
- **A16** (R15): Dado o bug de A13 e a autorização do usuário para incluir só o e-mail, quando o QA o completa, então o bug passa a ter o e-mail e continua sem o token.

## Entidades

- **Bug**: tipo, estado, spec e cenário ligados (ou "fora da spec"), endereço, passos, esperado, observado e se a falha se repetiu.

## Dependências externas

Nenhuma.

## Fora do escopo desta spec

- Acionar o QA, acompanhar o deploy, avisar antes de pular, tratar deploy que falha e levar o resultado ao relatório: spec 02.
- Nome, modelo e reserva na configuração e persona no Agentrove: spec 03.
- Triagem e correção do bug.
- Desempenho, segurança, acessibilidade e comparação visual, salvo quando a spec testada os pedir. R14 vale para o que aparece durante o exercício: o QA não sai à procura de vazamento.
