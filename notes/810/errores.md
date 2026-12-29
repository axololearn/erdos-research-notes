# Rango para certificados que también admiten falsos positivos

29 de diciembre de 2026 UTC. Variante de [rango](rango.md) para la [formulación bipartita](anchas.md). Se permite que los certificados se equivoquen en cualquier conjunto de posiciones.

## Lema

Sea A una matriz de presencia con coloración propia que usa a lo sumo q colores y en la que cada rectángulo lleno es multicolor. Sea B cualquier matriz de las mismas dimensiones, sobre un cuerpo, de rango a lo sumo R. Se acepta toda posición en que B sea no nula. Denotar por t el número de entradas presentes aceptadas y por E el conjunto de posiciones ausentes aceptadas. Escribir $r_x,s_y$ para los números de presentes aceptadas en cada fila y columna. Entonces
$$
                 t^2\le q R^2\left(t+
                            2\sum_{(x,y)\in E}\min(r_x,s_y)\right).    \tag{1}
$$
En el caso de n filas, columnas y colores, con las proporciones $T=t/n^2$ y $F=|E|/n^2$ se obtiene
$$
                  T^2\le R^2(T/n+2F).                                \tag{2}
$$
La misma desigualdad (2) vale para la media de T y la de F al aleatorizar el certificado sin superar el rango R. De este modo el [límite por grado](rango.md#2-cota-superior) da también una desigualdad de error bilateral, tomando por R la dimensión de los monomios permitidos.

## Prueba

Para cada color construir un grafo cuyos vértices son las presentes aceptadas de ese color y cuyos enlaces indican que ambas posiciones cruzadas han sido aceptadas por B. Un conjunto independiente de s vértices da una submatriz cuadrada de B de orden s con diagonal no nula y con a lo sumo una entrada no nula en cada pareja de posiciones opuestas fuera de la diagonal. Como en [la cota de los conjuntos de engaño](rango.md#2-cota-superior), el producto entrada a entrada por la traspuesta tiene rango s y por tanto $s\le R^2$.

En un grafo de v vértices y e enlaces hay un conjunto independiente de tamaño al menos $v^2/(v+2e)$ si $v>0$. Basta ordenar uniformemente sus vértices y seleccionar los que preceden a todos sus vecinos. La esperanza es la suma de los inversos de uno más el grado, que satisface la desigualdad por Cauchy–Schwarz. Así $v^2\le R^2(v+2e)$ también con $v=0$.

Cada enlace necesita por lo menos una posición de E entre sus dos cruzadas, por la condición de colores en A. Una posición $(x,y)$ puede servir a lo sumo a un enlace por color, pues en A el color prescribe sus entradas de fila x y columna y. Los colores candidatos pertenecen a la intersección de las dos paletas aceptadas, de tamaño a lo sumo $\min(r_x,s_y)$. Por tanto la suma de los e está acotada por la suma de (1). Sumar las desigualdades de grafos y usar $t^2\le q\sum v^2$ concluye. En el caso cuadrado basta usar $\min(r_x,s_y)\le n$. El promedio usa convexidad de la función cuadrado.


## Afinamiento

El cálculo de la [lectura independiente](../review-810-43.md#mejora-del-término-de-error) da además
$$
                 T^2\le R^2\left(T/n+2TF/(T+F)\right)
$$
con valor cero del cociente cuando ambas proporciones se anulan. En efecto, si $a=r_x/n$ y b es la proporción de ausentes aceptadas en la fila x, su contribución a la suma en (1) es a lo sumo $n^2 ab$. Como $a+b\le1$, se tiene $ab\le ab/(a+b)=a-a^2/(a+b)$ con la misma convención. Al promediar conjuntamente en las filas y en la aleatoriedad del certificado, Cauchy da $\mathbb E[a^2/(a+b)]\ge T^2/(T+F)$. Esta estimación en (1) y la convexidad del cuadrado a la izquierda prueban la versión afinada.
