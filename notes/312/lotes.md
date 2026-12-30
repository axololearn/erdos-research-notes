# Sustituciones en cajas y aproximaciones con denominadores disjuntos

30 de diciembre UTC. [Comparación](frontera.md). La aplicación preserva, salvo el valor de la constante, el exponente disponible para una sola subsuma y obtiene muchas sobre conjuntos disjuntos de denominadores. La aproximación en cajas no necesita que los pesos sean racionales.

## 1. Lema unilateral

Sean $a_i>0$ pesos reales, $m_i\ge1$ multiplicidades enteras, $0\le t_i\le m_i$ enteros y $S=\sum t_i a_i$. Una coordenada es interior si $0<t_i<m_i$. Si hay n interiores y $2\le k<n$, se pueden cambiar los $t_i$ dentro de sus límites, sin tocar las coordenadas inicialmente en los bordes, de modo que la nueva suma satisfaga
$$
                \frac{1-2^{1-k}}{1-2^{1-n}}\ S\le S'\le S       \tag{1}
$$
y queden a lo sumo k interiores.

Para cada interior sea $v_i=t_i$ si $2t_i\le m_i$ y $v_i=t_i-m_i$ en otro caso. Restar $v_i$ a $t_i$ lleva al borde más próximo y sumar $v_i$ es admisible. Ordenar los $2^n$ números
$$
                  f(U)=\sum_{i\in U}a_i v_i
$$
para subconjuntos de los interiores. Ocupan un intervalo de longitud $\sum a_i|v_i|\le S$. Si dos coinciden, se restan los incrementos del primer subconjunto y se agregan los del segundo cancelando antes la parte común. Se elige primero uno que tenga un elemento fuera del otro. La suma no varía y se alcanza al menos un nuevo borde.

Sean ahora todas distintas, en orden creciente. Un par adyacente U,V es útil si $V\setminus U\ne\varnothing$, pues restando los incrementos de V y añadiendo los de U se alcanza al menos un borde y sólo se pierde $f(V)-f(U)$. No puede haber dos pares adyacentes consecutivos inútiles. En efecto, tendríamos tres conjuntos consecutivos
$$
                   U\supsetneq V\supsetneq W,
                   \qquad f(U)<f(V)<f(W).
$$
El subconjunto $Z=(U\setminus V)\cup W$ es distinto de los tres y $f(Z)=f(U)+f(W)-f(V)$ cae estrictamente entre los extremos. Esta contradicción da al menos $2^{n-1}-1$ pares útiles. El mejor pierde a lo sumo $S/(2^{n-1}-1)$.

Para n al menos tres el factor de suma conservada en ese paso es por tanto al menos
$$
                 1-\frac1{2^{n-1}-1}
                   =\frac{1-2^{2-n}}{1-2^{1-n}} .
$$
Repetir mientras queden más de k interiores da (1). Si un paso alcanza varios bordes se omiten factores menores que uno.

La base exponencial dos no puede crecer de manera uniforme. Tomar $n=k+1$, $a_i=2^{-i}$ para $1\le i\le n$, $m_i=2$ y $t_i=1$. Al multiplicar por $2^n$ el entero $2^n-1$ exige que el último coeficiente sea uno por paridad y lo mismo por división para los demás. Cualquier solución menor pierde al menos $2^{-n}$, y la pérdida relativa es al menos $1/(2^{k+1}-1)$. Este ejemplo trata la aproximación por debajo de la suma dada, no el déficit óptimo del problema 312 para esas monedas.

## 2. Transferencia al 312

Para una lista de denominadores con $m_i$ copias del valor i, escribir $M=\sum m_i/i$ y $u=\max m_i/i$. Si $M$ es grande, hay
$$
               \gg \frac{M}{1+u\sqrt M\log M}                        \tag{2}
$$
subsumas, de **soportes de denominadores disjuntos dos a dos**, todas en
$$
                 (1-\exp(-c\sqrt M\log M),1]
$$
con c absoluto positivo. Se puede exigir que en cada solución todos los denominadores usados, salvo a lo sumo $O(\sqrt M\log M)$, se usen con todas sus copias. En particular, si $m_i<i$ para cada i, la cantidad garantizada es $\gg\sqrt M/\log M$, y puede ser mayor cuando u es pequeño.

