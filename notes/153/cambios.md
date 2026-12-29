# Cuánto hay que cambiar el orden de las sumas al comprimir un Sidon

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 153](https://erdosproblemaday.com/problem/153). Un intento de crear acumulación en los extremos consiste en comprimir una construcción más regular conservando las clases de parejas de marcas. Se obtiene una obstrucción en términos del número de cambios de clase. La primera cota permite cualquier asignación de etiquetas. La segunda es mucho más fuerte para los rangos crecientes.

## 1. Cambios de etiquetas libres

Sea A un Sidon de n enteros, trasladado a $[0,D]$ con mínimo 0 y máximo D. Sea $t=n(n+1)/2$ y $S=A+A=\{s_1<\cdots<s_t\}$, admitiendo los dobles. Escribir $Q(A)=\sum_{i<t}(s_{i+1}-s_i)^2/t$. Para una inyección $\phi:A\to\mathbb Z$, poner $g(a+b)=\phi(a)+\phi(b)$ y contar
$$
 T=\#\{i<t:g(s_i)\ne g(s_{i+1})\}.
$$
Más generalmente se puede usar cualquier g en S tal que las entradas $g(a+c)$ con a variable y c fijo sean distintas. En particular se pueden separar las sumas en tramos consecutivos en cada uno de los cuales las parejas usan marcas disjuntas y usar una etiqueta distinta por tramo.

**Proposición.** Para B entero con $T\le Bn$, si $2^j n\le D$ entonces
$$
                     Q(A)\ge j/(10B+1)^2.                       \tag{1}
$$
En particular todo candidato con $Q(A)$ acotado exige $T\gg n\sqrt{\log n}$ para toda inyección.

Dividir la recta en celdas de longitud L, con $L\ge n$ entero. Si M de ellas contienen marcas, Cauchy da $n^2\le M(n+2L)$ por la unicidad de las diferencias orientadas de módulo menor que L, con n parejas diagonales. Para $r=|A\cap[0,L)|$, trasladar esa ventana por una marca c de cada celda ocupada. En $[c,c+L)$ se ven al menos r etiquetas distintas de S, de modo que hay al menos $r-1$ cambios. Cada ventana cabe en la unión de su celda y la siguiente, luego cada cambio interior se cuenta a lo sumo dos veces. Así
$$
                  n^2(r-1)\le 2(n+2L)T.
$$
Aplicar esto con $2L$ en lugar de L. Se obtiene $n|A\cap[0,2L)|\le (10B+1)L$. Hay a lo sumo $((10B+1)L/n)^2$ sumas menores que $2L$. Por Cauchy el coste recortado a $[L,2L)$ es al menos $n^2/(10B+1)^2$. Sumar con $L=2^i n$, $0\le i<j$, y usar $t\le n^2$. Lo mismo vale con $n(m+1)$ en lugar de n como escala inicial y $10R^2B+1$ en el denominador antes de elevar al cuadrado si sólo hay $n/R$ o más filas válidas c y en cada una se permiten m entradas excepcionales. En efecto se toma M para las filas válidas y cada ventana ahora muestra al menos $r-m$ etiquetas distintas.

La [cadena de Lean](lean.md) comprueba la desigualdad finita multiplicada por t para cualquier umbral entero K con $(10B+1)^2K\le j$ y la versión de filas. La demostración escrita da también el valor fraccionario.

## 2. Los rangos deben cambiar una proporción positiva de veces

Escribir ahora $A=\{a_0<\dots<a_{n-1}\}$ y tomar $\phi(a_i)=i$. Si $a_i+a_j$ es una suma, su etiqueta es $i+j$, incluso si $i=j$. La **cota de ventana** es
$$
 n|A\cap[0,L)|\le 8L+2(T+1)+32D/n                              \tag{2}
$$
para todo entero positivo L. En particular, para cualquier sucesión con $Q(A)$ acotado y $n\to\infty$, se tiene $T\gg n^2$ con constante dependiente sólo de la cota del coste.

**Prueba.** Escribir $r=|A\cap[0,L)|$. Tomar en $0\le i<r$ los índices X que fijan un nuevo máximo estricto de $ni-8a_i$, contando el primero. El máximo al final es al menos $n(r-1)-8L$ y cada nuevo máximo después del primero sube en a lo sumo n. Por ello
$$
        n r\le n|X|+8L,\qquad 8|a_i-a_k|\le n|i-k|\quad(i,k\in X).
$$

Se construye un segundo conjunto Y de al menos $n/2$ índices con
$$
               n|j-l|\le 4|a_j-a_l|\quad(j,l\in Y).
$$
Recorrer los índices de izquierda a derecha. Si en j hay algún $l>j$ con $n(l-j)>4(a_l-a_j)$, omitir $[j,l)$ y continuar en l. Si no, incorporar j a Y y seguir. Si se omiten M índices, los M huecos consecutivos de las marcas que empiezan en ellos tienen longitudes distintas por Sidon. Su suma es al menos $M(M+1)/2$ y a lo sumo $nM/4$ por telescopaje en los tramos omitidos. Esto da el tamaño requerido.

Mirar las sumas $a_i+a_j$ con $(i,j)\in X\times Y$. Dos parejas distintas con la misma etiqueta tienen $|i-k|=|j-l|\ge1$, de modo que
$$
 8|(a_i+a_j)-(a_k+a_l)|\ge8|a_j-a_l|-8|a_i-a_k|\ge n.
$$
En particular no se cuentan dos veces parejas en orden inverso. Parejas con etiquetas distintas tienen sumas distintas por Sidon. En cada tramo de etiqueta constante de longitud espacial w caben pues a lo sumo $1+8w/n$ de estas sumas. Hay $T+1$ tramos y sus longitudes suman a lo sumo $2D$. Por tanto
$$
 |X| n/2\le |X||Y|\le T+1+16D/n.
$$
Esto da (2).

Por Cauchy sobre todos los huecos, si $Q\le C$ entonces $D\le \sqrt C n^2/2$. Si $T=o(n^2)$ en una subsucesión, el error $E=2(T+1)+32D/n$ es $o(n^2)$. Usar (2) con $2L$ para bandas diádicas desde $\lceil E\rceil$ hasta D. Cada una cuesta al menos $n^2/17^2$, por lo que $Q\to\infty$, contradicción. Esto prueba el límite inferior estricto para $T/n^2$.

## 3. Alcance

En particular, una deformación creciente de un conjunto cuyas sumas se agrupan en $o(n^2)$ tramos de rango constante tendrá que cambiar una proporción positiva de las adyacencias de la lista de sumas si se pretende un coste acotado. Una adyacencia que se conserva, aun invertida, conserva el hecho de que los dos rangos sean iguales o distintos. Por ejemplo, $2pi+[i^2]_p$ para $0\le i<p$ y p primo impar tiene a lo sumo $2p-2$ cambios porque el dígito bajo de cada suma queda por debajo de $2p$. El argumento no impide que una deformación reorganice masivamente las adyacencias. Tampoco demuestra que un Sidon arbitrario tenga pocos cambios.

## 4. Forma finita y mejora escrita

La [versión de Lean](lean.md) da un umbral explícito. Para $p=2^{289K}$, si $32p\le n$ y $8p(T+1)\le n^2$ entonces $Q\ge K$. En efecto $n^2\le4D$ por el número de sumas en $[0,2D]$ para $n\ge2$. Por tanto $2p(T+1)\le D$ y $p\lfloor32D/n\rfloor\le D$. Partiendo del error entero de (2) caben $289K$ bandas hasta $2D$. Una mejora en papel con [peso logarítmico](ponderado.md) permite obtener coeficiente ocho en el término creciente.
