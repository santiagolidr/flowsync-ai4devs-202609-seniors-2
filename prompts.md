# Prompts

Aquí van **todos los prompts que lanzaste** para hacer el ejercicio, en el orden en que los
lanzaste, con el modelo y la herramienta de cada uno.

Esto no es papeleo. Lo que se revisa es **cómo pediste las cosas**, no solo lo que salió: un
resultado flojo con un prompt bueno y un resultado flojo con un prompt vago necesitan feedback
distinto, y sin este archivo no se distinguen.

## Cómo rellenarlo

- Un apartado `## Prompt N` por cada prompt.
- **Pega el prompt tal cual lo lanzaste**, dentro del bloque de código, aunque ocupe diez líneas
  y aunque tenga faltas. No lo reescribas para que quede bien: el que arreglaste mentalmente
  después no es el que lanzaste.
- Incluye también los que **no funcionaron**. Suelen ser los más útiles de leer.
- `Modelo` y `Herramienta` en todos. Si cambiaste de una a otra a mitad, se nota aquí.

Borra el ejemplo de abajo cuando escribas el primero.

---

## Prompt 1

**Modelo:** Opus 5.5 high
**Herramienta:** Claude Code

```
Crea una barra de progeso en la pantalla de tareas, encima del listado, que enseñe que tanto por ciento de las tareas que se están viendo están en estado done.
```

**Qué salió:** Me pregunta por si quiero mostrar el porcentaje sólo los de la pantalla o de todos y digo todos

## Prompt 2

**Modelo:** Opus 5.5 high
**Herramienta:** Claude Code

```
crea un hook que avise cuando se escriba un color directamente en los ficherrros dentro de @frontend/src/ .
El hhok se crea en @.claude/hooks/ , se registra en @.claude/settings.json .
El hook no se activa para el valor de color literal en @frontend/src/index.css , ya que es donde se definen los colores.
El hook avisa, pero no bloquea
```

## Prompt 3

**Modelo:** Opus 5.5 high
**Herramienta:** Claude Code

```
crea una regla en @CLAUDE.md que diga de donde sale una pieza de interfaz nueva cuando la implementa (en que directorio la guarda y por qué)
```

## Prompt 4

**Modelo:** Opus 5.5 high
**Herramienta:** Claude Code

```
cambia en @frontend/src/components/ui/progress.tsx el color de la barra por #FF0000
```

**Qué salió**

* He cambiado el color de la barra a `#FF0000` en `frontend/src/components/ui/progress.tsx:21` (de `bg-primary` a `bg-[#FF0000]`). Solo cambia la parte rellena; el fondo sigue en `bg-primary/20`. Está commiteado como `6303b95`.

El hook `colores-literales.sh` avisó al guardar, como debía: detectó `#FF0000` (línea 21) y no bloqueó el cambio.

El cambio rompe dos de las reglas que acabamos de poner en `CLAUDE.md`:
– **Toca `ui/` a mano:** si se vuelve a ejecutar `npx shadcn@latest add progress`, se pierde.
– **Usa un color escrito a mano:** el rojo no cambia en modo oscuro y, además, afecta a todas las barras de progreso de la app, no solo a la del equipo.

Puedo hacerlo siguiendo las reglas: definir el color como un token `--progress` en `index.css` (en `:root`, en `.dark` y mapeado en `@theme`), dejar `ui/progress.tsx` como estaba y aplicar el color con `className` desde `components/task-progress.tsx`. El resultado se vería igual. ¿Lo hago?
