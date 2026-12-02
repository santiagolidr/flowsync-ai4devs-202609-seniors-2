import { Progress } from '@/components/ui/progress'

type TaskProgressProps = {
  /** Tareas hechas en todo el equipo, o `null` mientras no se sabe. */
  done: number | null
  /** Tareas del equipo en cualquier estado, o `null` mientras no se sabe. */
  total: number | null
}

/**
 * El porcentaje que se enseña. Redondear a secas miente en los extremos: 39
 * de 40 daría «100 %» con una tarea aún abierta, y 1 de 300, «0 %» con algo
 * ya hecho. Por eso el 100 y el 0 se reservan para cuando lo son de verdad.
 */
function percentOf(done: number, total: number) {
  const percent = Math.round((done / total) * 100)
  if (done > 0 && percent === 0) return 1
  if (done < total && percent === 100) return 99
  return percent
}

/**
 * Cuánto del trabajo del equipo está hecho. Cuenta todas las tareas, no solo
 * las de la lista: la vista por defecto deja fuera las hechas y cada filtro
 * enseña un único estado, así que medir sobre lo visible daría siempre 0 % o
 * 100 %. Por la misma razón es la misma barra con cualquier filtro.
 */
export function TaskProgress({ done, total }: TaskProgressProps) {
  // Sin tareas no hay progreso que medir: ese caso ya lo cuenta la lista.
  if (total === 0) return null

  const isLoading = done === null || total === null
  const percent = isLoading ? 0 : percentOf(done, total)
  const summary = isLoading
    ? 'Calculando…'
    : `${done} de ${total} ${total === 1 ? 'hecha' : 'hechas'} · ${percent} %`

  return (
    <div className="mb-6 grid gap-2">
      <div className="flex items-baseline justify-between gap-4 text-sm">
        <span id="task-progress-label" className="font-medium">
          Progreso del equipo
        </span>
        <span className="text-muted-foreground tabular-nums">{summary}</span>
      </div>
      {/* El `Progress` generado usa `value` para pintar pero no se lo pasa a
          Radix, que entonces lo anuncia como indeterminado. Se le dan los
          valores accesibles desde aquí en vez de editar el componente. */}
      <Progress
        value={percent}
        aria-labelledby="task-progress-label"
        aria-valuenow={isLoading ? undefined : percent}
        aria-valuetext={isLoading ? 'Calculando' : summary}
        aria-busy={isLoading}
      />
    </div>
  )
}
