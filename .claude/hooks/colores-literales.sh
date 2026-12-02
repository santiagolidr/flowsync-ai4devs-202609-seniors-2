#!/usr/bin/env bash
# PostToolUse (Write|Edit): AVISA, sin bloquear, cuando lo que se acaba de
# escribir en un fichero de `frontend/src/` trae un color escrito a mano en vez
# de un token del tema. Los colores se definen en `frontend/src/index.css` (las
# variables de `:root`/`.dark` y su mapeo en `@theme`), y ese fichero queda
# fuera del aviso porque es justo donde tienen que estar.
#
# Qué cuenta como color literal:
#   - Hexadecimal: #fff, #ffff, #ffffff, #ffffffff (también dentro de
#     `bg-[#...]`).
#   - Funciones de color de CSS: rgb(), rgba(), hsl(), hsla(), hwb(), lab(),
#     lch(), oklab(), oklch(), color().
#   - Clases de la paleta fija de Tailwind (`bg-red-500`, `text-zinc-400`,
#     `border-white`, `to-black/50`...): no pasan por los tokens, así que no
#     cambian con el tema ni con el modo oscuro.
#
# Solo mira el texto NUEVO (`content` de Write, `new_string` de Edit), no el
# fichero entero: lo que ya estaba no vuelve a avisar en cada edición.
#
# Cómo avisa: sale siempre con 0 y devuelve JSON con `systemMessage` (lo ve la
# persona) y `additionalContext` (lo ve Claude). Nunca bloquea: si algo falla
# aquí dentro, se calla y deja pasar.
#
# Lo que NO ve:
#   - Nombres de color de CSS (`red`, `white`, `transparent`...): en TSX dan
#     demasiados falsos positivos.
#   - Colores que llegan por variable, por concatenación (`'bg-' + color`) o
#     desde fuera de `frontend/src/`.
#   - Lo que escriba una orden de Bash (`npx shadcn add`, `sed`, heredoc): el
#     hook solo escucha a Write y Edit.
# Y puede avisar de más con un `#abc` que no sea un color (un ancla, por
# ejemplo). Es un aviso: se lee y se decide.
set -u

entrada=$(cat) || exit 0
root="${CLAUDE_PROJECT_DIR:-}"
[ -n "$root" ] || exit 0

fichero=$(printf '%s' "$entrada" | jq -r '.tool_response.filePath // .tool_input.file_path // empty' 2>/dev/null) || exit 0
case "$fichero" in
  "$root/frontend/src/index.css") exit 0 ;;
  "$root"/frontend/src/*) ;;
  *) exit 0 ;;
esac

# Colores encontrados en el texto nuevo, uno por línea y sin repetir.
colores=$(printf '%s' "$entrada" | jq -r '
  (.tool_input.content // .tool_input.new_string
    // ([.tool_input.edits[]?.new_string] | join("\n")) // "") as $t
  | [
      ($t | scan("(?<![&\\w])#(?:[0-9a-fA-F]{8}|[0-9a-fA-F]{6}|[0-9a-fA-F]{3,4})(?![\\w-])")),
      ($t | scan("(?<![\\w-])(?:rgba?|hsla?|hwb|lab|lch|oklab|oklch|color)\\([^)]*\\)")),
      ($t | scan("(?<![\\w-])(?:bg|text|border(?:-[trblxyse])?|ring|ring-offset|outline|divide|fill|stroke|from|via|to|accent|caret|decoration|placeholder|shadow|inset-shadow|inset-ring)-(?:(?:slate|gray|zinc|neutral|stone|red|orange|amber|yellow|lime|green|emerald|teal|cyan|sky|blue|indigo|violet|purple|fuchsia|pink|rose)-(?:50|[1-9]00|950)|white|black)(?:/\\d+)?(?![\\w-])"))
    ]
  | unique | .[]
' 2>/dev/null) || exit 0
[ -n "$colores" ] || exit 0

relativo=${fichero#"$root"/}
detalle=""
while IFS= read -r c; do
  [ -n "$c" ] || continue
  lineas=$(grep -nF -- "$c" "$fichero" 2>/dev/null | cut -d: -f1 | paste -sd, - 2>/dev/null)
  detalle="${detalle}  - ${c}${lineas:+ (línea ${lineas})}"$'\n'
done <<< "$colores"

aviso="AVISO de colores-literales.sh: ${relativo} tiene colores escritos a mano:
${detalle}Los colores se definen en frontend/src/index.css (variables de :root y .dark, mapeadas en @theme). Usa el token (bg-primary, text-muted-foreground, border-border...) o, si falta, añádelo allí. Esto es un aviso, no un bloqueo."

jq -n --arg m "$aviso" '{
  systemMessage: $m,
  hookSpecificOutput: { hookEventName: "PostToolUse", additionalContext: $m }
}'
exit 0
