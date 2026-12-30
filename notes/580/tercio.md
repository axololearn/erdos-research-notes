# Núcleo de dos tercios con margen para ausencias

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se retira la hipótesis $4r\le k$ de [cuarto](cuarto.md).

**Teorema.** Sea R un conjunto de $k-r$ vértices de grado total al menos k en un grafo G de $2k$ vértices, con $0\le r<k$. Si
\[
                    4\delta(G[R])\ge3k-r,                         \tag{1}
\]
entonces G contiene cualquier árbol T de k vértices. Escribiendo $D=k-r-\delta(G[R])\ge1$, esto equivale a $3r+4D\le k$. No hay condiciones de grado sobre los demás vértices. Basta, por ejemplo, que $4h_{r+1}\ge3k+3r$ para algún r en la lista de grados internos de k altos de [recorte](recorte.md).

## 1. Fijar un bosque

Como en [recorte §1](recorte.md), si el número de hojas $\ell$ de T es al menos r ya se tiene la conclusión. Supongamos $\ell<r$ y sea $d=r-\ell$. Se enraíza T en una hoja y se elige sucesivamente el elegible de mayor profundidad, donde son elegibles los puntos de grado dos sin vecino hoja aún a distancia al menos tres de toda marca previa. Hay al menos d elecciones.

En efecto si se agota la lista tras M marcas, sea U la unión de las marcas y sus dos primeros antecesores. Todo elegible inicial fuera de U dista a lo sumo dos de una marca de profundidad al menos la suya. Son entonces hermanos. En cada ramificación de U hay a lo sumo tantos hermanos fuera de U eliminados así como hijos menos uno. Los puntos de ramificación fuera de U se cuentan a razón de uno por punto, también a lo sumo su número de hijos menos uno. Sumando las hojas y sus vecinos se obtiene
\[
                    k\le3M+(\ell-2)+2\ell .
\]
Basta retener d marcas.

Sea N el árbol de las no hojas de T. Llamar fijos a los $2d$ vecinos de las marcas, todos distintos. Añadir a los fijos sucesivamente cada punto de N, no marcado ni fijado, que tenga al menos dos hijos fijos, hasta que no sea posible. Se añaden $b\le\ell-2$ puntos, por ser todos ramificaciones. Todo móvil, es decir, punto de N no marcado ni fijado, tiene a lo sumo un hijo fijo. Hay
\[
                 m=k-3r+2\ell-b\ge4D+\ell+2                 \tag{2}
\]
móviles.

Vamos a insertar el bosque inducido por fijos y marcas, colocando los primeros en R y las marcas en el exterior de R. Cada marca y sus dos vecinos forman una estrella. Contraer cada una de las d estrellas disjuntas. Sigue quedando un bosque, sin aristas múltiples. Elegir una raíz por componente y recorrer en orden de padres antes de hijos. Cada pieza por insertar tiene a lo sumo una arista hacia las anteriores, entre fijos. Si es un punto único basta usar una plaza libre de R adyacente al padre, si lo hay, pues hay más de D libres por (2).

## 2. Una estrella nueva

Llamar filas a las plazas de R y columnas a las exteriores. Toda fila ve al menos $r+1$ columnas. Supongamos colocadas j estrellas, con $0\le j<d$. Escribir
\[
        t=r-j\ge\ell+1,\quad B=k+t,\quad
        f\ge k-r-2j-b\ge4D+2t-\ell+2 ,
\]
donde B es el número de columnas sin usar y f el número de filas libres. Sea F el conjunto de esas filas. Si hay contacto obligatorio con un fijo previo p, restringir a sus vecinos en R, y si no, usar todo R. Llamar compatibles a las filas permitidas. Así se pierden a lo sumo D filas, incluida la del propio p en el primer caso.

Si alguna columna libre ve dos filas compatibles de F, basta insertar la estrella. Supongamos que esto falla. Sea W el conjunto de filas compatibles de F. Sumar sobre W las ausencias de las j columnas usadas. Cada fila con a vecinos entre las B columnas libres pierde a lo sumo $a-(t+1)$ de las usadas por el grado exterior. Como cada columna libre ve a lo sumo un elemento de W, la suma de ausencias es a lo sumo $B-(t+1)|W|$.

Llamar mala a una columna usada si ve a lo sumo $D+1$ filas de F. Su número c verifica
\[
 c(f-2D-1)\le B-(t+1)(f-D),\qquad
 c\le \frac B{2D+2t-\ell+1}-(t+1).                          \tag{3}
\]
En efecto cada mala pierde al menos $f-2D-1$ miembros de W y $f-D\ge f-2D-1>0$.

