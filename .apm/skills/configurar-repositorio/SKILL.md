---
name: configurar-repositorio
description: "Configura o repositório para as skills deste pacote: o issue tracker (GitHub, GitLab ou arquivos locais), os rótulos de triagem, a localização do glossário e dos ADRs, e a constituição. Grava a configuração em AGENTS.md ou CLAUDE.md. Use uma vez por repositório, depois de instalar o pacote, ou quando o usuário quiser mudar essa configuração."
disable-model-invocation: true
---

# Configurar o repositório

## 1. Descubra o que existe

Sem perguntar, levante:

- o remoto do git (`git remote -v`): GitHub, GitLab ou outro;
- se `gh` ou `glab` estão instalados e autenticados (`gh auth status`, `glab auth status`);
- os rótulos existentes (`gh label list`, `glab label list`);
- se existem `AGENTS.md`, `CLAUDE.md`, `GLOSSARY.md`, `docs/adr/`, `docs/constituicao.md`, `features/`;
- se já existe uma seção `## Configuração das skills` (então você está atualizando).

## 2. Confirme com o usuário

Mostre o que descobriu e proponha, em uma rodada de `sabatinar`:

- **Issue tracker:** GitHub (via `gh`), GitLab (via `glab`) ou local (arquivos em `issues/`). O fluxo de funcionalidades funciona sem tracker; ele só é usado por `triar-issues` e para criar issues em outros repositórios.
- **Rótulos:** o mapeamento dos estados de `triar-issues` (`bug`, `melhoria`, `triagem`, `precisa-de-info`, `pronta-para-agente`, `pronta-para-humano`, `nao-sera-feita`) para rótulos reais. Reaproveite os que já existem.
- **Glossário e ADRs:** caminhos (padrão `GLOSSARY.md` e `docs/adr/`).
- **Arquivo de configuração:** `AGENTS.md` (lido pela maioria dos agentes) ou `CLAUDE.md`. Se só um existir, use esse.

## 3. Grave

Acrescente (ou substitua) a seção no arquivo escolhido:

```markdown
## Configuração das skills

- Issue tracker: github | gitlab | local (`issues/`)
- Rótulos: bug=`bug`, melhoria=`enhancement`, triagem=`needs-triage`, precisa-de-info=`needs-info`, pronta-para-agente=`ready-for-agent`, pronta-para-humano=`ready-for-human`, nao-sera-feita=`wontfix`
- Glossário: `GLOSSARY.md`
- ADRs: `docs/adr/`
- Constituição: `docs/constituicao.md`
- Funcionalidades: `features/`
```

Crie os rótulos que faltam no tracker só depois de o usuário aprovar a lista.

### Tracker local

Cada issue é um arquivo `issues/NNNN-titulo.md` com as linhas `Tipo:`, `Estado:` e, se houver, `Ligada a:` no topo, seguidas da descrição e de uma seção `## Comentários`.

## 4. Próximo passo

Sem `docs/constituicao.md`, sugira `definir-constituicao`.
