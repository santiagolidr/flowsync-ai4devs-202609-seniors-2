#!/usr/bin/env bash
# PostToolUse (Write|Edit): AVISA (no bloquea, siempre exit 0) cuando el texto
# que se acaba de escribir en frontend/src/ lleva un color literal:
#   - hexadecimal: #fff, #1a2b3c, #1a2b3c80, también dentro de bg-[#fff]
#   - funciones: rgb(), rgba(), hsl(), hsla(), hwb(), lab(), lch(), oklab(),
#     oklch() — salvo si su argumento es var(...), que ya es un token
#   - paleta de Tailwind: bg-red-500, text-slate-900, border-white, ring-black/50...
# El aviso le llega a Claude como contexto, con el texto que lo disparó.
#
# Se salta frontend/src/index.css: es la capa de tokens, el único sitio donde
# el valor literal se escribe (--primary: oklch(...)). Los colores se usan por
# su token (bg-primary, text-muted-foreground, ...) y no por su valor.
#
# ESTO ES UNA RED, NO UN CANDADO. Lo que NO ve:
#   - Solo mira lo que se escribe ahora (`content` de Write, `new_string` de
#     Edit, y cada `new_string` de MultiEdit), no lo que ya había en el fichero.
#   - Los ficheros que no pasan por Write/Edit: los que trae
#     `npx shadcn@latest add` (src/components/ui/), un `sed`, un `git apply`...
#   - Colores con nombre CSS (`red`, `white` en un style), `color-mix()`,
#     `color()`, o un literal armado en dos cadenas.
#   - Un `#abc` que en realidad es un fragmento de URL o un id: puede dar un
#     falso positivo. Es un aviso, no un veredicto.
set -uo pipefail

input=$(cat)
[ -n "$input" ] || exit 0

file=$(printf '%s' "$input" | jq -r '.tool_response.filePath // .tool_input.file_path // empty')
[ -n "$file" ] || exit 0

root="${CLAUDE_PROJECT_DIR:-$PWD}"
case "$file" in
  "$root"/frontend/src/*) ;;
  *) exit 0 ;;
esac

# La capa de tokens queda fuera.
[ "$file" = "$root/frontend/src/index.css" ] && exit 0

# Solo código y estilos que pinten algo.
case "$file" in
  *.ts | *.tsx | *.js | *.jsx | *.css | *.html) ;;
  *) exit 0 ;;
esac

# Lo recién escrito: Write trae `content`; Edit, `new_string`; MultiEdit, varias.
nuevo=$(printf '%s' "$input" | jq -r '
  [.tool_input.content, .tool_input.new_string, (.tool_input.edits[]?.new_string)]
  | map(select(type == "string")) | join("\n")')
[ -n "$nuevo" ] || exit 0

utilidades='bg|text|border|border-[xytblrse]|ring|ring-offset|fill|stroke|from|via|to|divide|outline|decoration|shadow|accent|caret|placeholder'
paleta='slate|gray|zinc|neutral|stone|red|orange|amber|yellow|lime|green|emerald|teal|cyan|sky|blue|indigo|violet|purple|fuchsia|pink|rose'

hallazgos=$(
  printf '%s' "$nuevo" | grep -oP \
    "(?<![\w&/-])#(?:[0-9a-fA-F]{8}|[0-9a-fA-F]{6}|[0-9a-fA-F]{3,4})(?![\w-])\
|\b(?:rgba?|hsla?|hwb|lab|lch|oklab|oklch)\((?!\s*var\()[^)]*\)\
|(?<![\w-])(?:${utilidades})-(?:(?:${paleta})-\d{2,3}|white|black)(?:/\d+)?(?![\w-])" |
    sort -u | head -10
)
[ -n "$hallazgos" ] || exit 0

rel="${file#"$root"/}"
mensaje="AVISO de color-a-pelo.sh (no bloquea): ${rel} lleva un color escrito a pelo:
$(printf '%s\n' "$hallazgos" | sed 's/^/  - /')
En frontend/src/ los colores salen de los tokens de src/index.css (bg-primary, text-muted-foreground, border-border, text-destructive...), no de su valor. Si falta un tono, se añade como token en index.css y se usa por su nombre. Si este literal es intencionado, dilo en tu respuesta y sigue."

jq -n --arg m "$mensaje" \
  '{hookSpecificOutput: {hookEventName: "PostToolUse", additionalContext: $m}}'
exit 0
