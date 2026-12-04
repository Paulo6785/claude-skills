#!/usr/bin/env bash
# Gera dist/<skill>.skill (zip) para instalar na conta do Claude. Uso: ./scripts/empacotar.sh <nome-da-skill>
set -eu
s="${1:?informe o nome da skill}"
[ -f "skills/$s/SKILL.md" ] || { echo "skill não encontrada: $s"; exit 1; }
mkdir -p dist
(cd skills && zip -qr "../dist/$s.skill" "$s")
echo "Gerado: dist/$s.skill"
