# Revisión de las coincidencias con saltos primos

29 de diciembre de 2026 UTC. Lectura adversarial por IA de [saltos](711/saltos.md) y [control de caminos](../experiments/711/saltos.py). Se examinó la versión que contiene $N(1+\omega(|z|))$ en (2). No encontré fallo invalidante. El término de divisores se puede eliminar.

## Hipótesis y prueba

* La etiqueta ajena u fija t en un vértice p por reducción módulo u porque $u<p$. El intervalo es semiabierto y mide K, así que incluso para $u=K$ queda a lo sumo un t. La etiqueta propia determina el otro producto de dos primos de tamaños separados. Si el producto requerido es no positivo la arista simplemente no existe.
* P y Q pueden solaparse. La prohibición numérica $p\ne q$ en cada arista garantiza $p_0\nmid z$ desde el primer salto. Extremos numéricamente iguales en el camino largo no invalidan el determinante ni la recuperación de A, pues el coeficiente de C sigue siendo invertible módulo $p_0$. Tampoco se necesita que los vértices interiores sean distintos. La unicidad de una arista con etiquetas dadas y punto inicial permite reconstruirlos.
* Al agregar el salto j, los parámetros se actualizan mediante $(A,B,C)\mapsto(At_j,Bu_j,Ct_j+\sigma_j B)$. Ello confirma las potencias de K y los signos de (3). La colinealidad con el origen de dos parejas $(B,C)$ basta para hacer proporcionales las ternas. No se necesita que B y C sean coprimos, basta que A y B lo sean. Esto cubre incluso $C=0$.
* La congruencia lineal homogénea en B y C se conserva para las diferencias. Los determinantes de triángulos no colineales en esa red tienen valor absoluto al menos $p_0$. La triangulación de $m+1$ puntos con h vértices en la frontera, incluyendo los de lados rectos, produce $2(m+1)-2-h\ge m-1$ caras de área positiva. La caja tiene área $2WV$, como requiere la estimación. Para $d=1$ la cota resultante es más débil que el conteo de pares y sigue siendo válida.

## Refuerzo para etiquetas repetidas en una arista

Aislar el subgrafo de las E aristas cuyas dos etiquetas coinciden, sin fijar la etiqueta. Para $E>0$ podar a grado mínimo $D=E/N$. Desde un inicio fijo, en el paso j impedir que la etiqueta sea alguna de las $j-1$ ya usadas. Se pierden a lo sumo $j-1$ posibilidades. Si $D\ge2d$, se obtienen al menos $(D/2)^d$ recorridos y cada uno satisface
$$
                 (p_0-p_d)/z=\sum_{j=1}^d\sigma_j/t_j .
$$
El denominador reducido es exactamente el producto de los primos distintos $t_j$. Al multiplicar por ese producto y reducir módulo uno de sus factores, sólo sobrevive el sumando de ese factor con residuo no nulo. Por tanto los extremos determinan las d etiquetas como conjunto, y el orden de éstas determina el recorrido. Esto da $(D/2)^d\le N d!$. Si $D<2d$ se tiene directamente $E<2dN$. En ambos regímenes
$$
                        E\le 2d N^{1+1/d}.
$$
Con d fijo se absorbe en el segundo término de (2). Para estas aristas aisladas se obtiene también $E=O(N\log(2N))$ tomando $d=\lceil\log(2N)\rceil$ si $N>0$. El argumento fue comunicado al autor.

## Control finito

Ejecuté `python3 -I -B experiments/711/saltos.py` y obtuve para los tres órdenes respectivamente $(68,0,0)$, $(644,160,24)$ y $(2592,1408,542)$. El código toma las diferencias inicialmente con signo negativo en el histograma, cambia el signo al devolverlas y asigna al extremo con producto mayor el signo positivo en el grafo de recorridos. Los signos concuerdan con la fórmula. El ensayo finito excluye etiquetas iguales, así que tampoco prueba por enumeración el refuerzo. El resultado no controla por sí solo el conjunto de todas las parejas de puntos para resolver la pregunta original.
