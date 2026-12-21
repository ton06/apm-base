# apm-base

Base [APM](https://github.com/microsoft/apm) package for AI agent primitives.
It ships one starter of each primitive type — skill, instruction, prompt, and agent — so
you can copy, rename, and extend this repository into your own package.

## Requirements

- [APM CLI](https://microsoft.github.io/apm/getting-started/installation/)
- Git

## Install

From a consumer repository that already has an `apm.yml`:

```bash
apm install ton06/apm-base
```

To pin a release, tag this repository (`vX.Y.Z` matching `version` in `apm.yml`) and install with:

```bash
apm install ton06/apm-base#v0.1.0
```

## Test locally

In this repository, deploy your own primitives into the harnesses you use:

```bash
apm install --target copilot,claude
apm audit
```

These commands write deployed files to harness folders such as `.github/`, `.agents/`, and
`.claude/`, and generate `apm.lock.yaml`. Commit `apm.yml`, `apm.lock.yaml`, and `.apm/`;
consumers install from `.apm/`, not from the deployed folders.

## What's included

| Primitive | Path | Purpose |
| --- | --- | --- |
| Skill | [`.apm/skills/code-review/SKILL.md`](.apm/skills/code-review/SKILL.md) | Review checklist loaded when a request matches its description |
| Instruction | [`.apm/instructions/coding-standards.instructions.md`](.apm/instructions/coding-standards.instructions.md) | General coding rules applied to every file (`applyTo: "**"`) |
| Prompt | [`.apm/prompts/release-notes.prompt.md`](.apm/prompts/release-notes.prompt.md) | Draft Added/Changed/Fixed/Removed release notes since a git ref |
| Agent | [`.apm/agents/code-reviewer.agent.md`](.apm/agents/code-reviewer.agent.md) | Code review persona that follows the code-review skill |

## Adding primitives

Create one markdown file (or folder) under `.apm/` for each primitive:

- **Skill** — `.apm/skills/<name>/SKILL.md` with `name` matching the folder name and a
  `description` that starts with "Use when…". Extra files go in `references/`, `scripts/`,
  or `assets/` beside `SKILL.md`.
- **Instruction** — `.apm/instructions/<name>.instructions.md` with `description` and an
  `applyTo` glob.
- **Prompt** — `.apm/prompts/<name>.prompt.md` with `description` and optional `input` entries
  referenced as `${input:<name>}`.
- **Agent** — `.apm/agents/<name>.agent.md` with `name` and `description`.

Dependencies (other APM packages and MCP servers) are declared under `dependencies:` in
[`apm.yml`](apm.yml). Leave `targets` unset in a published package so each consumer can pick
its own harnesses.

## Reference

- [APM documentation](https://microsoft.github.io/apm/)
- [Manifest schema](https://microsoft.github.io/apm/reference/manifest-schema/)
- [Write primitives](https://microsoft.github.io/apm/producer/write-primitives/)
- [Create a package](https://microsoft.github.io/apm/producer/create-a-package/)

## License

[MIT](LICENSE)
