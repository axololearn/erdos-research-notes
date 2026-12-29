# Una frontera creciente de parada alcanza el orden de masa n² dividido por log n

29 de diciembre de 2026 UTC. Prueba candidata de IA para [Erdős 778 (i)](https://erdosproblemaday.com/problem/778), con [lectura adversarial de IA](../review-778-28.md). Sin revisión humana o formal. Se modifican los parámetros y el momento de la transición de [precio](precio.md), usando las [estimaciones ponderadas](bilateral.md#3-estimaciones-ponderadas).

## Teorema

Sean $x=\log n$, $A_s=\binom ns 2^{-\binom s2}$ y f como en [reloj](reloj.md). Para todo $b_0>0$ fijo existen constantes $A,C>0$ con la propiedad siguiente. Para n suficientemente grande y s entero con $|s-f(n)|\le2$ y
$$
                              C n^2/x\le A_s\le n^2,
$$
fijar un conjunto U de $h=\lfloor A n/s\rfloor$ centros. Bob puede construir una clique azul s y lograr que toda clique roja de $s+1$ use más de $b_0$ vértices en U y más de $b_0$ fuera de U. En concreto, hay un conjunto de $O_{b_0}(n^2\log x/x^2)$ aristas rojas del corte que aporta más de $b_0 s$ aristas a cada una de esas cliques.

A diferencia de [precio](precio.md) aquí la constante de la condición de intersección se fija **antes** del umbral de masa. El resultado no da un techo para las rojas que exceden esa condición.

## 1. Decisiones y escalas

Usar $B=V(K_n)\setminus U$, $N=\binom{|B|}2$, $k=s-1$, $a=\binom k2$, $g=a/N$. Poner
$$
     \gamma=1/1000,\qquad \delta=0.001/(1+b_0),\qquad
     d=\lfloor b_0s\rfloor,
$$
y elegir A suficientemente grande en función de $\delta$ y $\gamma$. Después se elegirán constantes $D\ge1$, $K\ge1$ y C en ese orden. Las constantes implícitas en las estimaciones pueden depender de los parámetros fijos. Indicaremos dónde se requiere independencia de D o K.

Usar la defensa de precio con estos $\delta,d$. Sigue valiendo $\exp(\delta d)\le n^{0.01}$. Las jugadas grandes exteriores caras de corte son las que se clasifican por $\lambda W_e\ge T/(Nx)$ al comenzar el ciclo. Las caras rojas forman el conjunto del teorema, contando la posible apertura. Los aumentos posteriores a la apertura ocurren con las jugadas grandes baratas de corte de Alice. Usar
$$
          T_0=K n^3/x^2,\qquad t_j=j\log(1+g),\qquad T=T_0 e^{t_j}
$$
cuando se hayan realizado j aumentos. La masa inicial sobre B es $(1+o(1))e^{-A}A_s s2^k/n$, al menos $T_0$ si se elige C suficientemente grande, pues $2^k\asymp n^2/x^2$ uniformemente. Elegir C así después de K.

Interrumpir la primera etapa tras el primer ciclo completo, incluidas las reservas, con
$$
                    M\le (DN/x) e^{t_j/2},                              \tag{1}
$$
donde M es la cantidad de aristas grandes libres de B. Antes del primer ciclo la apertura y sus reservas no pueden forzar ese umbral por las cotas de exposición. Cuando un ciclo empieza hay muchas más de dos aristas libres en B. Es imposible superar $t_j=2\log x$ en más de un incremento antes de detenerse, porque el lado derecho de (1) ya es al menos N. En particular $t_j\le3\log x$ y $j\le 3\log x/g$ para n grande.

## 2. Verificación de las cotas de la primera etapa

En los términos de ternas de [reloj](reloj.md) usar $d_3=\lceil x^{1/4}\rceil$ y $\epsilon_3=x^{-1/8}$. Las penalizaciones de parejas de bases y de $d_2$ bases no cambian. Se incluyen las n-tuplas que se describen en la sección siguiente. Sus estimaciones de inicialización y variación admiten las pérdidas polilogarítmicas de [tuplas](tuplas.md#1-tuplas-sin-aristas-comunes).

La cota para cada multiplicador es $z_C\le T/T_0=e^{t_j}$. Aunque este límite puede superar x, las estimaciones de muestreo de ternas usan **el mismo instante** para $\mu_3$ y el multiplicador:
$$
                 \max_C z_C/\mu_3\ll 1/(Kx).
$$
Por tanto al multiplicar por $d_3^2$ el error sigue siendo $o(1)$. La repetición de un punto adicional usa $x^{-50}(T/T_0)/\mu_3$ y es aún menor. En las parejas se tiene $\mu_2\gg Kn$ y basta la cota polilogarítmica para $T/T_0$. El error de inicialización de las ternas sigue siendo $O(x^3\exp(-\Omega(x^{1/8})))$ en términos relativos. Así (6) de reloj se mantiene.

Los factores $b_e$ difieren de uno en $O(1/x)$ porque los tamaños de los conjuntos F registrados en los aumentos satisfacen, para el aumento $j+1$,
$$
         |F|/N> (D/x)e^{t_j/2},\qquad
         \sum_F 1/|F|\le\frac{x}{DN}\sum_{j\ge0}e^{-t_j/2}
                          \ll \frac1{Dx}.                              \tag{2}
$$
La primera desigualdad usa los valores **antes** de la azul. La serie geométrica es $O(1/g)$ y $Ng=a\asymp x^2$. En especial $a/M\le x^{O(1)}/n^2$ al comienzo del ciclo. Las cargas individuales, dobles y los errores en la actualización del objetivo de precio permanecen del orden usado allí.

Sean $M'$ el número de caras de corte de ambos colores sin apertura y J la cantidad de reservas. Por (3) y (4) de precio en cada prefijo, ahora con j en lugar del tope L en el coste de las baratas,
$$
     \delta M'\le3j+O(N x^{-3}),\qquad
                J\le n^{1.35+o(1)} .                                    \tag{3}
$$
Se conserva la inducción de exposición porque el coste relativo $j/(Nx)$ es siempre $O(\xi)$, con $\xi=x^{-3}\log x$. Al pasar a (3) se recoge también el término de la cota superior de precio de orden $x^{-4}$. Los pagos de reservas son todavía $n x^{O(1)}$ por pareja. El argumento sigue siendo válido durante las reservas de la apertura, antes del primer ciclo.

Las cotas de discrepancia (1)–(3) de [bilateral](bilateral.md#2-discrepancia) se mantienen con error $O(\xi)$ en lugar de $O(x^{-4})$ y $O(1/x)$ en lugar de $O(\eta)$, este último por (2) para el descuento acumulado sobre un conjunto dado de aristas. Sigue siendo $\alpha=1-I/N=1+O(1/x)$ por $|I|\le hn$, de modo que el error relativo en (4) de bilateral es $O(x^{-1/8})$. Para el balance en cada conjunto histórico F se necesita más precisión que $O(hn)$. En toda la etapa las jugadas grandes de corte son a lo sumo $1+j+M'=O(N\log x/x^2)$ por (3). Dentro de U se juega a lo sumo $h^2=O(N/x^2)$ veces. Así, al terminar,
$$
      \sum_{e\in F}r_e=|F|+O(N\log x/x^2)
$$
porque todas las jugadas posteriores de B a partir del registro estuvieron en F y el coste adicional de las reservas se absorbe. Incluso en el primer umbral de densidad $D/x$ hay error relativo $O(\log x/x)$.

## 3. Vecinos prohibidos

Al terminar la etapa escribir $t=t_j$. Poner $Y_j=\gamma(1+t_j)$ para cada valor posible de j. En la inicialización se incluyen las penalizaciones de [tuplas §1](tuplas.md#1-tuplas-sin-aristas-comunes) para **todos** esos índices, con tamaños de conjuntos prohibidos $\lfloor Y_j n/s\rfloor$ y $p_j=1-e^{-Y_j}/2$. Sólo hay $O(n^2)$ valores de j, aun si se cuentan varias veces los mismos tamaños. Uniformemente $Y_j\le\gamma(1+3\log x)$, y la probabilidad inicial de evitar el conjunto es $\exp(-Y_j+o(1))$ con error relativo que tiende a cero. El coste inicial total es despreciable por la prueba de precio §4, ya que $e^{-Y_j}\gg x^{-3\gamma}$ y el logaritmo de la cantidad de términos de índice y conjunto es $O(n(\log x)^2/x)$ antes de contar las tuplas. El recorte sigue acotando todas esas penalizaciones juntas por $S/n$. Al terminar $S/T=1+O(1/x)$, y la misma prueba de muestreo con $p_j'=1-e^{-Y_j}/4$ asegura masa **al menos $e^{-Y_j}S/5$** evitando cualquier conjunto del tamaño indicado o menor, antes de limitar los multiplicadores.

En los centros se prohíben todas las aristas de corte ya jugadas en grande, de ambos colores, y las de todas las reservas de corte. El total es a lo sumo $1+j+M'+2J$. Por (3) y $g\sim s^2/n^2$, para A suficientemente grande según $\gamma,\delta$ esto es menor que
$$
                       hY_j n/(3s).
$$
En efecto $j\le (1+o(1))t n^2/s^2$, con igualdad cero si $t=0$, y $N x^{-3}+J=o(n^2/s^2)$. Basta tomar $A>100/(\gamma\delta)$. Al menos la mitad de los centros admiten la masa anterior evitando todos sus vecinos prohibidos.

## 4. Se descarta sólo la distorsión tardía

Para una base azul aleatoria según $u_C/S$ al terminar la primera etapa, mantener la notación de bilateral §3. En un conjunto histórico F de densidad $\Delta=|F|/N$ se tiene, por (5) y (6) de esa nota con los errores actualizados,
$$
 \mathbb E\left|\frac{j_C}{a\Delta}-1\right|
     \le \frac{C_1}{\sqrt{k\Delta}}+O(x^{-1/16}),                        \tag{4}
$$
donde $j_C=|F\cap E(C)|$ y $C_1$ puede elegirse absoluto. Para precisar las constantes, el término diagonal de (5) antes de dividir por $\Delta^2$ se acota por una constante por $\Delta/k$, pues $0\le t_u\le4$ y su media es $(1+o(1))\Delta$. El término diagonal de (6) antes de Cauchy cuesta a lo sumo una constante por $1/k$ por la misma estimación y el límite $1/\Delta$ para el peso. Son los únicos términos de ese orden. Los demás tras dividir y tomar raíces cuestan
$$
 O\left(x^{-1/16}+\sqrt{\xi}/\Delta+x^{-1/2}+\log x/x\right)=O(x^{-1/16}).
$$
Sus constantes pueden depender de los parámetros fijados. La diferencia entre $k^2/2$ y a aporta sólo $O(1/k)$ adicional de error relativo.

Para cada aumento que empezó en $t_i<t/4$ el logaritmo del factor de actualización de $z_C$ es a lo sumo $\log(1+g)$ sin ninguna estimación de densidad. En total su aporte es a lo sumo $t/4+\log(1+g)$. Para los demás aumentos, por (2) y (4) la esperanza de la suma de los valores absolutos de sus logaritmos es a lo sumo
$$
 C_2 D^{-1/2} e^{-t/16} + O(x^{-1/16}\log x).                            \tag{5}
$$
En efecto $|\log(1+g-j_C/|F|)|\le2g|1-j_C/(a\Delta)|$. La serie de $g e^{-t_i/4}$ desde $t_i\ge t/4$ es a lo sumo una constante absoluta por $e^{-t/16}$. Así $C_2$ puede elegirse independiente de D y K.

Elegir D suficientemente grande para que (5) sea menor que $e^{-Y_j}/20$ para n grande. Esto es uniforme hasta $t\le3\log x$ por $3\gamma<1/16$. Por Markov las bases con $z_C>\exp(1+t/4)$ tienen masa a lo sumo $e^{-Y_j}S/10$. Por tanto en cada centro de la sección anterior quedan bases de masa al menos $e^{-Y_j}S/10$ que evitan las aristas prohibidas y cumplen la cota de multiplicadores. No se ha supuesto independencia de las bases respecto del tiempo de parada.

## 5. Comparación final con las aristas libres

En las candidatas del segundo tramo de [exposición](exposicion.md#3-segundo-tramo) usar el coeficiente $z_C/\exp(1+t/4)\le1$. La suma simple inicial cumple
$$
 H_*\ge c_* h 2^{-k} T e^{-(1/4+\gamma)t}
       \ge c_{**} A K (n^2/x) e^{(3/4-\gamma)t}
$$
para constantes positivas absolutas. En efecto el primer paso usa la mitad de los centros, la fracción de masa demostrada y $S/T\to1$. El segundo usa $s\asymp x$ y $2^{-k}\asymp x^2/n^2$ con constantes uniformes para $|s-f(n)|\le2$.

Las penalizaciones iniciales son $o(H_*)$. Para verificar la escala, en los casos 1, 2 y 4 de reloj §7 los factores adicionales son polilogarítmicos, y antes de ellos las razones se acotan por $n^{-1}x^{O(1)}$. En el caso 1 usar el coeficiente ya limitado a uno para una de las dos candidatas sobre la misma base. En el caso 3 con tres vértices comunes aún se gana $2^{-k}$ por una potencia de x. Con cuatro o más se usa $T/T_0\le x^3$ en la penalización de parejas de bases, obteniendo $O(x^{-47})$ respecto de $h2^{-k}T$ antes de descontar el factor $e^{-(1/4+\gamma)t}\ge x^{-3(1/4+\gamma)}$. Las cargas por arista siguen acotadas por potencias de x, suficientes para el término adicional de exposición.

Por (1) las jugadas restantes son a lo sumo
$$
               (DN/x)e^{t/2}+hn\ll (D+A)(n^2/x)e^{t/2}
$$
con constante absoluta. Elegir ahora K tan grande que la cota inferior para $H_*$ supere cuatro veces esa cantidad para todo $t\ge0$, lo que es posible por $3/4-\gamma>1/2$. Las demás pérdidas del presupuesto del segundo tramo de exposición son $o(H_*)$, incluido el pago inicial por el potencial rojo. Se concluye como allí.

La elección de parámetros se entiende antes del comienzo de la partida. El orden usado para fijarlos sólo muestra que se pueden satisfacer todas las desigualdades a la vez.
