# Todos los grados admisibles hasta una fracción de la escala extremal

29 de diciembre de 2026 UTC. Para [Erdős 600](https://erdosproblemaday.com/problem/600) se escribe $F_r(N)$ para el máximo número de aristas de un grafo simple con N vértices en el que cada arista tiene entre uno y $r-1$ triángulos. Esta nota amplía la [regularización por casillas](regularizacion.md) con la idea de repartir por incidencias de copias propuesta en [el dictamen de aquella nota](../review-600-13.md). Damos una plantilla de veinte casillas y ajustamos el número exacto de triángulos tras la división en tres partes.

## Grados regulares

**Teorema.** Hay una constante absoluta $c>0$ tal que para todo N suficientemente grande y todo entero D con
$$
                     1\le D\le c F_2(N)/N,\qquad 3\mid ND
$$
existe un grafo regular de grado $2D$ sobre N vértices en que cada arista está en un único triángulo.

En cualquier grafo de esta clase, el grado es par porque las aristas en cada vértice están emparejadas por los triángulos. En grado $2D$ hay $ND/3$ triángulos, lo que obliga a la divisibilidad. Así se cubren todos los grados que permiten ambas condiciones en el intervalo dado.

Si $r_N$ es el mayor grado regular de un grafo localmente lineal en N vértices, se sigue
$$
                         r_N=\Theta(F_2(N)/N)
$$
sin restricción de congruencia en N. En efecto $F_2(N)/N\to\infty$ por el [ejemplo ternario](regularizacion.md#4-composición-con-la-barrera-de-extracción), por lo que basta tomar D múltiplo de tres cerca del extremo superior. La cota contraria es inmediata. Esto relaciona, salvo constantes absolutas, el [problema regular formulado por Bertrand Haskell](https://math.stackexchange.com/questions/4720561/) con la versión sin regularidad. No determina el mayor grado exacto ni una fórmula asintótica para él.

## Lema de composición

Sea B cualquier grafo tripartito k-regular, con las tres partes de tamaño h, $k\ge1$. Para $N\ge1440h$ y todo entero $L\ge1$ que satisfaga
$$
               h\mid L,\qquad 3\mid N(L/h),\qquad
               L\le\frac{F_2(N)}{10^9 h^2 N},                            \tag{1}
$$
existe un grafo de N vértices y grado $kL$ dado por copias de B disjuntas en aristas, de modo que cada triángulo está contenido en una sola copia. No exigimos que todo el grafo tenga una tripartición.

El teorema es el caso de un solo triángulo como B, con $h=1$, $k=2$ y $L=D$. Además, usando el [grafo de doble regularidad](doble-regularidad.md) con $h=k=4r$, para **cada r fijo y todo N suficientemente grande** hay un grafo regular con exactamente r triángulos por arista, con al menos una fracción positiva dependiente de r de $F_{r+1}(N)$ aristas, en que cada reducción de j unidades del máximo exige perder una fracción $\Omega((j+\log r)/r)$ de las aristas, simultáneamente para $1\le j<r$. En efecto, se toma L múltiplo de $3h$ cerca del límite de (1). Entonces $NkL/2\gg_r F_2(N)\gg_r F_{r+1}(N)$ por la [selección de triángulos separados](extraccion.md#4-comparabilidad-con-los-máximos-para-r-fijo). La cota inferior del coste de extracción se suma copia por copia, con constante absoluta. Una cota a escala de fracción constante deja abiertas las dos preguntas sobre los máximos.

## Veinte casillas

Usar casillas $(i,j)$, con $i\in\mathbb Z/4$ y $j\in\mathbb Z/5$. Escribir $s_i=1$ si i es par y $s_i=2$ si i es impar. Las veinte líneas son las ternas
$$
                   \{(i,j),(i,j+s_i),(i+1,j)\}.
$$
Cada casilla está en tres líneas. Cada pareja está en a lo sumo una línea, porque los pares en una columna están determinados por el ciclo de paso $s_i$ y un par entre dos columnas consecutivas determina el j de la columna de llegada.

Decimos que dos casillas son adyacentes si aparecen en una línea. Tres casillas adyacentes dos a dos forman necesariamente una línea. No pueden estar en una sola columna porque ésta induce un ciclo de cinco. No pueden ocupar tres columnas porque las columnas se relacionan según un ciclo de cuatro. Entre dos columnas consecutivas i e $i+1$ los dos vecinos de $(i+1,j)$ hacia atrás son $(i,j),(i,j+s_i)$ y forman con ella una línea. En cambio los dos vecinos de $(i,j)$ hacia adelante tienen filas $j,j-s_i$, que no son adyacentes en la columna $i+1$ porque $s_i\ne\pm s_{i+1}$ módulo cinco.

## Presupuestos de las líneas

Escribir $d=L/h$. Daremos a cada línea i, numerándolas ahora de 1 a 20, un número entero $t_i$ de triángulos. Se pide
$$
           3\sum_i t_i=Nd,\qquad d\mid t_i+t_j+t_k
$$
para las tres líneas i,j,k que concurren en una casilla. Si $3\mid N$, distribuir $N/3$ entre veinte enteros $S_i$ tan iguales como sea posible y tomar $t_i=d S_i$. En caso contrario $3\mid d$ y se eligen veinte enteros $S_i$ de suma N todos congruentes con $2N$ módulo tres, difiriendo entre sí a lo sumo en tres. Es posible porque $20\cdot 2N\equiv N\pmod3$, así que después de darles el mismo residuo inicial se distribuye el resto en grupos de tres. Poner $t_i=d S_i/3$. En ambos casos se cumplen los requisitos y
$$
                     Nd/120\le t_i\le Nd/30,                            \tag{2}
$$
pues $|t_i-Nd/60|\le d$.

## Las líneas con números prescritos de triángulos

Tomar $a=\lfloor N/(360h)\rfloor$. Al muestrear a vértices de un óptimo de $F_2(N)$ y quedarse sólo con los triángulos completos,
$$
 t=F_2(a)/3
 \ \ge\ \frac{F_2(N)}{3}\frac{\binom a3}{\binom N3}
 \ \ge\ \frac{F_2(N)}{3(1440h)^3}
 \ \ge\ \frac{Nd}{15}.
$$
Se usó $a-2\ge a/2\ge N/(1440h)$ y $3\cdot1440^3\le 15\cdot10^9$ en (1). Además $3aL\le Nd/120$.

Del sistema inicial de t triángulos quitar los vértices de grado en ternas menor que L junto a sus ternas, hasta que no queden tales vértices. Se pierden a lo sumo $aL\le Nd/360$ ternas. En lo restante hacer tres copias de los vértices, una por parte, y usar las seis asignaciones de cada terna a las tres partes. Cada arista pertenece a un único triángulo, por la misma proyección de [la regularización inicial](regularizacion.md#2-preparación-de-los-triángulos). Hay al menos $\max_i t_i$ triángulos, y cada vértice de cada parte está en al menos $2L$ triángulos.

Proteger L triángulos por vértice. Se protegen a lo sumo $3aL\le\min_i t_i$ triángulos por (2). En cada línea i tomar una copia del sistema tripartito y conservar exactamente $t_i$ triángulos incluyendo todos los protegidos. Se conservan sólo sus aristas. Continúa habiendo un solo triángulo en cada arista, pues cada arista conservada se retuvo con su único triángulo. Los sistemas de las veinte líneas tienen las mismas cantidades de vértices en cada parte, y cada uno de éstos tiene al menos L incidencias con triángulos.

## Reparto y verificación

Asignar biunívocamente las tres partes de cada sistema a las tres casillas de su línea. Por cada triángulo T de ese sistema se colocará una copia de B. Por cada incidencia entre T y un vértice v en su casilla, preparar h objetos $(v,T,b)$ con $1\le b\le h$, uno para cada vértice de la correspondiente parte de B. El nombre de v incluye la línea.

En una casilla compartida por i,j,k, la lista tiene $h(t_i+t_j+t_k)$ objetos. Por cada vértice v se forma un bloque de sus objetos, ordenando primero por b y después por T, con el mismo orden de triángulos para cada b. Cada bloque tiene largo al menos L y las posiciones de dos objetos de un mismo triángulo en ese bloque están separadas por al menos L. Alternar los bloques de las líneas i,j,k en ese orden cíclico. Hay igual número de bloques por línea. Dividir la lista en posiciones consecutivas de L objetos. La cantidad de posiciones es $(t_i+t_j+t_k)/d$, entera. Un tramo de tamaño L toca a lo sumo dos bloques porque no puede contener un bloque completo y además objetos a ambos lados. Si toca dos pertenecen a líneas diferentes. Por tanto una posición representa a lo sumo un vértice v por línea, y dentro de esa línea contiene a lo sumo un objeto por triángulo.

Las posiciones son los vértices finales. En cada copia de B colocar sus vértices en las posiciones de los objetos designados y poner las aristas de B. La asignación dentro de una copia es inyectiva porque sus tres partes están en casillas distintas y en cada parte sus objetos van a posiciones distintas. Una arista determina dos casillas y su línea única. Sus dos extremos en esa línea determinan dos vértices del sistema tripartito de la línea, y éstos fijan un único triángulo de ella. De modo que una arista no se usa en dos copias de B. Para un triángulo observado, las tres casillas determinan una misma línea. En esa línea las posiciones dan tres vértices adyacentes dos a dos en el sistema tripartito, por lo que cada una de sus aristas sólo pudo usarse mediante ese mismo triángulo del sistema. Así las tres aristas observadas pertenecen a una sola copia de B.

Cada objeto aporta k aristas incidentes de su copia, sin repeticiones. El grado es $kL$ y el número de posiciones es $3\sum_i t_i/d=N$. Queda probado el lema. $\square$

## Antecedentes y alcance

La [pregunta regular](https://math.stackexchange.com/questions/4720561/) explicita las condiciones de divisibilidad y pregunta por el mayor grado posible. Esta comparación lo acota por la misma función de orden que el máximo general de aristas dividido por el orden. La búsqueda de trabajos sobre regularidad en el problema de Ruzsa y Szemerédi no fue exhaustiva y no certifica prioridad. La nota se limita a existencia y no cuenta el número de realizaciones de cada grado.
