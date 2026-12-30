# Productos de cocientes lineales y árboles de colores

30 de diciembre de 2026 UTC. Especialización de [conos](conos.md) en característica arbitraria. Se determina el grado genérico y una cota de omisión para una lista. Sigue pendiente la cobertura de [1192](frontera.md).

## 1. Construcción

En los vértices $0,\ldots,r$ tomar r ciclos hamiltonianos orientados $C_i$, permitiendo repeticiones. En el factor i se eligen $r+1$ puntos distintos $b_{ia}$ de $k=\mathbb F_q$ y
$$
       f_{ia}(x)=\frac{x-b_{ia}}{x-b_{i,p_i(a)}}\qquad (0\le a\le r)
$$
donde $p_i(a)$ es el predecesor de a en $C_i$. Como el producto de las coordenadas es uno, se suprime la coordenada cero para identificar ese toro con $(k^\times)^r$. Los parámetros están en la recta proyectiva salvo los puntos elegidos. Sea F el producto de los r factores, coordenada a coordenada.

Denotar por h la cantidad de árboles dirigidos hacia 0 con una arista de cada color i tomada de $C_i$. Contamos por elección etiquetada. Para $r\ge3$ se tiene
$$
      2^{\lfloor (r-1)/2\rfloor}\le h\le r!,\qquad
      \#\big((k^\times)^r\setminus{\rm im}\,F(k)\big)
                   \ \ge\ q^r/h-O_r(q^{r-1/2}).
$$
El grado geométrico genérico es h y el mapa es separable en toda característica. La imagen en la fórmula utiliza sólo parámetros k-racionales.

Cada factor tiene energía de orden r a lo sumo $r!\,(q+1)^r$. Conocer el producto de r puntos de un mismo factor da las razones entre las evaluaciones en los $b_{ia}$ de la forma binaria cuyas raíces son los parámetros. El factor correspondiente a una raíz infinita es constante en la carta afín. El ciclo recupera las $r+1$ evaluaciones salvo escalar. Por interpolación se conoce la forma de grado r salvo escalar y por tanto el multiconjunto de raíces. Cada tupla tiene a lo sumo $r!$ compañeras. Así se cumple la condición de energía.

## 2. Número de árboles

Partir de la raíz y añadir una arista de un color libre, con cabeza ya tomada y cola nueva. Se puede hacer en cualquier orden de colores porque cada ciclo hamiltoniano entra en todo subconjunto propio no vacío. Entre cualesquiera tres colores libres hay un par que admite al menos dos maneras de agregar sus dos aristas, aun ignorando el orden de adición. Esta elección del par mejora el uso de grupos completos de tres y fue sugerida en [la revisión](../review-1192-arboles.md).

En efecto, si cada par admitiera una única manera, cada uno de los tres ciclos tendría una sola entrada al conjunto inicial S, porque toda elección inicial se puede completar con cualquier otro color libre. Las tres colas exteriores $u_1,u_2,u_3$ serían distintas, ya que las dos entradas de cada par deben aparecer en la extensión única para ese par. En el ciclo del tercer color, el predecesor de $u_1$ debe estar en S. De lo contrario, al tomar primero la entrada del primer color se habilitaría una segunda opción del tercero, la arista hacia $u_1$ desde fuera de $S\cup\{u_1\}$. Lo mismo vale para $u_2$. Pero entonces el ciclo del tercer color sale de S al menos dos veces y entra una sola vez. Esto es imposible.

Mientras queden tres o más colores libres escoger tal par y bifurcar. El par puede variar según las elecciones anteriores. Dos elecciones divergentes en el mismo nodo no pueden coincidir al final, ya que no se sustituye ninguna arista de colores usados. Se obtienen $\lfloor(r-1)/2\rfloor$ bifurcaciones en cada rama y se completa arbitrariamente. Para la superior basta asignar a cada cola distinta de cero un color diferente. Para l copias de un ciclo y $r-l$ de su inverso hay exactamente $l!(r-l)!$ árboles. Se ha de retirar una arista del ciclo no dirigido y el tamaño l prescribe cuál retirar al dirigir los dos caminos hacia 0. Esto último se entiende para r al menos dos.

## 3. Grado y omisiones

Un punto de reducción $b_{ia}$ aporta el vector de órdenes $e_a-e_{s_i(a)}$ en las $r+1$ coordenadas, con $s_i$ el sucesor. Sean $z_1,\ldots,z_r$ indeterminadas y t un parámetro. El blanco genérico $Y_a=t z_a$ para $1\le a\le r$ tiene órdenes $(-r,1,\ldots,1)$. Trabajar en una clausura algebraica de $k(z_1,\ldots,z_r)((t))$, con la valoración extendida.

Cada preimagen aporta como máximo un vector de órdenes por factor, multiplicado por la valoración positiva de la diferencia con el punto de reducción. Si no se reduce a uno de los $b_{ia}$, todos los órdenes del factor son cero, también al reducirse a infinito. Cada vértice no raíz requiere al menos una cola porque tiene orden positivo. Hay exactamente r factores, luego las colas son precisamente los vértices no raíz, cada uno una sola vez. Un ciclo dirigido es imposible, pues la suma de órdenes en sus vértices sería no positiva. Se obtiene uno de los árboles contados.

Recíprocamente, para cada árbol la valoración de la diferencia en una cola es el número de vértices del subárbol que llega a ella, por suma de órdenes en dicho subárbol. La matriz obtenida eliminando la coordenada de la raíz tiene determinante $\pm1$, por eliminación sucesiva de hojas. La ecuación de las unidades de [conos §2](conos.md) tiene una única solución residual, ya que la inversa de la matriz tiene entradas enteras. Ésta levanta a una solución simple, también en característica pequeña. La unicidad persiste sobre la clausura algebraica. Para dos levantamientos con los mismos residuos restar las ecuaciones despejando los denominadores invertibles de las unidades. La matriz de diferencias tiene reducción igual al jacobiano residual, por lo que su determinante es una unidad. De aquí que las soluciones coincidan. Los $t z_a$ son algebraicamente independientes sobre k. Se han obtenido y agotado h preimágenes simples del blanco geométrico genérico.

En cualquier blanco hay a lo sumo h preimágenes simples distintas, ya que una cantidad mayor se levantaría al perturbar ese blanco por indeterminadas formales, conservando la distinción. Para r al menos tres se pueden escoger dos árboles distintos. Especializando las unidades iniciales a $z_a=1$ se obtienen dos preimágenes distintas y simples en $k((t))$. El conteo de [conos §3](conos.md), con h en lugar de la cota de Bézout, da la proporción afirmada.

En [el argumento de DotCSV](https://erdosproblemaday.com/submission/32s2ce) se tratan incluso omisiones simultáneas para coordenadas admisibles comunes. Aquí cada curva por separado es una curva de interpolación tras un cambio monomial. En general esos cambios dependen de i. Por ejemplo, para r igual a tres los recorridos $01230$ y $01320$ tienen conjuntos de rectas de órdenes distintos. Una transformación monomial común invertible no puede convertirlos en el mismo conjunto de rectas. El resultado de esta nota sólo trata una lista.

## 4. Control pequeño

Ejecutar desde la raíz del proyecto

~~~sh
python3 experiments/1192/ciclos.py
~~~

El programa fija el primer ciclo por cambio de etiquetas y usa multiconjuntos de los restantes. En dimensiones 2, 3 y 4 examina 2, 21 y 2600 casos y obtiene mínimos 1, 2 y 4 respectivamente. Esta comprobación no predice el mínimo general.
