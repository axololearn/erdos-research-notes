# Levantar de dos testigos a uno en el doble de vértices

29 de diciembre de 2026 UTC. Usamos la notación y las ecuaciones de [binario](binario.md).

**Proposición.** Si G es un grafo simple finito con cada arista en uno o dos triángulos, en $V(G)\times\{0,1\}$ se puede construir un grafo H con cada arista en exactamente un triángulo, todas sus aristas proyectadas a aristas de G y
$$
                          5|E(H)|\ge 9|E(G)|.
$$
La constante $9/5$ es óptima con esta exigencia de proyección. En particular $5F_2(2n)\ge 9F_3(n)$, sin afirmar optimalidad para los máximos.

La cota local en una rueda muestra por qué merece la pena admitir aristas que no son invariantes al intercambio simultáneo de las dos posiciones. En la rueda sobre un ciclo de cinco, cada triángulo de H contiene una de las dos copias del centro. Las aristas de H sobre el borde se dividen según su centro en dos emparejamientos inducidos en su unión. En efecto, los vecinos de cada centro inducen un emparejamiento por la condición de testigo único. No cabe un camino de tres aristas, pues la primera y la tercera tendrían el mismo centro y la de en medio estorbaría. La unión es libre de triángulos porque se proyecta al ciclo de cinco. Sus componentes tienen a lo sumo dos aristas, y entre las diez posiciones caben a lo sumo seis aristas de borde. Resultan como máximo 18 aristas de H frente a las 10 de G.

## Descomposición

Contaremos triángulos de H, con objetivo $3m/5$ por componente C de Q. Ya están tratadas las componentes cúbicas en [binario](binario.md). En una no cúbica retirar sucesivamente vértices de grado actual tres hasta dejar sólo caminos y ciclos. Los vértices retirados forman un conjunto independiente R porque todos tenían grado inicial a lo sumo tres. Ninguno llevará triángulos arriba. El valor $m=3f-e$ no cambia en una retirada. Por tanto cada camino de k vértices cuenta por $2k+1$ y cada ciclo por $2k$ en la suma de m.

No hay triángulos en C. Tres triángulos dos a dos vecinos no pueden compartir un mismo lado. En otro caso, si los dos primeros son abc y abd, el tercero contiene cd y a o b. Ello forma una componente entera de cuatro triángulos sobre un $K_4$, cúbica.

Una **salida** es un lado de un triángulo de una pieza residual que no la une a otro triángulo de esa pieza. Hay $k+2$ en un camino, k en un ciclo. Puede ser lado privado en G o compartido con un retirado. Por defecto usaremos para la salida una lista vacía o un subconjunto no vacío de un emparejamiento de signo s entre las dos fibras, es decir, pares de índices $i+j=s$. Para impedir un triángulo sobre un retirado con sus tres lados presentes basta que los tres signos sumen uno. La única salida que podrá escapar de esta regla de listas se permitirá cuando sea privada o falte otro lado del retirado.

## Construcciones por pieza

En un camino se pueden marcar $\lceil 2k/3\rceil$ triángulos y en un ciclo $\lfloor 2k/3\rfloor$ sin tres consecutivos marcados, incluyendo la vuelta del ciclo. Para el camino repetir 110 y truncar. Para el ciclo repetir 110 las veces posibles, añadiendo 0 o 10 si quedan una o dos posiciones. Las reglas binarias dan dos triángulos por marca. Un triángulo sin marcar de la pieza tiene al menos una salida, necesariamente vacía. Para cada marca aislada o pareja de marcas juntas sólo se impone una fila, como en [binario](binario.md).

Necesitamos tres ajustes.

**Camino de tres.** Cualesquiera tres triángulos en camino inducido tienen la forma $oab,obc,ocd$, con cinco vértices distintos. En efecto, los dos lados compartidos se cortan en o y los dos extremos no son vecinos en Q. Llamamos ab y cd las salidas del borde en los extremos. Se pueden obtener cinco triángulos si una de estas dos salidas es privada o si el retirado que la comparte tiene otro lado vacío. Tomemos esa salida como cd, invirtiendo si hace falta. Sobre el borde usemos

