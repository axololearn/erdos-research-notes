# Pocos puntos en cualquier cónica al imponer tope cuatro

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 1159](fuentes.md). La [revisión del argumento de los huecos](../review-1159-2.md) sugirió usar las involuciones de una cónica para excluir la densidad límite $2/3$. Aquí se usa una estimación de mezcla para excluir cualquier densidad positiva e incluso obtener un ahorro de potencia. Se emplean la [proposición clave (a) de Helfgott](https://arxiv.org/pdf/math/0509024#page=2) y el [teorema 5.4 de Tao](https://arxiv.org/pdf/math/0601431#page=17). El método de combinar crecimiento y energía multiplicativa procede del [trabajo sobre expansión de Bourgain y Gamburd](https://annals.math.princeton.edu/wp-content/uploads/annals-v167-n2-p07.pdf#page=9). No se afirma prioridad para el lema de mezcla.

## Teorema

Hay una constante absoluta $\kappa>0$ tal que si p es primo grande y S encuentra cada recta de $\operatorname{PG}(2,p)$ en uno a cuatro puntos, para toda cónica Q se tiene
$$
                         |S\cap Q|=O(p^{1-\kappa}).                      \tag{1}
$$
Se entiende que la ecuación cuadrática homogénea es no nula. En una recta sobre la clausura hay a lo sumo cuatro puntos de S, porque si contiene dos racionales es una recta racional. Esto resuelve las cónicas reducibles sobre la clausura. Basta tratar las cónicas no singulares definidas sobre el cuerpo base, pues una irreducible que no esté definida sobre él tiene a lo sumo cuatro puntos racionales por intersección con su conjugada, como en [el lema 1 de huecos](huecos.md).

## Mezcla en la recta proyectiva

Identificar Q con $\Omega=\mathbb P^1(\mathbb F_p)$ por $t\mapsto[t^2:t:1]$, con $\infty\mapsto[1:0:0]$. Para este cambio de coordenadas basta que Q tenga algún punto racional. Enviarlo a $[1:0:0]$ y su tangente a $Z=0$ deja una ecuación $XZ=aY^2+bYZ+cZ^2$, con $a\ne0$ por no singularidad. Cambiar la coordenada X da la forma pedida.

Para cada centro $O=[A:B:C]$ fuera de Q la involución $g_O$ que intercambia los dos puntos de cada cuerda por O está representada por
$$
                              X_O=\begin{pmatrix}B&-A\\ C&-B\end{pmatrix}.
$$
En efecto la recta por los parámetros t,u tiene ecuación $X-(t+u)Y+tuZ=0$, con la interpretación homogénea si alguno es infinito, y la fórmula se obtiene despejando u. Un contacto doble da un punto fijo. La matriz es invertible al estar O fuera de Q y su cuadrado es escalar. En funciones reales sobre $\Omega$ se escribe $g f(t)=f(g^{-1}t)$, con producto escalar dado por la suma ordinaria.

**Lema.** Fijar $c_0>0$ y un entero K. Para todo conjunto E de al menos $c_0p$ centros fuera de Q con a lo sumo K en cada recta, y toda función f de suma cero sobre $\Omega$, se tiene
$$
        \left|\frac1{|E|}\sum_{O\in E}\langle f,g_O f\rangle\right|
                       \le p^{-\eta}\|f\|_2^2                           \tag{2}
$$
para algún $\eta>0$ y p suficientemente grande según $c_0,K$.

Primero, $|E|=O_K(p)$ por un haz. Cada producto no identidad $g_Og_{O'}=g$ tiene a lo sumo K representaciones. Para una matriz G de g, la condición $\operatorname{tr}(X_O G)=0$ es necesaria porque $X_O^2$ es escalar, y es una ecuación lineal propia en A,B,C porque G no es escalar. Una vez elegido O queda fijado $O'$. Además, dados $u,v\in\Omega$, a lo sumo $K|E|$ parejas satisfacen $g_Og_{O'}u=v$. Fijado $O'$, los O han de estar en la cuerda de $g_{O'}u,v$ o en la tangente si coinciden.

Supongamos que falla el lema. Sobre una sucesión de primos crecientes podemos normalizar $\|f\|_2=1$ y tener valor absoluto de la media $\ge p^{-o(1)}$. Separar los centros por el carácter cuadrático del determinante. En alguna de las dos clases T se tiene simultáneamente $|T|\ge p^{1-o(1)}$ y media en valor absoluto $\ge p^{-o(1)}$, pues una de ellas aporta al menos la mitad del valor absoluto total antes de normalizar. Los productos de dos involuciones de T están en $G_0=\operatorname{PSL}_2(\mathbb F_p)$.

Escribir $b(g)=\langle f,gf\rangle$. La media de $b(g_Og_{O'})$ en $T^2$ es la norma cuadrada de la media de $g_O f$ en T, por ser involuciones. Es $\ge p^{-o(1)}$ por Cauchy. Como $|b|\le1$, una fracción $\ge p^{-o(1)}$ de las parejas tiene $b$ al menos la mitad de esa media. Ignorar las $|T|$ parejas diagonales y usar el límite K de representaciones. Se obtiene un conjunto D de productos, de tamaño $p^{2-o(1)}$, en que $b(g)\ge p^{-o(1)}$ uniformemente. En esta prueba las pérdidas $o(1)$ en exponentes pueden variar entre pasos.

Repetir Cauchy para la media de $g f$ en D. La media de $b(g^{-1}h)$ en $D^2$ es al menos $p^{-o(1)}$, así que hay al menos $p^{4-o(1)}$ parejas con $b(g^{-1}h)\ge p^{-o(1)}$. Pero por doble transitividad
$$
                     \frac1{|G_0|}\sum_{g\in G_0} b(g)^2=\frac1p.
$$
Para verlo, $G_0$ es transitivo y el estabilizador de infinito contiene todas las traslaciones. Al desarrollar el cuadrado, para un argumento t fijo la media de $(gf)(t)^2$ es $1/(p+1)$ y para dos argumentos distintos la media del producto es $-1/(p(p+1))$. Usar $\sum f=0$ y $\sum f^2=1$. Como $|G_0|=O(p^3)$, los cocientes de las parejas indicadas toman a lo sumo $p^{2+o(1)}$ valores.

Aplicar ahora el [teorema 5.4, de (ii) a (iv), de Tao](https://arxiv.org/pdf/math/0601431#page=17) con medida de conteo y conjuntos $D^{-1},D$. La proporción de parejas y el tamaño de su producto restringido admiten parámetro $p^{o(1)}$. Todas las pérdidas son polinómicas en ese parámetro. Hay por tanto un subgrupo aproximado H de tamaño $p^{2+o(1)}$ con $|H^3|\le p^{o(1)}|H|$ y un trasladado derecho Hy que contiene al menos $p^{2-o(1)}$ elementos de D.

Si H generase $G_0$, su preimagen completa en $\operatorname{SL}_2(\mathbb F_p)$ generaría todo ese grupo, pues contiene el núcleo y su imagen genera. Los tamaños de la preimagen y del producto triple son el doble de los proyectivos. La [proposición clave (a) de Helfgott](https://arxiv.org/pdf/math/0509024#page=2) con parámetro $1/2$ contradice el pequeño crecimiento del producto triple de un conjunto de tamaño $p^{2+o(1)}$.

Si el subgrupo generado es propio, por el argumento siguiente debe fijar un punto v de $\Omega$. Entonces todos los elementos de Hy envían $y^{-1}v$ a v. Los que están en D son a lo sumo $K|E|=O_K(p)$ por el conteo de cuerdas, otra contradicción.

**Justificación sobre los subgrupos.** Sea L un subgrupo propio de $G_0$ de orden al menos $p^{2-o(1)}$. Si p divide su orden, tiene un elemento de orden p que, por la forma de Jordan en característica p, es proyectivamente unipotente y fija un solo punto racional. Si L moviera ese punto, contendría por conjugación dos unipotentes con puntos fijos distintos. En coordenadas donde éstos son infinito y cero, sus potencias dan todas las matrices elementales superiores e inferiores, porque el cuerpo es primo. Generan el grupo especial por eliminación, lo que es imposible. Así L fija un punto.

Si p no divide $|L|$, cada elemento no trivial tiene dos puntos fijos en la recta proyectiva sobre la clausura. Los estabilizadores de puntos tienen tamaño a lo sumo $p+1$. En coordenadas que envían el punto a infinito, la aplicación que toma la pendiente de la transformación afín inyecta el estabilizador en el grupo multiplicativo de la clausura, pues una traslación no trivial tiene orden p. Su imagen es cíclica y el orden de un generador divide $p-1$ o $p+1$, al ser la pendiente un cociente de autovalores de una matriz sobre el cuerpo base, fijados o intercambiados por Frobenius. Contando los puntos fijos de elementos no triviales, los órdenes $m_i>1$ de los estabilizadores, uno por órbita, cumplen
$$
                   \sum_i (1-1/m_i)=2-2/|L|.
$$
Hay dos o tres órbitas para $|L|$ grande. Con dos, ambos estabilizadores son todo L. Con tres, la suma de los recíprocos supera uno y las únicas opciones ordenadas son $(2,2,m)$ o $(2,3,j)$ con $3\le j\le5$. En todos los casos $|L|\le\max(2p+2,60)$, imposible. Queda probado el lema. $\square$

## Aplicación a las secantes

Escribir $W=S\cap Q$, $r=|W|$, $E=S\setminus Q$ y $s=|S|$. Por [los momentos](secantes.md), $s=2p+O(\sqrt p)$ y hay sólo $O(p)$ rectas que encuentran S en dos o tres puntos. Se tiene $|E|\ge p/2$ para p grande. Salvo $O(p)$ pares ordenados distintos de W, la cuerda del par contiene exactamente dos puntos de E. Cada cuerda excepcional afecta como máximo dos pares. Por tanto
$$
                 \sum_{O\in E}|W\cap g_O W|\ge2r(r-1)-O(p).
$$
A la vez, (2) con $K=4,c_0=1/2$ y $f={\bf1}_W-r/(p+1)$ acota la suma por
$$
                     (s-r)\frac{r^2}{p+1}+O(p^{1-\eta}r).
$$
Comparar las dos cotas da
$$
                  r^3/(p+1)\ll r^2/\sqrt p+p+p^{1-\eta}r .
$$
Si $r\gg\sqrt p$ con una constante suficientemente grande se absorbe el primer término. Resulta (1) con $\kappa=\min(1/3,\eta/2)$. $\square$

En particular ningún número fijo de cónicas puede contener una proporción positiva de S. La prueba no limita así la concentración sobre una cúbica irreducible ni establece que exista un bloqueador con este tope.
