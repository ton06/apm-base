---
name: proteger-git
description: "Instala um hook de PreToolUse no Claude Code que bloqueia comandos git destrutivos (push forçado, reset --hard, clean -f, checkout ou restore que descartam alterações, branch -D) antes de serem executados pelo agente. Use quando o usuário quiser impedir que o agente destrua trabalho com git, ou pedir guardrails de git."
---

# Proteger o git

O hook roda antes de toda chamada da ferramenta Bash do Claude Code. Se o comando casar com um padrão perigoso, ele sai com código 2: o Claude Code cancela a chamada e mostra a mensagem ao agente.

## Instalar

1. **Escopo.** Pergunte se a proteção vale só para este projeto (`.claude/settings.json`) ou para todos os projetos do usuário (`~/.claude/settings.json`).

2. **Copie o script** [scripts/bloquear-git-destrutivo.sh](scripts/bloquear-git-destrutivo.sh) para `.claude/hooks/` (projeto) ou `~/.claude/hooks/` (usuário) e torne executável com `chmod +x`.

3. **Registre o hook** no `settings.json` escolhido, mesclando com o que já existir (não sobrescreva outros hooks):

   ```json
   {
     "hooks": {
       "PreToolUse": [
         {
           "matcher": "Bash",
           "hooks": [
             { "type": "command", "command": "\"$CLAUDE_PROJECT_DIR\"/.claude/hooks/bloquear-git-destrutivo.sh" }
           ]
         }
       ]
     }
   }
   ```

   No escopo de usuário, use o caminho absoluto do script em `~/.claude/hooks/`.

4. **Teste.** Rode o script com uma entrada falsa e confirme que ele bloqueia:

   ```bash
   echo '{"tool_input":{"command":"git push --force"}}' | .claude/hooks/bloquear-git-destrutivo.sh; echo "saída: $?"
   ```

   O esperado é a mensagem de bloqueio e `saída: 2`. Teste também um comando seguro (`git status`), que deve dar `saída: 0`.

## Ajustar

A lista de padrões fica no topo do script. Para liberar um padrão, remova a linha; para bloquear outro, acrescente uma expressão regular estendida. O hook depende de `jq` ou, na falta dele, de `python3` para ler a entrada.
