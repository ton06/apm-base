# Sabatina: constituição do apm-base

- Data de início: 2026-12-23
- Status: concluída

Para aceitar uma recomendação, responda "sim".

O rascunho em `docs/constituicao.md` segue as decisões abaixo. O princípio 5 foi reforçado pela resposta P7 da sabatina do time de agentes: o fluxo não depende de ferramenta.

## Fatos levantados

- O pacote é público, em português do Brasil, com alvos Claude Code e GitHub Copilot.
- Não há CI. Até aqui, cada versão foi conferida à mão: instalação limpa, `apm audit` e sessões novas em projetos de exemplo.

## Decisões

- P1: os seis princípios.
- P2: portões manuais (instalação limpa, `apm audit`, teste em uso descrito no PR e varredura de dados sensíveis); CI fica para outra mudança.
- P3: a lista traz `apm-base` e "infraestrutura (privado)", mas é só informativa: não é portão nem entrave. O pacote é usado em outros repositórios e por outras pessoas.
- P4: só a pessoa mantenedora emenda, por PR com o motivo.

## Rodada 1

❓ **P1** - **Princípios**: estes seis princípios servem como regras inegociáveis do pacote?

1. **Texto próprio:** toda skill, agente e persona é escrita do zero, em português do Brasil. Outros projetos entram só como inspiração, com crédito.
2. **Uma fonte por regra:** a skill define o procedimento; agentes e personas só apontam para ela, sem repetir.
3. **Você decide:** nenhum agente publica, faz merge ou apaga algo sem autorização registrada.
4. **Testado em uso:** toda skill nova ou alterada é exercitada numa sessão nova, em projeto de exemplo, antes do merge.
5. **Portável:** o fluxo funciona sem ferramenta específica. O que depende de uma (como o Agentrove) é opcional e fica isolado.
6. **Nada sensível no git:** nem segredo, nem dado de conexão, nem arquivo implantado pelo APM.

➡ Recomendação: sim, os seis. Eles descrevem o que você já decidiu ou pediu até aqui.

**Resposta:** Seguir a recomendação

---

❓ **P2** - **Portões de qualidade**: o que um PR precisa ter para entrar?

➡ Recomendação: instalação limpa sem erro, `apm audit` sem problemas, o teste do princípio 4 descrito no PR e uma varredura de dados sensíveis. Continua manual; um CI fica para outra mudança.

**Resposta:** Seguir a recomendação

---

❓ **P3** - **Repositórios do sistema**: quais podem receber parte de uma funcionalidade?

➡ Recomendação: listar só o `apm-base`. O repositório que hospeda o Agentrove é privado, então aparece apenas como "infraestrutura (privado)", sem nome nem endereço. O `app-meu-caderno` é consumidor, não parte do pacote.

**Resposta:** Seguir a recomendação, mas isso não deve set portão de nada nem entrave, vou usar em outros repositórios e mesmo outras pessoas podem usar nos repositórios pessoais delas

---

❓ **P4** - **Emendas**: quem pode mudar a constituição, e como?

➡ Recomendação: só você, por um PR que altere o arquivo e explique o motivo.

**Resposta:** Seguir a recomendação
