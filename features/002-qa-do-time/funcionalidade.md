# Funcionalidade 002: QA do time

- Repositório canônico: apm-base
- Status: concluída
- Criada em: 2026-12-24

## Problema

O ciclo do time termina no merge. A revisão lê o diff, roda os testes no terminal e devolve; ninguém exerce a funcionalidade pela tela, como quem usa. A falha de comportamento — a tela que não carrega, o passo que trava onde o teste não olha — só aparece quando o próprio usuário abre o que foi entregue, quando o andamento já diz "pronta".

No pacote não existem papel nem skill de QA de tela. Quem quer esse teste antes de usar precisa fazê-lo sozinho, depois da entrega.

Sem mudança, toda entrega publicada continua chegando sem ter sido exercida pelo lado de quem usa, e a falha de comportamento continua nascendo no colo do usuário.

## Quem usa

- **Quem recebe a entrega:** pediu a funcionalidade ao time e quer usá-la sabendo que o que foi publicado funcionou pela tela.
- **Quem tem projeto com interface:** tem tela e uma ferramenta de automação no ambiente para exercitá-la — é onde o QA tem o que fazer.
- **Quem usa o pacote nos próprios repositórios:** monta o time pela configuração guiada e quer o QA entrando junto com os cinco papéis atuais, sem montar persona à mão.

## Papel

| Papel | O que faz | Nome sugerido |
| --- | --- | --- |
| QA | Exerce, pela tela, o que foi publicado, seguindo a spec; registra o que achou; não corrige | Alice |

O papel é fixo; o nome e o modelo são escolha de quem usa.

## Histórias de usuário

- **H1** (prioridade 1): como usuário, quero que depois do merge do PR e do fim da publicação um papel do time exerça pela tela o que a spec promete, para descobrir a falha antes de eu usar.
- **H2** (prioridade 1): como usuário, quero que quem fez o merge acompanhe a publicação até o fim e só então acione o QA, para o trabalho do QA recair sobre o que está no ar, e não sobre uma branch.
- **H3** (prioridade 1): como usuário, com a publicação no ar mas sem tela ou sem ferramenta para exercitá-la, quero ser avisado antes de a etapa ser pulada, para me manifestar antes de a entrega se fechar sem esse teste.
- **H4** (prioridade 1): como usuário, quero que a falha que o QA encontrar depois do merge vire bug registrado, sem reabrir a spec, para o histórico da spec ficar fiel ao que passou e a correção seguir por conta própria.
- **H5** (prioridade 2): como usuário, em projeto sem runner de deploy, quero apenas o registro da etapa pulada, sem pergunta, para o ciclo não parar por algo que no meu ambiente sempre vai faltar.
- **H6** (prioridade 2): como usuário, ao configurar o time, quero o QA proposto com nome, modelo e reserva como os outros papéis, para o time nascer já com o teste pela tela.

## Regras do QA

- O QA é papel do time: acionado pela condução, com linha na configuração guiada e persona no Agentrove, como os cinco atuais.
- O QA só roda sobre o publicado: depois do merge do PR e do fim do workflow de deploy. Nunca antes da revisão.
- Quem fez o merge acompanha a publicação — no ciclo atual, sempre a condução — e o QA é acionado quando ela termina.
- Sem tela ou sem ferramenta de automação no ambiente: a etapa é pulada, a condução avisa o usuário antes de pular, e o QA não instala ferramenta por conta própria.
- Sem runner de deploy: o QA não é executado, e a condução apenas registra, no relatório, que a etapa foi pulada.
- Falha encontrada depois do merge vira bug; a spec não é reaberta nem substituída. O QA não corrige: os achados voltam para quem implementou.
- O QA não substitui a revisão: a revisão segue lendo o diff e rodando os testes; o QA cobre o comportamento pela tela. Roda em contexto novo, como a revisão.
- Perfil sugerido: raciocínio forte e bom em código; onde houver mais de um fornecedor, um fornecedor diferente da implementação — a mesma intenção da revisão.
- O pacote não amarra o QA a ferramenta nenhuma: usa a que houver no ambiente e continua funcionando onde não há.

## Critérios de sucesso

- **C1**: toda entrega publicada com tela no ambiente passa pela etapa do QA antes do relatório final.
- **C2**: nenhuma etapa pulada fica em silêncio: com publicação no ar, o aviso vem antes do pulo; sem runner de deploy, o pulo vem escrito no relatório.
- **C3**: falha que o QA encontra depois do merge entra como bug; nenhuma spec é reaberta por causa dela.
- **C4**: ao configurar um time novo, o QA aparece com nome, modelo e reserva sugeridos, no mesmo nível dos cinco atuais; no Agentrove, a persona é criada junto com as demais.
- **C5**: onde não há tela, ferramenta ou runner de deploy, o pacote continua funcionando: o ciclo termina com o pulo registrado, sem erro.

## Fora do escopo

- Papel de pesquisa: removido na sabatina. A skill `pesquisar` continua existindo, e produto e arquitetura seguem pesquisando sozinhos, como hoje.
- Mudança de responsabilidade dos cinco papéis atuais ou do ciclo deles: a revisão continua antes do merge.
- Correção pelo QA: ele registra; a correção do bug vem depois, por quem implementou.
- Instalação de ferramenta de automação pelo QA ou pelo pacote: o que falta no ambiente é assunto do ambiente.
- Publicar ou disparar o deploy: o QA não publica; espera quem fez o merge.
- Mecanismo para quem usa criar papéis arbitrários na hora.
- Personalidade configurável além da condução (exclusiva dela desde a spec 06).
- Conversa em grupo, rotinas agendadas e avatares (fora desde a 001).
- Criação de persona sem aprovação do usuário (regra da 001 mantida).

## Specs

| Spec | Repositório | Status | Depende de | Link |
| --- | --- | --- | --- | --- |
| 01-papel-de-qa (H1, H4) | apm-base | pronta | | [PR #11](https://github.com/ton06/apm-base/pull/11) |
| 02-qa-no-ciclo (H2, H3, H5) | apm-base | pronta | 01 | [PR #12](https://github.com/ton06/apm-base/pull/12) |
| 03-qa-na-configuracao (H6) | apm-base | pronta | 01 | [PR #13](https://github.com/ton06/apm-base/pull/13) |

O que cada spec entrega:

- **01**: o agente `time-qa` e a skill que ele segue, utilizáveis sozinhos: a partir de uma spec e do endereço publicado, exerce a tela, registra cada falha como bug e não corrige. Inclui o papel nas regras comuns do time.
- **02**: a etapa do QA na condução: acompanhar o deploy depois do merge, acionar o QA quando ele termina, avisar antes de pular por falta de tela ou ferramenta, só registrar o pulo sem runner de deploy e levar o resultado ao relatório.
- **03**: o QA na configuração guiada, com nome, modelo e reserva, e a persona no Agentrove. Inclui quem já tem o time configurado com cinco papéis.
