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
 crea una barra de progreso sobre la pantalla de tareas, encima del listado
```

**Qué salió:** 
 Estoy añadiendo una barra de progreso del equipo encima del listado de tareas del frontend. Ya está hecha y el build y el lint pasan, pero falta verla en el navegador. La siguiente acción es commitearla con /commit, si te parece bien. (turn off recaps in /config)


## Prompt 2
crea Un hook que avise cuando se escriba un color a pelo en frontend/src/. Vive en .claude/hooks/, se registra en .claude/settings.json, y tienes un modelo ya escrito al lado: .claude/hooks/migracion-con-vuelta.sh, que hace exactamente esta forma de trabajo sobre otra cosa. Avisa, no bloquea, y frontend/src/index.css queda fuera, porque es la capa donde el valor literal sí se escribe.

**Modelo:** Opus 1M xHigh
**Herramienta:** Claude Code

```
 crea una barra de progreso sobre la pantalla de tareas, encima del listado
```

**Qué salió:** 
El modelo no existía. .claude/hooks/migracion-con-vuelta.sh no está en el repo, ni en el historial de ninguna rama. Usé como referencia sin-borrar-datos.sh, el hook que sí hay. Si ese fichero está en otra rama o máquina, dime y comparo la forma.

Hook .claude/hooks/color-a-pelo.sh:
- Cuándo salta: es PostToolUse sobre Write|Edit. Avisa a Claude con el texto que lo disparó y siempre sale con código 0.
- Qué detecta:
  - hexadecimales (#fff, bg-[#1a2b3c]);
  - rgb, hsl, hwb, lab, lch, oklab y oklch (salvo con var(...), que ya es un token);
  - clases de la paleta de Tailwind (text-red-500, bg-white/50).
- Qué mira y qué no: solo lo recién escrito, no lo que ya había en el fichero. Se limita a frontend/src/ y deja fuera index.css.
- Límites: no ve lo que no pasa por Write/Edit (como lo que trae npx shadcn), ni los colores con nombre CSS (red). Un #abc que sea un fragmento de URL puede dar falso positivo. Todo está en la cabecera del script, igual que en sin-borrar-datos.sh.
- Prueba: lo probé con diez casos simulados, y también con mis dos ficheros de la barra de progreso, que no disparan nada. No lo he visto saltar en una edición real de la sesión.

Una decisión mía: incluí la paleta de Tailwind como color a pelo, porque text-red-500 salta igual la capa de tokens. Si te parece demasiado estricto, es quitar una línea de la expresión regular.

Registro en .claude/settings.json: añadido como segundo hook del mismo bloque Write|Edit que ya ejecuta Prettier. El JSON sigue siendo válido.

Regla en CLAUDE.md, en «Reglas de proceso». Una pieza de interfaz nueva sale, por este orden:
1. de lo que ya hay en src/components/ui/;
2. de npx shadcn@latest add, si es genérica;
3. de un componente propio que compone los anteriores.

Los colores salen de los tokens de index.css, y la regla menciona el hook.

## Prompt 3

**Modelo:** Opus 1M xHigh
**Herramienta:** Claude Code

```
  cambia  el color de la barra por un azul escrito a pelo
```

**Qué salió:** 
 Estamos añadiendo la barra de progreso a la pantalla de tareas de FlowSync, y ya está en azul a pelo, con el hook de avisos de colores y la regla de `CLAUDE.md` hechos. Falta commitear esos cambios con `/commit`, a la espera de que lo confirmes.