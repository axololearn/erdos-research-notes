# El umbral de Varadarajan si no hay repeticiones en las filas

29 de diciembre de 2026 UTC. Segundo enfoque para el [19](frontera.md). Se permite cambiar la precoloración. El punto de partida es la partición en paletas del [trabajo de Varadarajan, teoremas 3.7 y 3.8](https://doi.org/10.5281/zenodo.24989186). Se elimina la condición sobre los grados en todas las columnas en el caso sin reparaciones y se llega a $k=m-1$.

**Proposición.** Sea L una recta de k puntos y Q su exterior de m puntos, $k,m\ge 2$, $k\ge m-1$. Las trazas de las rectas que contienen al menos dos puntos de Q forman un espacio lineal sobre Q. Supongamos que este espacio admite una coloración propia con m colores tal que, para cada punto i de L, las trazas de las rectas por i tienen colores distintos. Entonces el espacio entero se puede colorear con $k+m$ colores.

En particular basta EFL(m) si cada punto de L está en a lo sumo una recta distinta de L que contiene al menos dos puntos exteriores. En este caso dicha hipótesis adicional sobre colores se cumple automáticamente. La proposición también permite varias de esas rectas por fila. Que exista una coloración propia con m colores sin la condición sobre las filas no es suficiente para aplicar la prueba.

## 1. Los colores que se reservan

Escribir E para los m colores de las trazas y D para otros k colores. Llamar anclada a una traza que lleva un punto de L, libre a las demás. Transferir los colores a las rectas correspondientes. Quedan L y las parejas de un punto de L con uno de Q. Estas parejas son las aristas de un grafo bipartito de filas y columnas. La fila i es el punto i de L. Una fila es activa si lleva una traza anclada. Sean a el número de filas activas y $b=k-a$ el de vacías. Una columna es pura si no lleva ninguna traza anclada.

A una fila activa le quedan a lo sumo $m-2$ aristas, a una vacía m. A una columna pura le quedan k, a las demás a lo sumo $k-1$. Cada columna carece de al menos un color de E, pues hay a lo sumo $m-1$ trazas por punto.

Si damos a L un color $\lambda\in D$, basta colorear por anticipado algunas aristas usando E, de forma que cada columna pura reciba al menos una y cada fila vacía al menos $\max(0,m-k+1)$. Entonces el grado máximo restante será a lo sumo $k-1$, y el teorema de coloración de aristas de König con $D\setminus\{\lambda\}$ concluye la prueba. Si alguna traza libre pasa a color $\lambda$, no hay conflicto, pues es disjunta de L, y el mismo razonamiento se mantiene.

### Completar las columnas puras

Suponer que ya se han cumplido las demandas de las filas vacías con entradas de E sólo en esas filas. En cada columna pura pendiente elegir un color de E ausente en las trazas que la tocan. Sea $t_e$ la cantidad total de entradas ya dadas con e y las que ahora se piden de ese color. Se contará a lo sumo una por columna para cada e.

Si $p_e$ filas activas ya ocupan e en una traza, entonces
$$
                  2p_e+t_e\le m.
$$
En efecto, esas trazas de e son disjuntas en Q, de tamaño al menos dos, y no tocan ninguna de las columnas contadas. Si $k\ge m$, o si $k=m-1$ y $t_e\le m-1$, se deduce $p_e+t_e\le k$. Para los $t_e$ pendientes o ya dados hay por tanto suficientes filas distintas que no tengan e en una traza. Conservar las ya elegidas y tomar otras distintas para las peticiones pendientes. Cada columna pendiente es pura y pide una sola entrada, así que cualquier fila sirve si no repite e. Distintos colores se asignan independientemente.

## 2. El caso $k\ge m$

Con $\lambda$ en D, si $k=m$ elegir b columnas distintas y dar una entrada a cada fila vacía en una de ellas, usando cualquier color de E ausente en esa columna. Para $k>m$ no hace falta dar ninguna. El apartado anterior termina.

## 3. El caso $k=m-1$

Si $b=0$ hay una fila activa y por tanto al menos dos columnas que no son puras. Se puede aplicar directamente el apartado 1 con $t_e\le m-2$. Suponer $b\ge1$.

Para cada $c\in E$ marcar las columnas donde c aparece en una traza anclada y las columnas donde c es el **único** color de E que falta. La suma de los números de marcas sobre c es a lo sumo $am+m$. Lo primero sale contando por cada una de las a filas las trazas ancladas que son disjuntas en esa fila. Lo segundo aporta a lo sumo una marca por columna. Fijar un c con a lo sumo $a+1$ marcas. Quedan al menos $m-a-1=b$ columnas sin marcar. En cada una falta algún color distinto de c, y c está ausente o está sobre una traza libre.

Si c no está en ninguna traza anclada, dar a L el color c. En b columnas sin marcar distintas poner un color ausente de E distinto de c, una columna para cada fila vacía. El grado máximo queda a lo sumo $m-1=k$, y ahora se puede usar D entero en el grafo restante. Esto incluye el caso sin filas activas.

Si c ya está en alguna traza anclada, dar a L el color $\lambda\in D$. Cambiar a $\lambda$ todas las trazas libres de color c. Son disjuntas entre sí y de L. En cada columna sin marcar quedan disponibles a la vez c y al menos un color de E diferente de c.

* Si $b\ge2$, elegir b columnas sin marcar. En ellas asignar c una vez a cada fila vacía mediante una biyección. Poner en cada una de las mismas columnas el otro color disponible, en la fila vacía siguiente en un orden cíclico de las b filas. Cada fila vacía recibe dos colores distintos, y cada columna elegida dos entradas en filas distintas. Al menos dos columnas llevan una traza anclada de color c, luego no están entre las elegidas ni son puras. Así, incluso después de las peticiones pendientes del apartado 1, $t_e\le m-2$ para todo e.
* Si $b=1$, elegir una columna sin marcar y una segunda columna distinta cualquiera. En la segunda tomar un color disponible de E y en la primera un color disponible de E diferente del anterior. Ambos se asignan a la única fila vacía. Hay a lo sumo $m-2$ columnas puras pues c está en una traza anclada. Como cada color se usó a lo sumo una vez para la fila vacía, $t_e\le m-1$.

En ambos casos se cumplen las condiciones del apartado 1. Esto prueba la proposición.
