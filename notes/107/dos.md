# Dos polígonos justo después de la potencia de dos

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). El siguiente corolario directo de la construcción clásica sirve de comparación para los recuentos del primer ensayo. Se cuentan conjuntos de vértices en posición convexa, sin exigir el interior vacío.

**Proposición.** Para cada $n\ge5$ hay $2^{n-2}+2$ puntos en posición general que determinan exactamente dos n-gonos convexos. Los dos conjuntos de vértices son disjuntos. Si se cumple el caso n de la conjetura de Erdős y Szekeres, dos es el mínimo posible para ese tamaño.

En efecto, si se cumple la conjetura y hay a lo sumo un polígono, se podría borrar un punto para dejar $2^{n-2}+1$ sin ninguno.

## Construcción

Ordenar los puntos por abscisa creciente. Una copa tiene las pendientes sucesivas estrictamente crecientes y un arco las tiene estrictamente decrecientes. Se admiten cadenas de uno y dos puntos. Para $a,b\ge1$ existe un bloque con $\binom{a+b-2}{a-1}$ puntos en el que las copas tienen a lo sumo a puntos y los arcos a lo sumo b. Con uno de los parámetros igual a uno se usa un punto. En otro caso poner el bloque $(a-1,b)$ a la izquierda de $(a,b-1)$ con todas las pendientes de unión mayores que las interiores. Basta trasladar el segundo bloque a la derecha y suficientemente alto. Una copa mixta tiene sólo un punto del bloque derecho y un arco mixto sólo uno del izquierdo. La suma de tamaños es la identidad de Pascal. Una posición convexa en este bloque tiene tamaño a lo sumo $a+b-2$ si ambos parámetros son al menos dos, al separar las dos cadenas entre sus extremos.

Poner $L=n-2$. Para $i=0,\ldots,L$ tomar bloques $B_i$ de parámetros $(i+1,L-i+1)$. Situarlos de izquierda a derecha de forma que las pendientes entre bloques sean mayores que todas las interiores y, para $i<j<k$, toda pendiente entre $B_i,B_j$ sea inferior a cada una entre $B_j,B_k$. Se puede hacer sucesivamente eligiendo la nueva altura suficientemente grande. Esto garantiza también la posición general. En vez de $B_1$ y $B_{L-1}$ tomar un arco y una copa de $L+1$ puntos respectivamente, conservando las comparaciones entre pendientes. La suma de tamaños es $2^L+2$.

Si un polígono usa los bloques extremos i y j con $i<j$, los puntos de bloques intermedios están debajo de la recta entre sus vértices extremos. En cada bloque intermedio cabe a lo sumo un punto en su cadena inferior, por la disminución de pendiente que produciría un segundo punto. Todos los puntos del primer bloque salvo el inicial están por debajo de la recta entre vértices extremos, y en el último todos salvo el final están por encima, por la comparación de pendientes. Por tanto se usa una copa del primero y un arco del último. Sin los dos aumentos de tamaño se obtiene como máximo
$$
             (i+1)+(j-i-1)+(L-j+1)=L+1.
$$
El arco prolongado sólo añade capacidad como último bloque y la copa prolongada sólo como primero. Por ello las dos únicas posibilidades de n vértices usan los bloques 0 y 1 completos, o bien los bloques $L-1$ y L completos. En ambos casos se obtiene efectivamente un polígono convexo por las pendientes. Son disjuntos y ningún bloque por sí solo tiene n puntos en posición convexa.