Contar ahora todas las filas compatibles, descartando las que alojan alguno de los b fijos adicionales, los vecinos de una marca de columna mala y los vecinos de marca de grado en T superior a dos. En esta última exclusión se mira el grado del **vecino**, no el de la marca. Quedan al menos
\[
 A=k-r-D-b-2c-(\ell-2)\ \ge\ k-r-D-2\ell+4-2c
\]
filas. Son suficientes para que alguna columna libre vea dos de ellas. En efecto, por (3), $k-r-D\ge2k/3$ y $t\ge\ell+1$,
\[
 A\ge 2k/3+8-\frac{2B}{2D+t+2}>\frac B{t+1}.
\]
La desigualdad estricta para $t=3$ usa $(2/7+1/4)(k+3)<2k/3+8$. Para $t\ge4$ basta $(2/8+1/5)(4k/3)<2k/3$, pues $t\le r\le k/3$. Cada fila ve al menos $t+1$ de las B columnas.

Las dos filas que así se encuentran se pueden desocupar. Un ocupante, de haberlo, es vecino de una marca cuya columna ve al menos $D+2$ filas de F. Tiene a lo sumo un contacto adicional ya insertado, hacia un fijo en R. Mantener este contacto excluye a lo sumo D de las filas de F vistas por su columna. Si la otra fila elegida estaba libre, reservarla. Si hay dos ocupantes, moverlos sucesivamente a filas distintas de F, conservando siempre el contacto adicional con la posición actual del otro extremo. En cada paso sólo hay que reservar a lo sumo una fila de F además de las D exclusiones. El propio p no se mueve porque su fila no es compatible. Los dos vecinos de la estrella nueva pueden por tanto usar las dos filas elegidas, y el centro la columna libre hallada. Todas las aristas anteriores se conservan.

## 3. Cierre

Al completar el bosque quedan exactamente las m plazas interiores para los móviles. De haber una obstrucción, tomar un subconjunto mínimo imposible de las aristas restantes como en [recorte §4](recorte.md). Un móvil incidente de máxima profundidad tiene grado uno o dos en él, pues no tiene hijos móviles incidentes y tiene a lo sumo un hijo fijo. Por (2) quedan más de $4D+\ell-2$ candidatos de intercambio. El mismo argumento de transposición repara la obstrucción. Cada hoja original tiene vecino en R y se agrega por grado total.

## 4. Tres unidades de margen

La [lectura independiente](../review-580-tercio.md) obtuvo la mejora
\[
                  3r+4D\le k+3, \qquad
                  4\delta(G[R])\ge3k-r-3                       \tag{4}
\]
como dos formas equivalentes de la hipótesis. Así $3r\le k-1$. Se mantiene el resultado bajo (4), incluidos los casos pequeños.

Si $\ell\ge r$, la contradicción de recorte §1 sigue porque $4D+r-4\le k-2r-1$. Si $\ell<r$, aún se tienen $3M\ge k-3\ell+2\ge3d+3$ y $m\ge4D+\ell-1$, suficiente para el último cambio. Durante la inserción, $f\ge4D+2t-\ell-1$.

Aquí se usa que la fila de p está ocupada cuando se determina W. La diagonal es una de las D pérdidas, luego $|W|\ge f-D+1$. Declarar ahora mala una columna usada que ve a lo sumo D filas libres. Se puede mover un vecino suyo de grado dos si la columna **no** es mala. En efecto, de los al menos $D+1$ candidatos en F, el contacto adicional, si está fuera de F, sólo excluye $D-1$ y la reserva uno más. Si el contacto está en F, es el otro ocupante recién trasladado y su propia plaza reservada ya está entre las D ausencias.

La cuenta da entonces
\[
 c(f-2D+1)\le B-(t+1)(f-D+1),\qquad
 f-2D+1\ge 2D+2t-\ell\ge t+3.
\]
Se mantiene $A\ge k-r-D-2\ell+4-2c$. Como $k-r-D\ge (2k-2)/3$, queda
\[
        A\ge(2k-2)/3+8-2B/(t+3)>B/(t+1).
\]
Para $t=3$ basta $(2/6+1/4)(k+3)<(2k-2)/3+8$ y para $t\ge4$ basta $(2/7+1/5)4k/3<2k/3$. La conclusión del §3 permanece igual.
