# Revisión de la reserva para puntuaciones locales

29 de diciembre de 2026 UTC. Revisé las cinco secciones de [reserva lineal](644/reserva-lineal.md), en la versión con $2q$ reservas. No encuentro defecto invalidante. La reserva se puede reducir en una lista con el cálculo final de esta revisión.

## Fuente y cuantificadores

Consulté el [teorema de Davis y OpenAI Codex](https://itsdavis.com/solved-conjectures/results/erdos-local-transversals/fixed-seven/). Para siete filas coincide el modelo, incluidas las decisiones comunes a todas las coordenadas y la ausencia de monotonía y de una cota de puntuación. La cota publicada tiene término $B(7d\lceil 7d/4\rceil+1)$ y desigualdad débil. Con $d=1$ la cantidad de bloques de la versión de $2q$ coincide con la anterior. Para $d\ge2$ se reduce la cantidad pedida, aunque B podría ya ser constante. Esta comprobación no es una búsqueda completa de prioridad.

* El mínimo de carga se toma entre una cantidad finita de soportes y, para cada soporte, sobre un símplex compacto. Se puede mezclar la incorporación del índice j en cada máscara que lo omita con probabilidad $(\lambda-p_j)/(1-p_j)$, donde $p_j$ era su carga original. Esto vale para todos los índices porque $p_j\le\lambda<1$. Cada máscara se agranda y las intersecciones persisten, incluidas las de dos variantes de una misma máscara. Para $r=3$ los complementos de puntos siguen intersectándose. En el ejemplo completo el suelo tiene $m=\lceil k/(1-\lambda)\rceil-1\ge k$ elementos. Las omisiones de cualquier r filas sin transversal de tamaño dos serían no vacías, intersectantes y de carga $1-k/m<\lambda$ en toda fila. Un fallo con menos de r admite repetición de filas. La transversal es $m-k+1=\lceil c_r k\rceil$.
* Para el caso de siete la diferencia de dos elementos de $\{0,1,3\}$ recorre todas las clases módulo siete, lo cual verifica la intersección. El argumento inferior por tamaños incluye máscaras de un solo elemento.
* La conclusión asintótica con umbral de tamaño de bloques permite variar d o escoger $d=1$. Si se quisiera fijar un $d>1$ y exigir el mismo ejemplo de bloques unitarios para cada k, habría que pedir $b_k\ge 2rd+1$ en la versión revisada aquí. El texto admite elegir d y, en esa lectura, su condición es suficiente.

## Redondeo

El vector v pequeño se elige entre las listas reservadas, de modo que es legal cambiarlo por cualquier vector exterior de cualquier lista. El término $\epsilon$ hace positivos todos los denominadores, incluidas coordenadas idénticamente nulas. El segundo producto inferior usa la no negatividad de cada $w_j$ y $v_j$. El máximo es sobre opciones concretas, sin promedios.

El número p cuenta listas que conservan dos o más coeficientes positivos. En ellas la suma sobre coordenadas de las contribuciones actuales es a lo sumo p por convexidad. Tras soltar las coordenadas de contribución no superior a uno de esas listas quedan menos de p ecuaciones de coordenadas. Con las p ecuaciones de suma de lista se tienen menos restricciones que variables. Una dirección de núcleo no nula tiene signos opuestos en alguna lista y permite avanzar hasta un nuevo cero. Una coordenada ya liberada no acumula un error de uno en cada etapa. A partir de su única liberación todas las listas ya fijas siguen aportando lo mismo, y las demás no pueden pasar a un valor total negativo. Esto justifica la cota de pérdida incluso con muy distintas escalas.

El orden de los cuantificadores del paso al límite es válido. Por finitud se fija primero una subsucesión para la reserva **sin conocer** las combinaciones exteriores. Para cualquier elección posterior de éstas hay una subsucesión ulterior en la que se fijan los vectores exteriores íntegros. Sólo esta última puede depender de las combinaciones, como permite el enunciado.

## Precio, máscaras y conclusión

La separación estricta es aplicable porque la suma de politopos es compacta y el ortante trasladado es cerrado y convexo. El ínfimo en ese ortante sólo es finito para pesos no negativos. El precio crítico de la prueba está bien definido. Para cada tupla minimizante, la condición de minimizar es cerrada por finitud y continuidad. Si z es grande, la elección vacía obtiene cero y toda eliminación no vacía cuesta positivamente. Si el primer precio es positivo, una sucesión inferior aporta otra tupla minimizante en el mismo precio con tamaño mayor. Intercambiar decisiones bloque a bloque preserva el mínimo por separabilidad y cambia el tamaño a lo sumo M por vez. Aquí T se toma entero, en concreto $T=\tau-1-L$. Conviene explicitar esto en la sección 3, pues con T real la garantía al cruzar sería $\lfloor T\rfloor+1-M$.

Si en la construcción codiciosa se elige un vacío, volverlo a usar es lícito porque el conjunto borrado no cambia. La desigualdad de precio sigue siendo válida en toda la cola vacía. Las series ponderadas convergen absolutamente, pues los tamaños acumulados se acotan por el tamaño del bloque. Cada fila recibe el h-ésimo término no vacío con la probabilidad geométrica indicada. La cancelación usa $c(1-\lambda)=\lambda$. No se presupone independencia entre filas. Las máscaras de puntos no asignados se pueden elegir arbitrariamente del soporte. Si dos puntos pertenecen al mismo término también quedan fuera juntos en alguna fila por no vacuidad de la máscara.

En la aplicación, quitar todos los bloques reservados y hasta T puntos adicionales deja estrictamente menos de $\tau$ eliminados. Aplicar la representación al propio miembro superviviente garantiza elecciones conjuntas con tamaño total a lo sumo k. Después del redondeo la representación se aplica en la otra dirección sobre las uniones, una por fila. Si las filas recuperadas incluyen repeticiones, su familia subyacente sigue teniendo a lo sumo r miembros. La ausencia simultánea de una pareja en una unión implica su ausencia en el miembro contenido. Los conjuntos unitarios propuestos como transversales quedan excluidos por el mismo argumento.

## Mejora de la reserva a $2q-1$

Tomar $m=2q-1$ en la maximización de la sección 2. Para un vector exterior w, poner $x_j=w_j/A_j$, $P=\prod_j(1+x_j)$ y $S=\sum_j x_j$. Para **cada** vector reservado $v_i$, el intercambio da
$$
 1\ge P\prod_j\left(1-\frac{v_{ij}}{A_j(1+x_j)}\right)
 \ge P\left(1-\sum_j\frac{v_{ij}}{A_j(1+x_j)}\right).
$$
Sumando y usando $\sum_i v_{ij}=A_j-\epsilon$ se obtiene
$$
 m(1-1/P)<\sum_j\frac1{1+x_j}=q-\sum_j\frac{x_j}{1+x_j}.
$$
Como $P\ge1+S$ y $\sum_j x_j/(1+x_j)\ge S/(1+S)$, resulta $(m+1)S/(1+S)<q$, de donde $S<1$. Se sigue la misma prueba de redondeo, con sólo m listas reservadas. En consecuencia
$$
                       \tau<c_r k+B(2rd).
$$
El ejemplo de cargas unitarias basta desde $b_k\ge2r$ al poder usar $d=1$.

La misma demostración admite un límite local de t puntos en vez de dos para $1\le t<r$. Se toman máscaras cuya intersección de a lo sumo t de ellas siempre sea no vacía, y $\lambda$ se define minimizando la carga máxima en esta clase. Los complementos de puntos dan de nuevo $\lambda<1$. Ningún otro paso del precio o del redondeo usa el valor dos. En el ejemplo completo, las omisiones de puntos sin transversal de tamaño t satisfacen exactamente esa intersección múltiple.
