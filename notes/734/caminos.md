# Los productos exactos en una proporción positiva de casillas necesitan casi tantos valores como el lado

29 de diciembre de 2026 UTC. Consecuencia para todo diseño con la multiplicidad pedida en [Erdős 734](https://erdosproblemaday.com/problem/734). La [revisión independiente de IA](../review-734-16.md) no encontró errores. Este argumento trata igualdad exacta en las casillas y permite omitir una proporción arbitraria fija menor que uno. El [argumento de Fejér](pesos.md) admite errores de aproximación y da otra tasa.

## Enunciado

En un diseño como el de [haces](haces.md), para $q=\sqrt n$ suficientemente grande y frecuencia máxima de tamaño $M=\max_k m_k\le Cq$, sean $A,B$ rectas distintas de tamaño al menos $\eta q$. Poner $I=A\setminus B$, $J=B\setminus A$ y $k_{ij}=|L_{ij}|$ para la recta determinada por $i\in I,j\in J$. Fijar $\eta,\rho,\alpha>0$. Salvo a lo sumo $\rho n^2$ pares ordenados A,B, para **toda** elección de factores positivos $u_i,v_j$ y todo conjunto Z de números positivos, la condición
$$
 \#\{(i,j): k_{ij}\in u_i v_j Z\}\ge \alpha |I||J|
$$
implica
$$
 |Z|\ge q\exp\{-C_1(\log\log q)^2\}=q^{1-o(1)},                          \tag{1}
$$
con $C_1$ según $C,\eta,\rho,\alpha$. Los factores y la lista Z pueden depender de A,B y de todo el diseño. Elegir factores constantes y todos los tamaños da una lista de orden q. No se infiere que los tamaños deban tener una representación con menos valores.

## Repeticiones de un tamaño dentro de las filas y columnas

Por [haces](haces.md), $b\le K q^2$ y $k_L\le Kq$, con K según C. Para un punto i y un tamaño k sea $c_{ik}$ el número de rectas de tamaño k por i. Sumando los pares de rectas del mismo tamaño que lo contienen,
$$
 \sum_{i,k} c_{ik}^2\le \sum_L k_L+\sum_k m_k(m_k-1)\ll q^3,
$$
donde $m_k$ es la multiplicidad de k y se usa que dos rectas distintas tienen a lo sumo un punto común. Sea $d_{iBk}$ el número de $j\in B$ distintos de i con $k_{ij}=k$. Para cada i,k los posibles j forman un conjunto de tamaño $(k-1)c_{ik}$. Los pares ordenados **distintos** de tales j pertenecen a una sola B. Al sumar por i y k,
$$
 \sum_{i,B,k}d_{iBk}(d_{iBk}-1)\le K^2q^2\sum_{i,k}c_{ik}^2\ll q^5.
$$
Al sumar sobre la elección de A por i, restringir a i de grado a lo sumo $2\sqrt b$. Resulta $O(q^6)$ en total. Los demás puntos suman $O(q^2)$ incidencias por la cuenta de haces, por lo que, salvo $\rho n^2$ excepciones en total, los dos ejes contienen $O(1)$ puntos de grado mayor y las dos sumas de repeticiones en filas y columnas de grado acotado por $2\sqrt b$ son $O(q^2)$ para cada rectángulo. Aquí se reparte el presupuesto de Markov entre ambas orientaciones y ambos recuentos.

En un rectángulo bueno, partir de las $\gg q^2$ casillas que se predicen correctamente. Suprimir las filas y columnas de grado grande cuesta $O(q)$ casillas. Suprimir las casillas cuyo tamaño aparece más de L veces en su fila o en su columna cuesta $O(q^2/L)$ por la cuenta anterior. Elegir la constante entera L suficientemente grande. En el grafo bipartito entre I y J que queda con estas aristas, quitar sucesivamente los vértices de grado menor que $c q$ y sus aristas. Esto cuesta como máximo $2Kc q^2$, así que para c suficientemente pequeño queda un grafo no vacío. En él cada tamaño aparece como mucho L veces en cada vértice, el grado mínimo es $c q$ o mayor y el tamaño en toda arista ij es exactamente $u_i v_j z_{ij}$ con $z_{ij}\in Z$.

## Caminata por las predicciones correctas

Elegir un vértice inicial fijo $i_0$ de I y dar $m=2\lceil\log q\rceil$ pasos en ese grafo, eligiendo cada vez uniformemente un vecino. Se permiten visitas repetidas. Sean $a_1,\ldots,a_m$ los tamaños leídos. Para cualquier pasado, la probabilidad condicional de cada entero es a lo sumo $L/(cq)$ y los enteros están entre 1 y $Kq$. Así para cualquier entero positivo d,
$$
 \Pr(d\mid a_j\,\big|\,\text{pasado})\le C_2/d,                             \tag{2}
$$
donde $d\mid a_j$ denota divisibilidad. Para dos tiempos distintos la probabilidad de que d divida ambos tamaños es a lo sumo $C_2^2/d^2$, condicionando en el tiempo posterior. Ninguna independencia de los pasos se necesita.

Escribir $P=\prod_{j\text{ impar}} a_j$, $Q=\prod_{j\text{ par}} a_j$ y $g=\gcd(P,Q)$. Sea $\Omega(a)$ el número de factores primos con multiplicidad. Por (2),
$$
 \mathbb E\sum_{j=1}^m\Omega(a_j)
 \le C_2m\sum_{p\le Kq,\ p\text{ primo}}\frac1{p-1}
 \ll m\log\log q.                                                            \tag{3}
$$
Para la última cota basta observar que $\sum_{p\le X}1/p\le e\sum_{p\le X}p^{-s}$ con $s=1+1/\log X$. El producto finito de $(1-p^{-s})^{-1}$ está acotado por $\sum_{n\ge1}n^{-s}\le1+\log X$, y su logaritmo domina la suma de $p^{-s}$.

Además
$$
 \mathbb E\log g\ll m(\log m)^2.                                              \tag{4}
$$
Para los primos hasta m basta contar todos los factores de todos los pasos con (2), lo que da $O(m\sum_{p\le m}(\log p)/(p-1))=O(m(\log m)^2)$ aun sumando sobre todos los enteros desde dos. Para un primo mayor que m su valuación en g es a lo sumo la suma de las valuaciones en $\gcd(a_i,a_j)$ para i impar y j par. En efecto, el mínimo de las sumas de dos listas no negativas es a lo sumo la suma de los mínimos cruzados, por subaditividad en ambas variables. La cota de dos tiempos de (2), sumada sobre potencias de p, da coste
$$
 O\left(m^2\sum_{p>m}\frac{\log p}{p^2-1}\right)=O(m\log m)
$$
incluso sumando sobre todos los enteros mayores que m.

## Codificación y coste de la factorización

Por (3), (4) y Markov, una probabilidad al menos 1/2 corresponde a caminos que cumplen
$$
 \sum_j\Omega(a_j)\ll m\log\log q,\qquad \log g\ll m(\log m)^2.
$$
Cada trayectoria tiene probabilidad a lo sumo $(cq)^{-m}$, de modo que hay al menos $(cq)^m/2$ trayectorias buenas.

El vértice final $i_m\in I$ y la lista de m valores de Z leídos determinan exactamente
$$
 \frac P Q=\frac{u_{i_0}}{u_{i_m}}\,
             \frac{\prod_{j\text{ impar}}z_j}{\prod_{j\text{ par}}z_j}.
$$
Los factores intermedios se cancelan aun si el camino repite aristas. Aunque los factores dados sean reales, la razón de una trayectoria es racional positiva. Una vez elegida la razón y g se conocen P y Q como enteros. Para cada elección, asignar los factores primos de ambos a pasos de su paridad da a lo sumo $m^{\Omega(P)+\Omega(Q)}$ listas ordenadas de tamaños. Listados los tamaños, desde el vértice inicial hay como mucho $L^m$ maneras de reconstruir el recorrido.

Si $s=|Z|$ es finito, comparando los dos conteos resulta
$$
 (cq)^m/2\le Kq\, s^m\,\exp\{O(m(\log m)^2+m\log m\log\log q)\}\, L^m.
$$
Tomar raíces de orden m prueba (1). El argumento del recorrido sirve también en cualquier grafo bipartito de $O(q)$ vértices, grado mínimo $\gg q$, con enteros positivos $O(q)$ en las aristas y multiplicidad acotada por vértice.
