# Un número de Helly grande con todas las obstrucciones para dos de tamaño diez

29 de diciembre de 2026 UTC. Ejemplo que separa las hipótesis de [intersección común](contraccion.md) y de [subfamilias críticas para varios puntos](varios.md) en relación con [Erdős 644](https://erdosproblemaday.com/problem/644).

Para cada $n\ge5$ tomar un suelo V de tamaño n, fijar $W\subseteq V$ de tamaño cinco y reunir dos colecciones de filas.

* Los diez subconjuntos de tamaño tres de W.
* Los n subconjuntos $V\setminus\{x\}$ con $x\in V$.

La segunda colección es minimal con intersección vacía, luego el número de Helly es al menos n. La primera requiere tres puntos, porque dos dejan una terna sin cortar y tres puntos de W bastan. Siempre que falte una de esas ternas A en la subfamilia considerada, el par $W\setminus A$ corta a todas las demás ternas y a cada fila de la segunda colección. Por tanto hay una sola subfamilia crítica para dos, tiene diez filas y se cumple la condición local de siete.

Se pueden prolongar las ternas a tamaño $n-1$ con puntos privados distintos para obtener una familia uniforme. En cualquier transversal se puede sustituir un punto privado por un punto original de la fila en que aparece, sin aumentar el tamaño. El número de Helly sigue siendo al menos n. Por consiguiente, al tomar $q=2$ y $h=5$ en el teorema de subfamilias críticas la hipótesis permite número de Helly no acotado. El ejemplo no tiene transversal creciente.

El [programa](../../experiments/644/critical.py) comprueba la separación en cuatro órdenes antes de la prolongación. Además examina el algoritmo de pesos en las familias de todos los subconjuntos de tamaño $m-q$ sobre m puntos, para seis pares de parámetros. Cada familia es crítica para q, por el mismo argumento de tomar complementos. Se conserva un testigo fijo en cada paso sin prohibiciones adicionales. Se comprueban con enteros el decrecimiento del peso y la equivalencia entre cortar las filas elegidas y contener un término de la lista, para cada posible transversal de tamaño a lo sumo q. Es un ensayo de la actualización de las listas, separado de las pruebas de producto del argumento asintótico.
