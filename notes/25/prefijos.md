# Dependencia de los factores menores y cocientes acotados

30 de diciembre UTC. Aplicación del [recuento de Lichtman](frontera.md). Para cada módulo q, sea $a_q$ su clase y $P(q)$ el mayor factor primo. Descartar q igual a uno, que por sí solo resuelve la pregunta. En orden **creciente** de primos, se permite elegir el valor completo módulo cada potencia prima en función de esa potencia y de todos los factores menores. Basta exigir que si aparecen dos módulos d y q con $d\mid q$, $d<q$ y todos los primos de $q/d$ mayores que $P(d)$, entonces $a_q\equiv a_d\bmod d$.

Sea E la familia de q que llegan a ser el primer módulo que excluye algún n en el orden numérico. Para $q\in E$ usar el conjunto auxiliar en los enteros profinitos cuyos órdenes en los primos hasta $P(q)$ son exactamente los de q. Son conjuntos disjuntos porque una intersección forzaría la relación anterior y el módulo menor ya estaría activo cuando operase el mayor. Así
$$
 \sum_{q\in E}\frac1q\prod_{p\le P(q)}(1-1/p)\le1 .
$$
Por Mertens converge $\sum_{q\in E}1/(q\log P(q))$. Si las potencias mayores del mismo primo pueden cambiar el valor de las menores, estos conjuntos usan también la condición de orden exacto en el último primo, a diferencia de la L-primitividad usual con multiplicadores que admiten igualdad.

Los primeros borrados con $n/q\le T$ fijo pesan a lo sumo
$$
 (1+\log T)\sum_{q\in E,\ q\le X}1/q=o(\log X).
$$
La última igualdad sale separando un prefijo fijo y acotando su cola por el producto de $\log X$ y la cola convergente. Incluso existe una función $T(X)$ que diverge lentamente para la que esto sigue valiendo. En cambio el factor $1+\log T$ impide aplicar esta cuenta a todos los cocientes. El argumento se registra para delimitar la dificultad y no como afirmación de prioridad.

Sin esta dependencia, (1) de [espectro](espectro.md) reduce el objetivo a los primeros borrados con
$$
                 n<q^{C\log\log q}
$$
para todo q suficientemente grande. En efecto, elegir una variante que sólo activa un q grande a esa altura. Los enteros que empiezan con q y cumplen el límite contrario ya están en la unión de esa variante. La variante siempre está contenida en la unión original y tiene densidad natural igual a la masa periódica límite.
