# Cuatro cliques testigo y caso de igualdad al dejar una estrella libre

29 dic 2026 UTC. [Erdős 778, parte (i)](https://erdosproblemaday.com/problem/778). Es la posición de [la última estrella](ultima.md), con un núcleo C de m puntos ya coloreado y empate interior de tamaño $k\ge2$. Una jugada en los radios reclama un punto de C. Llamar conflicto a que cada color, jugando primero sobre los radios, pueda forzar victoria estricta. En particular debe conseguir todos los puntos de una máxima propia e impedir que el contrario consiga todos los de una máxima suya.

## Cota sin hipótesis sobre las máximas

**Proposición.** En todo conflicto se cumple $m\ge4k-6$. Para $k\ge3$ hay ejemplos con $m=4k-3$.

En efecto, fijar una apertura ganadora x para rojo. Jugar en $C\setminus\{x\}$, donde cualquiera de dos jugadores puede garantizar como segundo una máxima roja al añadir x a los puntos que haya reclamado. Basta seguir la estrategia que quedaba tras reclamar x en la posición inicial, sin necesitar ahora el objetivo de impedir una máxima azul. La propiedad de tener una máxima roja es monótona, así que el primero puede conseguirla también mediante una jugada extra y robo de estrategia. Si la estrategia de segundo pide un punto que el primero ya reclamó, el primero toma cualquier otro punto libre. Al terminar, todo punto aún disponible en la simulación es suyo en la partida real.

Enfrentando ambos objetivos se obtienen dos máximas rojas $R_1,R_2$ que se cortan a lo sumo en x. De igual manera con una apertura azul y se obtienen dos máximas azules $B_1,B_2$ que se cortan a lo sumo en y. Cada intersección de una máxima de cada color tiene a lo sumo un punto, pues no comparten ninguna arista. Al sumar los cuatro tamaños y restar a lo sumo una unidad por cada una de las seis parejas se obtiene la cota. La construcción de [la última estrella](ultima.md) prueba la segunda afirmación.

La cuenta también permite usar cargas fraccionarias. La distribución uniforme en las dos máximas de cada color da cargas $r_i,b_i$ con suma k para cada color, a lo sumo $1/2$ salvo en el punto inicial correspondiente. Se tiene $\sum_i r_i b_i\le1$ por la intersección de máximas de colores distintos. Fuera de los dos puntos iniciales,
$$
 r_i+b_i\le 1/2+2r_i b_i,
$$
pues $(1-2r_i)(1-2b_i)\ge0$. En cada inicial basta añadir $1/2$ al lado derecho. La suma vuelve a dar $m\ge4k-6$. Si las aperturas coinciden en un punto y las cuatro máximas contienen ese punto, todos los demás soportes son disjuntos entre colores y se obtiene $m\ge4k-3$ directamente.

## Pocas máximas y apertura forzada

**Proposición.** En todo conflicto hay al menos $2^{k-1}$ máximas de cada color. Si hay exactamente ese número en ambos colores, el primer punto ganador de ambos es único y común, todas las máximas pasan por él, y $m\ge4k-3$.

Para el recuento usar la idea del [criterio de Erdős y Selfridge](https://discretemath.imp.fu-berlin.de/DMII-2016-17/notes/ErdosSelfie.pdf). Si hay t máximas rojas y se abre por x, asignar a cada una el peso cero si ya contiene un punto reclamado por el contrario, y $2^{-j}$ si aún requiere j puntos. Inmediatamente después de la apertura roja la suma es
$$
                  (t+t_x)2^{-k},
$$
donde $t_x$ cuenta las máximas rojas por x. En cada respuesta el contrario toma un punto de peso incidente máximo. El descenso es por lo menos la ganancia de la siguiente jugada roja, ya que el peso incidente de cada otro punto libre sólo disminuye al responder el contrario. Para poder alcanzar una máxima hace falta que la suma inicial tras la apertura sea al menos uno, incluso si sobra una última jugada del contrario. Esto exige $t\ge2^{k-1}$. A igualdad exige $t_x=t$. Dos puntos comunes serían imposibles porque el oponente tomaría uno tras la apertura. El mismo argumento se aplica a azul.

Si los puntos iniciales x de rojo e y de azul fueran distintos, su arista tendría uno de los colores, digamos rojo. Ninguna máxima azul contendría x porque todas pasan por y. Después de que rojo tome x, azul podría jugar su estrategia de primero con objeto exclusivo de asegurar su propia máxima. El punto x es irrelevante para ese objetivo. Para precisarlo, se puede simular en todos los puntos la partida iniciada por azul y sesgar a favor de azul cualquier petición simulada del punto x, como se detalla a continuación.

En general, al quitar un punto x que no pertenece a ningún conjunto objetivo, un jugador que podía garantizar como primero uno de esos conjuntos sigue pudiendo hacerlo como primero. Si su estrategia simulada pide x, en el tablero real reclama cualquier otro punto libre. Todas las jugadas reales del contrincante se pueden copiar en la simulación, pues cada petición simulada propia distinta de x ya atendida se encuentra entre las jugadas propias reales. Ante una petición ya satisfecha se vuelve a elegir arbitrariamente. Al terminar se completa la partida simulada, en la que los únicos puntos aún libres son x o puntos propios reales. El conjunto objetivo garantizado no usa x. Por tanto también se alcanza en el tablero real. Esto contradice la garantía estricta roja y prueba $x=y$. Las dos parejas de máximas de la primera sección producen ahora la cota mejorada.

## Estructura al alcanzar el mínimo de puntos y de máximas

Suponer simultáneamente $m=4k-3$ y $2^{k-1}$ máximas de cada color. Escribir $h=k-1$. Los vecinos de x son $2h$ de cada color porque las dos máximas rojas que sólo comparten x requieren $2h$ vecinos rojos, y de igual manera para azul. Dentro de cada vecindario, las aristas de su color forman un grafo multipartito completo con h partes de tamaño dos.

En efecto, en el vecindario rojo el jugador que mueve segundo puede asegurar una clique roja de tamaño h jugando sólo en sus $2h$ puntos. Tras la toma inicial de x en la estrella, su estrategia le aseguraba obtener una de las máximas rojas, que necesariamente contiene x. El resto sólo usa el vecindario. Los puntos ajenos se pueden omitir sin cambiar el turno inicial con la misma simulación de la sección anterior, que admite también ser segundo.

Denotar por G el grafo rojo en ese vecindario. Tiene número de clique h, pues añadir x aumentaría en uno cualquier clique mayor. No hay un vértice universal. Si lo hubiese, al tomarlo el contrario en el primer turno no quedaría clique de tamaño h, ya que junto a él produciría una clique de tamaño $h+1$ en G.

Tras la primera toma w del contrario, la respuesta z del constructor de la clique tiene que estar unida en G a todos los $2h-2$ puntos restantes. Si faltase alguno, el contrario podría reclamar un vecino de z en cada turno mientras quedasen vecinos disponibles. De los $2h-3$ vecinos disponibles como máximo, el constructor conseguiría a lo sumo $h-2$. No alcanzaría h puntos formando clique porque tiene exactamente h turnos y z es uno de ellos. Cuando $h=1$ no queda ningún punto tras las dos primeras jugadas y la condición es vacua.

En el complemento de G, por tanto, cada w tiene un vecino z cuya única arista es wz. Aplicando esto a z se ve que w también tiene grado uno. El complemento es un emparejamiento perfecto. Lo mismo vale para el vecindario azul. Esto determina las dos partes internas del ejemplo de [la última estrella](ultima.md). Las aristas cruzadas deben respetar la ausencia de otras máximas y no se afirma unicidad para ellas.
