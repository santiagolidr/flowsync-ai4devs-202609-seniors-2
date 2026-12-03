#!/usr/bin/env bash
# PostToolUse (Write|Edit): avisa, sin bloquear, si lo que se acaba de escribir
# en frontend/src trae un color en hexadecimal. Los colores son tokens y viven
# en frontend/src/index.css, el único fichero que puede tenerlos así.
# Ver docs/convenciones/interfaz.md, regla 1.
set -uo pipefail

entrada=$(cat)

root="${CLAUDE_PROJECT_DIR:-}"
[ -n "$root" ] || root=$(git rev-parse --show-toplevel 2>/dev/null) || exit 0

f=$(jq -r '.tool_response.filePath // .tool_input.file_path // empty' <<<"$entrada")
case "$f" in
  "$root"/frontend/src/index.css) exit 0 ;;
  "$root"/frontend/src/*) ;;
  *) exit 0 ;;
esac

# Solo lo que entra con este cambio: `content` en Write, `new_string` en Edit.
# Así no se avisa una y otra vez por un color que ya estaba en el fichero.
nuevo=$(jq -r '.tool_input.content // .tool_input.new_string // empty' <<<"$entrada")
[ -n "$nuevo" ] || exit 0

# #rgb, #rgba, #rrggbb o #rrggbbaa, sin contar entidades HTML (&#123;).
colores=$(grep -oE '(^|[^&[:alnum:]_])#([0-9a-fA-F]{8}|[0-9a-fA-F]{6}|[0-9a-fA-F]{3,4})\b' <<<"$nuevo" \
  | grep -oE '#[0-9a-fA-F]+' | sort -u | paste -sd ' ' -)
[ -n "$colores" ] || exit 0

rel=${f#"$root"/}
aviso="Color en hexadecimal en ${rel}: ${colores}. Los colores van como tokens en frontend/src/index.css y se usan por su clase de Tailwind o su variable CSS (docs/convenciones/interfaz.md, regla 1). Es un aviso: el cambio se ha aplicado."

jq -n --arg aviso "$aviso" '{
  systemMessage: $aviso,
  hookSpecificOutput: { hookEventName: "PostToolUse", additionalContext: $aviso }
}'
exit 0
