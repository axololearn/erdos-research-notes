# Aproximar el mcm simultáneamente en los enteros y en los cuerpos locales

30 de diciembre de 2026 UTC. [Enunciado, notación y antecedentes](frontera.md). Llamaremos admisible a $R=b/a>1$ con $a,b$ enteros positivos coprimos, ambos divisores de $L_k/k$. Fijamos una razón admisible. Estos resultados son sobre la insuficiencia de ciertas pruebas locales. No producen ninguna igualdad de los dos mcm separados.

## 1. Todos los órdenes de la fila de Pascal

Sea p primo, $e=\lfloor\log_p k\rfloor$, $s=v_p(k)$. Para $1\le i\le k$,
$$
 c_i=v_p((i-1)!(k-i)!)
$$
recorre todos los enteros entre $v_p((k-1)!)-(e-s)$ y $v_p((k-1)!)$. En efecto la diferencia respecto del máximo es el número de préstamos al restar $i-1$ de $K=k-1$ en base p. Basta restar las tres sumas de Legendre, ya que para $q=p^a$ la contribución es uno precisamente si $(i-1)\bmod q>K\bmod q$.

Los dígitos de K por debajo de s son $p-1$, y no cabe préstamo saliente a partir de e. Si $s=e$ ya se concluye. En otro caso, el dígito en s es $<p-1$ y el de e es positivo. En cada posición $s<\ell<e$ el préstamo entrante $z_{\ell-1}$ y el saliente $z_\ell$ están sujetos a
$$
 z_{\ell-1}\le z_\ell\quad(K_\ell=0),\qquad
 z_\ell\le z_{\ell-1}\quad(K_\ell=p-1).
$$
En los demás casos son libres. Basta restar el dígito cero si se desea salir con cero y $p-1$ si se desea salir con uno. Estas instrucciones también sirven al inicio y al final, con entrada y salida exterior cero. Las desigualdades forman un subgrafo orientado de un camino, sin ciclos dirigidos. Partiendo de todos ceros se pueden pasar las variables a uno de una en una, activando siempre antes la del lado derecho. Se obtiene cada número de préstamos.

## 2. Soluciones en cada primo

Elegir $i,j$ con $c_j-c_i=v_p(R)$, posible por §1. Para $p>k$ pueden darse i y j arbitrariamente. Dado cualquier entero $l>e$ y cualquier unidad $u\in\mathbb Z_p^\times$, existen
$$
 n_p=-i+p^l u,\quad m_p=-j+p^l v,\quad v\in\mathbb Z_p^\times,\qquad
 P_k(m_p)=R P_k(n_p).
$$
En efecto, poner
$$
 C_i(Z)=\prod_{h\ne i}\frac{(h-i)+p^l Z}{p^{v_p(h-i)}}.
$$
Es un polinomio entero y se reduce a una constante no nula módulo p. La ecuación pedida es
$$
 v C_j(v)=\frac{b p^{c_i}}{a p^{c_j}}u C_i(u).
$$
El lado derecho es una unidad y el izquierdo tiene derivada unidad. Hay una única solución módulo p. Al añadir un dígito a la solución módulo $p^a$, con $a\ge1$, el nuevo dígito de la imagen cambia por el producto del dígito añadido por la derivada módulo p. Así se levanta de manera única. Las dos valoraciones máximas de los términos de cada bloque son l, alcanzadas sólo en i y j, respectivamente.

## 3. Aproximación simultánea

Sea S un conjunto finito de primos que incluye a todos los $\le k$. Dados $b_p\ge1$ para $p\in S$, hay pares enteros arbitrariamente grandes $m\ge n+k$ que satisfacen a la vez
$$
 \frac{D_k(m)}{D_k(n)}=R,\qquad
 v_p\left(\frac{M(m,k)}{M(n,k)}-1\right)\ge b_p\quad(p\in S),
 \qquad
 0<\left|\frac{M(m,k)}{M(n,k)}-1\right|\ll_{k,S,R,(l_p,b_p)} n^{-2}.
$$
Se puede exigir cualquiera de los dos signos en la última diferencia. Se pueden prescribir las parejas de posiciones y los máximos de §2 para todos los primos de S, por ejemplo dando un primo $>k$ a cada una de las $k^2$ celdas.

En efecto fijar las soluciones de §2 y tomar las clases correspondientes módulo $Q=\prod_{p\in S}p^{l_p+b_p}$. Cada término del bloque cambia por un factor $1\bmod p^{b_p}$ en el primo p. Ambos máximos se conservan, de modo que la razón de D tiene valoración $v_p(R)$ para cada p en S. Fuera de S ninguna potencia prima contribuye a D. Esto demuestra la igualdad racional, y para el cociente de mcm basta usar $P_k(m)/(R P_k(n))$.

Poner $\lambda=R^{1/k}$, irracional pues hay alguna valoración no nula y todas tienen valor absoluto menor que k. Para $X=2n+k+1$, $Y=2m+k+1$ se deben alcanzar dos clases dadas módulo $2Q$. Sean $(q_r,a_r)$ los pares denominador y numerador de sus convergentes ordinarios a $\lambda$. Dos sucesivos forman una base entera. Los errores $\epsilon_r=a_r-\lambda q_r$ tienen signos alternos y magnitudes decrecientes, con
$$
  1/(2q_r)<|\epsilon_{r-1}|<1/q_r
$$
para r suficientemente grande. Se sigue directamente de la fórmula del convergente con la cola completa. Tomar
$$
 (X,Y)=A(q_r,a_r)+B(q_{r-1},a_{r-1}),\qquad
 1\le A\le 2Q,\qquad W<B\le W+2Q
$$
con los residuos pedidos, para W un entero fijo mayor que $2Q$. Entonces $X\asymp_{W,Q} q_r$, $Y/X\to\lambda>1$ y
$$
 \operatorname{sgn}(Y-\lambda X)=\operatorname{sgn}(\epsilon_{r-1}),\qquad
 \frac{W-2Q}2< X|Y-\lambda X|\le (W+4Q)^2 .
$$
La expansión centrada $2^kP_k(n)=X^k+O_k(X^{k-2})$ da
$$
 \frac{P_k(m)}{R P_k(n)}-1=
 \left(\frac{Y}{\lambda X}\right)^k-1+O_{k,R}(X^{-2})
$$
uniformemente para $Y/X$ entre $\lambda/2$ y $2\lambda$. Eligiendo W grande en función de $k,R,Q$, el primer término domina en valor absoluto. Usar las dos paridades de r.

La [prueba de reciprocidad](reciprocidad.md) se refiere a una relajación diferente. Allí se realizan símbolos entre primos de las celdas, sin afirmar que estos primos dividan los enteros construidos por la aproximación.

## Alcance formal

[P677Local](../../lean/Erdos/P677Local.lean) formaliza en el §2 la permutación de las clases módulo $p^a$ por $x\prod_i(u_i+p c_i x)$ para unidades $u_i$, incluida la existencia y unicidad de la solución unidad para todo lado derecho unidad. La prueba es por inyectividad en un anillo finito donde p es nilpotente. No se formalizan las fórmulas factoriales, el paso al límite ni la aproximación simultánea.
