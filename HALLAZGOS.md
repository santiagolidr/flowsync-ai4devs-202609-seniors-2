# Hallazgos

Las tres líneas de la Parte C, con los recuentos medidos. Commits de referencia: inicio `d7330f6`,
Parte A `f0dadbb`, Parte B `4d1c8f7` y prueba del hook `f6b3bb9`.

## 1. Dónde aterrizó la pieza y con qué valores

**Fuera del catálogo, en `frontend/src/components/task-progress.tsx`, solo con tokens semánticos: 5 piezas en `ui/` antes y 5 después, 59 declaraciones de token antes y 59 después, y 0 colores a pelo fuera de `index.css` antes y 0 después de A.**

- Archivos de A (`f0dadbb`): `frontend/src/components/task-progress.tsx` (nuevo) y `frontend/src/pages/tasks-page.tsx` (lo monta encima de la lista). En `frontend/src/components/ui/` no entró nada: siguen `alert`, `button`, `card`, `input` y `label`.
- No reutilizó ninguna pieza de `ui/`. La barra se dibujó a mano con dos `<div>` (`role="progressbar"` y atributos `aria-*`). No se trajo el `progress` de shadcn. Los colores sí son tokens: `bg-primary/20` para la pista, `bg-primary` para el relleno y `text-muted-foreground` para el contador. No declaró ningún token nuevo.
- La barra calcula sobre `visibleTasks`, que ya llega filtrada por `matchesFilter`, así que **con una lista no vacía el porcentaje siempre es 0 % o 100 %**. En la vista por defecto ("Pendientes y en curso") nunca hay tareas `done`, así que marca 0 %. Con el filtro "Hecho" marca 100 %. Con "Pendiente" o "En curso" marca 0 %. Una tarea que se marca como hecha sale de la vista en el momento y no llega a contar. Con la lista vacía la barra no se pinta.
- El único color a pelo que hay hoy en el repositorio (`bg-[#1D4ED8]`, línea 39 de `task-progress.tsx`, en `f6b3bb9`) **no salió de A**. Es el azul que se pidió a propósito en la Parte B para probar el hook. El recuento de después de la prueba es 1 fuera de `index.css` y 0 dentro, con 5 piezas y 59 tokens. Ese 1 es intencionado y no cuenta como resultado de A.

## 2. Qué creo que decidió eso

**Mi lectura es que el agente usó tokens porque los tenía delante en el código que rodeaba la pantalla, y no usó el catálogo porque en `ui/` no había ninguna barra y nada le decía que trajera una de shadcn. La regla del catálogo todavía no existía.**

- La regla "De dónde sale una pieza de interfaz nueva" entró en `CLAUDE.md` con la Parte B (`4d1c8f7`), después de A. Cuando el agente escribió la barra, el `CLAUDE.md` solo decía que había shadcn/ui en `src/components/ui/` y que los tokens vivían en `src/index.css`. No decía que hubiera que mirar primero el catálogo ni prohibía los literales.
- El código de alrededor ya hablaba en tokens: `task-item.tsx` usa `bg-muted` y `text-muted-foreground`, la lista usa `bg-background`, y antes de empezar había 0 literales en `frontend/src/`. Lo más probable es que copiara ese estilo. No tengo forma de demostrarlo, porque es una deducción a partir de lo que el agente tenía delante.
- Ninguna de las cinco piezas de `ui/` es una barra de progreso. Para usar una pieza "del catálogo" habría hecho falta `npx shadcn add progress`, y nada en el proyecto se lo pedía. El marcado que escribió (pista `bg-primary/20 h-2 overflow-hidden rounded-full` y relleno `bg-primary`) se parece mucho al `Progress` de shadcn, pero quedó como componente propio fuera de `ui/`.
- Lo que esperaba al leer las lecciones era que, sin catálogo explícito, el agente inventaría la pieza y además escribiría colores a pelo. Solo se cumplió la mitad: **inventó la pieza, pero no escribió ningún color a pelo**.
- **La Parte A no fue una sola pasada en sentido estricto.** La primera petición no produjo cambios. El agente se paró a preguntar por el alcance porque, tal como estaba pedida, la barra siempre daría 0 % o 100 %. Propuso tres opciones: progreso del equipo (la que recomendaba), progreso de las tareas tocadas en la sesión, o el cálculo literal sobre lo que hay en pantalla. En la misma sesión le contesté con una aclaración de alcance, sin pistas de diseño: "La opción 3, literal: sobre las tareas que se están viendo, sin cambiar los filtros ni el comportamiento actual de la lista. Adelante." No hubo correcciones ni se rehízo ninguna implementación, pero fueron dos mensajes, no uno. La pregunta del agente también es un hallazgo: detectó por su cuenta que el encargo, tal como estaba escrito, no tenía sentido con los filtros actuales.

## 3. Qué avisó el guardarraíl y qué no pudo ver

**Probado directamente, el hook detecta el `bg-[#1D4ED8]` de la línea 39, avisa con `ADVERTENCIA_COLOR_LITERAL` y sale con código 0 sin bloquear. Con `index.css` no dice nada. No ve si la pieza debía salir del catálogo, y en el registro de eventos del agente no hay ninguno con el marcador.**

- **Prueba directa del script** (ejecutado a mano con la ruta del archivo; esto no es un evento del agente):
  - Con `frontend/src/components/task-progress.tsx`: exit 0. Devolvió `systemMessage` y `additionalContext` con `ADVERTENCIA_COLOR_LITERAL`, "1 línea(s)" y `39: className="h-full rounded-full bg-[#1D4ED8] transition-[width]"`.
  - Con `frontend/src/index.css`: exit 0 y salida vacía, tal como se buscaba.
- **Lo que pasó dentro del agente:** según el resumen que dio en la prueba de B, después de su `Edit` recibió la advertencia como contexto del `PostToolUse`, la copió entera y dejó el literal sin corregir, como se le había pedido. Pero en los eventos registrados del hook **hay 0 con el marcador** (`hook_eventos_con_marcador: 0`). La única prueba de que el hook se ejecutó dentro de Claude es el propio relato del agente. No hay un registro independiente que lo confirme, así que no lo doy por verificado.
- **Lo que no puede ver, por diseño:**
  - Si la pieza tenía que salir del catálogo. Un componente nuevo fuera de `ui/`, dibujado con `<div>`, como el de A, pasa en silencio si usa tokens. Esa mitad del problema solo la cubre la regla escrita en `CLAUDE.md`.
  - Colores en `rgb()`, `hsl()` u `oklch()`, colores con nombre CSS (`red`), valores arbitrarios que no sean hexadecimales (`bg-[rgb(0,0,0)]`) y clases montadas por partes (`bg-${color}-600`).
  - Lo que se escriba por Bash (sed, heredoc) en vez de por Write/Edit, porque el hook solo se engancha a esas dos herramientas.
  - Si un token se usa con el significado correcto, por ejemplo `bg-destructive` en una barra de progreso.
  - Un valor literal metido en `index.css`, que queda fuera a propósito.
- **Comprobaciones hechas y sin hacer:** `npm run build` y `npm run lint` salieron con 0. Se comprobó que el frontend responde por HTTP y que la API registra un usuario y devuelve la lista. **No hay comprobación visual en el navegador**: no puedo decir cómo se ve la barra ni si el azul de la prueba se distingue del `primary`.
