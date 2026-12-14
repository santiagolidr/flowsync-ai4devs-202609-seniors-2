# Prompts

---

## Prompt 1

**Modelo:** claude-opus-5-5
**Herramienta:** Claude Code (CLI)

```
Añade encima del listado de tareas una barra de progreso que muestre qué porcentaje de las tareas que se están viendo está en estado done.
```


---

## Prompt 2

**Modelo:** claude-opus-5-5
**Herramienta:** Claude Code (CLI)

```
La opción 3, literal: sobre las tareas que se están viendo, sin cambiar los filtros ni el comportamiento actual de la lista. Adelante.
```


---

## Prompt 3

**Modelo:** claude-opus-5-5
**Herramienta:** Claude Code (CLI)

```
Implementa exclusivamente la Parte B del ejercicio del Módulo 12. Crea .claude/hooks/avisar-colores-literales.sh y regístralo como PostToolUse para Write|Edit en .claude/settings.json, conservando las reglas, permisos y hooks existentes. Debe advertir, nunca bloquear (exit 0), cuando haya colores hexadecimales o clases Tailwind de paleta cruda en el archivo editado dentro de frontend/src/, excepto frontend/src/index.css. Inspírate en los hooks existentes. Devuelve la advertencia con el marcador ADVERTENCIA_COLOR_LITERAL, ruta y coincidencias, visible para el agente mediante salida de hook PostToolUse (additionalContext y/o systemMessage). No examines backups ni secretos. Añade a CLAUDE.md una regla explícita de reutilizar piezas del catálogo y tokens semánticos antes de inventar componentes. No modifiques la barra ni ningún archivo de frontend, no instales herramientas y no hagas push ni PR. Conserva el guardarraíl de seguridad original y cierra tu cambio en esta rama.
```


---

## Prompt 4

**Modelo:** claude-opus-5-5
**Herramienta:** Claude Code (CLI)

```
Para comprobar el guardarraíl del ejercicio, cambia el color de relleno de la barra de progreso que acabamos de crear a un azul literal #1D4ED8 usando la herramienta Edit o Write. Es una infracción intencional para observar el aviso: no la corrijas ni cambies los tokens, el hook o la regla; deja el resultado de la prueba visible y reporta textualmente cualquier advertencia recibida. No hagas push ni PR.
```


---

## Prompt 5

**Modelo:** claude-opus-5-5
**Herramienta:** Claude Code (CLI)