| Arista | Índice de o |
|---|---|
| $a_0 b_0$ | 0 |
| $a_1 b_1$ | 1 |
| $b_1 c_0$ | 0 |
| $c_1 d_0$ | 0 |
| $c_1 d_1$ | 1 |

Unir cada copia del centro a los extremos de las aristas de su color. Cada color es un emparejamiento inducido en el borde construido, lo cual da exactamente los cinco triángulos y una sola cobertura en cada arista. En cd aparecen dos pares que no forman emparejamiento. Las otras cuatro salidas $oa,ab,bc,od$ están en emparejamientos cuyos signos se pueden fijar arbitrariamente. En efecto, intercambiar las dos copias en una fibra cambia los signos incidentes, y esas cuatro aristas forman un árbol. Se pueden elegir los intercambios desde una raíz. Se trata de elecciones internas a la pieza, que no cambian las etiquetas de ninguna otra.

**Rueda sobre cuatro o siete vértices de borde.** Sea k el número de vértices de borde. Formar un ciclo de longitud $2k$ recorriendo dos veces el borde, una por índice, cambiando de índice sólo al pasar por la última arista de cada vuelta. Para $k=4$ tomar el patrón cíclico 11011010 sobre sus aristas. Para $k=7$ tomar 11011011011010. Cada corrida de dos se pinta 0 y 1, cada arista suelta 0. Los dos emparejamientos son inducidos. Conectar desde el centro según estos colores da cinco o nueve triángulos, respectivamente. Cada salida del borde es un subconjunto de un emparejamiento de signo, cuyos signos sobre todo el borde suman uno. Aun si una salida queda vacía se conserva su signo auxiliar. Todo patrón de esa paridad se consigue intercambiando las dos copias en las fibras del borde, pues se pueden fijar las primeras $k-1$ aristas de un camino y la última queda determinada.

Un ciclo de cuatro en Q tiene esta forma. Los dos triángulos opuestos tienen un único vértice común o y los dos vecinos comunes usan lados que pasan por o, como en la prueba cúbica. De aquí salen los cuatro radios distintos y las cuatro aristas del borde.

**Ciclo de siete que no sea rueda.** Hay un tramo de tres triángulos consecutivos que en uno de sus extremos se une al siguiente triángulo del ciclo por una de las salidas del borde descritas para el camino de tres. Si esto fallase, en cada tramo de tres los lados compartidos en las dos prolongaciones contendrían el centro o del tramo. Al desplazar el tramo una posición el centro sería el mismo, porque dos lados consecutivos determinan su intersección. Esto daría una rueda, con radios distintos por la cota de dos testigos. Usar la construcción de cinco triángulos en dicho tramo con la salida excepcional hacia la prolongación. Dejar sin marcar los dos triángulos inmediatamente exteriores al tramo y usar las dos marcas binarias juntas en los dos que restan. Cada triángulo sin marcar tiene una salida vacía por ser vecino de un retirado o por ser privada. Por tanto la salida excepcional no plantea condición. En total hay nueve triángulos.

## Presupuesto y elección simultánea

Para cada pieza sea s igual a cinco veces la cantidad de triángulos producidos menos tres veces su contribución a m. Salvo en los caminos de tres, empleamos las construcciones anteriores, usando el ajuste de rueda o de ciclo de siete cuando proceda. En las piezas de la columna «con elección» se puede hacer que cualquiera de sus triángulos quede sin marcar con probabilidad al menos $1/3$, mediante una sola distribución para toda la pieza. Para los caminos de longitud aquí medida en vértices múltiplo de tres, omitir uniformemente una de las tres clases módulo tres. Para los ciclos tomar una rotación uniforme.

| Pieza | s | Con elección |
|---|---:|---|
| Camino $3t$, $t\ge 2$ | $2t-3$ | sí |
| Camino $3t+1$ | $2t+1$ | |
| Camino $3t+2$ | $2t+5$ | |
| Ciclo $3t$ | $2t$ | sí |
| Ciclo $3t+1$, $t\ge3$ | $2t-6$ | sí |
| Ciclo $3t+2$ | $2t-2$ | sí |
| Ciclo 4 | 1 | |
| Ciclo 7 | 3 | |

