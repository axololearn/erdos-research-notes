# El intervalo de cada clase, con error de potencia

30 de diciembre de 2026 UTC. Usaremos la notación de [local](local.md) y el criterio (1) allí demostrado. [Fuente y comparación](criterio-fuentes.md). La clase de un entero z significa su residuo $r\bmod\Pi_n$, con $\Pi_n=\prod_{p\le n}p$. Llamamos admitida una clase que pasa todas las condiciones locales. Para cada una definir su coste
$$
 C(r)=\sum_{\sqrt n<p\le n}\frac{1}{p}
       \min\{t\in T_d(k_p):(L_n/p)t\equiv r\pmod p\}.
$$
Poner $r^*=dL_nH_n-r\bmod\Pi_n$, también admitida por complementación. Definimos
$$
  I(r)=[C(r),dH_n-C(r^*)],\quad
  G(r)=\{z/L_n:z\equiv r\pmod{\Pi_n}\},\qquad
  \tau_n=n^{-1/5}(\log n)^2.
$$

**Teorema.** Para todo n suficientemente grande, simultáneamente para todas las clases admitidas,
$$
   G(r)\cap [C(r)+\tau_n,dH_n-C(r^*)-\tau_n]
   \ \subseteq\ T_d(n)\cap G(r)\ \subseteq\ G(r)\cap I(r).     \tag{1}
$$
Así cada clase tiene su propio intervalo determinado con error de potencia. Se trata de una descripción uniforme hasta los dos extremos de la propia clase, y puede usarse aunque la amplitud de la excepción común sea mucho mayor que $\tau_n$.

## 1. Reducción a un extremo

La segunda inclusión de (1) es necesaria porque las filas de múltiplos de los primos mayores que $\sqrt n$ son disjuntas. Para cada p la fila contribuye $t/p$ para un t de la lista indicada, y para el otro extremo se consideran los coeficientes complementarios. Además $C(r)$ es a lo sumo d veces el coste de las reservas de esos primos de [local §2](local.md). En particular los intervalos son no vacíos para n grande.

Por (1) de local basta tratar $x=z/L_n\in G(r)$ con
$$
            C(r)+\tau_n\le x\le (\log n)^{-1/2},
$$
pues el otro extremo pasa a éste por la complementación $x\mapsto dH_n-x$. Fijar para cada primo $p>\sqrt n$ una representación que realice el mínimo, empleándola en los múltiplos de p. Queda por pagar exactamente $x-C(r)$ y todos los denominadores con algún factor primo mayor que $\sqrt n$ quedan desde ahora cerrados. El numerador restante es divisible por esos primos.

## 2. Potencias mayores que $n^{2/5}$

Sea $m=\lfloor n^{2/5}\rfloor$. Procesamos ahora cada potencia $p^a$ de un primo $p\le\sqrt n$ que satisfaga $m<p^a\le n$, en orden de a decreciente para cada p. Sólo usaremos denominadores $p^a j$ con $j\le m$ y $p\nmid j$. Son disjuntos de los grupos ya tratados y entre sí. Cada nuevo paso sólo afecta a una coordenada del objetivo de hacer divisible el numerador restante por $L_n/L_m$.

Si $a\ge2$ y $a=a_p$, bastan los $j\le k_p$. En efecto, si $p\le m$ se tiene $k_p<p$, y si $p>m$ se tiene $k_p\le n/p^2<n^{1/5}$. Son todos los términos relevantes módulo p y se puede usar la admisibilidad. Si $2\le a<a_p$, necesariamente $p\le n^{1/3}<m$. Como en local §3 basta un $j<p$ para ajustar la cifra siguiente. El coste combinado de todos estos pasos de exponente al menos dos es
$$
 \le d H_n\sum_p\sum_{a\ge2:p^a>m}p^{-a}
 \ll_d m^{-1/2}\log n=o(\tau_n).
$$
Separamos $p\le\sqrt m$ y $p>\sqrt m$.

Para $a=1$ queda atender $m<p\le\sqrt n$. Ya se acertó módulo p por la fila de $p^2$. Elegir $s$ primo entre $n^{1/5}/4$ y $n^{1/5}/2$. Los denominadores $p s i$ con $i\le K=\lceil3\log n\rceil^2$ cumplen $s i<m$ y están disponibles. Dividiendo el numerador de esos términos por p, módulo p se obtiene $(L_n/p^2)/(s i)$. Por la misma saturación de local §2 se alcanza cualquier cifra. El coste es a lo sumo $s^{-1}H_K H_n=o(\tau_n)$. Así queda por pagar un múltiplo de $1/L_m$ en $[\tau_n/2, (\log n)^{-1/2}]$.

## 3. Malla reescalada

Usar b y los $q_p$ de local §1 para m. Para los primos impares $p\le m$ distintos de s, multiplicar por s cada denominador $b q_p/2^i$ de esa construcción. Los nuevos denominadores no superan $s m^2\le n$. Dividen $L_m$ porque p es distinto de s y s es impar. Son disjuntos entre sí y de las potencias de dos y del bloque no modificado para s.

Si y es el importe pendiente, la congruencia que hay que resolver para cada uno de esos p es ahora
$$
             L_m y\equiv t_p L_m/(s b q_p)\pmod{q_p}.
$$
El coeficiente sigue siendo una unidad y basta representar $t_p/(s b q_p)$ en binario con $0\le t_p<q_p$. Las correcciones para los distintos p no interfieren. Cuestan en total a lo sumo $\pi(m)/(sb)$. Al acabar, resolver la congruencia de s en el importe restante con la reserva ordinaria, de coste a lo sumo $1/b$. Este último paso no cambia ninguna de las congruencias resueltas antes. Todo el coste es $o(\tau_n)$. Finalmente sólo queda un múltiplo de $1/b$ entre cero y uno, pagable en binario. Esto prueba (1).
