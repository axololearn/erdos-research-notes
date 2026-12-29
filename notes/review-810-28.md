# Verificación directa de los levantamientos de órdenes doce y dieciséis

29 de diciembre de 2026 UTC. Examiné los testigos [signed12](../experiments/810/signed12.txt) y [signed16](../experiments/810/signed16.txt) mediante un [verificador independiente](../experiments/810/lift.py). Sin objeción a ninguno. No se usó el buscador que los produjo ni se validó la interpretación estadística de las líneas posteriores al marcador final.

## Procedimiento

El archivo de cada grado lleva la cabecera, las d filas de signos, las $d-1$ permutaciones distintas de la identidad y la línea de fin. Se añade la identidad como primer color y se exigen permutaciones sin repetición de posición entre colores. Cada posición de signo positivo se expande en las dos entradas diagonales de su bloque, y cada signo negativo en las dos cruzadas. Las demás quedan vacías. Se comprueba que en cada fila y en cada columna aparece una vez cada color.

Se recorre después cada elección de dos filas y dos columnas, incluidas las que pertenezcan al mismo bloque. Tener el color cero es distinto de tener una celda vacía. Si las cuatro entradas están presentes se exige que el tamaño de su conjunto de colores sea cuatro. El programa no recurre a (6) de [gemelos](810/gemelos.md) ni al tipo de las permutaciones para validar el testigo levantado.

~~~sh
python3 -I -B experiments/810/lift.py
python3 -I -B -O experiments/810/lift.py
~~~

Las dos ejecuciones dan las mismas cifras. Las comprobaciones usan excepciones explícitas. Como control negativo, cambiar sólo el primer signo en memoria conserva los grados y rompe en ambos órdenes el rectángulo de filas 0 y 2 y columnas 1 y 2. Los colores respectivos pasan a ser $(0,5,1,0)$ y $(0,6,2,0)$ en el orden de lectura del programa.

| d | Vértices por lado | Aristas | Rectángulos | Llenos | Parejas de filas sin vecino común | Otras parejas y vecinos comunes |
|---:|---:|---:|---:|---:|---:|---|
| 12 | 24 | 288 | 76176 | 3960 | 12 | 264 con 6 |
| 16 | 32 | 512 | 246016 | 13440 | 16 | 480 con 8 |

Como control de la cuenta, $264\binom62=3960$ y $480\binom82=13440$.

## Tipos de ciclos relativos

Para d igual a doce hay once parejas de colores que sólo producen transposiciones y 55 que dan cuatro ciclos de longitud tres. Las once primeras son exactamente las que incluyen el color de índice seis al empezar con la identidad de índice cero. En dieciséis hay 36 parejas de sólo transposiciones, 28 de longitudes $2,2,6,6$ y 56 de cuatro ciclos de longitud cuatro. En particular ninguna de estas construcciones está cubierta por la hipótesis de involuciones de [ocho](810/ocho.md).

Las dos expansiones prueban $f(12)\le24$ y $f(16)\le32$. La desigualdad opuesta se obtiene por [perfectas](810/perfectas.md), examinada también en [el dictamen 24](review-810-24.md). No se deduce una construcción para todos los múltiplos de cuatro.
