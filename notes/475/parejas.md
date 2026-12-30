# Parejas de suma constante con un orden explícito

29 de diciembre de 2026 UTC. Segundo cambio del 475. [Frontera](frontera.md). Se parte de la observación de [Stolzberg](https://erdosproblemaday.com/submission/8wf9tr) sobre las posiciones pares. El objetivo es colocar los vértices intermedios sin buscar emparejamientos.

## 1. Fórmula de los extremos

Sea $p=2m+1$ impar. El argumento vale incluso en $\mathbb Z/p\mathbb Z$ con p compuesto cuando la suma común de las parejas es invertible. Multiplicar todos los pasos por el inverso de esa suma para que sea uno. Poner $h=m+1$ de modo que $2h=1$ módulo p.

**Proposición.** Sea A la unión de cualquier familia de parejas de elementos distintos no nulos, todas de suma uno. Se puede añadir opcionalmente el elemento uno y todavía ordenar el conjunto de modo que todos sus prefijos positivos tengan sumas distintas y no nulas. Se puede añadir después un elemento arbitrario distinto de los anteriores y exigir sumas distintas de los prefijos de longitud positiva, permitiendo cero.

Las parejas posibles son exactamente $\{h+d,h-d\}$ con $1\le d\le m-1$. Listar los desplazamientos usados como $d_0>\cdots>d_{k-1}$. Numerar los bloques de dos pasos desde $j=0$ hasta $k-1$. Para cada $0\le i<k$ usar la tabla
$$
\begin{array}{c|c|c|c}
 i & j & \text{primer paso}&\text{segundo paso}\\ \hline
 2a & a & h+d_i & h-d_i \\
 2b+1 & k-1-b & h-d_i & h+d_i .
\end{array}
$$
Así las posiciones j se ocupan una vez cada una. Las sumas tras los bloques son $1,\ldots,k$. Los vértices intermedios son
$$
 h+a+d_{2a},\qquad h+k-1-b-d_{2b+1}.
$$
Los primeros decrecen estrictamente con a y los segundos crecen estrictamente con b, pues dos índices de diferencia implican una disminución de al menos dos. Cada primero es mayor que cada segundo. En efecto $d_i\ge k-i$ da
$$
 a+d_{2a}\ge k-a,\qquad k-1-b-d_{2b+1}\le b,\qquad a+b\le k-1.
$$
El máximo de los primeros es a lo sumo $h+m-1=2m$. El mínimo de los segundos, si hay alguno, es al menos $h+k-1-(m-2)=k+2$. Si no hay segundos, $k\le1$ y los primeros, si existen, son también al menos $k+2$. Así todos son diferentes y evitan $0,\ldots,k+1$.

Se añade el uno opcional al final, visitando $k+1$. El elemento arbitrario opcional se coloca al principio. Esto último traslada todas las sumas positivas y el cero inicial por esa misma cantidad, produciendo todas las sumas positivas del camino nuevo. Se prueba la proposición, incluidos los casos de cero y una pareja.

**Consecuencia.** Si $T\subseteq\mathbb F_p^*$ cumple $x\in T\Rightarrow t-x\in T$ para $x\ne t$ y cierto $t\ne0$, entonces admite una ordenación válida. El punto fijo $t/2$ se usa como el elemento arbitrario y t como el uno opcional después de normalizar. También se permite una excepción a esa implicación si el punto fijo no está presente.
