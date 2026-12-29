# Fases polinómicas simultáneas del paso y la posición

29 de diciembre de 2026 UTC. Ampliación de [fases](fases.md) para [Erdős 711](fuentes.md). No se presupone novedad de los lemas de aproximación de Weyl usados en la prueba. Incluimos demostraciones para precisar que las pérdidas dependen sólo del grado.

## 1. Resultado

Sean $2\le L<n/4$ y M primos distintos $q\in(n/2,n]$. Poner $N=nL$. Suponer las progresiones $b_q+i q$ para $0\le i<L$ contenidas en un intervalo común de diámetro a lo sumo N. Para cualquier polinomio real $P(Q,X)$ de grado total a lo sumo d poner
$$
  E_q(i)=e(P(q,b_q+i q))
       -\frac1q\sum_{a=0}^{q-1}e(P(q,b_q+i q+a)),\qquad
                        e(t)=\exp(2\pi\mathrm i t).
$$

**Teorema.** Para cada d fijo hay $c_d>0$ tal que, si $M\ge n L^{-c_d}$ y L es suficientemente grande en función de d,
$$
       \frac1M\sum_q \max_{0\le u\le v\le L}
            \left|\frac1L\sum_{i=u}^{v-1} E_q(i)\right|
                         \le L^{-c_d}.                                 \tag{1}
