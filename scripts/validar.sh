#!/usr/bin/env bash
# Valida o frontmatter de todas as skills. Uso: ./scripts/validar.sh
set -u
erro=0
for f in skills/*/SKILL.md; do
  dir=$(basename "$(dirname "$f")")
  [ "$dir" = "_template" ] && continue
  nome=$(sed -n 's/^name: *//p' "$f" | head -1)
  desc=$(sed -n 's/^description: *//p' "$f" | head -1)
  [ "$nome" = "$dir" ] || { echo "ERRO $f: name ('$nome') difere da pasta ('$dir')"; erro=1; }
  [ -n "$desc" ] || { echo "ERRO $f: sem description"; erro=1; }
  [ ${#desc} -le 1024 ] || { echo "ERRO $f: description > 1024 chars"; erro=1; }
  case "$desc" in *"<"*|*">"*) echo "ERRO $f: description tem < ou >"; erro=1;; esac
  case "$nome" in *claude*|*anthropic*) echo "ERRO $f: name não pode conter claude/anthropic"; erro=1;; esac
done
[ $erro -eq 0 ] && echo "OK: todas as skills válidas"
exit $erro
