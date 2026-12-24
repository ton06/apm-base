---
name: configurar-repositorio
description: "Configura o repositório para as skills deste pacote: o issue tracker (GitHub, GitLab ou arquivos locais), os rótulos de triagem, a localização do glossário e dos ADRs, e a constituição. Grava a configuração como uma instruction local do APM, que chega a todos os harnesses. Use uma vez por repositório, depois de instalar o pacote, ou quando o usuário quiser mudar essa configuração."
disable-model-invocation: true
---

# Configurar o repositório

## 1. Descubra o que existe

Sem perguntar, levante:

- o remoto do git (`git remote -v`): GitHub, GitLab ou outro;
- se `gh` ou `glab` estão instalados e autenticados (`gh auth status`, `glab auth status`);
- os rótulos existentes (`gh label list`, `glab label list`);
- se existem `AGENTS.md`, `CLAUDE.md`, `GLOSSARY.md`, `docs/adr/`, `docs/constituicao.md`, `features/`;
- se já existe `.apm/instructions/configuracao-das-skills.instructions.md` ou uma seção `## Configuração das skills` em algum arquivo (então você está atualizando);
- se o repositório tem `apm.yml` (quase sempre, já que o pacote foi instalado pelo APM).

## 2. Confirme com o usuário

Mostre o que descobriu e proponha, em uma rodada de `sabatinar`:

- **Issue tracker:** GitHub (via `gh`), GitLab (via `glab`) ou local (arquivos em `issues/`). O fluxo de funcionalidades funciona sem tracker; ele é usado por `triar-issues`, pelo QA para registrar bugs e para criar issues em outros repositórios.
- **Rótulos:** o mapeamento dos estados de `triar-issues` (`bug`, `melhoria`, `triagem`, `precisa-de-info`, `pronta-para-agente`, `pronta-para-humano`, `nao-sera-feita`) para rótulos reais. Reaproveite os que já existem.
- **Glossário e ADRs:** caminhos (padrão `GLOSSARY.md` e `docs/adr/`).

## 3. Grave

Não escreva no `AGENTS.md` nem no `CLAUDE.md`: em repositórios com APM, eles são gerados por `apm compile` e o conteúdo manual se perde na próxima compilação.

Grave a configuração como uma instruction local, `.apm/instructions/configuracao-das-skills.instructions.md`:

```markdown
---
description: "Configuração usada pelas skills do apm-base neste repositório"
applyTo: "**"
---

## Configuração das skills

- Issue tracker: github | gitlab | local (`issues/`)
- Rótulos: bug=`bug`, melhoria=`enhancement`, triagem=`triagem`, precisa-de-info=`precisa-de-info`, pronta-para-agente=`pronta-para-agente`, pronta-para-humano=`pronta-para-humano`, nao-sera-feita=`wontfix`
- Glossário: `GLOSSARY.md`
- ADRs: `docs/adr/`
- Constituição: `docs/constituicao.md`
- Funcionalidades: `features/`
```

Depois rode `apm install`, `apm compile` e `apm install` de novo, nessa ordem (veja o README do pacote): a instruction passa a chegar ao Copilot, ao Claude Code e aos demais harnesses. Se o repositório não usar APM, grave a mesma seção direto no `AGENTS.md`.

### Fora do git

Os arquivos que o APM implanta são regenerados por `apm install` e `apm compile`; não os versione. Acrescente ao `.gitignore` (mesclando com o que existir):

```gitignore
# Arquivos implantados pelo APM. Regenerados com `apm install && apm compile && apm install`.
# Versionados: apm.yml, apm.lock.yaml e .apm/ (primitivas próprias do repositório).
/.agents/
/.claude/agents/
/.claude/skills/
/.claude/commands/
/.claude/rules/
/.github/agents/
/.github/instructions/
/.github/prompts/
/AGENTS.md
/CLAUDE.md
/.gitattributes
```

Ajuste as linhas aos alvos do `apm.yml` e não ignore uma pasta inteira que o repositório use para outra coisa (por exemplo, `.github/workflows/` continua versionada). Se o `.gitattributes` tiver regras próprias além do bloco `apm generated files`, não o ignore.

Crie os rótulos que faltam no tracker só depois de o usuário aprovar a lista.

### Tracker local

Cada issue é um arquivo `issues/NNNN-titulo.md` com as linhas `Tipo:`, `Estado:` e, se houver, `Ligada a:` no topo, seguidas da descrição e de uma seção `## Comentários`.

## 4. Próximo passo

Sem `docs/constituicao.md`, sugira `definir-constituicao`.
