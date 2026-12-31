# Saltos a lo largo de una etiqueta y concentración de los extremos

31 de diciembre UTC. [Enunciado, referencias y notación](frontera.md). Escribimos $g_i=\log(T/X_i)$, $X_i=s_T(n+i)$, $1\le i\le T$, $I(u)=1-u+u\log u$ para $u>0$. Se cuentan primos **distintos**, con $\omega_z(a)$ los que dividen a y no exceden z.

## 1. Un conjunto común

Fijar $0<\epsilon<1/4$ y $0<b<I(1-\epsilon)$. Para $G\to\infty$, uniformemente en $n,T$ con $G\le\log T$, existe un conjunto de posiciones B con
$$
          |B|/T\le G^{-I(2-2\epsilon)+o(1)}.
$$
Salvo a lo sumo $T G^{-I(1-\epsilon)+o(1)}$ posiciones, en **cada** i con $g_i\ge G$ se cumple lo siguiente. Poner $x=X_i,\ H=\lfloor g_i^b\rfloor$,
$$
     D=\left\lfloor\frac{\min(i-1,T-i)}{2Hx}\right\rfloor.
$$
Se tiene $D\ge\exp(g_i-\sqrt{g_i})$. Para una fracción al menos $1-g_i^{b-I(1-\epsilon)+o(1)}$ de los enteros $1\le k\le D$, la progresión
$$
           j_a=i+2akx\qquad(-H\le a\le H)                 \tag{1}
$$
tiene **todos** los $j_a$ con $a\ne0$ en B. Además
$$
 \gcd(X_{j_{-1}},X_{j_1})=x,\qquad
 \gcd(X_{j_a},X_{j_{a+1}})=x\quad(-H\le a<H).
$$

El mismo B funciona para el salto sin simetrizar. Para cada i anterior, si J se toma uniforme en las posiciones congruentes con i módulo x, entonces
$$
        \Pr(J\notin B\mid i)\le g_i^{-I(1-\epsilon)+o(1)}.       \tag{2}
$$
En particular, si falla la cota lineal, en los intervalos seleccionados por McKenna se puede tomar $G=(\log\log T)^2$. Fijado $\eta>0$, una elección de $\epsilon,b$ da un B con densidad a lo sumo $(\log\log T)^{-2(2\log2-1)+\eta}$ y probabilidad de llegada $1-o(1)$ desde la posición uniforme. En (1) entonces $H\ge(\log\log T)^c$ para algún $c=c(\eta)>0$. Es una condición de varias posiciones. La [inversión](modelo.md) por sí sola no afirma nada sobre ese salto.

## 2. Colas uniformes

Para $h\ge G$ sea $z=\exp(h/(\log h)^2)$. Tomar un intervalo de N enteros con $N\ge\exp(h/2)$ y, para cada primo $p\le z$ salvo un conjunto omitido, marcar una clase cualquiera módulo p. Suponemos que los omitidos tienen suma de recíprocos $o(\log h)$. Sea Z el número de marcas que recibe un entero uniforme del intervalo.

Para $0<t<1$ fijo se tiene $\mathbb E[t^Z]\le h^{t-1+o(1)}$. Expandir el producto de $1-(1-t)\boldsymbol1_{\text{marca}}$ hasta grado par $m=2\lceil50\log h\rceil$ da una mayorante por Bonferroni, o directamente por Taylor de $(1-v)^Z$ en $v=0$ hasta dicho grado, evaluando en $v=1-t$. Por el teorema chino cada término sin su coeficiente tiene media $1/d+O(1/N)$, d el producto de los primos correspondientes.
Los d son distintos y $z^m/N\le e^{-h/3}$ para h suficientemente grande. En el producto independiente los términos omitidos suman en valor absoluto a lo sumo $\sum_{\ell>m}(2\log h)^\ell/\ell!=O(h^{-100})$ por Mertens y la cota factorial elemental. El producto independiente vale $h^{t-1+o(1)}$ por Mertens. Aplicando Markov con $t=1-\epsilon$ resulta
$$
        \Pr(Z\le(1-\epsilon)\log h)\le h^{-I(1-\epsilon)+o(1)}.       \tag{3}
$$
Para $u=2-2\epsilon$, usar el momento binomial de orden $\ell=\lfloor(u-1)\log h\rfloor$. Por el mismo conteo de productos y Mertens,
$$
 \Pr(Z\ge u\log h)\le
 \frac{((1+o(1))\log h)^\ell/\ell!+O(z^\ell/N)}
      {\binom{\lceil u\log h\rceil}{\ell}}
 \le h^{-I(u)+o(1)}
$$
por Stirling. Aquí y en (3) los errores son uniformes dada una misma cota para la pérdida en la suma de recíprocos.

## 3. Prueba del salto

Usar los valores $h=2^rG$ con $r\ge0$ entero y $h\le\log T$. Tomar para B la unión de los sucesos $\omega_z(n+j)\ge(2-2\epsilon)\log h$. Descartar como fuentes las posiciones i donde para algún h se tenga $\omega_z(n+i)\le(1-\epsilon)\log h$. El apartado anterior y la serie geométrica dan las cotas de talla. Descartar también los i a distancia menor que $T\exp(-\sqrt{G}/2)$ de algún borde, lo que asegura la cota de D ya que $\log(4H)=o(\sqrt{g_i})$ y $g_i\ge G$.

Elegir el h con $h\le g_i<2h$. Escribir $q=(n+i)/x$, sin primos menores que T. Si $i\in B$ por este h, las posiciones congruentes con i módulo x pertenecen todas a B. En otro caso x tiene menos de $2\log h$ primos hasta z. Para a fijo no nulo, contar en $q+2ak$ los primos hasta z que no dividen $2ax$. Son marcas de una clase cada una. Los omitidos son $O(\log h)$, pues $|a|\le H$, y sus recíprocos suman $O(\log\log h)$ o menos, aun comparando con enteros consecutivos. Aplicar (3) en k. Como los nuevos primos son disjuntos de los de x, se llega a B salvo la pérdida de (3). Sumar sobre las $2H$ elecciones prueba (1). El argumento para (2) usa $q+k$ y el intervalo completo de k, también de tamaño al menos $\exp(h/2)$.

Finalmente $\gcd(q,2k)=1$ por $2k<T$ y $q$ impar. Así dos términos consecutivos de $q+2ak$ son coprimos. También $q-2k,q+2k$ son impares y su máximo común divisor divide $4k$ luego vale uno. Multiplicar por x y retener los primos menores que T conserva el máximo común divisor x.

Las cuentas no descartan la concentración. Precisamente los primos pequeños retenidos al saltar sesgan la distribución de llegada, aunque sólo se salte a una posición uniforme de la progresión.