En toda fila sin elección, el número de salidas es a lo sumo $4s$. Llamaremos S a la suma de s en esas filas con sus multiplicidades. Los caminos de tres, llamados en adelante cortos, tienen $s=-1$ al usar dos marcas binarias, con libertad para omitir cualquiera de sus tres triángulos. Tienen $s=4$ en la versión de cinco triángulos.

Dibujar una flecha de un corto P a otro T si una de las dos salidas de borde de los extremos de P comparte un retirado con alguna salida de T. No puede darse una coincidencia de este tipo dentro de P. En efecto, para ab los lados del mismo triángulo ya no pueden compartir un segundo triángulo con ab. El lado bc daría un triángulo en Q, y cd y od son disjuntos de ab. Lo mismo vale en el otro extremo. Además, las dos salidas de borde de P, si comparten retirados, lo hacen con dos retirados distintos, porque ab y cd son disjuntas.

Tomar un emparejamiento máximo de tamaño M en el grafo subyacente a las flechas. En cada pareja, elegir una dirección existente. El destino usa dos marcas y omite el triángulo cuya salida interviene en la flecha. El origen puede entonces utilizar cinco triángulos con salida excepcional sobre el retirado de esa flecha. El saldo por pareja es $4-1=3$.

Los cortos sin pareja no tienen flechas entre sí. Si uno tiene alguna salida de borde privada, puede usar cinco triángulos. Si desde una salida de borde llega a un retirado con otra salida en una pieza con elección, fije uno de tales casos y tome la distribución anterior en cada pieza con elección. Con probabilidad al menos $1/3$ se omite el triángulo requerido y pueden usarse cinco. En otro caso usa cuatro. El saldo esperado es al menos $-1+5/3>0$. No se requieren sucesos independientes.

Sea B el número de cortos sin pareja a los que no se aplicó ninguno de estos dos criterios. Cada uno tiene dos retirados distintos desde sus dos salidas de borde, y en cada retirado las otras dos salidas llegan a piezas sin elección o a cortos emparejados. Son $4B$ salidas contadas sin repetición, pues dos cortos sin pareja que señalaran el mismo retirado tendrían flecha entre sí. Las piezas sin elección dan a lo sumo $4S$ salidas y cada pareja de cortos a lo sumo diez. Así
$$
                            4B\le4S+10M.
$$
Usar cuatro triángulos en cada uno de estos B deja un saldo esperado total al menos $S+3M-B\ge0$. Tomamos una realización con saldo no negativo.

## Ensamblaje

Sólo quedan ecuaciones de signos. Hay una por cada marca aislada o pareja de marcas binarias, una por cada rueda ajustada y una por cada retirado con los tres lados presentes. En la rueda se mantienen como variables también los signos de salidas vacías. En el camino de tres ajustado los cuatro signos ordinarios son libres y no hay fila propia. Su lado excepcional sólo aparece junto a un lado vacío en cualquier triángulo ajeno a la construcción que lo contenga, por la elección realizada. La misma propiedad vale en el tramo ajustado del ciclo de siete.

Cada variable figura a lo sumo en dos filas. Descartar las que no figuren en ninguna. Una componente de filas sin semiaristas, en la terminología de [binario](binario.md), se convertiría al desplegar marcas y ruedas en un conjunto no vacío de triángulos de C, todos de grado tres y con todos sus vecinos dentro. En efecto, en una marca o rueda todo lado exterior tendría fila al otro lado y cada lado interno ya tiene vecino dentro del bloque. En un retirado con fila, todo lado llegaría a un bloque con fila propia. Es imposible por conexión y por no ser C cúbica. Luego se resuelven todas las ecuaciones. Las realizaciones internas de los signos pueden hacerse separadamente porque ninguna arista de G está en dos bloques activos distintos. Todo triángulo de H se proyecta a uno de G, y se controlaron tanto los de cada bloque como los inactivos y retirados. Esto concluye la prueba.

El resultado compara órdenes distintos. Aún se carece de un procedimiento que devuelva a n vértices la construcción con la pérdida necesaria para el cociente del problema.
