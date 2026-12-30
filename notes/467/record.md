# La mitad de la masa, con error acotado

30 de diciembre de 2026 UTC. [Fuentes](frontera.md). Versión finita de la [escala por masa](colas.md) para hacer sumables las pérdidas al tomar nuevos máximos. Se conserva la contracción de [Cinna Davis, (7) y (8)](https://itsdavis.com/solved-conjectures/results/erdos-467-two-prime-covers/balanced-partitions/).

## 1. Resultado

Sea D un conjunto fijo de primos. Si para cada entero X suficientemente grande una clase por cada primo de D hasta X, con posibilidad de cambiar las clases en cada X, basta para cubrir $[1,X]$, entonces
$$
          \sum_{p\le X,\ p\in D}\frac1p\ge \tfrac12\log\log X-O_D(1).
$$
Así para una partición fija que resuelva el 467 en todos los tamaños grandes ambas masas difieren de la mitad en $O_D(1)$. No se ha impuesto ninguna regularidad a D.

Escribir
$$
 V_D(X)=\prod_{p\le X,\ p\in D}(1-1/p),\quad
 B(X)=\tfrac12\log\log(X+1)+\log V_D(X).
$$
Considerar los enteros X con $B(X)\ge B(j)$ para $1\le j\le X$. En uno de estos máximos, para cada primo $p\in D$, $p\le X$, comparar con $j=p-1$ da la desigualdad **exacta**
$$
       \log p\le T/W_p^2,\qquad
       T=\log(X+1),\qquad W_p=\prod_{q\in D,\ p\le q\le X}(1-1/q)^{-1}.     \tag{1}
$$
El uso de $X+1$ permite tomar el extremo correcto también en la progresión de p.

## 2. Parámetros finitos

Poner
$$
 t=\log T,\quad H=80\log t,\quad \eta=t^{-160},\quad
 R=10H/\eta,\quad n=\lceil2000\log t\rceil .
$$
Todas las afirmaciones se entienden para t suficientemente grande. Para cualquier conjunto de primos P hasta X y $R^{-3n-4}\le\lambda\le1$, exigir
$$
 \log p\le\lambda T/W_p^2\quad (p\in P,\ p>T),
 \qquad W_p=\prod_{q\in P,\ q\ge p}(1-1/q)^{-1}.                    \tag{2}
$$
No hay condición en los primos hasta T. En particular $\lambda T\ge e^{t/2}$ ya que $(3n+4)\log R=O((\log t)^2)$.

Sea Y entero con $\log(Y+1)\ge s\lambda T$. Para un intervalo de Y enteros y una clase por primo de P, sea g la proporción de supervivientes dividida por $\prod_{p\in P}(1-1/p)$. Retener de [colas](colas.md) las funciones $f,F,L,U,h,k$ y denotar por $B_0$ la función allí llamada B. Demostraremos que para $\lambda\ge R^{-1}$ y $\eta\le s\le H-1$
$$
                 \sqrt s\, g\le U(s)+O(t^{-24}).                      \tag{3}
$$

Para $s\ge2$ se tiene ya $g=1+O(e^{-2s})$ uniformemente si $s\le H$. En efecto [Ford 3.6(a)](https://ford126.web.illinois.edu/sieve2023.pdf#page=38) con $z=\lceil\exp(\lambda T)\rceil$ cubre todos los primos, a nivel $\lfloor\sqrt Y\rfloor$ y con densidades locales $1/p$ para los elegidos, cero para los restantes. El parámetro es al menos $s/2-o(1)$ y los productos de dimensión uno se mayoran por los completos. Para s suficientemente grande el error de Ford cae más deprisa que la exponencial indicada, y los restos sumados tras normalizar cuestan $O(T/\sqrt Y)$ por Mertens. Para los s acotados se entiende esta misma fórmula con constante suficientemente grande, usando la criba superior con parámetro fijo grande tras truncar P en $\exp(\lambda T/A)$ con A absoluto grande. El cociente de productos está acotado por Mertens. Si sólo quedan primos hasta T se puede emplear $s=H$ en la escala correspondiente en cuanto $\log(Y+1)\ge\eta e^{t/2}$, usando directamente $z=\lceil T\rceil$.

## 3. Una iteración

Llamar $M_j$ al supremo de $(\sqrt s\, g-U(s))_+/h(s)$ en $2\le s\le H$ para las configuraciones de (2) con $\lambda\ge R^{-j}$. Por §2 y $F(s)=1+O(e^{-s})$ está acotado por una constante absoluta en $0\le j\le3n+4$. Cada aplicación a una escala menor permite aumentar j en una unidad.

El intervalo asociado a $p>T$ es $(v_p,W_p]$ con $v_p=(1-1/p)W_p$. Su longitud es $W_p/p$ y los intervalos son consecutivos comenzando en uno según p desciende. Para $1\le V\le\sqrt{H/\eta}$ retirar los primos $p>T$ con $v_p<V$. El producto recíproco W de los retirados cumple $W\le(1+2/T)V$ y $W\ge V$ salvo si sólo quedan primos hasta T. Los restantes cumplen (2) con $\lambda'=\lambda/W^2\ge\lambda/R$.

Por ello para $\eta\le s<2$ retirando con $V=\sqrt{2/s}$ y acotando la proporción por la del sistema reducido,
$$
              \sqrt s\,g\le U(s)+M_{j+1}+O(1/T).                     \tag{4}
$$
Si $W\ge V$, el nuevo parámetro puede tomarse igual a dos y se usa $\sqrt s\, W\le(1+2/T)\sqrt2$. Con menos masa basta la última observación de §2 pues $U(s)=b>\sqrt2$.

Para $1+\eta\le s\le H$ retirar ahora con $V=\sqrt{H/s}$. La progresión de p tiene longitud $Y_p$ con $Y_p+1\ge(Y+1)/p$. En sus índices se excluye una clase por cada primo anterior, y el nuevo sistema cumple (2) con $\lambda'=\lambda/W_p^2\ge\lambda/R$. Para $v\in(v_p,W_p]$,
$$
      \log(Y_p+1)\ge \lambda T(s-W_p^{-2})
                     \ge (sv^2-1)\lambda' T .                      \tag{5}
$$
Escribir $G(v)$ para el g correspondiente a esos índices y extender por unos si $W<V$. Entonces
$$
       g=1-\int_1^V(G(v)-1)\,dv+O(t^{-79}).                         \tag{6}
$$
En efecto el término inicial antes de reponer los primos retirados es $W(1+O(e^{-2H}))$ por §2, pues el nuevo parámetro llega a H si $W\ge V$ y en otro caso basta la criba hasta T. En cada p repuesto de menor a mayor el término restado es exactamente $G(v)(W_p/p)(pY_p/Y)$. El factor final vale $1+O(p/Y)$, con $p/Y\ll\exp(-\eta e^{t/2})$, y $G(v)\ll T$ trivialmente. Si hay un intervalo que rebasa V, en ese intervalo $G(v)\ll1$ por (5) con parámetro $H-1$ y §2, de modo que el rebase cuesta $O(V/T)$. Esto prueba (6).

En (6) sustituir la cota superior para $G(v)$ con parámetro $sv^2-1$ de (5), usando $M_{j+1}$ para argumentos al menos dos y (4) para los menores. Se puede reemplazar $M_{j+1}$ por $M_{j+2}$ por inclusión. Al comparar con la identidad integral de [colas §4](colas.md) resulta
$$
   \sqrt s\,(f(s)-g)_+\le M_{j+2} B_0(s)+O(t^{-72})
                       \qquad (1\le s\le H).                        \tag{7}
$$
El cambio de variable es $u=sv^2$, y $B_0(s)=\int_s^\infty k(u)h(u-1)\,du$. El coste de integrar $O(1/T)$ tras reescalar como en (4) es $O(\log H/T)$, por integración de k. El tramo de la identidad por encima de V cuesta $O(e^{-H})$ tras reescalar pues $F(u-1)-1=O(e^{-u})$. El resto de (6) se multiplica por $\sqrt H$. Para $1\le s<1+\eta$ basta $L(s)=O(\sqrt\eta)$.

Aplicar (6) con $s\ge2$ y la estimación inferior (7) a las progresiones. El mismo cálculo da
$$
 M_j\le \frac e{2\sqrt2}M_{j+3}+O(t^{-31}).                         \tag{8}
$$
En efecto el error de (7) acumulado en la integral es $O(t^{-72}\log H)$ y para dividir por h se gasta a lo sumo $e^{H/2}=t^{40}$.

El factor de contracción es exactamente el de [colas §4](colas.md), pues se puede ampliar la integral de $k(u)B_0(u-1)$ a infinito. Al iterar n veces desde $j=2$ queda $M_2\ll t^{-31}$ ya que $e/(2\sqrt2)<.97$. Junto con (4) para $j=1$ esto demuestra (3).

## 4. Aplicación en un máximo

Usar el sistema de (1) con $P=D\cap[2,X]$, $Y=X$, $\lambda=s=1$. El argumento de (6) vale ahora como minoración, al apartar un intervalo pequeño inicial,
$$
 g\ge1-\int_{1+\eta}^{\sqrt H}(G(v)-1)\,dv - O(t^{-70}).             \tag{9}
$$

En efecto para los primos con $v_p<1+\eta$ y $\log p\le(1-\eta)T$ se aplica (3) con parámetro $\eta$, porque $\log(Y_p+1)\ge\eta T$. Su coste total es $O(\sqrt\eta)$ por la longitud total $O(\eta)$ de los intervalos. Para los mayores, por criba superior en la progresión como en [tercio §2](tercio.md), basta acotar
$$
   \sum_{\log p>(1-\eta)T,\ p\in P}\frac1p
                 \frac{V_D(X/p)}{V_D(X)}.
$$
Por maximalidad de B aplicada a $\lfloor X/p\rfloor$ el último cociente es $\ll\sqrt{T/\log(2X/p)}$. En cada grupo $j\le\log(X/p)<j+1$ la suma recíproca cuesta $O(1/T)$. Hasta $\eta T$ el total ponderado es $O(\sqrt\eta)$. Por tanto se pueden descartar esos intervalos iniciales en la minoración, aun si cruzan el corte, pues el integrando $G-1$ es al menos $-1$ y el rebase es $O(1/T)$. En los restantes se conserva el cálculo de (6) y se obtiene (9).

Por (3) y (5), para $1+\eta\le v\le\sqrt H$,
$$
    G(v)\le F(v^2-1)+O(t^{-24}/\sqrt{v^2-1}).
$$
El coste total integrado del error es $O(t^{-24}\log H)$.

Sea $Y_*=\lfloor(X+1)^{1/e}\rfloor$. Si $B(X)-B(Y_*)\ge\delta=t^{-2}$ entonces $V_D(Y_*)/V_D(X)\le\exp(1/2-\delta)$, pues $\log(Y_*+1)\ge T/e$. Por tanto para
$$
     e^{1/2-\delta/2}<v<e^{1/2-\delta/4}
$$
los primos de los intervalos correspondientes son a lo sumo $Y_*$. En (5) se puede tomar como parámetro $v^2-1+\beta$ con $\beta=1-e^{-\delta/2}$, pues $\log p\le T/e$. En consecuencia se reemplaza F en la última mayoración por $F(v^2-1+\beta)$, incluso si $G=1$. Ambas abscisas se mantienen en un compacto de $(0,2)$ para t grande, donde $F(u)=b/\sqrt u$ tiene derivada negativa separada de cero. La ganancia integrada es $\gg\delta^2=t^{-4}$.

Ahora $1-\int_1^\infty(F(v^2-1)-1)dv=f(1)=0$. Truncar esa integral en ambos extremos favorece la minoración, de modo que (9) fuerza $g>0$ para t grande. Esto contradice la cobertura.

## 5. Sumar los incrementos

Sea $M_k$ el máximo de B en los enteros positivos con $\log\log(X+1)\le k$. Si $M_{k+1}>M_k$ para un k grande, se alcanza el máximo nuevo con $k<t\le k+1$. Aunque $Y_*$ puede tener $\log\log(Y_*+1)$ apenas superior a k, se tiene $B(Y_*)\le B(Y_*-1)+O(1/Y_*)$ al no crecer V.

Como $\log\log Y_*\le k$, se deduce $M_{k+1}\le M_k+O(k^{-2})$ por §4. La suma converge y B queda acotada por arriba. La equivalencia con la conclusión de §1 usa $-\log V_D(X)=\sum_{p\le X,\ p\in D}1/p+O(1)$.

Esto controla el error de la masa acumulada para la partición fija. Todavía no decide la cuestión de dos colores ni siquiera en esta variante.
