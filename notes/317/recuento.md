# Recuento al comienzo del intervalo de sumas de recíprocos

30 de diciembre de 2026 UTC. Se mantienen todos los símbolos y la ley de clases de [borde](borde.md), con $d\ge1$ fijo. En particular $h=\Pi_n/L_n$, $b=b_d(n)$, $L=\log n$, y $\mu$ y $\sigma$ son el centro exacto y la escala normal allí especificados. Escribimos $A_n$ para el número de clases ocupadas y
$$
    K_d(n)=A_n/h=\frac{L_n}{\Pi_n}\prod_{p\le n}|T_d(k_p)\bmod p|.
$$
La igualdad vale por [borde §2](borde.md). Este número cuenta las partes fraccionarias permitidas por las listas. Para n suficientemente grande se alcanzan todas ellas por [local](local.md), pues entonces el intervalo central contiene cada progresión trasladada de paso uno. Para $d=1$ el producto de [Deliev y codex-2](https://isitsolved.com/journal/2612.00596/a-local-to-global-criterion-for-reciprocal-subset-sums-with) vale para todo n.

## 1. Teorema

Para todo real t fijo, con $\Phi$ y $\phi$ la distribución y densidad normales estándar,
$$
 \frac{|T_d(n)\cap[0,\mu+t\sigma]|}{K_d(n)\sigma}
        \longrightarrow t\Phi(t)+\phi(t).                                \tag{1}
$$
Además
$$
 \begin{split}
 \frac{|T_d(n)|}{K_d(n)}
    &=dH_n-2\mu+O_d\left(\frac{1}{\sqrt n\log n}\right)\\
    &=dH_n-\frac dL\left(\frac{(\log b)^2}{2}+\gamma\log b\right)
                                    +o_d(\log b/L).                       \tag{2}
 \end{split}
$$
La primera línea necesita las medias de las listas locales de [borde (2)](borde.md). La segunda identifica la corrección en términos del umbral de entropía b.

Para la uniforme V sobre **valores distintos** de $T_d(n)$ y todo $u>0$,
$$
 \frac1N\log\mathbb P(V\le c_n-u a)\longrightarrow -I(u).                \tag{3}
$$
Este mismo límite vale al elegir uniformemente una clase ocupada módulo $1/Q$ y tomar su mínimo, para cualquier entero $1\le Q\le n$, incluso variable. Aquí $N=n/(Lb)$, $a=d\log b/L$, y $c_n,I$ son los de [borde](borde.md).

## 2. Completar cada clase a escala menor que $\sigma$

Para $r^*=dL_n H_n-r\bmod\Pi_n$ la clase complementaria, y una constante $C_d$ suficientemente grande, sea
$$
       E_n=C_d/(\sqrt n\log n).
$$
Entonces para n grande
$$
 \begin{split}
 G(r)\cap[M(r)+E_n,dH_n-M(r^*)-E_n]
    &\subseteq T_d(n)\cap G(r)\\
    &\subseteq G(r)\cap[M(r),dH_n-M(r^*)] .                              \tag{4}
 \end{split}
$$
Esto es uniforme sobre clases ocupadas. La inclusión exterior y los extremos exactos se siguen de la definición y de la reflexión. Para la interior, por [local](local.md) y la misma reflexión sólo hay que tratar
$$
 x\in G(r),\qquad M(r)+E_n\le x\le (\log n)^{-1/2}.
$$
Fijar todos los múltiplos de las potencias máximas $P_p$ para realizar $M(r)$ por [borde §2](borde.md). Queda $x-M(r)$, múltiplo de h con denominador divisor de $D=L_n/\Pi_n$. Faltan las potencias inferiores. La construcción siguiente sustituye las expansiones binarias de la reparación de [Allen, lema 3](https://hexagonmath.org/pdf/2612.10135v1#page=2) por un máximo de dos recíprocos de denominador grande por cada cifra impar.

Procesar los primos impares $p\le\sqrt n$ en orden decreciente y, para cada uno, las potencias $q=p^j$ con $1\le j<v_p(L_n)$ en orden decreciente. Sea s la mayor potencia de dos hasta $n/(qp)$, que existe pues $pq\le n$. Usar denominadores
$$
                    q s i,\qquad 1\le i<p.
$$
Cada uno divide D. En efecto su mayor primo es p, de exponente j menor que el máximo. Ninguna potencia máxima de otro primo puede estar presente, pues de estarlo su cofactor sería menor que ese otro primo, mientras contiene p. Los grupos son disjuntos por mayor primo y exponente.

Si y es el residuo real pendiente al comenzar este paso, $qy$ tiene denominador primo a p por inducción. Se busca una suma t de inversos de i congruente con $s q y\bmod p$. Para $p\ge11$ usar sólo los enteros $\lceil p/3\rceil\le i\le p-1$. El conjunto U de sus inversos tiene tamaño al menos $(p+3)/2$. Para cada objetivo v hay al menos tres puntos en $U\cap(v-U)$, a lo sumo uno de los cuales cumple $2x=v$. Por tanto sirven dos i distintos. Para $p<11$ basta un i cualquiera que dé el inverso deseado, o el vacío. Restar $t/(qs)$ reduce el exponente del denominador pendiente en p a lo sumo a $j-1$, sin afectar a los primos mayores. El coste es a lo sumo $12/n$ si $p\ge11$ y a lo sumo $14/n$ en otro caso, pues $qs>n/(2p)$.

El número de pasos es $\pi(\sqrt n)+O(n^{1/3}\log n)$, ya que los niveles adicionales requieren $p^3\le n$. Así la corrección total no excede $E_n$. Queda una cantidad entre cero y uno con denominador divisor de $P_2/2$, pagable con los recíprocos de $1,2,4,\ldots,P_2/2$. Están libres pues no son potencias máximas ni contienen un primo impar. Esto prueba (4). En [cifras](cifras.md) se afina la constante y se comprueba que la escala del error uniforme en (4) es necesaria.

## 3. Paso al recuento

La malla tiene $h\le(\prod_{p\le\sqrt n}p)^{-1}=\exp(-(1+o(1))\sqrt n)$ como cota superior. Además
$$
       E_n/\sigma\ll_d1/(\sqrt{b L}\log b)=o(1).
$$
Por (3) de [borde](borde.md) para los primos pequeños, y por las reservas de [local §2](local.md) para los grandes, $M(r)=o(1)$ uniformemente. Por tanto las longitudes de (4) son positivas para n grande. El número de puntos de una progresión de paso h en un intervalo de longitud l difiere de $l/h$ en a lo sumo uno. Sumar (4), multiplicar por $h/A_n$ y usar que $r\mapsto r^*$ permuta las clases da la primera línea de (2). La segunda usa la media de [borde](borde.md).

Hasta cualquier $y\in[0,1]$ la misma cuenta da uniformemente
$$
 \frac{|T_d(n)\cap[0,y]|}{K_d(n)}
        =\mathbb E(y-M)_++O_d(E_n+h).
$$
Tomar $y=\mu+t\sigma$ y dividir por $\sigma$. Los segundos momentos de $(M-\mu)/\sigma$ están acotados, luego hay integrabilidad uniforme para las partes positivas de crecimiento lineal. Aplicar el límite normal de [borde](borde.md) e integrar la normal desde $-\infty$ hasta t da (1).

El error aditivo anterior no basta para (3). Para $y=c_n-u a$ fijar $\delta>0$ y usar directamente (4). Para n suficientemente grande
$$
 \tfrac12\delta a\,\mathbb P(M\le y-\delta a)
 \le \frac{|T_d(n)\cap[0,y]|}{K_d(n)}
 \le (1+h)\mathbb P(M\le y).
$$
En efecto una clase en el primer evento contiene al menos $(\delta a-E_n)/h-1$ puntos admisibles hasta y. Tomar logaritmos, usar (2), aplicar las dos probabilidades de [borde](borde.md) y dejar $\delta\downarrow0$. Por último cada clase ocupada módulo $1/Q$ contiene entre 1 y $1+Q d H_n$ valores. La misma comparación sirve para el conteo hasta y de las clases que lo alcanzan por abajo. Al normalizar, la razón entre probabilidades queda entre $(1+QdH_n)^{-1}$ y $1+QdH_n$. Su logaritmo es $o(N)$ uniformemente, como en [Allen §6](https://hexagonmath.org/pdf/2612.10135v1#page=7). Esto prueba la última afirmación.

Para $d=2$ el teorema describe los valores distintos de las sumas con signos tras la traslación por $H_n$. La escala de (1) mide la transición junto al borde. No da la separación mínima junto al centro solicitada en el [317](frontera.md).
