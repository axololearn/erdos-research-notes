# Los centros en bandas de pasos densas cuestan un logaritmo completo

29 de diciembre de 2026 UTC. Extensión de [centros](centros.md), en la línea de [Erdős 711](fuentes.md). El argumento de cribado por promedios no necesita la cota externa de sumas cortas de aquella nota. La estimación de excepciones por momentos utiliza divisibilidad de diferencias racionales, análogamente al argumento de [cocientes](cocientes.md).

## Enunciado

Tomar los mismos pasos primos, $n^\epsilon\le L<n/4$, M filas de longitud L y $|U|\le M$, sin exigir una ventana común. Para constantes fijas $0<\delta<1$ y $0<\lambda\le1$, suponer
$$
                         M\ge n/L^{1-\delta}.
$$
Si un conjunto C de posiciones corta al menos $\lambda M$ filas, entonces
$$
                         |C|\gg_{\epsilon,\delta,\lambda} L\log n .   \tag{1}
$$
En particular vale si $M=n^{1-o(1)}$. Se pueden sustituir las posiciones por representantes enteros a distancia $O(nL)$ del comienzo de cada fila considerada, para los cuales se pide la congruencia módulo el paso correspondiente. Las constantes dependen entonces de las cotas fijas de distancia. Estas reducciones de hipótesis son del [dictamen 42](../review-711-42.md).

## 1. Excepciones para dos extremos

Fijar $T=\lceil B L\rceil$ con $B\ge1$ constante. Cada par de filas distintas se corta a lo sumo una vez porque los pasos son primos distintos mayores que L. Por Cauchy en las incidencias, $ML^2\le ML+M(M-1)$, así que $n\ge M\ge L^2-L+1$. En particular $T<p$ para todos los pasos para n grande. Para $a\bmod p$ poner
$$
       S_p^*(a)=\sum_{t=1}^T \exp(2\pi \mathrm i\, a t^{-1}/p),
$$
con inverso módulo p. Para todo entero fijo $s>2/\epsilon$ se tiene
$$
                 \sum_p\sum_{a\bmod p}|S_p^*(a)|^{2s}\ll_s n T^{2s}. \tag{2}
$$
Se suma en los M primos de las filas. En efecto por ortogonalidad cada tupla de $2s$ enteros de 1 a T contribuye p cuando
$$
       \sum_{i\le s}\frac1{t_i}-\sum_{s<i\le2s}\frac1{t_i}
$$
se anula módulo p. Si el racional es no nulo, al multiplicar por el producto de los denominadores queda un entero no nulo de valor absoluto a lo sumo $2sT^{2s-1}$, con $O_s(1)$ factores primos en la banda.

Si el racional es cero, cada primo que ocurre en los denominadores debe alcanzar su exponente máximo en al menos dos de ellos. Si no, al multiplicar por el mínimo común múltiplo sólo quedaría un sumando no divisible por ese primo. Por tanto el producto de denominadores es un entero potente, es decir, todo primo que lo divide lo hace al menos al cuadrado. Hasta X hay $O(\sqrt X)$ enteros potentes, escribiéndolos como $a^2 b^3$ y sumando $\sqrt{X/b^3}$ en b. Para cada producto hay $T^{o(1)}$ tuplas por la cota de divisores con s fijo. Así las igualdades racionales aportan a lo sumo $n M T^{s+o(1)}\le n T^{2s}$ para n suficientemente grande, por la elección de s. Esto prueba (2).

Poner $\tau=\delta/(20(s+2))$. Por (2) hay a lo sumo $O_s(n L^{2s\tau})$ parejas $(p,b)$ con
$$
                            |S_p^*(b)|> T L^{-\tau}.
$$
Llamar mala a una pareja $(p,a)$ con $a\not\equiv0\bmod p$ si alguna frecuencia
$$
               b=\pm h a d^{-1}\bmod p,\qquad
                1\le h\le L^{2\tau},\quad 1\le d\le L^\tau
$$
da tal excepción. Como la multiplicación por cada factor es una biyección, **el número total** de parejas malas es $O_s(n L^{(2s+3)\tau})\le O_s(n L^{\delta/4})$.

## 2. Criba en las demás parejas

Fijar una pareja no mala con a no nulo. Para cada signo contar $t\in[1,T]$ y primos $q\in(n/2,n]$ tales que $tq\equiv\pm a\bmod p$. El número es
$$
                               O_{\epsilon,\delta,B}(L/\log n).     \tag{3}
