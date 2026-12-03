# Convenciones de interfaz

Fuente única de las reglas de interfaz del frontend de FlowSync. `CLAUDE.md` la importa con `@`: si una regla cambia, se cambia aquí y en ningún otro sitio.

## 1. Los colores son tokens y solo se escriben en `frontend/src/index.css`

Un color nuevo se declara como variable CSS en `frontend/src/index.css` (en `:root` y en `.dark`), se expone a Tailwind en el bloque `@theme inline` como `--color-<nombre>`, y en los componentes se usa por su clase (`bg-<nombre>`, `text-<nombre>`…) o por `var(--<nombre>)`. Ningún otro fichero de `frontend/src` escribe un color en hexadecimal (`#rgb`, `#rrggbb`…).

**Por qué.** El tema claro y el oscuro salen de cambiar los tokens en un solo sitio. Un hexadecimal suelto en un componente no se entera del modo oscuro y no se puede cambiar sin buscarlo fichero a fichero.

**Cómo se vigila.** El hook `PostToolUse` `.claude/hooks/colores-hex.sh` revisa lo que Claude escribe en `frontend/src` y avisa si trae un hexadecimal fuera de `index.css`. **Avisa, no bloquea**: el cambio se aplica, y el aviso dice qué colores ha visto para moverlos a un token.

## 2. Una pieza nueva de interfaz sale de shadcn/ui y vive en `frontend/src/components/ui/`

Antes de escribir a mano un control genérico (barra de progreso, diálogo, desplegable, pestañas…), se busca en shadcn/ui y se trae con `npx shadcn@latest add <componente>` desde `frontend/`. El componente queda en `frontend/src/components/ui/` y no se edita a mano. Lo propio de FlowSync va en `frontend/src/components/` y compone esas piezas (por ejemplo, `task-progress.tsx` envuelve `ui/progress.tsx`).

Después de cada `add`, y antes de commitear, se revisan dos cosas:

- **El diff de `package.json` y `package-lock.json`.** Solo entra lo que el componente necesita de verdad; casi todo sale ya de `radix-ui`.
- **Los imports del fichero generado.** Tienen que usar los alias de `components.json` (`@/lib/utils`, `@/components/ui`…).

**Por qué.** Al traer `progress`, el CLI generó `import { cn } from "cn"` en vez de `@/lib/utils` e instaló un paquete de npm ajeno llamado `cn`. Hubo que deshacer la dependencia y corregir el import. Arreglar así un fichero generado es la única excepción a «no se edita a mano», y se dice en el commit.
