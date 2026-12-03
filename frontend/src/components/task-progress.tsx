import { Progress } from '@/components/ui/progress'
import type { Task } from '@/lib/types'

type TaskProgressProps = {
  /** Las tareas que se están viendo: las mismas que pinta la lista debajo. */
  tasks: readonly Task[]
}

/**
 * Qué parte de las tareas que se están viendo está hecha.
 *
 * Cuenta solo lo que pinta la lista, no el total del equipo. Ojo: la lista
 * nunca mezcla hechas con abiertas, así que con los filtros de hoy la barra
 * marca 0 % en todas las vistas salvo en «Hecho», donde marca 100 %.
 */
export function TaskProgress({ tasks }: TaskProgressProps) {
  const total = tasks.length
  const done = tasks.filter((task) => task.status === 'done').length
  const percent = total === 0 ? 0 : Math.round((done / total) * 100)
  const summary = `${done} de ${total} ${total === 1 ? 'tarea hecha' : 'tareas hechas'}`

  return (
    <div className="mb-4 grid gap-2">
      <div className="flex items-baseline justify-between text-sm">
        <span id="task-progress-label" className="font-medium">
          Progreso
        </span>
        <span className="text-muted-foreground tabular-nums">
          {summary} · {percent} %
        </span>
      </div>
      <Progress
        // El relleno de `ui/progress.tsx` es `bg-primary` y ese fichero no se
        // edita a mano: el color del token `progress` se le pone desde aquí.
        className="bg-progress/20 [&>[data-slot=progress-indicator]]:bg-progress"
        value={percent}
        aria-labelledby="task-progress-label"
        aria-valuetext={`${summary} (${percent} %)`}
      />
    </div>
  )
}
