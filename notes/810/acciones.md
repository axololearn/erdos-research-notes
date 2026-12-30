# Energía de permutaciones que extienden parte de una matriz del 810

30 de diciembre de 2026 UTC. [Contraste](frontera.md). Consecuencia de [productos](productos.md) mediante control del estabilizador de un solo punto. Todas las igualdades de permutaciones son globales.

## 1. Un grupo aproximado actuando sobre un conjunto

Considerar la relación de ternas fila, columna, color de una matriz propia del 810, con cada clase de tamaño a lo sumo n. Es una relación en que dos posiciones determinan a lo sumo una terna. Sus tres clases pueden aparecer en **cualquier** orden, que llamamos índices i, entradas u y salidas v. Identificar entradas y salidas con subconjuntos de un mismo conjunto arbitrario, inyectivamente en cada lado.

Dar a cada índice una permutación $p_i\in gQ$ donde Q es un grupo aproximado de constante acotada y cardinalidad $O(n)$ en el grupo de permutaciones, g es una permutación fija y $Q=Q^{-1}$ contiene la identidad. Entonces
$$
                    |\{(i,u,v): v=p_i(u)\}|=o(n^2),                  \tag{1}
$$
donde se cuentan sólo las ternas de la relación. Las permutaciones pueden repetirse.

En efecto, sustituir cada salida por $g^{-1}v$ y cada permutación por $g^{-1}p_i$, conservando los nombres. Suponer que hay al menos $\delta n^2$ aciertos para $\delta>0$ fijo. En el grafo bipartito de aciertos entre u y v eliminar puntos de grado menor que $\delta n/4$ hasta estabilizar. Queda un subgrafo no vacío, pues hay a lo sumo $2n$ eliminaciones y cada arista equivale a una terna.

Escoger una entrada libre de eliminación, de nombre o. Entre sus vecinos V y todas las entradas que los tocan hay al menos $(\delta n/4)^2$ aciertos. Para cada $v\in V$ escoger $r_v\in Q$ con $r_v(o)=v$, y para cada entrada u incidente con V, $s_u\in Q^2$ con $s_u(o)=u$, retrocediendo por una arista desde algún vecino. Las dos listas son inyectivas. El conjunto
$$
                   H=\{h\in Q^4:h(o)=o\}
$$
tiene tamaño acotado, sin que se suponga pequeño el estabilizador total. En efecto, los $r_v H$ son disjuntos al evaluar en o, y su unión está en $Q^5$ de tamaño $O(n)$.

Cada acierto entre esas entradas y V determina
$$
                h=r_v^{-1}p_i s_u\in H.
$$
Fijar un mismo h conservando una proporción constante de los aciertos. En esas ternas
$$
                            p_i s_u h^{-1} r_v^{-1}=1 .                \tag{2}
$$
Para usar productos §1 en cualquier orden cíclico de las clases, escribir $A_i=p_i$, $B_u=s_u h^{-1}$ y $C_v=r_v^{-1}$. Entonces $A_i B_u C_v=1$ y la ecuación puede rotarse o invertirse con cada factor. En el orden fila, columna, color se obtiene siempre $F_x G_y J_z=1$, que da (1) de productos tomando las etiquetas $F_x^{-1},G_y,J_z^{-1}$.

Si i es el color, las dos etiquetas de filas y columnas son ya inyectivas. Si i es la fila o la columna, antes del último paso descartar los índices con menos de $\eta n$ aciertos conservados, para $\eta>0$ suficientemente pequeño. Cada permutación restante coincide con a lo sumo $1/\eta$ índices en esta lista, ya que una misma entrada u y la salida que determina esa permutación sólo admiten un índice. Se puede tomar un representante de mayor número de aciertos en cada fibra reteniendo una proporción constante. Entonces también $A_i$ es inyectiva en los índices retenidos. Se contradice [productos §1](productos.md) en todos los órdenes.

## 2. Energía de extensiones arbitrarias

Ahora dar a cada índice una permutación arbitraria. Para $\eta>0$ fijo sea I el conjunto de índices con al menos $\eta n$ aciertos. Uniformemente,
$$
     |\{(i,j,k,l)\in I^4:p_i^{-1}p_j=p_k^{-1}p_l\}|=o_\eta(n^3).      \tag{3}
$$
En efecto las multiplicidades en I son a lo sumo $1/\eta$ por el argumento anterior. Si el lado izquierdo es al menos $\epsilon n^3$, al pasar al conjunto P de permutaciones distintas quedan al menos $\epsilon\eta^4 n^3$ igualdades. Luego $|P|\asymp n$ y [Tao, teorema 5.4](https://arxiv.org/pdf/math/0601431#page=17), para $P^{-1},P$ con medida de conteo, da $\gg n$ elementos de P en un traslado de grupo aproximado de tamaño $O(n)$ y constante acotada. Si el traslado es a derecha se conjuga el grupo aproximado. Aplicar (1) sólo a los índices correspondientes, conservando todas sus ternas originales. Se obtendrían $\gg n^2$ aciertos, imposible.

Por Cauchy, si $|I|\gg n$, hay $\omega(n)$ permutaciones distintas entre los cocientes $p_i^{-1}p_j$. La conclusión vale en particular para cualquier extensión a permutaciones de los emparejamientos parciales que tengan tamaño lineal, incluso después de escoger arbitrariamente la identificación entre los dos lados. No mide la frecuencia de coincidencias parciales entre cocientes diferentes.

## 3. Comprobación finita de las composiciones

[actions.py](../../experiments/810/actions.py) recorre los seis órdenes en las 1282 matrices propias del censo de orden tres, extendiendo los emparejamientos no vacíos de todas las formas posibles. Para cada entrada u y dos aristas activas $(j,u,o)$ e $(i,u,v)$ toma $s=p_j^{-1}$ y $t=p_i s$, de modo que $s(o)=u$, $t(o)=v$. Comprueba que el número de estos pasos es la suma de cuadrados de grados en la orilla de entrada, que cada o distingue las entradas usadas mediante s y que todo r de la lista con $r(o)=v$ satisface (2) con $h=r^{-1}t$. También calcula la suma de energías de los cocientes con multiplicidades. En el testigo de catorce escoge sólo la primera extensión en cada orden. La salida da número de extensiones contadas con orden, suma de pasos y suma de energías.

~~~text
1282 [23490, 159516, 507732]
(6, 4368, 1648)
~~~
