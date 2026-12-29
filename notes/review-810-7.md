# Auditoría de la búsqueda de grado seis y del ejemplo de orden catorce

29 de diciembre de 2026 UTC. Revisión por IA de [seis](810/seis.md), [orders.cpp](../experiments/810/orders.cpp) y [order14.py](../experiments/810/order14.py). Versión original de la lectura identificada por los siguientes SHA-256, respectivamente.

    e2f890b3bf2c3db2c98a1c0ec31f5ad704571298bd646294a14107c4ebd0a946
    907a289a075ebb6461090bcdb372c6215167b9deaaa4439aa2704704c8e52b02
    18ff4df01091e6ca41644a66aa748418517adec46fca3e44e72a692ed7b049f5

## Prueba de agotamiento

En un ejemplo con grado seis, la primera diagonal se puede imponer porque cada color cubre exactamente una vez cada fila y cada columna. Las cinco entradas y cinco salidas de cada índice no se solapan. Queda exactamente un vecino sin dirección para doce y dos para trece. En doce esta normalización reproduce la de [mi búsqueda independiente](review-810-5.md). Para trece, cada componente de un grafo simple de grado dos es un ciclo de longitud al menos tres. La función parts escoge cada parte entre tres y el mínimo de la parte anterior y la suma pendiente. Esta lista contiene las diez particiones de trece necesarias y ninguna repetición. La expresión para D cierra cada ciclo, y en una componente de longitud dos el OR de bits coincidentes asigna correctamente un solo vecino.

El límite de intersecciones es válido en ambos sentidos. Para huecos, el rectángulo de columnas comunes carece del color diagonal porque faltan las dos cruzadas. Las demás parejas permiten los seis colores. Ningún color se repite en un rectángulo lleno de dos filas y cualquier cantidad de columnas porque dos apariciones en columnas diferentes y filas diferentes serían opuestas en un ciclo de cuatro. El mismo razonamiento vale para dos columnas.

La comprobación de prefijos exige la orientación requerida por cada columna previa, ya determinada enteramente por la fila de su índice, su diagonal y sus huecos. El complemento se restringe a los m bits antes de añadir la diagonal. Las listas de opciones se limpian para cada partición y para todos los prefijos posibles de cada fila. Se llenan con todos los subconjuntos de tamaño seis que contienen su diagonal y evitan sus huecos. Las intersecciones se calculan con las filas y columnas completas. La opción representative sólo usa automorfismos válidos. El primer ciclo permite reflexión fijando el cero y en los demás se permiten rotaciones y reflexiones independientes. El orden numérico de los bits define un mínimo en cada órbita. Aunque haya particiones con dos componentes de igual tamaño, no es necesario eliminar también la simetría entre ellas.

La extensión de un color añade una celda por cada fila pendiente en orden de menor dominio. La elección elimina de cada fila pendiente la columna usada y, si se presenta el otro cruce en esa columna, todas las columnas del soporte de la fila elegida. Ahí se lee A completa. Las columnas agotadas por los colores viejos en otras filas todavía comprueban conflictos. Si un dominio queda vacío se le elige primero y la rama termina sin ningún valor. Al volver de la recursión se reescribe la pareja de cada fila antes de usar la permutación completa. Elegir la primera celda libre de la fila cero para el color nuevo conserva alguna ordenación de toda eventual solución. La llamada first sobre esa celda tiene argumento no nulo mientras falte algún color, y los otros usos de first están protegidos por máscaras no vacías. Los contadores tienen espacio para los niveles cero a cinco y no se observa ningún salto de nivel.

## Certificado de catorce

El comando indicado con la opción de búsqueda devuelve exactamente la permutación publicada y cuenta 150 rectángulos. Para evitar comprobar una acción equivocada con el mismo traductor, rehice el ejemplo mediante potencias del elemento $(1,1)$, que tiene orden seis y recorre G. Las permutaciones de filas y columnas escritas en ciclos son respectivamente

    (2 6 4 5 3 7)(8 12 10 11 9 13)
    (0 4 2 3 1 5)(6 10 8 9 7 11)(12 13)

Aplicándolas en paralelo cero a cinco veces a la lista de catorce celdas, las 84 imágenes son distintas. Cada fila y cada columna recibe una vez cada exponente de la potencia. De las 91 parejas de filas, una tiene cero columnas comunes, 60 tienen dos y 30 tienen tres. En cada pareja comprobé que el total de colores en las columnas comunes es exactamente el doble del número de columnas comunes. Se obtienen $60+3\cdot30=150$ rectángulos llenos, todos multicolores, frente a $\binom{14}2^2=8281$ candidatos.

La búsqueda opcional que fija las órbitas y sólo comprueba cruzadas en la semilla es válida por invariancia bajo la traslación inversa de cada color. La comprobación directa final prueba el certificado con independencia de la exhaustividad de esa búsqueda. Sugiero rechazar explícitamente la ejecución bajo Python optimizado, pues los assert desaparecen con -O o con PYTHONOPTIMIZE. La ejecución documental con las aserciones habilitadas sí es válida.

## Reproducción de ambas tablas y dictamen

Ejecuté las dos compilaciones de [la nota](810/seis.md#comprobación-exhaustiva) con C++17 y optimización O3, una con la opción ALL_ROWS y la otra sin ella. Comparé por programa los tamaños de componentes y todos los contadores de las once filas de cada ejecución con la tabla escrita, incluyendo los tres ceros finales y la cantidad de soluciones. Coincidencia completa. Los totales de estados por profundidad al sumar el orden doce y las diez particiones de trece son

    con reducción     14031   796   240  0  0  0
    sin reducción    125992  6485  1920  0  0  0

El conteo etiquetado 33792, 5760, 1920 para doce coincide también con mi programa independiente al normalizar el orden de los colores adicionales y quitar la poda de parejas de prefijos iguales. Para trece este dictamen contrasta la lógica y los números del programa revisado, sin atribuirse una segunda implementación de ese orden.

No encontré una objeción matemática ni una discrepancia computacional. Junto con la exclusión de $2d-1$ de [perfectas](810/perfectas.md), revisada en [810-4](review-810-4.md), se obtiene $f(6)=14$ en esta variante.

**Cambio posterior a la lectura.** Se añadió a order14.py el control de ejecución sin optimización que se sugiere arriba. Con Python normal y la opción de búsqueda se conserva la lista de imágenes. Con optimización se interrumpe antes de verificar.