Usamos como entrada [Davis, (1)](https://itsdavis.com/solved-conjectures/results/erdos-312-unit-fractions/prime-spectrum/). Mientras la masa restante sea al menos $M/2$, con $K=M/3$ obtenemos una solución de déficit $\le e^{-2y}$, $y=c\sqrt M\log M$ para c suficientemente pequeño. Poner $k=\lceil 1+2y/\log 2\rceil$. Si se exceden k coordenadas interiores, aplicar (1). La nueva solución tiene déficit a lo sumo $2e^{-2y}<e^{-y}$. Ahora retirar **todas** las copias de cada denominador usado. El coste de la retirada es a lo sumo $1+ku$ porque los denominadores saturados contribuyen en total a lo sumo uno. Al bajar de $M/2$ se han obtenido más de $M/(2(1+ku))$ soluciones.

El argumento vale igual si se dispone de una cota $e^{-2y}$ para todas las sublistas que conservan al menos la mitad de la masa original, con $y\to\infty$ cualquiera. La afirmación es sobre soportes, pues para obtener soluciones disjuntas sólo como índices de la lista bastaría quitar en cada paso las copias usadas. No se deduce una tasa mayor para una solución.

## 3. Concentración de las capacidades y comparación

Una forma sin máximo global usa $C_j$, suma de las j mayores cantidades $m_i/i$ para denominadores distintos, prolongadas por ceros. Con k e y de §2 se pueden pedir r soluciones disjuntas siempre que
$$
                    r-1+C_{k(r-1)}\le M/2.                       \tag{3}
$$
En efecto, tras j soluciones hay a lo sumo j de masa retirada por saturación y a lo sumo $kj$ denominadores interiores retirados, todos distintos. Por tanto se puede seguir hasta r. Si el máximo global es grande también se puede sustituir M en (2) por $\sum_i\min(1,m_i/i)$ y usar u igual a uno, cuando esta nueva masa sea grande. Esta última variante cambia la escala del error a la de la masa truncada.

Para calibrar (2), tomar T primos distintos de $[T,4T\log T]$, cada uno con $p-1$ copias. Existen para T grande por el teorema de los números primos. Aquí $M\sim T$ y $u<1$. No se puede tener suma uno pues reducir la igualdad, multiplicada por el producto, módulo un primo utilizado obligaría a emplear al menos p copias. Con s denominadores distintos, el déficit positivo es al menos $(4T\log T)^{-s}$. Así para el mismo error $e^{-c\sqrt M\log M}$ cada solución exige $s\gg_c\sqrt M$ y sólo puede haber $O_c(\sqrt M)$ soportes disjuntos. La construcción es la obstrucción clásica por producto de denominadores, aplicada a la cuestión de simultaneidad. Queda una razón de orden logarítmico frente al mínimo que garantiza (2).

## 4. Constante óptima de un paso

Con n interiores, el menor descenso necesario para llegar a un borde es a lo sumo
$$
                             S/2^{n-1},                          \tag{4}
$$
y el factor es óptimo. En efecto, denotar por D ese mínimo no negativo al cambiar sólo interiores. Sean $B=\sum_i|v_i|a_i$ sobre esos índices y $E=S-B$. El caso de empate da $D=0$. Sin empates, si hay al menos $2^{n-1}$ pasos útiles basta la suma de sus descensos. En otro caso hay exactamente $2^{n-1}-1$ y queda una pareja inútil $U\supsetneq V$ con brecha $g=f(V)-f(U)$. En $U\setminus V$ hay por lo menos un $v_i<0$ dado que la suma de los incrementos es negativa. Aplicar esos incrementos, pero donde sean negativos **poner directamente el coeficiente en cero**. Esto alcanza un borde y el descenso es
$$
                g+\sum_{i\in U\setminus V,\ v_i<0}
                          (t_i-|v_i|)a_i\le g+E.
$$
Por tanto $2^{n-1}D\le(2^{n-1}-1)D+g+E\le B+E=S$.

Tomar $n-1$ pesos $1,2,\ldots,2^{n-2}$ con capacidades dos y coeficientes uno, más el peso $1/M_0$ de capacidad entera $M_0>2$ y coeficiente $M_0-1$. La suma es $S=2^{n-1}-1/M_0$. Para bajar o igualar S, si cambia la parte entera de los primeros pesos ha de bajar al menos una unidad y sólo se recupera $1/M_0$ con el último. Si no cambia, la paridad sucesiva fuerza todos sus coeficientes iniciales y el único borde posible para el último es cero. El descenso óptimo es por tanto $1-1/M_0$, y su razón con S tiende a $2^{1-n}$. Reescalando todos los pesos por $2^{1-n}$ se tienen recíprocos enteros. Esto prueba optimalidad de un paso, no del producto iterado.
