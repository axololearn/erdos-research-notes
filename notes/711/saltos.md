# Caminos de saltos primos entre dos posiciones fijas

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-19.md) sin objeción invalidante en la versión con término de divisores. Se incorporó el refuerzo propuesto. Sin revisión humana ni formalización. Los inicios de todas las progresiones pueden ser arbitrarios. Se controla cuántos puntos intermedios se alcanzan simultáneamente desde dos posiciones x,y mediante saltos primos cortos en progresiones de pasos primos grandes.

## Grafo de coincidencias

Sean P y Q dos conjuntos de primos de $(n/2,n]$, $N=|P|+|Q|$. Sea K entero con $2\le K$ y $2K<n/2$. Para un entero $z\ne 0$ unir $p\in P$ y $q\in Q$ si $p\ne q$ y existen primos $t,u\in[K,2K)$ con
$$
                           tp-uq=z .                                   \tag{1}
$$
Los dos conjuntos de vértices se consideran disjuntos, aunque algunos primos aparezcan en ambos. La arista se etiqueta en el primer extremo con t y en el segundo con u. Esas etiquetas son únicas, pues dos soluciones darían $(t-t')p=(u-u')q$, imposible para diferencias no nulas de esos tamaños.

**Teorema.** Para cada entero fijo $d\ge 1$ el número de aristas satisface
$$
  e\ll_d
                   N^{1+1/d}\left(1+\frac{K^{2d-1}}{n}\right)^{1/d},  \tag{2}
$$

Para aplicar el resultado, tomar como P y Q los pasos de progresiones que pasan por x e y respectivamente, con $x\ne y$, y poner $z=y-x$. Un punto intermedio $w=x+tp=y+uq$ determina los dos pasos, pues cada diferencia positiva tiene un único factor primo mayor que $n/2$ en esa representación. Los puntos en que se usan dos pasos distintos están en correspondencia con un subconjunto de las aristas. Si se exige además que w pertenezca a ambas progresiones finitas, éste sigue siendo un límite superior. Así se controlan los puntos intermedios para una pareja de extremos concreta sin usar el tamaño de la unión. Se excluyen los saltos en un solo paso porque las coincidencias internas no obedecen esa unicidad de etiquetas a partir del par de pasos.

## Separación de etiquetas en un camino

En cada vértice una etiqueta de salida t fija a lo sumo una arista, pues el producto $uq=tp-z$ determina los dos factores primos de tamaños disjuntos. Una etiqueta de llegada u también fija a lo sumo una arista. En efecto $tp\equiv z\pmod u$ y p es invertible módulo u, luego t queda en una sola clase y el intervalo $[K,2K)$ contiene a lo sumo un entero de esa clase. Para el otro lado se invierte el signo de z. Quitar temporalmente las aristas con dos etiquetas iguales. La versión previa las acotaba por $N\omega(|z|)$, donde $\omega$ cuenta los primos distintos que dividen el argumento. Al final de la prueba se absorbe su contribución sin depender de ese número.

Si quedan $e_0>0$ aristas, hay un subgrafo no vacío de grado mínimo al menos $D=e_0/N$, borrando sucesivamente los vértices de grado estrictamente menor. En él, desde un vértice dado, construir recorridos de d aristas sin repetir ninguna de las $2d$ etiquetas. En el paso j se pierden como máximo $4(j-1)$ aristas por las etiquetas usadas antes, contando en ambos sentidos. Si $D\ge8d$, desde cualquier comienzo se obtienen al menos $(D/2)^d$ recorridos. No se impone una condición adicional de vértices distintos.

## Número de recorridos con los mismos extremos

Fijados los extremos $p_0,p_d$, escribir $t_j,u_j$ para las etiquetas de salida y llegada del paso j. Se tiene
$$
                t_j p_{j-1}-u_jp_j=\sigma_j z
$$
con $\sigma_j\in\{1,-1\}$ alternando. Por sustitución,
$$
   p_0 A-p_d B=z C,\quad
   A=\prod_j t_j,\quad B=\prod_j u_j,\quad
   C=\sum_{j=1}^d\sigma_j\prod_{i<j}u_i\prod_{i>j}t_i .                \tag{3}
$$
Así $\gcd(A,B)=1$, $1\le A,B\le W=(2K)^d$ y $|C|\le V=d(2K)^{d-1}$. Fijados B y C se conoce A. La factorización en primos de A y B da las etiquetas salvo a lo sumo $(d!)^2$ ordenaciones y, dado el vértice inicial, las etiquetas determinan el recorrido.

