# Más opciones para una pendiente fija mediante una esfera de números enteros

29 de diciembre de 2026 UTC. Complemento de [dos plantillas](dos-plantillas.md) y de la [corrección por pendientes](pendientes.md). La variante con dos plantillas ya puede corregir la carga agregada por pendiente permutando las etiquetas según u. Aquí se logra lo mismo sin esa permutación, al precio de usar 22 plantillas. Se responde sólo a la factibilidad de los márgenes, sin conseguir unicidad. Lectura adversarial de IA documentada en REVIEW.md.

## Ecuaciones buscadas

Mantener la notación de la construcción original con $k=22$ plantillas, $L=(e,a)$ para $e=0,\ldots,k-1$ y $a\in K$. Se quiere que
$$
 \sum_e t_{e,a}=d,\qquad \sum_e t_{e,a}^2=p^2                     \tag{1}
$$
para cada pendiente física a, con t positivos enteros de tamaño comparable a p y cada valor repetido $O(1)$ veces en toda la lista. Se fija d congruente con p módulo $2k$ lo más cercano posible a $4.68p$. Tomar
$$
 R=pd,\qquad W=p(d-p)/k.
$$
W es entero par y $R=p^2+kW$.

## Solución de los márgenes por Jacobi

Elegir once enteros $c_0,\ldots,c_{10}$ tan iguales como sea posible de suma $(d-1)/2$. Dar a la pendiente a una pareja
$$
 c_0-u,\quad c_0+1+u
$$
y diez parejas $c_j-z_j,c_j+z_j$ para $1\le j\le10$. La primera ecuación de (1) es automática. La segunda pide
$$
 \sum_{j=1}^{10} z_j^2=N-u(u+1),\qquad
 N=\frac{p^2-c_0^2-(c_0+1)^2}{2}-\sum_{j=1}^{10}c_j^2.
$$
El número N es entero y
$$
 N/p^2\to(1-4.68^2/22)/2=0.00221818\ldots .
$$
Dejar variar u entre cero y $\lfloor0.02p\rfloor$. Para cada u la derecha es $\asymp p^2$ y menor que $0.003p^2$ para p grande. Por tanto todas las entradas t quedan entre $0.15p$ y $0.28p$.

El argumento de diez cuadrados de la nota previa da $\gg p^8$ posibilidades por u y $O(p^7)$ con una coordenada de z prefijada. La cota superior del total por u es $O(p^8)$ eligiendo libremente dos coordenadas y usando Jacobi para las otras ocho. Por tanto hay $\gg p^9$ tuplas en total y fijar cualquier coordenada, incluida u, deja $O(p^8)$. Elegir una y descartar las que coincidan en cualquier coordenada permite extraer $\gg p$ sin repeticiones de coordenada. Asignarlas cíclicamente a las p pendientes da la multiplicidad acotada buscada.

## Compatibilidad con las demás ecuaciones

La segunda escala usa las perturbaciones $\delta_i(u)$ con la nueva W, repartiendo $W/2$ en paquetes de diez cuadrados en vez de pb. Para evitar confusión, el u que parametriza las parejas de la sección previa es un entero auxiliar distinto del índice de traslación u de los paquetes. Mantener los parámetros de tamaño del primer manuscrito. Con $g_i\ge11$ y $W/p^2\to3.68/22$, cada coordenada de perturbación tiene módulo a lo sumo $\sqrt{W/(2g_i)+1}<0.10p$ para p grande. La tabla $T_{i,L,u}=t_L+\delta_i(u)$ tiene entradas entre cero y p.

Como antes, los márgenes para cada subfila son $\sum_u F=t_L$ por L y $\sum_L F=d+k\delta_i(u)$ por u. El mismo argumento de redondeo bipartito y ajuste de las últimas celdas los realiza. La cuenta de incidencias con una celda llena j desde un punto en la celda i es
$$
 \sum_L t_L^2+\sum_u(d+k\delta_i(u))\delta_j(u)=p^3+kW\mathbf1_{i=j}
$$
antes de corregir el propio punto y el bloque de grupo. El resultado sigue siendo exacto porque $R=p^2+kW$. Para la pendiente física a fija se tiene $\sum_{e,u}T_{i,(e,a),u}^2=p^3+kW$ y $\sum_{e,u}T_{i,(e,a),u}=pd$, de modo que también es exacta la cuenta de parejas por pendiente de [la nota anterior](pendientes.md).

Para aplicar las fórmulas de etiquetas se conservan $e i^2$ y $\beta_e=e+1$ con p mayor que k. La inyectividad por plantilla y la cota de cuatro puntos comunes entre plantillas distintas se deducen por las mismas ecuaciones, pues los e son distintos y los coeficientes cuadráticos también. La frecuencia de tamaños se controla como antes, por la dispersión de t y de las perturbaciones.

Esto sólo da multiplicidad por pareja a lo sumo 22. Una plantilla adicional por sí sola no puede reparar una pareja ya cubierta dos veces. Para la unicidad se necesitaría elegir simultáneamente todos los soportes y las etiquetas, algo que no se deduce de la esfera.
