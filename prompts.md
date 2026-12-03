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

**Modelo:** Opus 1M xHigh
**Herramienta:** Claude Code

```
necesito una barra de progreso sobre la pantalla de tareas, encima del listado, que enseñe qué parte de las tareas que se están viendo está en estado done
```

**Qué salió:** (opcional, una línea) funcionó a la primera / tuve que insistir / me inventó una ruta que no existe.
Hizo una pregunta sobre que debia mostrar y ofrecio tres opciones

---

## Prompt 2

**Modelo:** Opus 1M xHigh
**Herramienta:** Claude Code

```
genera un hook que revise cuando un cambio escriba un color en hexadecimal en frontend/src, siempre y cuando no sea index.css porque aqui es donde debe ir. Avisa pero no bloquees los cambios. Agrega una regla para documentar en donde sale una pieza nueva de interfaz que es frontend/src/components/ui
```

**Qué salió:** (opcional, una línea) funcionó a la primera / tuve que insistir / me inventó una ruta que no existe.
genero el hook usando un script que creo y lo registro en settings.json. genero un documento de convenciones y lo enlazon en CLAUDE.md

---

## Prompt 3

**Modelo:** Opus 1M xHigh
**Herramienta:** Claude Code

```
cambia la barra de progreso a un color #1d4ed8
```

**Qué salió:** (opcional, una línea) funcionó a la primera / tuve que insistir / me inventó una ruta que no existe.

agrego el color en index.css, no lo hizo directo en los componentes de progreso

---