$$
En efecto, contar primero para $1\le d\le L^\tau$ los pares con $u$ entero cualquiera de la banda, $d\mid u$ y $tu\equiv\pm a\bmod p$. Según la convolución de [centros §1](centros.md#1-candidatos-primos-en-un-intervalo), con $R=\lfloor p L^{-\tau}\rfloor$, el término principal es $T n/(2pd)$, con error de ensanchamiento $O(T L^{-\tau})$. Hasta frecuencia $L^{2\tau}$ la suma de errores es $O(T L^{-\tau}\log L)$, por la cota $O(1/h)$ del coeficiente y la definición de pareja no mala. Por encima usar la cota $O(p/(R h^2))$ y el límite trivial T, que cuestan en total $O(T L^{-\tau})$.

Aplicar el [cuadrado de criba](centros.md#2-cuadrado-de-criba) hasta $z=\lfloor L^{\tau/10}\rfloor$. Los mínimos comunes múltiplos no superan $z^2\le L^\tau$. El error total queda acotado por $O(z^4 T L^{-\tau}\log L)$ y el principal por $O(T/\log z)$. Esto prueba (3).

## 3. Colisiones entre centros y entre filas

Asignar un solo centro a cada fila cubierta y omitir los centros no utilizados. Conectar las filas cubiertas si se intersectan o tienen el mismo centro asignado. Para contar encuentros en una fila sólo interesan centros de su propia componente. Cada fila con su centro tiene diámetro $O(nL)$ y las componentes tienen a lo sumo M filas. Los centros de una misma componente están por tanto a distancia $O(MnL)$. Para los representantes ordinarios sea $B=1$, y para los extendidos usar B suficientemente grande según la distancia permitida. Poner $H=|C|$. Fijados p y el inicio $a_p$, cada centro c que pase por otra fila q en el sentido considerado sólo puede dar un encuentro $x\in S_p\cap S_q$ distinto de c si
$$
                         x=c+tq,\qquad 0<|t|\le T.
$$
Si $a_p-c\equiv0\bmod p$ tal encuentro es imposible. En otro caso aplicar (3) con $a=a_p-c$, salvo si la pareja $(p,a)$ es mala. En los casos malos hay a lo sumo $2T$ candidatos por la longitud de la banda de q.

La cantidad total de parejas $(p,c)$ de una misma componente que caen en los casos malos es a lo sumo
$$
                           O_s(n L^{\delta/4}+H^2).
$$
En efecto, el primer centro de cada clase mala cuesta el número de clases malas. Los demás se pagan con las parejas distintas de centros congruentes módulo p. Cada diferencia no nula de centros en una misma componente admite a lo sumo un número acotado de primos de la banda por la cota de diámetro. Cada centro usado pertenece a una única componente por la definición de las conexiones.

De cada una de las J filas cubiertas eliminar la incidencia en su centro asignado si pertenece a la fila. Repetir la cuenta de [centros §3](centros.md#3-cobertura-por-centros), ahora con al menos $J(L-1)$ incidencias y a lo sumo JL, usando (3) para las parejas no malas. Cada par de filas distintas se corta en a lo sumo un punto. Se obtiene
$$
 \frac{J^2(L-1)^2}{M}
       \le JL+ O_{\epsilon,\delta,B}\left(
       \frac{JHL}{\log n}+L(n L^{\delta/4}+H^2)\right).
$$
Si $H\ge L\log n$ ya se cumple (1). En el resto el término $L H^2$ es $o(ML^2)$ por $M\ge L^2-L+1$. Además $n L^{\delta/4}=O(M L^{1-3\delta/4})$. Para $J\ge\lambda M$ el término de parejas no malas debe ser por tanto de orden al menos $M L^2$, lo que da (1).

Nada aquí garantiza un conjunto de centros con $o(L\log n)$ elementos para una obstrucción de Hall. En una tabla con grados de posición todos del orden de L y $M$ cercano a $L^3$, el mero recuento de incidencias ya exigiría centro en del orden de $L^2$ posiciones. La novedad buscada en la estimación es que vale también ante grados extremos.

## Control exacto

El [ensayo de centros](../../experiments/711/centros.py) para $n=53$, $T=6$ y $s=3$ con todos los primos de la banda encuentra 1368 igualdades racionales de sumas de inversos. Se verifica que en cada una de ellas el producto de los seis denominadores es potente. Las demás congruencias, ponderadas por el primo, suman 154608. Con las igualdades racionales ponderadas se obtiene 539016, igual al conteo independiente por las clases de cada suma de tres inversos. No se ensayan los umbrales asintóticos en estos tamaños.

    python3 -I -B experiments/711/centros.py
