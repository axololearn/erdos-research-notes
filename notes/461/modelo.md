# Qué se puede deducir de las frecuencias de divisibilidad en el problema 461

30 de diciembre de 2026 UTC. [Problema y antecedentes](frontera.md).

Tomemos $T\to\infty$ entero. Si $X$ es la parte con bases primas menores que T de una posición uniforme en un intervalo de T enteros positivos, entonces, para cada d con esas mismas bases,
$$
                    |\Pr(d\mid X)-1/d|\le 1/T .
$$
Además, una etiqueta $X\ge cT$ sólo puede aparecer $1+1/c$ veces como máximo. La cuestión consiste en forzar una proporción positiva de etiquetas en ese rango para algún c positivo fijo.

## 1. Una frontera para el modelo de una posición

**Proposición.** Sea $N\ge T$ entero, $\log(N/T)=o(\log T)$. Existe una variable aleatoria X en los enteros positivos con factores primos menores que T que satisface simultáneamente

1. $\Pr(d\mid X)=1/d$ para **todo** $d\le N$ cuyos primos son menores que T.
2. $\log X/\log T\to1$ en probabilidad.
3. $\log(T/X)/(\log\log T)^2\to+\infty$ en probabilidad.

La escala en el tercer punto se puede sustituir por cualquier $A=A(T)\ge1$ con $A=o(\log T)$, eligiendo el modelo en función de A.

En cambio, si $N\ge T^{1+\delta}$ para algún $\delta>0$ fijo, la primera condición por sí sola fuerza $\Pr(X>T)\gg_\delta 1$.

