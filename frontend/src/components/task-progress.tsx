import type { Task } from '@/lib/types'

type TaskProgressProps = {
  /** Las tareas que se están viendo, ya filtradas: la barra no mira nada más. */
  tasks: readonly Task[]
}

/**
 * Qué parte de lo que hay en pantalla está hecho. Cuenta sobre las tareas que
 * se le pasan y sobre ninguna otra: no pide nada al servidor ni sabe del filtro.
 * Con la lista vacía no se pinta, porque un porcentaje de cero tareas no existe.
 */
export function TaskProgress({ tasks }: TaskProgressProps) {
  if (tasks.length === 0) return null

  const done = tasks.filter((task) => task.status === 'done').length
  const percent = Math.round((done / tasks.length) * 100)

  return (
    <div className="mb-4 grid gap-1.5">
      <div className="flex items-baseline justify-between text-sm">
        <span id="task-progress-label" className="font-medium">
          Hechas en esta vista
        </span>
        <span className="text-muted-foreground tabular-nums">
          {done} de {tasks.length} · {percent} %
        </span>
      </div>
      <div
        className="bg-primary/20 h-2 w-full overflow-hidden rounded-full"
        role="progressbar"
        aria-labelledby="task-progress-label"
        aria-valuemin={0}
        aria-valuemax={100}
        aria-valuenow={percent}
        aria-valuetext={`${percent} %: ${done} de ${tasks.length} tareas hechas`}
      >
        <div
          className="h-full rounded-full bg-[#1D4ED8] transition-[width]"
          style={{ width: `${percent}%` }}
        />
      </div>
    </div>
  )
}
