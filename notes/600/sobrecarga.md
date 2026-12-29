# La pérdida cuadrática de la duplicación puede ser necesaria

29 de diciembre de 2026 UTC. Resultado parcial sobre [Erdős 600](https://erdosproblemaday.com/problem/600). En el primer salto, la [ganancia espectral](signos.md) permite superar la densidad de partida al duplicar parte de los vértices. En los saltos posteriores, la [comparación por duplicación y reparación](moviles.md) paga una pérdida cuadrática en la fracción duplicada. Aquí se muestra que para este tipo de transformación el exponente dos es necesario, incluso si se eligen las multiplicidades mirando el grafo entero y se permiten borrados arbitrarios.

## 1. Enunciado

Fijar $r\ge3$ y $h=r+1$. Para todo n suficientemente grande existe un grafo G sobre n vértices tal que
$$
       e(G)\ge n^2\exp(-C_r\sqrt{\log n}),
       \qquad\text{cada arista pertenece a exactamente }r-1\text{ triángulos}.
$$
Sea H cualquier grafo cuyas posiciones se proyectan a los vértices de G, de modo que toda arista de H se proyecte a una de G. Sean $w_v$ los tamaños de las fibras. Se permiten fibras vacías. Si $w_v\le B$ para un entero $B\ge2$, el número de posiciones es $N=(1+\theta)n$ con $\theta\ge0$, y toda arista de H está en a lo sumo r triángulos, entonces
$$
 \frac{e(H)}{e(G)}
 \le (1+\theta)^2-
       \frac{\theta^2}{\binom h2 (B-1)^2 B^{h-2}}
       +O_r\big(B^2\exp(-\sqrt{\log n}/16)\big).                             \tag{1}
$$
No se requiere que las aristas de H conserven un testigo. La construcción de G es simultánea para todas las elecciones indicadas.

En particular, para $B=2$ y $e^{-\sqrt{\log n}/40}\le\theta\le1$ la densidad $2e(H)/N^2$ es a lo sumo $(1-c_r\theta^2)2e(G)/n^2$ con $c_r>0$ fijo. Para multiplicidades ordinarias de uno o dos se puede suprimir $B^{h-2}$ en el denominador de (1). Estos ejemplos no están identificados como óptimos. Por tanto la barrera no determina la pérdida cuando se comparan los máximos de Erdős.

## 2. Un sistema de cliques con recuentos uniformes

Construiremos una lista $\mathcal L$ de h-tuplas ordenadas de puntos distintos del suelo de n vértices. Llamar bloque a la tupla considerada como conjunto. Sus propiedades serán las siguientes.

* Hay $|\mathcal L|\ge n^2\exp(-C_r\sqrt{\log n})$ bloques. Cada par de puntos aparece a lo sumo en un bloque. Si tres puntos distintos aparecen dos a dos en bloques, los tres están en el mismo bloque.
* Para todos los subconjuntos $S_1,\ldots,S_h$ del suelo, sin exigir que sean disjuntos,
$$
 \left|\frac{\#\{(v_1,\ldots,v_h)\in\mathcal L:\ v_j\in S_j\ \forall j\}}
                    {|\mathcal L|}
           -\prod_{j=1}^h\frac{|S_j|}{n}\right|\ll_h \exp(-\sqrt{\log n}/16).
                                                                               \tag{2}
$$

Sea $b=\lfloor\exp(\sqrt{\log n})\rfloor$ y $m=\lfloor n/b\rfloor$. Primero prepararemos un sistema pequeño sobre b índices y luego sustituiremos cada índice por m puntos. Los menos de b puntos sobrantes no se usarán en los bloques.

### 2.1. Sistema pequeño

Elegir $R=\lfloor b^{5/4}\rfloor$ tuplas de h índices por elecciones independientes y uniformes en cada coordenada, con reemplazo. La proporción de tuplas en cada producto de h subconjuntos de índices difiere de la medida producto en a lo sumo $\epsilon=b^{-1/16}$ con probabilidad tendente a uno, simultáneamente para todos los productos. Para uno fijo, la cota de Hoeffding para el fallo es $2\exp(-2\epsilon^2 R)$, y hay $2^{bh}$ elecciones. También sirve la cota de martingala detallada abajo.

Retirar las tuplas con índices repetidos, las que intervienen en una coincidencia de dos índices distintos con otra tupla y las que intervienen en un ciclo de tres tuplas distintas con tres intersecciones en índices distintos, una por cada pareja. El número esperado de retiradas es
$$
                     O_h(R/b+R^2/b^2+R^3/b^3)=O_h(b^{3/4}).
$$
Para el último término, una vez elegidas las tres parejas de posiciones, una entre cada par de tuplas y con posiciones distintas en cada tupla, se requieren tres igualdades de variables independientes. Por Markov se puede realizar todo retirando a lo sumo b tuplas. Quedan $R'\sim R$ tuplas con error $O_h(\epsilon)$ y las condiciones de pares y tríos requeridas en los índices.

El mismo control vale para las medias de $\prod_j f_j(i_j)$ con $0\le f_j\le1$ sobre los índices. Basta integrar la desigualdad para $S_j=\{i:f_j(i)\ge z_j\}$ en los niveles $0\le z_j\le1$.

### 2.2. Bloques transversales en h partes

Usar h partes numeradas desde 0 hasta $h-1$, cada una con posiciones $1,\ldots,m$. Construir un conjunto D de enteros entre cero y $m/(2h)$, de tamaño al menos $m\exp(-O_h(\sqrt{\log m}))$, en el que toda relación
$$
            a u+b' v=(a+b')w,\qquad
            a,b'\ge1,\quad a+b'<h,\quad u,v,w\in D
$$
con coeficientes enteros exija $u=v=w$. Damos la construcción de esfera de Behrend para fijar los parámetros. Tomar $d=\lceil\sqrt{\log m}\rceil$, $s=\lfloor(m/(2h))^{1/d}/h\rfloor$ y números de d cifras en base $hs$ con cifras en $\{0,\ldots,s-1\}$. Sus valores son menores que $(hs)^d\le m/(2h)$. Conservar una clase de igual suma de cuadrados de las cifras que tenga al menos $s^d/(1+ds^2)$ elementos. Se logra el tamaño pretendido ya que $s\ge(m/(2h))^{1/d}/(2h)$ para m grande y $\log s=O(\sqrt{\log m})$. Las operaciones de la ecuación no llevan acarreos. Una combinación convexa estricta de dos vectores distintos sobre una esfera tiene norma menor, como se deseaba.

Por $1\le x\le\lfloor m/2\rfloor$ y $u\in D$ poner un bloque que en la parte j tome la posición $x+ju$. Hay
$$
                      L=\lfloor m/2\rfloor |D|
$$
bloques y cada punto interviene en a lo sumo $|D|$ de ellos. Un par en partes distintas fija la pendiente u y el intercepto x. Si tres puntos se ven dos a dos, en partes $i<j<k$, sus pendientes satisfacen
$$
               (j-i)u_{ij}+(k-j)u_{jk}=(k-i)u_{ik}.
$$
Por tanto están en el mismo bloque.

### 2.3. Distribución en las fibras

En cada una de las $R'$ tuplas del sistema pequeño insertar la construcción de h partes en las fibras correspondientes. Identificar cada parte con la fibra por una permutación uniforme independiente, usando permutaciones nuevas en cada tupla aun si comparte algún índice con otra. La lista final tiene $R'L$ elementos, en el orden que dan las coordenadas de la tupla pequeña. Su tamaño es al menos
$$
              n^2 b^{-3/4}\exp(-O_h(\sqrt{\log m}))
$$
ajustando la constante en el exponente. Todo par usado se proyecta a dos índices distintos que fijan la tupla pequeña y después determina un bloque por 2.2. Todo trío usado dos a dos se proyecta a tres índices distintos. Están en una misma tupla pequeña, que por unicidad de los pares contiene sus tres aristas, y por 2.2 el trío está en un mismo bloque.

Para subconjuntos fijos $S_1,\ldots,S_h$, sea X la cantidad de tuplas finales en el producto. Su esperanza dividida por $R'L$ es la media, en el sistema pequeño, de los productos de las fracciones de cada fibra que pertenecen al conjunto correspondiente. Por 2.1 difiere del producto de las densidades globales en $O_h(\epsilon+b/n)$, incluyendo los puntos sobrantes.

Revelar una por una las imágenes de las $hR'$ permutaciones, con a lo sumo $hR'm$ revelaciones. En una revelación, dos imágenes posibles se acoplan intercambiándolas en la permutación completa. Esto cambia el recuento X en a lo sumo $2|D|$ por la cota de incidencia de 2.2. Por ello cada incremento de la martingala de esperanzas condicionales tiene módulo a lo sumo $2|D|$. La probabilidad de desviación de X en al menos $\epsilon R'L$ es a lo sumo
$$
           2\exp\left(-\frac{\epsilon^2(R'L)^2}{8hR'm|D|^2}\right)
                     \le2\exp(-c_h\epsilon^2 R'm).
$$
Para recordar esta cota, cada incremento de media condicional cero y módulo a lo sumo c tiene momento exponencial condicional a parámetro z a lo sumo $\cosh(zc)\le e^{z^2c^2/2}$ por convexidad. Multiplicar las cotas condicionalmente y optimizar z da el exponente anterior en las dos colas. Como $\epsilon^2 R'm/n\gg b^{1/8}$, la cota admite unión sobre los $2^{nh}$ productos. Esto demuestra (2).

## 3. Contar las aristas que tienen que faltar

Tomar G como unión de las cliques completas de los bloques. Cada arista determina un único bloque y todos sus triángulos están en él. Por tanto $e(G)=\binom h2|\mathcal L|$ y toda arista tiene $h-2=r-1$ testigos.

Antes de borrar nada, el grafo sobre las fibras con todas las aristas proyectables tiene
$$
                 \sum_{(v_1,\ldots,v_h)\in\mathcal L}
                              \sum_{i<j} w_{v_i} w_{v_j}
$$
aristas. Por (2), dividido por $e(G)$ esto es $(1+\theta)^2+O_h(B^2\epsilon)$. Para verlo, expandir cada peso como suma de B indicadores de nivel, dejando sin restricción las posiciones distintas de i y j.

Los puntos con $w_v\ge2$ tienen densidad al menos $\theta/(B-1)$ y los de $w_v\ge1$ al menos $1/B$ por la media. Por (2), una fracción al menos
$$
                 \frac{\theta^2}{(B-1)^2 B^{h-2}}-O_h(\epsilon)
$$
de los bloques tiene $w_{v_1},w_{v_2}\ge2$ y las otras h menos dos fibras no vacías. Si todas las aristas proyectables de tal bloque estuvieran en H, una arista entre las fibras tercera y cuarta tendría al menos $(h-2)+2=r+1$ testigos, pues $h\ge4$. Falta por tanto al menos una arista en cada bloque de ese tipo y las pérdidas se cobran en pares disjuntos de aristas por unicidad de los bloques originales de cada par. Esto prueba (1). Si todos los pesos son positivos, se quita el factor $B^{h-2}$ en esta cuenta. Para $B=2$ y $\theta\ge e^{-\sqrt{\log n}/40}$ el error es $o(\theta^2)$ uniformemente, como se afirmó.