Así las igualdades exactas de una posición, incluso hasta $T^{1+o(1)}$, pueden coexistir con las dos propiedades necesarias de una falla normalizada de [McKenna, teoremas 1 y 10](https://aixiv.online/pdf/2612.11489). El modelo no está realizado por un intervalo. En particular, las probabilidades no tienen por qué ser múltiplos de $1/T$ y no se prescriben ni una posición por residuo ni las diferencias entre posiciones. No es un contraejemplo al problema. La afirmación de suficiencia para una potencia fija supone frecuencias exactas fuera del alcance del simple redondeo en intervalos.

## 2. Una inversión positiva

Fijemos $0<\beta\le1/2$ y $\alpha=1-\beta$. Para $y\ge1$ real se tiene, con una constante $c=c(\beta)$,
$$
 H(y)=\sum_{j\le y}j^{-\alpha}
     =\frac{y^\beta-c}{\beta}+R(y),\qquad
 1-\beta\le c\le 1-\beta/2,\qquad |R(y)|< y^{-\alpha}.              \tag{1}
$$

En efecto, para $f(u)=u^{-\alpha}$ y m entero positivo definamos
$$
 R(m)=\sum_{k\ge m}\left(\int_k^{k+1}f(u)\,du-f(k+1)\right).
$$
Cada sumando es positivo y por convexidad a lo sumo $(f(k)-f(k+1))/2$. Así $0<R(m)\le f(m)/2$. Tomamos $c=1-\beta+\beta R(1)$ y extendemos $R(y)=R(m)-\int_m^y f$ en $[m,m+1)$. Por telescopaje se cumple (1). El límite izquierdo en $m+1$ es $R(m+1)-f(m+1)>-f(m+1)$. Y $R(y)\le f(m)/2<f(m+1)$ porque $0<\alpha<1$.

Pongamos $\theta=c N^{-\beta}$. Para cada $1\le m\le N$ asignamos el peso
$$
       w_m=\sum_{k\le N/m}\mu(k)
               \left(\frac1{mk}-\frac{\theta}{(mk)^\alpha}\right).
$$
Aquí $\mu$ es la función de Möbius. Para la elección de $\beta=\beta_N$ que se especifica a continuación afirmamos que
$$
                   0<w_m<2\beta N^{-\beta}m^{-\alpha}.              \tag{2}
$$
En efecto, con $y=N/m$,
$$
 \sum_{k\le y}\mu(k)k^{-\alpha}H(y/k)
 =\sum_{j\le y}j^{-\alpha}\sum_{k\mid j}\mu(k)=1 .
$$
Sustituir (1) y agrupar da
$$
       w_m=\beta N^{-\beta}m^{-\alpha}
                \left(1-\sum_{k\le y}\mu(k)k^{-\alpha} R(y/k)\right).
$$
Escribamos la suma del último paréntesis, sin el uno ni el signo menos, como
$$
      y^\beta U_\beta(y),\qquad
      U_\beta(y)=\frac1y\sum_{k\le y}\mu(k)D_\beta(y/k),\quad
      D_\beta(v)=v^\alpha R(v).
$$
Se cumplen dos controles uniformes para $0<\beta\le1/2$.

* $|D_\beta(v)|\le3/4$. La cota superior para $m\le v<m+1$ se deduce de $R(m)\le f(m)/2$ si $v/m\le3/2$. Si $v/m>3/2$, se resta una integral de al menos $f(v)/2$ y se usa $f(m)\le2f(v)$. Para la inferior, en cada intervalo la diferencia integrada es al menos $\alpha(k+1)^{-\alpha-1}/2$ por la tangente en el extremo derecho. La suma da $R(m)\ge f(m+1)/2\ge f(m)/4$. Usar ese límite inferior en el extremo $m+1$ antes de restar $f(m+1)$.
* $\sup_\beta |U_\beta(y)|\to0$ cuando $y\to\infty$. Fijado $B>1$, la parte con $k\le y/B$ es a lo sumo $1/B$ en valor absoluto. En $[1,B]$, las funciones $D_\beta$ tienen variación total acotada en términos de B, por su derivada $\alpha D_\beta(v)/v-1$ entre enteros y los saltos de tamaño uno. También tras la composición con $y/k$ en el tramo restante. Se aplica sumación parcial con [la forma de Möbius del teorema de los números primos](https://isa-afp.org/browser_info/current/AFP/Prime_Distribution_Elementary/Moebius_Mu_Sum.html), $\sum_{k\le x}\mu(k)=o(x)$. La parte restante es $o_B(1)$ uniformemente y después se puede aumentar B.

## 3. Elección de escala y ley exacta

Elegimos $\beta=b_N/\log N$, con $b_N\to\infty$ suficientemente despacio para que
$$
 \beta(A+\log(N/T)+1)\to0,\qquad
             \sup_{1\le y\le N,\ 0<u\le1/2} y^\beta|U_u(y)| <1 .       \tag{3}
$$
Para ver que es posible, fijar primero $b_N=b$ entero positivo. Para y grande, dependiendo sólo de b, la segunda cota se sigue de $y^\beta\le e^b$ y de la convergencia uniforme, tomando $|U_u|\le e^{-b}/2$. Para y acotado se usa $3/4$ y $y^\beta<7/6$ para N grande. La primera expresión tiende a cero para cada b fijo. Se puede aumentar b de uno en uno cuando, para todos los índices siguientes con ese b, la segunda cota esté garantizada y la primera expresión sea menor que $1/b$. Si N se repite, la elección se entiende indexada por T. Queda demostrado (2).

Usamos una mezcla. Con masa $\theta$ elegimos
$$
                   V=\prod_{p\le N}p^{Z_p},\qquad
              \Pr(Z_p\ge j)=p^{-j\alpha}\quad(j=0,1,\dots)
$$
con exponentes independientes. Con masa $w_m$ elegimos $V=m$ para cada $m\le N$. En efecto, por inversión finita
$$
                   \sum_{m\le N,\ d\mid m}w_m=\frac1d-\frac{\theta}{d^\alpha}
                      \quad(1\le d\le N).
$$
El caso $d=1$ da la masa total uno. La rama independiente aporta $\theta/d^\alpha$ a cada frecuencia. Finalmente tomamos $X=s_T(V)$. Esto conserva exactamente los sucesos de divisibilidad que se piden.

Para $0<r<1$ fijo, la parte finita con $m\le N^{1-r}$ tiene por (2) masa a lo sumo $2N^{-r\beta}$, por comparación de la suma con la integral desde cero. Tiende a cero, igual que $\theta$. La probabilidad de que la proyección cambie V es a lo sumo $\sum_{T\le p\le N}1/p=o(1)$ por Mertens y las frecuencias exactas de V. Luego se cumple la segunda propiedad de la proposición.

Para todo K positivo fijo, la masa finita con $m\ge Te^{-KA}$ es por (2) a lo sumo
$$
           2\beta\sum_{Te^{-KA}\le m\le N}\frac1m
             \ll \beta(1+\log(N/T)+KA)=o(1).
$$
Como $X\le V$, esto da la tercera propiedad.

## 4. Qué ocurre al pedir una potencia fija adicional

Tomar k entero suficientemente grande y elegir $0<a<b<1$ con $ka>1$ y $(k+1)b<1+\delta$. Sea Z el número de primos de $(T^a,T^b]$ que dividen X. Las igualdades de la proposición fijan todas las esperanzas de los factoriales descendentes $(Z)_j$ hasta el orden $k+1$. Para cada uno de esos j valen
$$
                   \mathbb E (Z)_j=(\log(b/a))^j+o(1)
$$
por la suma de recíprocos de primos, pues las repeticiones tienen contribución despreciable. En $Z>M>k$ tenemos $(Z)_k\le (Z)_{k+1}/(M-k)$. Escoger M fijo suficientemente grande deja una esperanza de $(Z)_k$ acotada por debajo por una constante positiva en $k\le Z\le M$. Este suceso tiene probabilidad positiva uniforme e implica $X>T$. Esta última observación es la aplicación elemental de momentos factoriales. La construcción del otro lado emplea la inversión de §2.

Explícitamente, acortando el intervalo para que $\lambda=\log(b/a)<1$, se usa
$$
       (Z)_k\le(Z)_{k+1}+k!\,\boldsymbol{1}_{Z=k}.
$$
Es inmediata por casos según Z sea menor, igual o mayor que k. Resulta $\liminf\Pr(X>T)\ge\lambda^k(1-\lambda)/k!$.

## 5. Uniformidad de residuos y forma de la brecha

Se puede pedir una propiedad más fuerte en la construcción. **Hay un entero aleatorio positivo Z uniforme módulo d para todo $1\le d\le N$ tal que $X=s_T(Z)$ cumple los tres puntos iniciales.** Incluso se pueden reproducir todas las frecuencias conjuntas de los residuos de una lista de desplazamientos desde Z, siempre que el mínimo común múltiplo de los módulos utilizados sea a lo sumo N.

En efecto, elegir para cada primo $p\le N$ una potencia $p^{e_p}>N$ y sea D el producto de estas potencias. Multiplicar V por una unidad aleatoria módulo D, elegida uniformemente e independiente, y tomar como Z el representante en $[1,D]$. Para $d\le N$ se tiene $d\mid D$ y la unidad se proyecta a una unidad uniforme módulo d, por el teorema chino y el levantamiento entre potencias del mismo primo. La ley de $\gcd(V,d)$ es la misma que la de un residuo uniforme módulo d, ya que para cada divisor a de d la probabilidad de divisibilidad por a es $1/a$, y por inversión estas probabilidades determinan la ley del máximo común divisor. En una clase de máximo común divisor fijo g la multiplicación por la unidad aleatoria recorre uniformemente los residuos de esa clase, lo que se ve dividiendo por g y reduciendo módulo $d/g$. Z es por tanto uniforme módulo d. La versión conjunta se obtiene reduciendo módulo el mínimo común múltiplo.

Si $V\le N$, para todo primo $p\le N$ la valoración en V es menor que $e_p$ y se conserva exactamente en Z. Así la parte suave no cambia en la rama de pesos $w_m$. La otra rama tiene masa $\theta=o(1)$. Esto no implica que al elegir una posición uniforme de un intervalo iniciado en Z se conserve la ley de la parte suave. La estimación asintótica se ha demostrado para la posición Z.

También se obtiene
$$
                      \beta\log(T/X)\ \Longrightarrow\ {\rm Exp}(1).
$$
Para $0<u<v$ fijos, en $u\le\beta\log(N/m)\le v$ se tiene $y=N/m\ge e^{u/\beta}\to\infty$ y $y^\beta\le e^v$. Por la convergencia uniforme de §2 el peso es $(1+o(1))\beta N^{-\beta}m^{\beta-1}$ en todo ese intervalo. La suma converge a $e^{-u}-e^{-v}$ por integración, pues el extremo menor $N e^{-v/\beta}$ tiende a infinito al ser $\beta\log N\to\infty$. Los intervalos agotan masa uno y $\beta\log(N/T)\to0$. La proyección y la rama de peso $\theta$ cambian probabilidades en $o(1)$.

## 6. Comprobaciones

[Alcance de Lean](lean.md). La [prueba numérica independiente](../../experiments/461/modelo.py) sustituye las colas geométricas en cada primo por parámetros racionales redondeados hacia abajo a seis decimales, con cuatro masas prefijadas para la rama independiente. Para $N=64,256,1024,4096$ se comprueban con fracciones exactas los signos, la normalización y las N identidades al recalcular los pesos por inversión. Se ejecuta con `python3 experiments/461/modelo.py` y se compara con [la salida](../../experiments/461/modelo.txt). Esta comprobación ilustra la inversión y no se usa como argumento asintótico.