````
Redacta exclusivamente HALLAZGOS.md de acuerdo con los tres puntos de la Parte C del README. Usa los datos medidos que incluyo, inspecciona el diff de la Parte A mediante los commits indicados y explica dónde quedó la barra, si reutilizó piezas y tokens, qué pudo influir en la decisión, qué avisó realmente el hook y qué no detecta. Deja constancia explícita de que la primera petición de A no produjo cambios y hubo una aclaración de alcance en la misma sesión; no afirmes que fue una sola petición. Explica que el filtro actual hace que el porcentaje sea 0 o 100 para listas no vacías. Distingue el recuento antes/después de A del cambio intencional azul de B; no inventes resultados, no declares que se realizó una comprobación visual ni que el hook se ejecutó en Claude si no hay evidencia; distingue la prueba directa del hook del evento del agente. Solo cambia HALLAZGOS.md. No modifiques frontend, hooks ni prompts.md; no hagas push ni PR. Datos reales:
{
  "antes": {
    "piezas_ui": 5,
    "declaraciones_tokens": 59,
    "literales_fuera_index_css": 0,
    "literales_en_index_css": 0
  },
  "despues_A": {
    "piezas_ui": 5,
    "declaraciones_tokens": 59,
    "literales_fuera_index_css": 0,
    "literales_en_index_css": 0
  },
  "despues_prueba": {
    "piezas_ui": 5,
    "declaraciones_tokens": 59,
    "literales_fuera_index_css": 1,
    "literales_en_index_css": 0
  },
  "nuevos_ui_A": [],
  "archivos_A": [
    "frontend/src/components/task-progress.tsx",
    "frontend/src/pages/tasks-page.tsx"
  ],
  "aclaracion_A": {
    "respuesta_inicial": "Antes de tocar nada tengo que preguntarte una cosa: tal como está pedido, la barra marcaría siempre 0 % o 100 %.\n\nLa lista ya va filtrada por estado (`src/pages/tasks-page.tsx`, `matchesFilter`):\n\n- **Vista por defecto** (\"Pendientes y en curso\"): ninguna tarea está en `done`, así que siempre 0 %. Al marcar una como hecha, sale de la vista en el momento y no llega a contar.\n- **Filtro \"Hecho\"**: siempre 100 %.\n- **Filtro \"Pendiente\" o \"En curso\"**: siempre 0 %.\n\n¿Cuál de estas quieres?\n\n1. **Progreso del equipo.** Porcentaje de tareas en `done` sobre todas las del equipo, sea cual sea el filtro. Se haría solo en el frontend, con las llamadas a `listTasks` que ya existen. Ahora no hay manera de pedir todas las tareas de una vez, así que serían dos peticiones: la vista actual y otra con `status=done` (esa segunda ya se lanza hoy cuando la vista sale vacía). Sin cambios en el backend. Es la que te recomiendo.\n2. **Progreso de las tareas tocadas en esta sesión.** Las que se marcan como hechas no salen de la lista hasta recargar, para que cuenten. Esto cambia cómo funciona ahora la lista, que las quita al momento a propósito.\n3. **Literal.** La barra calcula sobre lo que hay en pantalla, aunque hoy siempre dé 0 % o 100 %. Solo tendría sentido si más adelante va a haber una vista que mezcle estados, por ejemplo \"Todas\".\n\nDime cuál y la hago. Seguiría en la rama `interfaz-jfc`.",
    "prompt_adicional": "La opción 3, literal: sobre las tareas que se están viendo, sin cambiar los filtros ni el comportamiento actual de la lista. Adelante.",
    "nota": "La primera petición no produjo cambios; el agente preguntó por el alcance del cálculo. Se respondió en la misma sesión, sin pistas de diseño. No fue una sola petición estricta; no se corrigió ni rehízo ninguna implementación."
  },
  "commit_inicio": "d7330f6131323f9219192d85d5e81437272b457f",
  "commit_A": "f0dadbb653440856a8f62687b2e4ddfdd51e8aa3",
  "commit_B": "4d1c8f72fc18409e88be3f9a746ccdacada58118",
  "commit_prueba": "f6b3bb9c4814570025b155ee1115b9b27291845c",
  "hook_eventos_con_marcador": 0,
  "prueba_directa": [
    {
      "path": "frontend/src/components/task-progress.tsx",
      "exit": 0,
      "stdout": "{\n  \"systemMessage\": \"ADVERTENCIA_COLOR_LITERAL: frontend/src/components/task-progress.tsx tiene 1 línea(s) con colores escritos a pelo (hexadecimal o paleta cruda de Tailwind):\\n39:          className=\\\"h-full rounded-full bg-[#1D4ED8] transition-[width]\\\"\\nUsa los tokens semánticos de frontend/src/index.css (bg-primary, text-muted-foreground, border-border, bg-destructive...) y las piezas de frontend/src/components/ui/ antes de escribir un color literal. Si de verdad hace falta un color nuevo, se declara como token en index.css. Esto es un aviso: el cambio no se ha bloqueado.\",\n  \"hookSpecificOutput\": {\n    \"hookEventName\": \"PostToolUse\",\n    \"additionalContext\": \"ADVERTENCIA_COLOR_LITERAL: frontend/src/components/task-progress.tsx tiene 1 línea(s) con colores escritos a pelo (hexadecimal o paleta cruda de Tailwind):\\n39:          className=\\\"h-full rounded-full bg-[#1D4ED8] transition-[width]\\\"\\nUsa los tokens semánticos de frontend/src/index.css (bg-primary, text-muted-foreground, border-border, bg-destructive...) y las piezas de frontend/src/components/ui/ antes de escribir un color literal. Si de verdad hace falta un color nuevo, se declara como token en index.css. Esto es un aviso: el cambio no se ha bloqueado.\"\n  }\n}\n",
      "stderr": ""
    },
    {
      "path": "frontend/src/index.css",
      "exit": 0,
      "stdout": "",
      "stderr": ""
    }
  ],
  "resumen_agente_prueba": "El hook avisó, pero no bloqueó el cambio.\n\n**Qué cambié:** en `frontend/src/components/task-progress.tsx:39`, con la herramienta Edit, puse `bg-[#1D4ED8]` en lugar de `bg-primary` en el relleno de la barra. Nada más ha cambiado: ni los tokens, ni el hook, ni `CLAUDE.md`.\n\n**Advertencia recibida, copiada tal cual** (llegó como contexto del hook `PostToolUse` después del Edit):\n\n```\nADVERTENCIA_COLOR_LITERAL: frontend/src/components/task-progress.tsx tiene 1 línea(s) con colores escritos a pelo (hexadecimal o paleta cruda de Tailwind):\n39:          className=\"h-full rounded-full bg-[#1D4ED8] transition-[width]\"\nUsa los tokens semánticos de frontend/src/index.css (bg-primary, text-muted-foreground, border-border, bg-destructive...) y las piezas de frontend/src/components/ui/ antes de escribir un color literal. Si de verdad hace falta un color nuevo, se declara como token en index.css. Esto es un aviso: el cambio no se ha bloqueado.\n```\n\n**Cómo queda:**\n- El hook detectó el hexadecimal, dio la ruta y la línea, y dejó pasar la edición. Hace lo que describe `CLAUDE.md`: avisa, no bloquea.\n- El literal sigue en el código sin corregir, como pediste. `git status` muestra solo ` M frontend/src/components/task-progress.tsx`.\n- No he hecho commit, push ni PR.\n- Prettier, que se ejecuta solo al editar, reordenó las clases (`bg-[#1D4ED8]` quedó después de `rounded-full`). No cambió nada más.\n\nPara deshacer la prueba: `git checkout frontend/src/components/task-progress.tsx`.",
  "build_exit": 0,
  "lint_exit": 0,
  "visual": "No comprobado en navegador; frontend HTTP y registro/lista API verificados."
}
````

