# Tamaño de las ventanas sin resolver en el juego de cliques

29 de diciembre de 2026 UTC. Refuerzo cuantitativo de [densidad](densidad.md), con lectura adversarial de IA documentada en REVIEW.md. Se usa su notación. Todos los logaritmos de esta nota son naturales salvo que se indique otra base.

Para una constante absoluta C suficientemente grande basta
$$
    \min(\theta,1-\theta)\ge \delta=C\sqrt{\frac{\log\log n}{\log n}}.
$$
Se deduce que entre los órdenes hasta N hay a lo sumo
$$
           O\left(N\sqrt{\frac{\log\log N}{\log N}}\right)
$$
en que no queda demostrada la victoria de Bob por este argumento. Contamos primero entre $\sqrt N$ y N, donde se puede usar el mayor valor de la expresión de la derecha para $\delta$ en ese intervalo, y añadimos los órdenes menores.

## Cambios en el cuarto tipo rojo

Sea $r=\lceil4/\delta\rceil$. Cambiar $D$ por $20r$. No se alteran los tipos 1, 2 y 3 ni la regla para asignar reservas. La desigualdad $D-10r\ge2$ todavía vale.

Para cada $j>D$ hasta $\binom q2$, en el tipo 4 usar $t=\lceil j/10\rceil$ hojas distintas de la central, cada una compartiendo alguna arista con ella. En lugar de exigir disjunción, exigir a la vez que dos hojas cualesquiera tengan a lo sumo tres vértices comunes y que cada hoja comparta arista con menos de r hojas restantes. Esta configuración sigue detectando una clique roja completa que nunca entró en peligro. Cada clase de gemelas aporta a lo sumo diez aristas reservadas. Se elige una proveedora de reserva que toque la central en cada una de t clases distintas. Las restricciones de intersección se cumplen por los tipos 1 a 3. No se aplica ninguna restricción de intersección entre la central y las hojas, excepto la exigencia de al menos una arista y ser distintas.

Al calcular la masa de la unión completa, el producto de los costes de las hojas relativos a la central puede contar varias veces aristas exteriores a ésta. Una arista repetida m veces tiene sobrecoste en el exponente $m-1\le\binom m2$. La suma de los tamaños de las intersecciones en aristas de dos hojas es a lo sumo $3rt/2$. Por tanto basta multiplicar la cota por $2^{3rt/2}$.

## Uniformidad

Poner $x=\log n$, $y=\log\log n$. Aquí $q=\Theta(x)$, $r=O(1/\delta)$ y $3r<q/2$ para n grande. Las dos equivalencias de Stirling de [densidad](densidad.md) tienen pérdidas de a lo sumo $\exp(O(y^2))$. En las dos cotas de sumas de $c_j(l)$ para extremos fijos de la sección 1, los errores son a lo sumo $\exp(O(y))$ aparte de los factores $A_j$ allí indicados. Estas afirmaciones se obtienen directamente sustituyendo $j=2\log_2 n+O(y)$ en los extremos de las funciones convexas. Los valores interiores no dan un factor mayor, salvo el número de sumandos $O(x)$.

Todos los costes de omitir D aristas por clique son a lo sumo $\exp(O(ry))$ por clique, con constantes absolutas. En el cuarto tipo la omisión de j aristas centrales y el factor de intersección recién descrito quedan incluidos en $\exp(O(ryt))$, pues $j\le10t$. En el tipo 3 la hoja número i tiene para $2\le l\le3i$ un factor relativo a $A_q$ acotado por
$$
 \binom{iq}l\frac{\binom n{q-l}}{\binom nq}2^{\binom l2}
 \le (2 i q^2/n)^l 2^{\binom l2}.
$$
El cociente entre términos consecutivos del último límite es a lo sumo $(2 r q^2/n)2^{3r}<1$, de modo que la suma cuesta $n^{-2}\exp(O(y))$. Es importante conservar el término de l en el exponente negativo. Reemplazar sólo el factor $2^{\binom l2}$ por su máximo sería demasiado costoso.

Elegir C suficientemente grande da $O(y^2+ry)\le\delta x/8$ para n grande, con cualquiera de las constantes absolutas necesarias en los siguientes cálculos. El término $y^2$ es $o(\delta x)$, y $ry/(\delta x)=O(C^{-2})$. La masa inicial de la parte roja por individuales y por los tipos 1 y 2 es a lo sumo $n^{-7\delta/8}$ para cada uno. Cada hoja en los tipos 3 y 4 cuesta a lo sumo $n^{-7\delta/8}$, incluyendo el recargo por las omisiones de la hoja y, en el cuarto tipo, las centrales y el recargo por intersección repartidos entre todas las hojas. La central cuesta a lo sumo $n^2$, incluyendo sus propias omisiones en el tercer tipo. Así estos tipos cuestan a lo sumo $n^{2-7r\delta/8}$ y $O(q^2)n^{2-7(2r)\delta/8}$ respectivamente. En conjunto $R_0\le n^{-3\delta/4}$.

Con $\epsilon=\delta/8$ y los mismos parámetros $\mu,\lambda$ de la prueba original, las dos penalizaciones azules siguen siendo $o(A_k)$ porque sus factores logarítmicos cuestan $\exp(O(y^2))=n^{o(\delta)}$. También $\lambda R_0=o(A_k)$. Los presupuestos (7) y (8) se conservan, y $n^2=o(A_k)$. La prueba de las jugadas, el control del último turno y la de la densidad se aplican con los cambios indicados. ∎
