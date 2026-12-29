# Cadenas de congruencias con primos repetidos

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). [Revisión adversarial de IA](../review-711-15.md) sin objeción invalidante. Sin revisión humana ni formalización. Se extienden [levantamientos](levantamientos.md) y [dispersión](dispersion.md) a una sola cadena ordenada de congruencias, donde un primo puede intervenir en tantos niveles como se quiera.

## Hipótesis

Tomar M enteros distintos $q\in(n/2,n]$ y un inicio entero $0\le b_q<q$ para cada uno. Sea $Q$ un entero de $[1,n]$ con $0\le b_q<Q$. Fijar una factorización $Q=p_1\cdots p_s$ en primos, permitiendo repeticiones. Para cada producto inicial $P_j=p_1\cdots p_j$ exigir
$$
                 q\equiv q'\pmod{P_j}\ \Longrightarrow\ 
                 b_q\equiv b_{q'}\pmod{P_j}.                          \tag{1}
$$
La condición sólo se pide entre los pasos tomados. Se incluye $P_0=1$. Después de llegar a Q se puede prolongar libremente la cadena, pues $q\bmod Q$ determina el inicio completo.

Sea $U_L=\{b_q+iq:0\le i<L,\ q\text{ elegido}\}$, con índices enteros. Poner $\Lambda=\log n/\log\log n$ y $D=\sqrt{\log n\log\log n}$. Los logaritmos son naturales.

**Teorema.** Suponer $|U_L|\le M$.

1. Si todos los factores $p_j=n^{o(1)}$ uniformemente y $L\ge n^\epsilon$ para $\epsilon>0$ fijo, entonces $ML\le Qn^{o(1)}$ y $L^4\le Qn^{o(1)}$.
2. Si $\max_j\log p_j=o(\Lambda)$ y $\log(n/M)=o(\Lambda)$, entonces $\log L\le (2\log 2+o(1))\Lambda$.
3. Si $Q$ es potencia de dos y $\log(n/M)=o(D)$, entonces $\log L\le (1+o(1))D$.

Cuando la factorización esté vacía su máximo logarítmico se toma igual a cero. En la tercera parte los inicios pueden depender de todas las cifras anteriores. Cada cifra binaria del inicio sólo exige conocer las cifras del paso hasta ese nivel, leyendo desde las de menor peso.

## Pérdida de entropía por bloque

Elegir q uniforme entre los pasos e I independiente uniforme entre los K enteros de $[K,2K)$ con $2K\le L$. Escribir $X=b_q+I q$. Para cualquier producto inicial R poner $A=(q\bmod R,b_q\bmod R)$ y $Z=X\bmod R$. Se admite la cadena prolongada. Dividir los factores hasta R en bloques consecutivos de productos m a lo sumo K. Entonces
$$
                   H(A\mid Z,I)\le\sum_m \log(2\tau(m)),              \tag{2}
$$
sumando por bloques con multiplicidad, donde $\tau$ cuenta divisores positivos. Se conserva (2) si se exige (1) sólo al final de cada bloque usado.

En efecto, fijar los residuos anteriores del paso y del inicio, módulo P. Son $u,v$, con v determinado por u. Las siguientes cifras son Y y $F(Y)$, enteros entre cero y $m-1$, definidos por los residuos $u+PY$ y $v+PF(Y)$ módulo Pm. Se conoce $g_I(Y)=F(Y)+I Y\bmod m$ a partir de esos datos anteriores, Z e I, restando $v+Iu$ y dividiendo por P. La división se hace en los enteros antes de reducir módulo m. No se invierte P. El índice I sigue uniforme dado u. Si la ley condicional de Y tiene masas $\pi_y$, por concavidad
$$
\begin{aligned}
 H(Y\mid g_I(Y),I,u)
 &=\mathbb E\log\frac{\sum_{y':g_I(y')=g_I(Y)}\pi_{y'}}{\pi_Y}\\
 &\le\log\sum_{y'}\pi_{y'}\sum_{y:\pi_y>0}
                      \Pr_I[g_I(y)=g_I(y')].
\end{aligned}
$$
La suma sobre $y'$ puede restringirse a las cifras de masa positiva. Para cada par la probabilidad es a lo sumo $\gcd(y-y',m)/m+1/K$, por resolución de una congruencia lineal, y esto incluye la diagonal. La suma interior es a lo sumo
$$
         1+\frac1m\sum_{t=0}^{m-1}\gcd(t,m)
         \le 1+\tau(m)\le 2\tau(m).
$$
En la desigualdad se acota el máximo divisor común por la suma de todos los divisores comunes. La regla de la cadena, reteniendo sólo las cifras anteriores y la observación local en cada sumando, prueba (2).

## Demostración de las tres cotas

Para evaluar (2), cerrar cada bloque al alcanzar $\sqrt K$ por primera vez y permitir que el último sea más pequeño. Cuando $\max_j\log p_j=o(\log K)$ los productos son a lo sumo K para n grande.

**Primera cota.** Usar $K=\lfloor L/2\rfloor$. Hay $O_\epsilon(1)$ bloques hasta cualquier $R\le n$, luego (2) es $o(\log n)$ por la cota usual de divisores. Para $0<\delta<\epsilon/2$ tomar R como el primer producto que alcanza $Qn^\delta/K$, incluyendo 1 si el objetivo no supera uno. Así $R\le\max(1,Qn^\delta/K)n^{o(1)}$. En [la desigualdad (2) de dispersión](dispersion.md#un-lema-para-inicios-arbitrarios) se tiene $W\le1+4Q/R\ll Kn^{-\delta}$. Fijar $r>1+2/\delta$. El término logarítmico en aquella desigualdad es acotado y se deduce
$$
                  \log M\le H(A)+o(\log n)\le\log R+o(\log n).
$$
Se excluye $R=1$ al ser $M\ge L$. Por tanto $ML\le Qn^{\delta+o(1)}$ para cada $\delta$ y resulta la primera afirmación. La segunda sigue multiplicando por la cota $L^3\le Mn^{o(1)}$ de [Chen y Korsky, lema 2.1](https://arxiv.org/pdf/2607.26450v2#page=3), aplicado a las primeras $2\lfloor L/2\rfloor$ capas en $[0,n^2-1]$ como en [dispersión](dispersion.md#deducción-para-las-reglas-locales).

**Segunda cota.** Fijar $\gamma>2\log2$, tomar $K=\lfloor\exp(\gamma\Lambda)\rfloor$ y suponer $L\ge2K$. Prolongar la cadena con doses según haga falta y parar al alcanzar $n/\sqrt K$ por primera vez. Entonces $\log R=\log n-\tfrac12\log K+o(\Lambda)$ y $T=\lceil n/R\rceil\le\sqrt K+1$. El [teorema de levantamientos](levantamientos.md#desigualdad-para-residuos-arbitrarios) con dos copias y $H(X)\le\log M$ da
$$
          \log M-\log R\le H(A\mid Z,I)+O(1),                         \tag{3}
$$
pues $H(A)\le\log R$, $T\le K/8$ y $T^2/K=O(1)$.

Para los bloques completos $\log\log m\sim\log\log n$ uniformemente. La cota
$$
            \log \tau(m)\le (\log 2+o(1))\frac{\log m}{\log\log m}
$$
se ve separando los primos hasta $y=\log m/(\log\log m)^3$, cuya contribución es a lo sumo $y\log(1+\log_2 m)$, de los mayores, con a lo sumo $\log m/\log y$ factores con multiplicidad, aplicando $1+a\le2^a$ para cada exponente a. El bloque incompleto aporta $o(\Lambda)$, y el número de bloques es $O(\log\log n)$. Así (2) da a lo sumo $(\log2+o(1))\Lambda$ y (3) implica $\gamma/2\le\log2+o(1)$, una contradicción.

**Tercera cota.** Fijar $\gamma>1$, repetir con $K=\lfloor\exp(\gamma D)\rfloor$ y parar al mismo objetivo $n/\sqrt K$. El exceso logarítmico es ahora a lo sumo $\log 2$. Agrupar de $\lfloor\log_2 K\rfloor$ en $\lfloor\log_2 K\rfloor$ factores, excepto el posible sobrante. Cada sumando de (2) es a lo sumo $\log\log K+O(1)$ y hay a lo sumo $(1+o(1))\log n/\log K$ bloques. Luego (3) implica
$$
    (\gamma/2-o(1))D\le(1+o(1))\frac{\log n}{\log K}\log\log K
                       =(1/(2\gamma)+o(1))D .
$$
Es imposible. Esto completa la prueba. ∎

## Un número acotado de primos

Siguiendo la [revisión, apartado 5](../review-711-15.md), si Q tiene a lo sumo h primos distintos, h fijo positivo, y $\max_j\log p_j=o(D)$, con $\log(n/M)=o(D)$ se obtiene
$$
                       \log L\le (\sqrt h+o(1))D .
$$
En la tercera prueba tomar $\gamma>\sqrt h$ y prolongar con un primo de Q o con dos si $Q=1$. Cerrar cada bloque justo antes de rebasar K. Salvo el último los bloques tienen logaritmo $(1-o(1))\log K$ y el coste por bloque es a lo sumo $h\log\log K+O_h(1)$ porque cada exponente está acotado por $\log_2 K$. Se deduciría $\gamma/2\le h/(2\gamma)+o(1)$, imposible. Esto incluye potencias de un solo primo que puede variar con n.

## Alcance

Con sólo $M=n^{1-o(1)}$ y factores uniformemente $n^{o(1)}$, la primera parte ya excluye una longitud polinómica bajo (1). Para pasos arbitrariamente dispersos queda el rango $L^4\le Qn^{o(1)}$. Los inicios libres de la pregunta de Erdős no tienen por qué satisfacer (1) para ninguna cadena de factores pequeños.