Para dos parejas $(B,C),(B',C')$ de (3), su determinante es múltiplo de $p_0$, porque $p_dB+z C\equiv0\pmod{p_0}$ y $p_0$ no divide z. Este último hecho se deduce de la primera arista, con $p_1\ne p_0$ y $u_1<p_0$. Si todas las parejas son proporcionales sólo hay una. En efecto las ternas $(A,B,C)$ serían también proporcionales y $A,B$ positivos coprimos fijan el factor.

En otro caso tomar el conjunto de parejas distintas y añadir el origen. Su envolvente convexa tiene área a lo sumo $2WV$. Triangularla usando todos esos puntos como vértices, también los situados en lados de la envolvente. Basta triangular el polígono de vértices extremos e ir insertando los puntos restantes, dividiendo una cara o las caras que tocan el lado sobre el que se inserta cada punto. Si había m parejas distintas, resultan al menos $m-1$ triángulos de área positiva. Como el determinante de dos diferencias de parejas sigue siendo múltiplo de $p_0$, cada área es al menos $p_0/2$. De ahí
$$
                      m\le1+4WV/p_0\le1+8WV/n .
$$
La misma cota incluye las parejas proporcionales y la ausencia de recorridos.

Por tanto $(D/2)^d\le N(d!)^2(1+8WV/n)$ cuando $D\ge8d$. En caso contrario $e_0<8dN$. 
Para las E aristas con etiquetas iguales usar el [argumento de la revisión](../review-711-19.md#refuerzo-para-etiquetas-repetidas-en-una-arista). Si $E\ge2d N>0$, podar ese subgrafo a grado mínimo al menos $E/N$. Desde un comienzo fijo se pueden efectuar al menos $(E/(2N))^d$ recorridos que no repiten la etiqueta de ningún paso anterior. Cada uno satisface
$$
                      (p_0-p_d)/z=\sum_{j=1}^d\sigma_j/t_j .
$$
El denominador reducido de la suma es exactamente el producto de las d etiquetas. Al multiplicar por el producto, módulo cada primo sólo sobrevive el sumando de ese primo, no nulo. Los extremos fijan por tanto el conjunto de etiquetas, con a lo sumo $d!$ órdenes y un recorrido por orden. Así $(E/(2N))^d\le N d!$, luego $E\le2dN^{1+1/d}$ también en el caso excluido de grado bajo. La suma de los dos subgrafos prueba (2). ∎

## Escala y obstáculo

Para $K^{2d-1}\le n$ la cota es $O_d(N^{1+1/d})$. Si K es subpolinómico en n y N al menos una potencia fija de n, se puede tomar d tan grande como se desee y obtener $e\le N^{1+o(1)}$. La prueba sólo usa la primalidad de los saltos en la separación local de etiquetas y la reconstrucción por el producto. La primalidad de los pasos se usa también para el determinante.

El resultado no mejora por sí solo la cota de Chen y Korsky. Por ejemplo, si $M\asymp L^3$ y hay del orden de L pasos incidentes por posición, las parejas de posiciones sólo necesitan en promedio del orden de L coincidencias, salvo factores logarítmicos, para acomodar todos los saltos primos de tamaño comparable con L. El límite superior anterior permite esa cantidad. Queda acoplar las coincidencias de varias parejas de posiciones en lugar de acotarlas por separado.

## Comprobación exacta y falsación de dos simplificaciones

[Programa](../../experiments/711/saltos.py), ejecutable mediante

    python3 -I -B experiments/711/saltos.py

En cada caso toma todos los primos permitidos en ambos lados y las quince diferencias positivas con más aristas de etiquetas distintas. El control se restringe a ese subgrafo. Para d igual a 2, 3 y 4, respectivamente, se obtuvieron 68, 0, 0 recorridos en $(n,K)=(503,16)$, luego 644, 160, 24 en $(1009,42)$ y 2592, 1408, 542 en $(2003,90)$. Se comprobaron la separación de etiquetas, la ecuación (3), los determinantes no nulos entre soluciones distintas, la cota de área y el límite por ordenaciones.

* Para $n=1009,K=42,z=4080$, de 613 a 853 existen recorridos de longitud dos por 727 con etiquetas $(79,61,73,67)$ y por 607 con $(73,67,79,61)$. Dan los mismos productos A y B. No se puede inferir el orden de las etiquetas sólo de los productos.
* Para $n=2003,K=90,z=18480$, de 1031 a 1087 existen recorridos por 1583 con etiquetas $(173,101,103,167)$ y por 1051 con $(127,107,151,163)$. Los productos son distintos. Por ello no se puede omitir toda condición de tamaño para forzar una razón única por pareja de extremos.
