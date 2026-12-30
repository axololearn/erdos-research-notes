# Un conjunto de altos con muchos vecinos exteriores

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). En un grafo simple con $2k$ vértices se dan k vértices H de grado al menos k. Los otros k forman O. No se controla el grado de ningún vértice de O. La división no tiene por qué ser única.

**Teorema.** Si al menos $\lceil5k/8\rceil$ vértices de H tienen grado en H a lo sumo $\lceil k/4\rceil$, el grafo contiene todo árbol de k **vértices**. No se pone límite al grado interno de los demás altos.

## 1. La elección de la primera estrella

Sea T el árbol, con clases A y B de tamaños $a\le b$. Si $a\le1$ basta una estrella o un solo punto. En adelante $k\ge4$. Suprimir de T las hojas de B, guardando todas las de A. Llamar C a los puntos que quedaron de B. Por conexión sigue siendo un árbol y, para $t(v)=d_T(v)-1$ en C, se tiene
\[
                 t(v)\ge1,\qquad \sum_{v\in C}t(v)=a-1.
\]
Cada punto de A irá a H y cada punto de C irá a O. Al final se restituyen las hojas pospuestas por grado total.

Tomar U de $u=\lceil5k/8\rceil$ altos con grado interno a lo sumo $p=\lceil k/4\rceil$. Cada uno pierde a lo sumo p de los k lugares de O. Sea v el vértice de C de grado máximo D, con $t_* = D-1$. Si $D\le u(k-p)/k$ hay un punto de O con al menos D vecinos en U por media. Colocamos allí v y sus D vecinos en U.

En otro caso se puede poner v en un punto de O que tenga al menos a vecinos en H. En efecto, cada punto de $H\setminus U$ tiene a lo sumo $k-u-1$ vecinos en esa misma parte y como máximo up aristas en total conectan ambas partes de H. Luego
\[
                e(H,O)\ge u(k-p)+(k-u)(u+1)-up > k(a-1).
\]
Además $D>u(k-p)/k\ge k-u$. Para verificar estas dos comparaciones, si $k\ge7$ se tiene $5k/8\le u\le3k/4$. El primer miembro inferior es al menos $u(3k/2-u)+k-3u\ge 35k^2/64-5k/4> k(k/2-1)$. En la segunda basta $(5k/8)(3k/4-1)\ge3k^2/8$. Para $k=4,5,6$ las parejas $(u,p)$ son $(3,1),(4,2),(4,2)$ y ambas comparaciones son directas.

Entre los D vecinos de v en el árbol recortado, a lo sumo $a-D$ tienen otro vecino en C. En efecto cada uno de ellos conduce a otro punto de A fuera de la estrella, distinto para cada rama. El lugar elegido en O tiene al menos $a-(k-u)\ge a-D$ vecinos en U. Usarlos primero para esos puntos de A. Completar la estrella en H. Los puntos de A que pudiesen quedar en $H\setminus U$ no deberán ser padres de otro punto de C.

## 2. Ampliar por estrellas completas

Mientras falte un punto de C, tomar cualquiera adyacente a la parte colocada. Tiene un único padre ya situado, en U, y t hijos nuevos en A. Si antes se colocaron j centros de C, el primero consumió $t_*$ de la suma y cada otro al menos uno. Por tanto
\[
             j\ge1,\qquad j+t_*+t\le a,\qquad j\le a-2t.       \tag{1}
\]
Poner $R=u-a+1$. Del padre quedan disponibles en O al menos $k-p-j$ vecinos. En U quedan al menos $u-a+t=R+t-1$ puntos libres. Elegir exactamente esa cantidad de puntos libres y contar sus aristas ausentes hacia el conjunto Y de los vecinos disponibles de O. Si ningún punto de Y admite t hijos entre los elegidos, en cada columna de Y faltan al menos R aristas. Así
\[
        R(k-p-j)\le R|Y|\le (R+t-1)p,\qquad
        R(k-2p-j)\le(t-1)p.                                   \tag{2}
\]
Pero $2R>p$ y $k-2p\ge a-1$ al considerar los residuos de k módulo cuatro. Por (1) se obtiene $k-2p-j\ge 2t-1$. Así el miembro izquierdo de la segunda desigualdad es al menos $2R(t-1)+R>(t-1)p$, contradicción incluso en $t=1$.

Podemos por tanto elegir el punto de Y y situar en U los t hijos simultáneamente. Cada nuevo padre previsto para la continuación está en U. La ampliación se itera hasta que no quedan centros y la colocación de las hojas concluye la prueba.
