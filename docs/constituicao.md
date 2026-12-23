# Constituição do apm-base

- Versão: 1.0.0
- Ratificada em: 2026-12-23
- Última emenda: 2026-12-23

## Princípios

### 1. Texto próprio

Escreva do zero, em português do Brasil, toda skill, agente, instruction e persona. Outros projetos entram só como inspiração, com crédito no README.

Motivo: o pacote é público e não pode carregar a licença de terceiros.

### 2. Uma fonte por regra

Defina cada procedimento em uma única skill. Agentes e personas apontam para ela, sem repetir os passos.

Motivo: regra copiada envelhece em lugares diferentes.

### 3. A decisão é do usuário

Nenhum agente faz merge, publica versão ou apaga algo sem autorização registrada. Uma decisão tomada em nome do usuário aparece escrita como tal.

Motivo: os agentes trabalham sozinhos por longos períodos, e o que não tem volta precisa de dono.

### 4. Testado em uso

Exercite toda skill, agente ou persona nova ou alterada em uma sessão nova, num projeto de exemplo, antes do merge. O PR descreve o teste e o que ficou sem testar.

Motivo: uma instrução só está certa quando um agente a segue.

### 5. Independente de ferramenta

O fluxo funciona no Claude Code e no GitHub Copilot sem nenhum serviço extra. O que depende de uma ferramenta específica é opcional, fica isolado e tem um caminho alternativo.

Vale também para o repositório: o pacote funciona no projeto de qualquer pessoa, sem supor nada sobre os repositórios de quem o mantém.

Motivo: quem usa o pacote escolhe onde rodar, e as ferramentas mudam.

### 6. Nada sensível no git

Não versione segredo, dado de conexão nem arquivo implantado pelo APM. Revise `docs/` e `features/` antes de cada commit.

Motivo: o repositório é público, e apagar depois não desfaz o vazamento.

## Portões de qualidade

O que um PR precisa ter para ser aceito:

- instalação limpa sem erro (`apm install`, `apm compile` e `apm install`);
- `apm audit` sem problemas;
- o teste do princípio 4 descrito no PR;
- varredura de dados sensíveis no diff.

A verificação é manual enquanto não houver CI.

## Repositórios do sistema

| Nome curto | Papel | URL |
| --- | --- | --- |
| apm-base | pacote de skills, agentes, instructions e personas | https://github.com/ton06/apm-base |
| infraestrutura | hospeda a instância do Agentrove | privado |

O nome curto é o identificador usado na coluna Repositório dos índices de specs.

A lista é informativa e vale só para o desenvolvimento deste pacote. Um repositório fora dela não bloqueia nenhuma etapa: o agente usa o nome dele e segue. Cada projeto que usa o pacote tem a própria constituição e a própria lista.

## Governança

- Quem pode emendar: a pessoa mantenedora do repositório.
- Como: PR que altere este arquivo e explique o motivo.

## Histórico

- 1.0.0 (2026-12-23): versão inicial.
