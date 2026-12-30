# Género de las curvas de dos bloques del mismo largo

30 de diciembre de 2026 UTC. [Brindza y Pintér](https://matwbn.icm.edu.pl/ksiazki/aa/aa82/aa8237.pdf) usan el criterio de Davenport, Lewis y Schinzel por valores críticos para comparar productos de **longitudes distintas**. En la prueba de su teorema 2, pp. 306–307, estudian también factores generales bajo la condición $a A(k)>b(m-1)!$ que separa todos los valores críticos en módulo. Esto incluye longitudes iguales cuando el cociente es suficientemente grande. Plantean además una conjetura de irreducibilidad para la derivada. Aquí sólo se comparan dos productos del mismo largo, con un factor real de dilatación. Deducimos el resultado directamente por el número de nodos sin suponer irreducible ninguna derivada. [Panorama de ecuaciones en variables separadas](https://doi.org/10.1007/s10998-017-0195-y).

**Proposición.** Para $k\ge3$, $R>1$ real y $P=P_k$, la clausura proyectiva compleja de $P(Y)=RP(X)$ es irreducible. Su normalización tiene género
$$
         (k-1)(k-2)/2-\nu,\qquad
         0\le\nu\le\begin{cases}
            2\lfloor(k-1)/4\rfloor & (k\text{ impar}),\\
            4\lfloor k/6\rfloor & (k\text{ par}).
         \end{cases}
$$
Por [extremos](extremos.md) se tiene además $\nu\ll_\varepsilon k^\varepsilon$ uniformemente en R. El valor de $\nu$ para cada uno de los cocientes admisibles de longitudes de tres a veinte es cero por la [verificación modular](criticos.md). Este último hecho también es de esperar a partir de los ensayos de Brindza y Pintér sobre la derivada hasta treinta. En efecto, una órbita de valores críticos no nulos bajo Galois no se puede cortar a sí misma tras una dilatación racional $R>1$, pues sería estable bajo la dilatación. Para k par las dos posiciones reflejadas dan un solo valor y el central es racional. Si los demás puntos críticos forman una órbita y hay al menos dos valores distintos entre ellos, tampoco se pueden intercambiar con el central por una dilatación racional. Para cuatro basta verificar los signos. No usamos esos ensayos en la prueba.

**Prueba.** En el infinito la parte homogénea $Y^k-RX^k$ tiene k ceros simples, luego no hay puntos singulares allí y la curva es reducida. Los puntos singulares finitos son exactamente las parejas de puntos críticos de P con la relación de valores requerida. Cada uno es un nodo ordinario porque $P'$ tiene sólo raíces simples y reales, y la parte cuadrática diagonal en las dos traslaciones es no degenerada.

Ordenemos los $q=\lfloor k/2\rfloor$ máximos de $|P|$ de las celdas del semieje derecho, incluyendo la celda central si k es par. Sus logaritmos $a_i$ son estrictamente crecientes con primeras diferencias estrictamente crecientes. Un modo elemental de verlo es usar (2) de [extremos](extremos.md). Para cada z fijo, el logaritmo allí es estrictamente convexo en la posición x porque las dos trigammas son positivas. Tomar el máximo en z conserva la convexidad estricta, evaluando en el z óptimo del punto interior. La función prolongada es par por la sustitución $z\mapsto-z$.

Si $a_j-a_i=\log R$, necesariamente $j>i$. Al ordenar las parejas $(i,j)$ por i, también j crece estrictamente y $j-i$ decrece estrictamente por la propiedad de las primeras diferencias. Cuando k es impar, los índices i consecutivos de esta lista distan así al menos dos y $i\le q-1$, de modo que hay a lo sumo $\lfloor q/2\rfloor$ parejas. Para cada una se tienen a lo sumo dos nodos porque la reflexión invierte el signo de P y debe conservarse el signo en la pareja.

Para k par la reflexión conserva el signo y los signos en las celdas alternan, así que se consideran sólo los saltos $j-i$ pares. En esa sublista i debe aumentar al menos en tres y $i\le q-2$. Hay a lo sumo $\lfloor q/3\rfloor$ parejas y hasta cuatro nodos por pareja. Esto prueba las cotas para el número $\nu$ de nodos. En ambos casos $\nu<k-1$.

Si hubiera más de una componente, separaríamos la curva en dos partes sin componentes comunes, de grados d y $k-d$. Las intersecciones entre ellas son transversales por ser nodos. Por Bézout habría al menos $d(k-d)\ge k-1$ nodos, contradicción. La fórmula usual del género de una curva plana nodal da el resultado.
