#!/usr/bin/env bash
# Hook PreToolUse do Claude Code: bloqueia comandos git que destroem trabalho.
# Lê o JSON da chamada na entrada padrão; sai com 2 (bloqueia) ou 0 (libera).
set -uo pipefail

padroes=(
  'git[[:space:]]+push([[:space:]].*)?[[:space:]](-f|--force)([[:space:]]|$)'
  'git[[:space:]]+push([[:space:]].*)?[[:space:]]--force-with-lease'
  'git[[:space:]]+reset([[:space:]].*)?[[:space:]]--hard'
  'git[[:space:]]+clean([[:space:]].*)?[[:space:]]-[a-zA-Z]*f'
  'git[[:space:]]+checkout([[:space:]].*)?[[:space:]](--[[:space:]]+)?\.([[:space:]]|$)'
  'git[[:space:]]+restore([[:space:]]|$)'
  'git[[:space:]]+branch([[:space:]].*)?[[:space:]]-D([[:space:]]|$)'
  'git[[:space:]]+stash[[:space:]]+(drop|clear)'
  'git[[:space:]]+rebase([[:space:]]|$)'
  'git[[:space:]]+filter-branch'
)

entrada=$(cat)
if command -v jq >/dev/null 2>&1; then
  comando=$(printf '%s' "$entrada" | jq -r '.tool_input.command // empty')
else
  comando=$(printf '%s' "$entrada" | python3 -c 'import json,sys; print(json.load(sys.stdin).get("tool_input",{}).get("command",""))')
fi

for padrao in "${padroes[@]}"; do
  if printf '%s' "$comando" | grep -Eq -- "$padrao"; then
    echo "BLOQUEADO pelo hook proteger-git: o comando '$comando' pode descartar trabalho (padrão: $padrao). Peça ao usuário para executá-lo, se for mesmo necessário." >&2
    exit 2
  fi
done
exit 0
