# Consecuencias en todas las progresiones de una escala

30 de diciembre de 2026 UTC. [Frontera](frontera.md). Sea $M_H$ el máximo de [pendientes](pendientes.md). El punto de partida de este argumento es una **desigualdad en una sola altura**
$$
                              M_H(x)\le A\log x .                  \tag{1}
$$
Tomamos $H\ge2$ entero y $A>0$ fijos. Las constantes positivas implícitas en las conclusiones pueden depender de ambos. La condición (1) para todo x de una sucesión divergente sería la negación del 238 para H.

## 1. Una consecuencia de la matriz

Sean C la constante absoluta de [pendientes §1](pendientes.md),
$$
       y=\frac{\log x}{2(C+1)},\qquad z=y(\log y)^8,\qquad
       N=\lfloor z^2\rfloor,\quad L=\log y.
$$
Si vale (1) y x es suficientemente grande, para **toda** elección de una clase prohibida por primo $p\le y$ hay al menos
$$
                              cN/L^2                              \tag{2}
$$
parejas de índices $1\le i<i+h\le N$, $h\le H$, que esquivan todas las clases en ambos extremos. Necesariamente h es par por la prohibición módulo dos.

En caso contrario habría una sucesión divergente de tales x con mínimo normalizado tendiendo a cero. Extender las clases de y a z arbitrariamente, sin crear parejas. Usar [mínimos §5](minimos.md) en esos mismos z, que no necesitan ser primos, con un K grande fijo. En aquella prueba el tope del primorial es $y'=z/(\log z)^8\sim y$. En ambas ramas se obtiene una cadena de longitud al menos $c_H K y'$ con $c_H>0$ independiente de K, bajo una altura de logaritmo $(C+1+o(1))y'<\log x$. Eligiendo K de antemano con $c_H K>3A(C+1)$ se contradice (1). La misma prueba permite sustituir la lista de prohibiciones por otra cada vez que se cambia x.

## 2. Parejas de primos

**Teorema.** Existen $\epsilon\in(0,1/4)$ y $c'>0$ tales que, si (1) vale para x suficientemente grande, toda progresión
$$
               P_i=a+qi,\quad 1\le i\le N,\quad
               (a,q)=1,\quad q>0,\quad 2y<P_i\le y^{2+\epsilon}
$$
contiene $\ge c'N/L^2$ parejas de primos $P_i,P_{i+h}$ para h par entre 2 y H, incluso tras prohibir en **los índices** una clase arbitraria por primo divisor de q. Se pueden elegir clases distintas en cada progresión. Sin prohibiciones, la cota inferior mejora a
$$
                     \gg R_q^2 N/L^2,\qquad R_q=q/\phi(q).          \tag{3}
$$

En efecto $q\le y^\epsilon$ para y grande. Para $p\le y$ que no divide q prohibir $i\equiv-a/q\bmod p$. Para los divisores de q tomar las prohibiciones dadas. En las parejas de (2) los dos números $P_i,P_{i+h}$ están libres de factores primos hasta y. Si alguno es compuesto, tiene un factor primo
$$
                       y<l\le y^{1+\epsilon/2}.
$$
Dados h, l y el extremo con ese factor, i cae en una clase módulo l. Quedan $N/l+O(1)$ posibilidades antes de cribar. En el nuevo índice, para cada primo hasta $y^\alpha$ ajeno a $2h$, quedan prohibidas **dos** clases distintas, también si el primo divide q. Por la criba de dimensión dos de [mínimos §3](minimos.md), el número que queda es
$$
                             \ll_H N/(l L^2).
$$
La constante es independiente de $\epsilon$. Se puede tomar $\alpha$ pequeño absoluto y nivel $y^{1/3}$, pues $N/l\gg y^{7/8}$. Por Mertens la suma de $1/l$ vale $\log(1+\epsilon/2)+o(1)$. Elegir $\epsilon$ pequeño en función del c de (2) permite conservar al menos la mitad de las parejas. Finalmente al elegir las clases libres uniforme e independientemente, la probabilidad de retener una pareja fija es
$$
 \prod_{p\mid(q,h)}(1-1/p)\prod_{\substack{p\mid q\\p\nmid h}}(1-2/p)
 \ll_H R_q^{-2}.
