# Compresiones por pares y caminos de intercambio

30 diciembre de 2026 UTC. [Notación y antecedentes](frontera.md). El [criterio por orden](orden.md) trata grafos con pocas inversiones. Analizamos si se puede llegar a ese caso cambiando cada vez sólo las caras que distinguen dos vértices. A diferencia de un desplazamiento automático, el coste en empaquetamiento de una compresión puede ser positivo.

## 1. Registro de una pareja

Fijar dos vértices a y b de G. Cada conjunto U de $r-1$ puntos exteriores a la pareja tiene dos extensiones $Ua,Ub$. Llamarlo doble si existen ambas aristas, vacío si no existe ninguna, y sencillo si existe una sola, cuyo nombre a o b es su color. Se pueden cambiar los colores de los sencillos en cualquier subconjunto, preservando el número de aristas.

Llamar base a una arista B de G exterior a a y b con todos sus subconjuntos de tamaño $r-1$ dobles o sencillos. Es neutral si todos son dobles. Dos bases distintas se enlazan si su intersección es doble de tamaño $r-1$. Para un sistema de colores dado, una base no neutral se admite si sus sencillos tienen el mismo color.

**Regla.** En un empaquetamiento se pueden mantener fijas las filas con cero o dos elementos de la pareja, pues su existencia no cambia. Una fila que usa exactamente uno es una base B más la elección de a o b, forzada por las marcas sencillas que haya en B. La misma base no puede usarse dos veces. Para una colección de bases que ya apareció en algún empaquetamiento basta una coloración propia del grafo de enlaces, respetando todas las marcas impuestas, para mantener la colección con los nuevos colores.

En efecto, una fila exterior puede chocar con B sólo en B misma, y una fila con ambos puntos de la pareja y parte exterior U puede chocar sólo cuando $U\subset B$. No influye el color. Dos bases distintas con intersección de tamaño $r-1$ tienen que adquirir colores opuestos y su intersección debe ser doble. Para bases que han aparecido juntas esta condición de ser doble es independiente del recoloreo y queda garantizada.

## 2. Precio de un cambio de colores

Sea S el conjunto de sencillos que cambian de color. Un testigo se compone de dos sencillos U y V, exactamente uno en S, y un camino de bases enlazadas
$$
                        B_0,B_1,\ldots,B_l
$$
con $U\subset B_0$, $V\subset B_l$. Se permite $l=0$. Las interiores son neutrales. El color nuevo de U coincide con el nuevo de V exactamente cuando l es par. Por tanto la paridad era incompatible con esos dos colores antes del cambio.

Si el empaquetamiento máximo aumenta en t, existen al menos t testigos sin repetir sencillos extremos ni bases. Se puede exigir que todas las bases de esos testigos se realicen juntas con los colores nuevos.

En efecto, elegir un máximo nuevo y considerar las bases que usa, con la coloración que exhibe. Pintar de rojo las bases que contienen un sencillo de S y de azul las que contienen un sencillo fuera de S. Puede haber bases con ambas pinturas. Si se elimina un conjunto de bases que separa rojo y azul, incluidos los caminos de longitud cero, en cada componente que queda basta invertir todos los colores o ninguno para recuperar los originales. Por §1 queda un empaquetamiento antiguo. Así cada separador tiene tamaño al menos t. Por Menger, hay t caminos disjuntos de rojo a azul. Se puede entender separando cada base en entrada y salida con capacidad uno, con los rojos accesibles desde la fuente y los azules al sumidero, y el resto de arcos con capacidad superior al número de bases.

Acortar cada camino hasta que sus bases interiores carezcan de pintura, y elegir los sencillos de sus extremos. Por la bipartición nueva dan la paridad requerida. Cada sencillo está en a lo sumo una base usada, pues de repetirse se repetiría su extensión del único color. Esto prueba la afirmación.

En particular, si se pasan **todos** los b sencillos a a, los testigos son pares de colores antes opuestos con camino de longitud par.

## 3. Consecuencia para una gráfica extrema

Fijados n y el número de aristas, escoger una gráfica de empaquetamiento mínimo y, entre éstas, con la mayor suma de cuadrados de grados. En cada pareja dar el nombre a al punto de mayor grado, resolviendo empates arbitrariamente. Formar el grafo L sobre los sencillos uniendo dos cuando admitan algún camino como en §2 de paridad **incompatible** con sus colores presentes. No se impone que puedan exhibirse conjuntamente los caminos. Pueden usarse las bases independientemente de sus colores, salvo la condición de neutralidad interior.

Cada componente de L tiene al menos tantos a como b. Si hubiese más b, invertir la componente completa no podría aumentar el máximo por §2. Aumentaría estrictamente la suma de cuadrados, ya que sólo cambian los grados de a y b, en sentidos opuestos y aumentando el mayor. Es una contradicción. En particular cada b tiene algún testigo hacia un vecino de L, y todo componente que lo contenga tiene un enlace de paridad par entre dos colores distintos.

Ordenando por grados no crecientes, el número de b sencillos sumado sobre las parejas es I de [orden](orden.md). Una refutación mínima para n y número de aristas, con este desempate, requiere por tanto más de $n\binom nr/(29r)$ incidencias del lado minoritario en componentes mixtas, si $r\ge3$ y $n>3r$. Y cada inversión individual debe dar un camino del §2 al cambiar sólo esa posición, con el resto de bases compatibles con los colores nuevos. En particular, si la cara ausente $Ua$ tiene un único vértice exterior que la completa a fila al añadirla, éste no puede ser b para ningún intercambio de inversión, pues el testigo necesita una base exterior que contenga U y sea realizable tras mover el único b elegido.

En consecuencia, si una cara ausente admite una única completación al añadirla, el grado del punto que completa es estrictamente mayor que el de **cada** punto de la cara. Para cualquiera de éstos la arista obtenida cambiándolo por el completador existe, y un grado mayor o igual daría la inversión prohibida en el párrafo anterior. En caso de igualdad se resuelve el empate dando prioridad al punto de la cara.
