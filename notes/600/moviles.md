# Mínimos móviles para todos los saltos de r fijo

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 600](https://erdosproblemaday.com/problem/600). Sea $r\ge2$ fijo y sea $F_r(n)$ el mayor número de aristas de un grafo de orden n en que cada arista está en entre uno y $r-1$ triángulos. Para $n\ge3$ escribir
$$
        p(n)=2F_r(n)/n^2,\quad f(n)=-\log p(n),\quad
        u(n)=\log(F_{r+1}(n)/F_r(n)),\quad g(n)=F_{r+1}(n)-F_r(n).
$$

**Teorema.** Hay una constante K que depende sólo de r con la siguiente propiedad. Poner
$$
       V(n)=\min\left(1,\ \min_{3\le j\le n}
               \big[2\sqrt{K u(j)}+2K\log(n/j)\big]\right).
$$
Para todos los enteros $N\ge M\ge3$,
$$
             \sum_{n=M}^{N-1}\frac{V(n)}n
                  \ge\frac12\log\frac{p(M)}{p(N)}-O_r(1).                  \tag{1}
$$

**Corolario.** Sean $\phi,\omega$ funciones no negativas y no crecientes en los enteros desde 3 tales que
$$
                   \sum_{n\ge3}\frac{\sqrt{\phi(n)}+\omega(n)}{n}<\infty .
$$
Llamar S al conjunto de centros enteros $x\ge3$ tales que para todo entero $j\ge3$ con $|\log(j/x)|\le\omega(x)$ se cumpla $g(j)\ge\phi(j)F_r(j)$. Entonces
$$
              \sum_{\substack{M\le x\le N\\x\in S}}\frac1x
               \ge\frac12\log\frac{p(M)}{p(N)}-O_{r,\phi,\omega}(1).          \tag{2}
$$
Para M fijo la suma diverge por el [lema de remoción de triángulos](vecindades.md#enunciado). En particular para todo $\epsilon>0$ hay centros con suma divergente de recíprocos donde en toda la ventana
$$
         |j-x|\le x/(\log x)^{1+\epsilon}
         \quad\text{se tiene}\quad
         g(j)\ge F_r(j)/(\log j)^{2+\epsilon}.
$$
Basta $\omega(x)=2/(\log x)^{1+\epsilon}$ y $\phi(j)=(\log j)^{-2-\epsilon}$.

El [envío de Juanfran Alcántara](https://erdosproblemaday.com/submission/grz42y) emplea duplicación parcial, reparación de sobrecargas y un mínimo cuadrático sobre órdenes anteriores. Para $r\ge3$ anuncia exponente $2+\epsilon$ tanto en radio como en ganancia. Usamos esas ideas de partida, con una penalización que pasa de cuadrática a lineal. La monotonía del orden minimizador permite controlar a la vez **todas** las elecciones de j anteriores a n y aumentar el radio al exponente $1+\epsilon$ sin reducir la ganancia. Para $r=2$ los [intervalos de razón fija](intervalos.md) son más fuertes. No se obtiene divergencia para todos los órdenes.

## 1. Pérdida para dos órdenes

Escribir $t=r-1$,
$$
       C=1+4(1+4t)\binom t2,\qquad K=1024 C^3.
$$
Para $A>0$ y $x\ge0$ poner
$$
  P_A(x)=\begin{cases}
       Ax^2 & 0\le x\le 1/A,\\
       2x-1/A & x\ge1/A .
  \end{cases}
$$
Se trata de una función convexa con derivada $2\min(1,Ax)$. Probaremos, para $n\ge m\ge m_0=24C$,
$$
                 f(n)-f(m)\le u(n)+P_K(\log(n/m)).                         \tag{3}
$$

Poner $x=\log(n/m)$. Para $x\le 1/(4C)$, elegir uniformemente $k=n-m$ vértices de un óptimo de $F_r(m)$ y darles una segunda copia independiente. Dos posiciones se unen cuando los vértices originales son adyacentes. Si $\theta=k/m$, cada arista da en esperanza
$$
      1+2\theta+\frac{k(k-1)}{m(m-1)}
           \ge(1+\theta)^2-\theta^2
$$
aristas nuevas contando las originales. Una arista sólo puede superar t más un testigo si se duplican al menos dos de sus testigos originales, con probabilidad a lo sumo $\binom t2\theta^2$. En ese caso borrar todas las copias de la arista sobrecargada, a lo sumo cuatro, y luego las aristas sin testigo. Cada copia borrada en el primer paso estaba en a lo sumo $2t$ triángulos, así que produce a lo sumo $4t$ borrados del segundo paso. Quitar las aristas sin testigo no destruye más triángulos. Por tanto
$$
    \frac{2F_{r+1}(n)}{n^2}
      \ge p(m)\left(1-C\frac{\theta^2}{(1+\theta)^2}\right)
      \ge p(m)(1-Cx^2).
$$
De aquí $f(n)-f(m)-u(n)\le2Cx^2$. En $[0,1/K]$ basta $K\ge2C$. En $[1/K,1/(4C)]$, $P_K(x)\ge x\ge 2Cx^2$.

Si $x\ge1/(4C)$ caben copias disjuntas de un óptimo para m y otro para $a=\lfloor m/(4C)\rfloor$, completando con aislados. El [muestreo de triángulos](intervalos.md#1-mínimos-en-ventanas-solapadas) da $F_r(a)/F_r(m)\ge\binom a3/\binom m3\ge1/(8C)^3$ pues $a-2\ge m/(8C)$. Así
$$
 f(n)-f(m)\le2x-\log(1+1/(8C)^3)\le2x-1/K=P_K(x).
$$
Esto prueba (3).

## 2. El orden minimizador avanza

Para $n\ge m_0$ definir
$$
       B(n)=\min_{m_0\le m\le n}\big[f(m)+P_{2K}(\log(n/m))\big],
       \qquad \nu(n)=\text{mayor m que da el mínimo}.
$$
Entonces $\nu$ es no decreciente. Si $a<b$ son candidatos, la expresión para b menos la de a es no creciente en $\log n$ por convexidad de $P_{2K}$. Si b ganó o empató frente a a, a no puede desplazarlo más tarde con la regla de desempate.

Escribir $x_n=\log(n/\nu(n))$ y $D(n)=\min(1,2Kx_n)$. Como $f(n)\ge B(n)$, al aplicar (3) con $m=\nu(n)$ se obtiene
$$
                u(n)\ge P_{2K}(x_n)-P_K(x_n)\ge D(n)^2/(4K).
$$
La última estimación es igualdad hasta $1/(2K)$ y luego usa que la diferencia de penalizaciones es no decreciente. Por monotonía de $\nu$, para $m_0\le j\le n$,
$$
          D(n)\le D(j)+2K\log(n/j)\le 2\sqrt{K u(j)}+2K\log(n/j).
$$
En particular $D(n)\le V(n)$ para $n\ge2m_0$, pues los $j<m_0$ no reducen el mínimo truncado en ese caso.

Usando la misma $\nu(n)$ como candidata en $n+1$ y que la derivada de $P_{2K}$ es $4K$-Lipschitz,
$$
           B(n+1)-B(n)\le 2D(n)/n+2K/n^2.
$$
Además $0\le f(n)-B(n)\le1/(2K)$, pues por monotonía de $F_r$, $f(n)-f(m)\le2\log(n/m)$ y $2x-P_{2K}(x)\le1/(2K)$. Sumar los incrementos demuestra (1), absorbiendo los órdenes iniciales en la constante.

## 3. Del mínimo hacia atrás a una ventana centrada

Escribir $n=\lfloor e^t\rfloor$. La suma de (1) difiere en $O(1)$ de la integral de $V(\lfloor e^t\rfloor)$ entre $\log M$ y $\log N$, pues $0\le V\le1$. Podemos omitir $t<\log(2M)$ y un intervalo inicial fijo con coste acotado. Poner
$$
       b=\lfloor e^t/2\rfloor,\qquad a(t)=t-\omega(b),\qquad
       x=\lfloor e^{a(t)}\rfloor .
$$
Para t grande $b\le x\le n$ y por tanto $\omega(x)\le\omega(b)$. Si $x\notin S$, hay un fallo j en la ventana con
$$
          j\le x e^{\omega(x)}\le e^t,\qquad
          j\ge x e^{-\omega(x)}\ge e^t/2
$$
para t suficientemente grande, ya que $\omega(b)\to0$. En particular $j\le n$, $j\ge b$ y $\log(n/j)\le 2\omega(b)+O(e^{-t})$. Por tanto
$$
          V(n)\le2\sqrt{K\phi(b)}+4K\omega(b)+O_K(e^{-t}).
$$
El lado derecho tiene integral acotada por la hipótesis de sumabilidad. Cuando $x\in S$ usar simplemente $V(n)\le1$. La función $a(t)$ crece al menos a velocidad uno en el sentido de diferencias finitas, pues $\omega(b)$ es no creciente. El conjunto de t que dan el mismo x tiene entonces longitud a lo sumo $\log(1+1/x)\le1/x$. Como $M\le x\le N$ en la zona integrada, (2) se sigue de (1).