$$
La media da (3). Ningún paso selecciona una diferencia h de antemano.

## 3. Aislamiento bilateral

Hay una constante pequeña $\eta>0$ tal que para $B=\lfloor\eta L\rfloor$ y $q\le B/H$ se mantienen las dos cotas de §2, ajustando las constantes, con la condición de que en
$$
                          [P_i-B,P_{i+h}+B]
$$
no haya más primos. En particular son huecos consecutivos auténticos. Aquí se cuenta **todo** primo, sin limitarlo a la progresión.

Basta probarlo con las prohibiciones, pues luego se promedia. Un tercer primo es $P_i+j$ con $0<|j|\le2B$, $j\ne qh$. Todos los números superan y. Es necesario $(a+j,q)=1$. Sea $U(n)=\prod_{p\mid n,\ p\nmid q}(1-1/p)^{-3}$ para $n\ne0$. El número de índices para h y j fijos es
$$
               \ll_H \frac{N}{L^3}\,R_q U(j)U(j-qh).               \tag{4}
$$
Aplicar el lema fundamental de dimensión tres con las mismas potencias que antes, reduciendo $\alpha$ si hace falta. Los restos suman $O(y^{1/3}(1+L)^2)$ por la suma de $3^{\omega(d)}$ sobre libres de cuadrados hasta el nivel. Para $p\nmid 6qhj(j-qh)$ hay tres exclusiones distintas y $1-3/p\le(1-1/p)^3$. Para $p\mid q$ ajeno a $6h$ se mantienen dos por las prohibiciones de los índices. Su coste frente al producto cúbico es a lo sumo $(1-1/p)^{-1}$. Los demás primos se omiten. Esto da (4), con sobreestimación si un primo divide varios factores.

Para $s=0$ o $qh$ se tiene
$$
  \sum_{\substack{|j|\le2B,\ j\ne s\\(a+j,q)=1}} U(j-s)^2
                            \ll B/R_q.                            \tag{5}
$$
Desarrollar el producto sobre divisores d libres de cuadrados de $j-s$ coprimos con q, con pesos multiplicativos $g(p)=(1-1/p)^{-6}-1=O(1/p)$. Para cada $d\le3B$ el número de posiciones es a lo sumo $4B/(dR_q)+O(2^{\omega(q)})$ por inclusión-exclusión y el teorema chino. La suma de $g(d)/d$ está acotada y la de $g(d)$ es a lo sumo una potencia de $\log(2B)$ por Mertens. Como $2^{\omega(q)}R_q\le B^{o(1)}$ uniformemente para $q\le B$, se obtiene (5). Cauchy en j y la suma en h acotan los descartes por $O_H(BN/L^3)$. Basta fijar $\eta$ pequeño según $c'$.

En particular dada una escala $1\le Q\le B/(2H)$ entera, cualquier intervalo dentro de $(2y,y^{2+\epsilon}]$ de longitud $T\ge 4QN$ contiene
$$
                              \gg QT/L^2
$$
huecos consecutivos en $[2Q,2HQ]$ con los dos vecinos mayores que B. En cada q de Q a $2Q$ y en cada clase reducida caben al menos $\gg T/(qN)$ bloques disjuntos. Aplicar (3) con aislamiento da al menos $\gg R_q T/L^2$ parejas por q, sumando sobre clases. Cada diferencia reaparece para a lo sumo H valores de q, uno por h. Para $Q$ del orden de un múltiplo pequeño fijo de L se obtiene una proporción positiva entre todos los huecos con ambos extremos en el intervalo, usando la cota superior elemental de criba para los primos del intervalo.
