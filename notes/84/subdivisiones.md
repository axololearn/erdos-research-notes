# Peldaños de longitud variable

29 de diciembre de 2026 UTC. Refinamiento del primer enfoque, posterior a la revisión de [redes](redes.md).

La misma conclusión vale si cada peldaño es un camino de longitud entera $h_i\ge1$ con vértices interiores propios. En cada escalera se elige libremente una altura común H, que puede variar entre escaleras. Si B es el número total de peldaños de altura distinta de la común de su escalera, exigir
$$
             B + k\log_2(n+2)\le\epsilon n.
$$
Como en la nota anterior basta descartar la sucesión de casi igualdad cuando $B=o(n)$ y $k\log n=o(n)$.

El coste q cumple $q\ge1+\sum_i w_i+\sum_i(h_i-1)$, con los índices de w de 1 a $r-1$ y los de h de 0 a $r-1$. Tomar H entre las alturas presentes. En la fórmula de los caminos se paga $h_i$ en cada transición del peldaño i. La diferencia de cuatro costes de un bloque de bits contiguos que comparten el peldaño i se vuelve $-2h_i$, aún no nula. La suma de cotas de variación es a lo sumo $\sum w_i+\sum h_i\le q+r-1\le2q$ porque los conjuntos de transiciones afectados son disjuntos. La cuenta de progresiones se conserva. Para pocos peldaños se guardan también las alturas, con el mismo orden de bits. Por tanto la fijación del registro T sigue costando $o(n)$.

El ciclo interno entre los peldaños $i<j$ mide
$$
                    h_i+h_j+d_j-d_i,
$$
donde $d_j$ es la posición acumulada como antes. Fijar la lista de parejas $(q,H)$ de todas las escaleras en orden lexicográfico. Los costes a lo sumo L fijo dan finitas parejas y se guardan sus multiplicidades. Para los mayores se escribe cada pareja con $O(\log(q+2))$ bits. Por el mismo límite doble de [redes](redes.md), el coste total es $o(n)$. Concatenar los intervalos de posiciones posibles $[0,q-1]$ de la lista. Especificar ahí las B posiciones de los peldaños excepcionales y sus alturas en orden. Hay a lo sumo
$$
                 \binom{n+k}{B}^2
$$
opciones, pues las alturas son positivas y suman a lo sumo $\sum q\le n+k$. La cuenta de las alturas se obtiene guardando sus sumas parciales. Así también estos datos cuestan $o(n)$ bits.

En la escalera principal aplicar el contenedor al conjunto de posiciones **ordinarias**. Las excepcionales ya se conocen. Cada registro queda determinado por T y las listas de posiciones de todas las escaleras, incluidas las alturas fijadas. La parte forzada del registro primario es $2H+F$, de cardinal $|F|$. Está contenida en $[3,m+1]$ porque cada una de las diferencias de F se realiza entre peldaños de altura H. Las dos cuentas de [redes](redes.md) se conservan. Se obtiene de nuevo concentración en la primera escalera y la misma estabilidad de A y F, ya que las posiciones ordinarias siguen sin vecinos consecutivos. El traslado por $2H$ es par, de modo que T sólo contiene $o(n)$ impares.

Por último el cambio del bit i altera la paridad del camino exactamente cuando $w_i+h_{i-1}+h_i$ es impar. En el régimen de muchos peldaños esto daría linealmente muchos impares en T por las progresiones de ambos tipos. Por tanto todas esas sumas son pares. Sumándolas desde $i+1$ hasta j se ve que **todo** ciclo interno entre los peldaños i y j es par, incluso con alturas excepcionales. La última contradicción de [redes](redes.md) se mantiene. La comprobación de las identidades locales de paridad y de los ejemplos se detalla en [alcance de Lean](lean.md). El recuento de excepciones queda en papel.
