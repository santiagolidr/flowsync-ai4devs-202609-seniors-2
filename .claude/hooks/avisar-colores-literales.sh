#!/usr/bin/env bash
# PostToolUse (Write|Edit): AVISA, nunca bloquea (siempre exit 0), cuando el
# archivo que se acaba de escribir dentro de frontend/src/ contiene colores
# escritos a pelo:
#   - hexadecimales (#1D4ED8, #fff, #00000080)
#   - clases Tailwind de paleta cruda (bg-blue-600, hover:text-slate-50/80,
#     border-white, from-rose-950...)
# `frontend/src/index.css` queda fuera: es la capa de tokens, donde el valor
# literal sí se escribe. Fuera de ella se usan los tokens semánticos
# (bg-primary, text-muted-foreground, border-border...).
#
# Saca la ruta como el hook de Prettier de settings.json y devuelve el aviso
# con el marcador ADVERTENCIA_COLOR_LITERAL, la ruta y las coincidencias
# (línea:texto) por `hookSpecificOutput.additionalContext` (lo lee el agente)
# y por `systemMessage` (lo ve la persona).
#
# ESTO ES UN AVISO, NO UN CANDADO. Lo que NO ve:
#   - colores en rgb()/hsl()/oklch() o con nombre CSS (`red`) fuera de clases;
#   - valores arbitrarios de Tailwind que no sean hex (`bg-[rgb(0,0,0)]`);
#   - clases montadas por partes (`bg-${color}-600`);
#   - lo que se escriba por Bash (sed, heredoc) en vez de por Write/Edit.
set -uo pipefail

entrada=$(cat) || exit 0
command -v jq >/dev/null 2>&1 || exit 0

f=$(printf '%s' "$entrada" | jq -r '.tool_response.filePath // .tool_input.file_path // empty' 2>/dev/null)
[ -n "$f" ] || exit 0

root="${CLAUDE_PROJECT_DIR:-}"
[ -n "$root" ] || root=$(git rev-parse --show-toplevel 2>/dev/null) || exit 0

case "$f" in
  /*) ;;
  *) f="$root/$f" ;;
esac
f=$(realpath -m -- "$f" 2>/dev/null) || exit 0
root=$(realpath -m -- "$root" 2>/dev/null) || exit 0

# Solo frontend/src/, sin index.css y sin nada que parezca un secreto.
case "$f" in
  "$root"/frontend/src/index.css) exit 0 ;;
  "$root"/frontend/src/*) ;;
  *) exit 0 ;;
esac
case "${f##*/}" in
  .env*) exit 0 ;;
esac
[ -f "$f" ] || exit 0
grep -Iq . "$f" 2>/dev/null || exit 0

re_hex='#([0-9A-Fa-f]{8}|[0-9A-Fa-f]{6}|[0-9A-Fa-f]{3,4})([^0-9A-Za-z_-]|$)'
utilidades='bg|text|border|border-[trblxyse]|ring|ring-offset|outline|divide|fill|stroke|from|via|to|shadow|accent|caret|decoration|placeholder'
paletas='slate|gray|zinc|neutral|stone|red|orange|amber|yellow|lime|green|emerald|teal|cyan|sky|blue|indigo|violet|purple|fuchsia|pink|rose'
re_tw="(^|[^A-Za-z0-9_-])(${utilidades})-((${paletas})-(50|[1-9]00|950)|black|white)([^A-Za-z0-9_-]|$)"

coincidencias=$(grep -nE -e "$re_hex" -e "$re_tw" -- "$f" 2>/dev/null | cut -c1-200)
[ -n "$coincidencias" ] || exit 0

total=$(printf '%s\n' "$coincidencias" | wc -l | tr -d ' ')
muestra=$(printf '%s\n' "$coincidencias" | head -n 20)
rel="${f#"$root"/}"

mensaje="ADVERTENCIA_COLOR_LITERAL: ${rel} tiene ${total} línea(s) con colores escritos a pelo (hexadecimal o paleta cruda de Tailwind):
${muestra}
Usa los tokens semánticos de frontend/src/index.css (bg-primary, text-muted-foreground, border-border, bg-destructive...) y las piezas de frontend/src/components/ui/ antes de escribir un color literal. Si de verdad hace falta un color nuevo, se declara como token en index.css. Esto es un aviso: el cambio no se ha bloqueado."

jq -n --arg m "$mensaje" '{
  systemMessage: $m,
  hookSpecificOutput: { hookEventName: "PostToolUse", additionalContext: $m }
}' 2>/dev/null

exit 0