$$
Se entiende que los extremos u y v son enteros. La estimación es uniforme en los coeficientes, los inicios y la elección de los pasos. No se supone pequeña la unión. Los valores absolutos preceden a la suma sobre las filas. Por sumación parcial (1) implica la misma cota contra todos los pesos de [fases, §1](fases.md#1-rellenar-una-progresión). Permite, por ejemplo, probar la distribución de una fase dependiente del paso después de sumar también un coeficiente constante arbitrario sobre cada fila.

Usaremos la notación $\eta^{-O_d(1)}$ para cantidades acotadas por alguna potencia de $1/\eta$ con exponente que depende sólo de d, tomando $0<\eta\le1/2$. Las condiciones de pequeñez $t\le\eta^{C_d}$ y longitud $m\ge\eta^{-C_d}$ contienen constantes suficientemente grandes, que se fijan después de las pérdidas de los argumentos inductivos. Todas las composiciones que se emplean tienen profundidad acotada en función de d.

## 2. Muchos valores próximos a enteros

**Lema.** Para un polinomio $F(X)=\sum_{j=0}^d\alpha_j X^j$, si hay al menos $\eta m$ enteros $1\le x\le m$ con $\|F(x)\|\le t$, donde $\|\cdot\|$ es la distancia al entero más cercano, $m\ge\eta^{-C_d}$ y $0\le t\le\eta^{C_d}$, entonces existe un entero $1\le A\le\eta^{-O_d(1)}$ con
$$
              \|A\alpha_j\|\le\eta^{-O_d(1)}t m^{-j}
                                 \qquad(0\le j\le d).                 \tag{2}
$$

Para d cero es inmediato. En grado uno, dos índices buenos a distancia $1\le a\le2/\eta$ existen por el número de índices. Así $\rho=\|a\alpha_1\|\le2t$. Si $\rho>0$, en alguna clase de índices módulo a hay al menos $\eta m/a$ índices buenos. La fase sobre esa clase admite un levantamiento con incrementos constantes $\pm\rho$. En cada ventana de radio t alrededor de un entero hay a lo sumo $1+2t/\rho$ términos, y hay a lo sumo $2+m\rho/a$ ventanas que tocan el intervalo recorrido, usando $2t<1$. Resulta
$$
       \eta m/a\le (2+m\rho/a)(1+2t/\rho)
                    \le 2+4t/\rho+4tm/a.
$$
Absorber los términos distintos de $4t/\rho$ da $\rho\ll t a/(\eta m)$, válido también si $\rho=0$. Sustituir un solo índice bueno en $aF$ da la cota para la constante.

Para $d\ge2$ contar pares ordenados crecientes de índices buenos. Hay $\gg\eta^2 m$ enteros positivos $h<m$ que ocurren como diferencia en $\gg\eta^2m$ pares, pues cada diferencia aparece a lo sumo m veces. Para cada uno, $F(X+h)-F(X)$ tiene grado a lo sumo $d-1$ y se acerca a enteros con error $2t$ en esos primeros índices. Inducir en d y tomar por palomar un mismo denominador B en al menos $\eta^{O_d(1)}m$ diferencias. Por el coeficiente de grado $d-1$ se cumple
$$
                   \|B d h\alpha_d\|\le\eta^{-O_d(1)}t m^{1-d}.
$$
El caso lineal, con h de variable, da $1\le A'\le\eta^{-O_d(1)}$ tal que $\|A'\alpha_d\|\le\eta^{-O_d(1)}t m^{-d}$, incorporando $Bd$ en $A'$. Para los índices inicialmente buenos, $A'(F(X)-\alpha_dX^d)$ se aproxima a enteros con error $\eta^{-O_d(1)}t$. Inducir otra vez en grado menor y multiplicar denominadores, lo que sólo cambia los exponentes dependientes de d. Así se prueba (2). Las hipótesis para las dos aplicaciones de la inducción y para el caso lineal se garantizan eligiendo $C_d$ suficientemente grande.

## 3. Inversión de Weyl

Si $F(X)=\sum_{j=0}^d\alpha_jX^j$ satisface, en algún intervalo entero $I\subseteq[0,m]$,
$$
           \left|\sum_{x\in I}e(F(x))\right|\ge\eta m,
                     \qquad m\ge\eta^{-C'_d},
$$
entonces existe un entero $1\le A\le\eta^{-O_d(1)}$ con
$$
                 \|A\alpha_j\|\le\eta^{-O_d(1)}m^{-j}
                                  \quad(1\le j\le d).                 \tag{3}
$$
En grado uno basta la suma geométrica. Para d mayor, al abrir el cuadrado del módulo y descontar la diagonal aparecen $\gg\eta^2m$ diferencias $h\in[1,m]$ para las que
$$
  \left|\sum_{x\in I\cap(I-h)}e(F(x+h)-F(x))\right|\gg\eta^2m .
$$
Inducir en el grado y fijar un mismo denominador B entre $\eta^{O_d(1)}m$ diferencias. El coeficiente **lineal** da
$$
       \left\|B\sum_{j=2}^d j\alpha_j h^{j-1}\right\|
                                      \le\eta^{-O_d(1)}m^{-1}.
$$
Aplicar (2) a este polinomio en h con $t=\eta^{-O_d(1)}m^{-1}$ da (3) simultáneamente para $j\ge2$, absorbiendo B y un múltiplo común de $2,\ldots,d$. La hipótesis sobre t se cumple al elegir $C'_d$ grande.

Escribir la parte no lineal de F como suma de un polinomio racional de denominador A y otro cuyos coeficientes de grado j se acotan por $\eta^{-O_d(1)}m^{-j}$. En cada clase módulo A el primero es constante módulo uno. La exponencial del segundo tiene variación acotada por $\eta^{-O_d(1)}$ en $[0,m]$ integrando el módulo de su derivada. Por sumación parcial y la serie geométrica en cada clase, la suma original tiene módulo a lo sumo $\eta^{-O_d(1)}/\|A\alpha_1\|$, salvo que ese denominador sea cero. Esto da el caso pendiente y termina la prueba de (3).

## 4. Inversión simultánea en el índice y en el paso

Podemos trasladar la ventana por un entero y suponer $0\le b_q\le N$, cambiando el polinomio por otro del mismo grado. Escribir
$$
            P(Q,X)=P_0(Q)+\sum_{j=1}^d\sum_{k=0}^{d-j}
                                      \alpha_{j,k}Q^k X^j.
$$
Fijar $0<\delta\le1/2$ y suponer $M\ge\delta n$. Probaremos que no puede superarse $\delta$ en (1) cuando $L\ge\delta^{-C}$, para una constante C suficientemente grande según d. Si se supera, al menos $\delta M/4$ filas tienen sumas de diferencias de módulo mayor que $\delta L/2$ en algún bloque de índices. Esto se deduce del límite trivial $2L$. En al menos la mitad de esas filas ocurre una misma alternativa.

* La suma de la fase en los índices sin rellenar supera $\delta L/4$ en módulo.
* La suma de la fase en el intervalo de enteros rellenado supera $\delta qL/4$ en módulo.

En la primera alternativa aplicar (3) en la variable i de la fila. En la segunda, aplicar (3) en la variable de posición X, sobre el intervalo correspondiente dentro de $[0,2N]$, usando $q>n/2$. Multiplicar las cotas de los coeficientes por $q^j$ en este segundo caso. Por palomar se obtiene un mismo denominador $1\le B\le\delta^{-O_d(1)}$ en al menos $\delta^{O_d(1)} n$ pasos tales que
$$
  \left\|B q^j\sum_{\ell=j}^d\binom{\ell}j c_q^{\ell-j}
                       \sum_k\alpha_{\ell,k}q^k\right\|
                    \le \delta^{-O_d(1)} L^{-j}
                              \quad(1\le j\le d),                     \tag{4}
$$
donde $c_q=b_q$ en el primer caso y $c_q=0$ en el segundo, interpretando la potencia de grado cero como uno.

Por inducción descendente desde j igual a d se obtiene un entero $1\le A\le\delta^{-O_d(1)}$ tal que
$$
                    \|A\alpha_{j,k}\|\le
                        \delta^{-O_d(1)}N^{-j}n^{-k}
                     \qquad(1\le j\le d,\ 0\le k\le d-j).             \tag{5}
$$
En efecto si ya se trataron los grados $\ell>j$ con denominador D, multiplicar (4) por D, con $D=1$ al comenzar. Los términos de grados conocidos se pueden retirar al coste total de $\delta^{-O_d(1)}L^{-j}$ porque $|c_q|\le N$ y $q\le n$. El polinomio
$$
                     D B \sum_k\alpha_{j,k}Q^{j+k}
$$
tiene así valores próximos a enteros en los pasos considerados, con ese mismo error. Por (2) con $m=n$ y $t=\delta^{-O_d(1)} L^{-j}$ sus coeficientes se aproximan tras multiplicar por otro denominador con error $\delta^{-O_d(1)} L^{-j} n^{-j-k}$. Es (5) para ese nivel, ampliando el denominador anterior. En estos usos de (2) y (3) basta un mismo C en $L\ge\delta^{-C}$ porque las densidades se reducen a potencias fijas de $\delta$ y sólo hay d niveles.

## 5. Comparación por períodos

Por (5) escribir $P(Q,X)=P_0(Q)+R(Q,X)/A+S(Q,X)$, con R de coeficientes enteros y
$$
                |\partial_X S(Q,X)|\le\delta^{-O_d(1)}/N
                          \quad (0\le Q\le n,\ 0\le X\le2N).
$$
Aumentando C se tiene $A<n/2$. En **cada** fila, $q$ es coprimo con A. Éste es el único uso de la primalidad de los pasos. El promedio de $e(R(q,X)/A)$ en un período de A valores consecutivos de X es el mismo que en A índices consecutivos de la progresión, porque los residuos se permutan. Se permite que ese promedio dependa de q.

En ambos recorridos, reemplazar la fase racional por su promedio de período cuesta $O(A)$ en cualquier suma parcial sin ponderar. Tras multiplicar por la fase de S el coste sigue siendo $\delta^{-O_d(1)}$ por sumación parcial y la cota de la derivada. El término $P_0(q)$ sólo da un factor constante en la fila. Queda comparar la fase de S en cada posición de la progresión y el promedio de esa fase en el correspondiente bloque rellenado. La diferencia es $O(\delta^{-O_d(1)}q/N)$. Dividiendo las dos sumas de la fila por L y qL respectivamente, resulta en todo intervalo de índices
$$
                 \left|L^{-1}\sum_{i=u}^{v-1}E_q(i)\right|
                                 \le\delta^{-O_d(1)}/L .
$$
Para C suficientemente grande es menor que $\delta$. Esto contradice la hipótesis y demuestra (1) tomando, por ejemplo, $c_d=1/(2C)$. En grado cero la diferencia es idénticamente nula.

El argumento no controla funciones arbitrarias del par $(q,x)$ ni productos de fases cuando la elección de una incidencia queda ligada a la de otra. En particular no se ha deducido el tamaño de la unión a partir de su indistinguibilidad por estas pruebas.
