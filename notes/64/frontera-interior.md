# Los defectos ya presentes en un núcleo requieren coste constante

30 de diciembre de 2026 UTC. Extensión de [dos](dos.md), con sus [fuentes](frontera-bloques.md). Distinguir las excepciones anteriores a la búsqueda de caminos de aquellas creadas por la retirada de las reservas.

## 1. Una forma local de la expansión

Sea G simple y 2-conexo, J un inducido suyo de orden n. Marcar en J los vértices que tienen vecino en $G-J$ y los de grado menor que tres en G. Fijar un entero $K\ge1$ y poner
$$
                     \eta=\frac1{10(K+4)^6}.
$$
Supongamos que hay a lo sumo $\eta n$ marcados y que J cumple (1) de [dos](dos.md), con su propio orden y sus propios grados y vecindades. Supongamos también la condición local
$$
     S\subset V(J),\quad |S|\le n/2,\quad |N_J(S)|\le3
                     \quad\Longrightarrow\quad |S|\le K.                \tag{3}
$$
Entonces, para n suficientemente grande según K y $\epsilon$, **J** ya contiene ciclos de todas las longitudes pares de (2) de dos. En particular basta expansión de J de la forma $c/\log^d(2|S|)$ con c y d fijos, pues da tanto (3) para K adecuado como el límite inferior necesario de $\alpha$.

Mantener la notación de [dos §§1–2](dos.md), tomando $M=2K+\lceil20/\nu\rceil$. Para n grande $M\le H$ todavía. Las reservas y sus caminos funcionan en J, sin usar la 2-conexión ni los grados mínimos. Cuando se retiren $V(J)\setminus V(R)$, excluir de la elección de inicios las dos uniones siguientes de conjuntos conexos de R con frontera en R de tamaño a lo sumo tres y tamaño propio entre uno y M.

* $U_1$ recoge los que tienen un vecino en $V(J)\setminus V(R)$. Como en dos §2 su tamaño es $o(\nu n)$ y cada vértice suyo tiene grado en R a lo sumo $M+2$. La suma de sus grados en R es $o(n)$.
* $U_2$ recoge los que no tienen tal vecino y contienen algún marcado. Su frontera en R y en J es la misma. Por (3) cada uno tiene tamaño a lo sumo K. Para cada marcado basta el recuento por posiciones de rechazo de [cuatro §3](cuatro.md), ahora en como máximo $K+2$ pasos y con hasta tres rechazos. Hay como máximo $(K+4)^3$ secuencias, codificando los rechazos por una terna de posiciones con ceros de relleno. Por tanto $|U_2|\le(K+4)^4\eta n$ y todos sus vértices tienen grado en R a lo sumo $K+2$.

Escribir $U=U_1\cup U_2$. Queda una componente de $R-U$ de orden mayor que K. En efecto R es conexo por expansión, y de no haber tal componente tendríamos $U\ne\varnothing$ y
$$
 |R|\le |U|+K\sum_{v\in U}d_R(v)
     \le o(n)+(K+4)^4\eta n(1+K(K+2))\le o(n)+n/10,
$$
imposible por (3) de cuatro.

Todo conjunto pequeño considerado en la definición de U que toque esa componente tiene la misma frontera en R, J y G, ningún marcado y tamaño a lo sumo K. Si hay uno de frontera de tamaño dos, aplicar [dos §3](dos.md). La condición de que se pueda añadir la arista de frontera y obtener un 2-conexo viene de G. La búsqueda usa sólo R y los otros subgrafos de J y sus primeros conjuntos son conexos y tocan la componente. No puede haber una frontera menor por la misma 2-conexión. Si no aparecen dos salidas, el argumento submodular de [cuatro §3](cuatro.md) une los conjuntos alrededor de las aristas de la componente hasta superar K por primera vez. Entonces se tendría frontera a lo sumo tres, tamaño a lo sumo $2K\le M$ y contacto con la componente, contradiciendo (3). Así se encuentra una arista con (5) de cuatro. Todo el resto de las pruebas se conserva, lo que demuestra la afirmación.

## 2. Consecuencia en ausencia de potencias

Fijar $\Delta$ y $0<\delta<1$. Hay constantes $N_0$ y $c_0>0$ que dependen de esos parámetros con la siguiente propiedad. Sea G suficientemente grande, simple, 2-conexo, de grado máximo a lo sumo $\Delta$ y mínimo tres salvo a lo sumo dos excepciones. Si G no tiene ningún ciclo de longitud potencia de dos, entonces contiene al menos $c_0|V(G)|$ **conjuntos disjuntos de tamaño acotado** W, cada uno de orden entre $1/\delta$ y $N_0$, con a lo sumo $\delta |W|$ vértices que tienen vecinos exteriores o son excepciones de grado, e inducido conexo. Se pueden tomar incluso sin aristas de unos a otros disminuyendo $c_0$.

Poner $a=1/40$ y $b=\delta/4$. Para un conjunto de vértices V, sea $r(V)$ el número de sus marcas según §1. Tomar una constante $0<\theta\le b$ suficientemente pequeña, como se fijará al final. Con un conjunto prohibido Y de tamaño a lo sumo $\theta|V(G)|/(4\Delta)$, elegir W no vacío de cardinal mínimo n entre los conjuntos disjuntos de Y con
$$
                         r(W)\le\theta n+b n^{1-a}.                   \tag{4}
$$
Existe porque sirve el complemento de Y, donde hay a lo sumo $2+\Delta|Y|$ marcas. Para un subconjunto de W de tamaño $1\le x\le n/2$, sea y el tamaño de su vecindad exterior en W. Si $y<x/2$, los dos lados, de tamaños $x+y$ y $n-x$, son subconjuntos propios no vacíos de W que se solapan precisamente en esa vecindad. La suma de sus marcas es a lo sumo $r(W)+2y$, pues fuera de la vecindad un punto conserva en su lado todos sus vecinos que están en W. Por minimalidad y (4),
$$
  2y> b(x^{1-a}+(n-x)^{1-a}-n^{1-a})
      \ge b(x^{1-a}-x n^{-a})
      \ge b(1-2^{-a})x^{1-a}.
$$
En el segundo paso se usa $(n-x)^{1-a}\ge(n-x)n^{-a}$. Por tanto el inducido es conexo y tiene expansión al menos $c x^{-a}$ en tamaño x, con $c=b(1-2^{-a})/2$, también cuando $y\ge x/2$. Esto implica (3) con $K=\lceil (3/c)^{1/(1-a)}\rceil$ independiente de $\theta$.

Elegir $\theta\le\eta(K)/2$. Para n suficientemente grande (4) da menos de $\eta(K)n$ marcas y se puede tomar $\epsilon=1/2$ en §1 porque $\Delta\le n^{1/2}$ y $c n^{-1/40}\ge n^{-1/34}$. Se forzaría una potencia de dos. Así el orden n está acotado, uniformemente en Y. Hay a lo sumo $\delta n$ marcas por (4), y al menos una si W es propio por conexión de G. En el rango grande de G ya es propio. Añadir W y su vecindad a Y y repetir hasta superar el umbral admisible para Y. Cada paso añade a lo sumo $(\Delta+1)N_0$ puntos, dando la cuenta lineal y la ausencia de aristas entre piezas.

Esta consecuencia de ausencia de potencias no se limita a exigir muchos ciclos cortos como [Nostos](https://doi.org/10.5281/zenodo.24635956). Los conjuntos obtenidos tienen una fracción arbitrariamente próxima a uno de sus vértices con todos los vecinos dentro. El umbral de tamaño depende de esa fracción. Por sí sola no acota por dos el **número** de vértices de frontera.
