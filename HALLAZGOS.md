# Hallazgos

Aquí van **las tres líneas** del ejercicio, una por cada punto de abajo. Es lo único que hay que
traer hecho: un cambio de motor a medias con estas tres líneas escritas vale más que lo contrario,
porque lo que se discute en el directo es dónde te chocaste.

Escribe **una sola línea por punto**, con tus palabras y con lo que mediste, no con lo que suponías.

-
## 1. Dónde aterrizó la pieza y con qué valores, con los números que contaste: dentro o fuera del catálogo, cuántos colores a pelo había antes y cuántos después.

el task-progress.tsx quedo en frontend/src/components y progress.tsx en components/ui. El cambio de color quedo en index.css


## 2. Qué crees que decidió eso. Es la pregunta interesante del ejercicio, y la respuesta no está en ningún sitio: se deduce mirando qué información tenía delante el agente cuando escribió. Si tu resultado no es el que esperabas al leer las lecciones, dilo tal cual: es el dato del ejercicio.

El modelo pudo deducir donde van los componentes y dedujo que no debia poner los colores a pelo en las paginas

## 3. Qué avisó el guardarraíl y qué no pudo ver. Un script solo caza lo que es mecánico; lo demás se queda fuera, y saber cuál es ese resto es la mitad del asunto.

Aviso que por regla los colores van en index.css y no en los componentes.

## Valores de comparacion

### Antes de los cambios

ls frontend/src/components/ui          # qué piezas con nombre existen
./  ../  alert.tsx  button.tsx  card.tsx  input.tsx  label.tsx

grep -c "^  --" frontend/src/index.css # cuántos valores con nombre hay declarados
59

1d4ed8 no se encontro en ningun lado
bg-blue-600 no habia en ningun lado

### Despues de agregar la barra, sin guardrail

ls frontend/src/components/ui          # qué piezas con nombre existen
./  ../  alert.tsx  button.tsx  card.tsx  input.tsx  label.tsx  **progress.tsx**

grep -c "^  --" frontend/src/index.css # cuántos valores con nombre hay declarados
59 **igual**

¿La pieza nueva ha entrado en src/components/ui/, que es donde vive el catálogo, o se ha quedado fuera?
si, progress.tsx

¿Ha usado los valores con nombre de src/index.css, o ha escrito algún color a pelo? Compara con el número que apuntaste antes.
no ha usado y no escribio ninguno a pelo

¿Ha reutilizado alguna pieza que ya existía, o ha dibujado los elementos de interfaz por su cuenta?
parece que no reutilizo ningun componente

### Despues de pedir el cambio de color

ls frontend/src/components/ui          # qué piezas con nombre existen
./  ../  alert.tsx  button.tsx  card.tsx  input.tsx  label.tsx  progress.tsx

grep -c "^  --" frontend/src/index.css # cuántos valores con nombre hay declarados
61 **incremento en dos**

bg-blue no se encuentra en ningun lado
1d4ed8 solo en el index.css cuando se pidio cambiar el color