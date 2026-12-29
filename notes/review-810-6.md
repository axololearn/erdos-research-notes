# Revisión de la búsqueda de orden trece para grado seis

29 de diciembre de 2026 UTC. Examen de [orders.cpp](../experiments/810/orders.cpp) bajo la definición de [coloración B perfecta](810/perfectas.md). Sin objeción invalidante. Ejecuté la búsqueda original con todas las primeras filas y escribí y ejecuté [check13.cpp](../experiments/810/check13.cpp) de contraste. Las cuentas de matrices coinciden y ninguna admite la coloración solicitada. Es un control por cómputo reproducible, no una formalización.

## Reducción matemática

Al fijar cualquiera de los colores, su emparejamiento perfecto permite identificar filas y columnas de modo que las trece entradas diagonales estén presentes y lleven ese color. Entre dos índices distintos i,j, las dos cruzadas no pueden estar presentes a la vez por la diagonal. Orientar de i a j si está presente la entrada $(i,j)$. Cada índice emite y recibe cinco orientaciones. Quedan dos vecinos sin orientar por índice, que forman un grafo simple dos regular, unión de ciclos disjuntos de largos al menos tres. El renombramiento común de filas y columnas permite fijar un representante por partición. En doce quedan sólo parejas disjuntas.

Dos filas con r columnas comunes utilizan $2r$ colores distintos en esas columnas. No hay repetición en fila ni columna, y de darse en posiciones opuestas habría un rectángulo prohibido. Así $r\le3$. Si i,j no están orientados en ningún sentido, las columnas i,j no son comunes y no interviene el color diagonal, por lo que $2r\le5$ y $r\le2$. Vale en columnas por transposición. Se justifican ambos filtros, incluso cuando hay menos de dos columnas comunes.

## Programa original

* El sentido inverso de cada orientación se recupera por complemento fuera de los huecos y de la diagonal. La columna b calculada al fijar una fila tiene seis bits, pues en trece se excluyen seis de la fila y dos huecos y se repone la diagonal. La restricción de prefijo usa las columnas previas en el sentido correcto. La entrada para el índice sobrante de la prueba de doce se rellena antes de copiar la tabla. Se limpian los vectores accesibles en cada cambio de partición. Las máscaras, prefijos y desplazamientos caben en un entero ordinario de 32 bits.
* La opción de primera fila aplica sólo permutaciones que conservan las posiciones de huecos y el índice cero. El producto de reflexiones en su ciclo y rotaciones o reflexiones independientes en los demás es válido. Las componentes de largo dos, en doce, admiten ambas permutaciones fuera de la primera. Tomar los mínimos de cada segmento puede realizarse con una sola permutación simultánea. Aun así, en esta revisión usé `-DALL_ROWS` para prescindir del filtro.
* Para el siguiente color se puede exigir la primera celda pendiente de la fila cero por renombramiento de los colores no utilizados. Al fijar una celda $(r,c)$ se prohíbe c a todas las otras filas pendientes y se les prohíben además todas las columnas de r si contienen c. Es la restricción exacta para ese par de celdas de igual color. La copia de dominios conserva las anteriores. Elegir la fila con menos opciones puede cambiar el orden de exploración, no el conjunto agotado. Una fila vacía no lanza ninguna rama. Al llegar a $k=d-1=5$ se han escogido las cinco permutaciones además de la diagonal. No se omite la última.

## Búsqueda propia

El programa de contraste conserva el mismo argumento matemático pero representa los 252 dominios de cada fila como cuatro palabras de 64 bits. Precalcula la compatibilidad completa para dos opciones de filas en cada pareja de índices. Al decidir una fila, intersecta inmediatamente todos los dominios restantes. Elige el menor de ellos sin imponer el orden de los índices. Cuenta las matrices y para cada una prueba las permutaciones de colores **por fila**, en lugar de buscar emparejamientos por color. En una fila nueva y para cada fila anterior se prohíbe en toda columna común cualquier color usado por la anterior en el conjunto de columnas comunes. Con una sola, esto comprueba la columna. Con varias comprueba también todos los rectángulos. El primer orden de los cinco colores se fija sólo por renombramiento. No se omite ninguna de las 252 máscaras en la primera fila. El límite de 252 es exacto por $\binom{10}5$ y se comprueba por programa.

    clang++ -std=c++17 -O3 -DALL_ROWS experiments/810/orders.cpp -o /tmp/778review13
    /tmp/778review13
    clang++ -std=c++17 -O3 -Wall -Wextra experiments/810/check13.cpp -o /tmp/778check13
    /tmp/778check13

| Largos | Matrices en ambos | Nodos de la búsqueda propia | Coloraciones |
|---|---:|---:|---:|
| 3,3,3,4 | 20736 | 4909039 | 0 |
| 3,3,7 | 26208 | 3852219 | 0 |
| 3,4,6 | 2304 | 2981093 | 0 |
| 3,5,5 | 10800 | 2976903 | 0 |
| 3,10 | 6600 | 2982429 | 0 |
| 4,4,5 | 11520 | 2658181 | 0 |
| 4,9 | 864 | 2344981 | 0 |
| 5,8 | 2400 | 2536887 | 0 |
| 6,7 | 6888 | 2508533 | 0 |
| 13 | 3880 | 2406325 | 0 |

El contraste cubre la inexistencia en orden trece. En doce la ejecución original sin reducción produjo 33792 matrices y ninguna solución. El programa de contraste de este dictamen es específico de trece. No se deduce el valor exacto del mínimo de órdenes del grado seis sólo de la búsqueda aquí descrita.
