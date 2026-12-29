# Un corte de una arista más mediante dos estrellas

29 de diciembre de 2026 UTC. [Antecedente y primera versión](cortes.md). Sean $(d,k)=(6,45)$ o $(7,61)$. Decimos que una separación es no trivial si tienen al menos dos vértices ambos lados. Para cada vértice llamamos multiplicidad al número de sus aristas hacia el otro lado.

**Proposición.** En un grafo simple finito de orden mínimo entre los de grado máximo a lo sumo d que no admiten una coloración fuerte con k colores, no existe una separación no trivial con a lo sumo $d+1$ aristas en el corte y multiplicidades a lo sumo tres.

En particular, si hay un corte no trivial de tamaño $d+1$, uno de los lados consta de dos vértices. Por [cortes](cortes.md) el corte es mínimo entre los no triviales. Si hay multiplicidad mayor que tres, mover el vértice de lado lo reduce, salvo que el lado original tenga dos vértices. Si son adyacentes, por el grado mínimo cuatro los grados posibles son $(4,5)$ para d igual a seis y $(4,6)$ o $(5,5)$ para d igual a siete. Si no son adyacentes sólo es posible el grado siete con ambos de grado cuatro.

## 1. Colores de reserva en cada lado

Adoptar la notación de [cortes §§1–2](cortes.md). Se toman los lados A y B, los conjuntos X e Y de sus extremos del corte, t aristas del corte, sus grados $p_x,q_y$ y los rectángulos $A_x\times B_y$ a evitar. Los conjuntos $A_x,B_y$ sólo incluyen colores en las aristas originales internas del respectivo lado.

En A podemos añadir un vértice z, unido a un conjunto de a lo sumo d puntos de X. El grafo aumentado tiene orden menor, por tanto podemos colorearlo. Cada uno de esos puntos x elige una arista del corte por x como representante. Reservar para ella el color de xz, llamado primera coordenada fija. Las reservas son distintas. Este color no aparece en aristas interiores en x ni en sus vecinos interiores y no aparece en ninguna arista interior por ningún punto unido a z. De modo simétrico B puede fijar algunas segundas coordenadas. Se retiran las estrellas tras obtener las coloraciones. Sólo se considerarán aristas artificiales adicionales en los casos de §3 y §4, donde se comprueba el límite de grado.

Para xy se exige que la primera coordenada evite los colores de aristas interiores en x y sus vecinos interiores, y también los de todas las aristas interiores en los demás vecinos de y en A. Simétricamente para la segunda. Las listas con estas prohibiciones, antes de reservar colores para otras aristas, tienen tamaños al menos
$$
 L(p,q)=k-d(d-p)-(q-1)(d-1),\qquad L(q,p),
$$
respectivamente, con $p=p_x,q=q_y$. Al completar una coordenada se pierden a lo sumo $t-1\le d$ colores ya reservados o seleccionados en ese lado. Se deben evitar además las parejas de (1) de [cortes](cortes.md) para no crear un conflicto entre dos aristas interiores.

Para la extensión final de las t parejas a una biyección exigiremos que si un lado tiene $d+1$ puntos incidentes en el corte, el **otro** lado disponga de dos extremos distintos cuyas paletas interiores se intersequen en a lo sumo un color. Basta que queden unidos en la coloración auxiliar. En ese caso ningún par de aristas distintas que los toquen puede compartir color y la única intersección posible corresponde a la arista entre ambos si ya existía.

En un fallo de Hall, el producto cubierto por los rectángulos tiene lados a y b positivos con $a+b\ge k-d$. Ambos son a lo sumo $(d+1)(d-1)$ por el número de rectángulos y por tanto ambos son al menos cuatro. Al fijar un color de un lado, si el otro tiene a lo sumo d puntos del corte, su conjunto cubierto tiene tamaño a lo sumo $D=d(d-1)$. Si tiene $d+1$, elijamos en el lado fijado un color del conjunto de Hall fuera de la intersección especial, lo que es posible por el tamaño mínimo cuatro. Se tocan a lo sumo d rectángulos porque una de las dos paletas especiales no contiene ese color. De nuevo se cubren a lo sumo D colores. Con ello $a,b\le D$ siempre. El mismo cálculo de Hall en §2 de [cortes](cortes.md) da para un fallo
$$
 ab\ge D(k-d-D)=D(k-d^2)>(d+1)(d-1)^2,
$$
imposible.

## 2. Ambos lados tienen a lo sumo d extremos

Las dos estrellas se toman completas sobre X e Y. Además se puede elegir un representante por punto de modo que cada arista entre dos puntos de multiplicidad dos se elija al menos una vez. El subgrafo de esas aristas tiene grado a lo sumo dos. Orientar cada ciclo y cada camino de modo consecutivo y elegir en cada punto la arista saliente si la hay, completando arbitrariamente.

Toda coordenada fija es elegible y basta para evitar todos los rectángulos. A una arista sin reservas le corresponden dos multiplicidades al menos dos, y por la elección de representantes no son ambas dos. Permitir el intercambio de los lados para tener $p\le q$.

* Para $(2,3)$ las listas restantes tienen tamaños al menos 5 y 16 en grado seis y 7 y 20 en grado siete. Los rectángulos que tocan ambas listas proceden de aristas disjuntas de xy. Son a lo sumo $t-4\le d-3$. En seis sólo alcanzan 15 colores de la segunda lista. En siete cada uno permite como máximo seis colores en cada coordenada. Para cubrir veinte por fila harían falta los cuatro rectángulos en cada una de siete filas, imposible.
* Para $(3,3)$ quedan tamaños al menos 11 y 11 o bien 14 y 14. Bastan las áreas, pues hay a lo sumo $t-5\le d-4$ rectángulos.

Se pueden completar las parejas dobles pendientes una por una. Para las aristas con una coordenada fija, en el lado de la coordenada faltante la multiplicidad es al menos dos. La lista tras ocupar otros colores aún tiene al menos $L(2,3)-d>0$ opciones y las primeras o segundas coordenadas fijas ya impiden los rectángulos.

## 3. Sólo A tiene $d+1$ extremos

Ahora $t=d+1$ y cada x tiene multiplicidad uno. Hay algún y de multiplicidad dos o tres. Si hay al menos dos de ellos, y e y′, unirlos en B si aún no eran vecinos. La estrella en B incluye todos los puntos de Y, con las reservas elegidas arbitrariamente. Al añadir esa arista interna cada uno de y e y′ utiliza a lo sumo dos incidencias nuevas. Sus paletas interiores se intersecan a lo sumo en un color. Si hay un punto de multiplicidad uno en Y, tomar la arista $x_i y_i$ que lo toca. Si no lo hay, pasar directamente al §5.

Si hay un solo punto y con multiplicidad al menos dos, elegir dos aristas distintas $x_i y_i,x_j y_j$ con $q_{y_i}=q_{y_j}=1$. Existen al menos cuatro tales aristas. En la estrella de B se omite $y_j$ y se une $y_j$ con y si aún no eran vecinos. El grado lo permite y obtenemos paletas interiores con a lo sumo un color común. Asegurar la reserva para $x_i y_i$.

En los dos casos con $q_{y_i}=1$, la estrella de A omite únicamente $x_i$. Sus reservas son elegibles porque el único punto omitido no es vecino de ningún otro extremo en Y. Para las reservas en B todas las multiplicidades opuestas son uno.

Consideremos primero el segundo caso. Así todas las coordenadas fijas son elegibles, y una pareja fija nunca ocupa el mismo rectángulo porque las únicas excepciones posibles son $x_i$ e $y_j$ con $i\ne j$. Para la primera coordenada por $x_i$ faltante se evitan, además de las d reservas, los colores de $A_{x_j}$ si la segunda está en $B_{y_j}$. Se tiene $L(1,1)-d-(d-1)>0$. Para cada segunda coordenada faltante se evita adicionalmente $B_{y_i}$ si la primera está en $A_{x_i}$, y $L(q,1)\ge L(1,1)$ lo permite.

En el primer caso cuando se dispone de una arista de multiplicidad uno en B se la elige como i y se aplica la misma prueba, ahora con todas las segundas coordenadas fijas limpias de paletas interiores de Y. El caso sin multiplicidad uno queda en §5.

## 4. Ambos lados tienen $d+1$ extremos

Todo el corte es un emparejamiento. Omitir dos puntos de X en la estrella de A y añadir, si falta, la arista entre ambos. Hacer lo mismo en B con dos aristas de corte distintas de las dos primeras. Las aristas artificiales sólo ocupan grados disponibles y en ambos lados dan paletas interiores con intersección de tamaño a lo sumo uno en la pareja omitida. Todas las coordenadas fijas son elegibles. No hay arista sin ninguna reserva y toda pareja fija evita los rectángulos por ser disjuntas las excepciones en los índices.

Para cada posible pareja de índices omitidos I en A fijar por adelantado una coloración auxiliar. A lo sumo una de las reservas tiene su color en la intersección de las dos paletas omitidas, por ser distintas las reservas. Si existe, denotar su índice por $h_A(I)$. Hacer lo mismo en B. Escoger uniformemente dos parejas ordenadas entre sí I y J de índices disjuntos, para las omisiones de A y B respectivamente. Dada I, la probabilidad de que $h_A(I)$ exista y esté en J es a lo sumo $2/(t-2)$, y simétricamente para el otro lado. Como $4/(t-2)<1$, hay una elección sin ninguno de estos sucesos.

Entonces en una arista con primera coordenada pendiente la segunda está a lo sumo en una de las dos paletas omitidas de B. Por tanto hay a lo sumo $d-1$ prohibiciones adicionales a las d reservas o elecciones previas y basta $L(1,1)>2d-1$. Lo mismo para las segundas coordenadas pendientes.

## 5. Sólo A tiene $d+1$ extremos y todas las multiplicidades de Y son mayores que uno

La estrella de B se completa sobre Y, con la arista adicional entre dos puntos de Y si falta, como en §3. Algún punto $y_0$ tiene multiplicidad dos, pues t vale siete u ocho y las multiplicidades son dos o tres. La estrella de A omite **ambos** vecinos de $y_0$. Así todas las reservas son elegibles. Las parejas dobles fijas y las que sólo tienen segunda coordenada fija evitan los rectángulos pues esas coordenadas fijas de B evitan todas las paletas de Y. A las aristas sin primera coordenada fija se les puede asignar un color, incluso a la que carece también de segunda, pues en ambas $L(1,2)>d$.

Al elegir cualquiera de las segundas coordenadas faltantes se dispone aún de al menos $L(2,1)-d$ opciones. Como $|Y|\le\lfloor(d+1)/2\rfloor$ y la lista ya evita la paleta del punto propio, basta excluir adicionalmente a lo sumo $(\lfloor(d+1)/2\rfloor-1)(d-2)$ colores para no estar en ninguna paleta de Y. Son ocho frente a quince opciones para grado seis y quince frente a diecinueve para grado siete. Todas las parejas son admisibles. Usar en cada caso el argumento final de §1 para obtener la contradicción.

## 6. La parte de dos vértices

Además, si existe tal corte de tamaño $d+1$ con una parte de dos vértices en B, todas sus aristas tienen extremos distintos en A. En efecto, en caso contrario se procede como en [cortes §1](cortes.md) con una estrella en A, posible por haber a lo sumo d extremos allí. Cada arista con multiplicidad dos en A puede dejar para el final la incidencia con el punto de B de menor multiplicidad, que vale a lo sumo tres o cuatro según el grado. Esta incidencia tiene como máximo
$$d(d-2)+(\lfloor(d+1)/2\rfloor-1)(d-1)+d$$
prohibiciones, a saber 40 o 60, respectivamente. También cuando los dos puntos de B son independientes este recuento basta. Si existe arista interna en B, al final la cubrimos con a lo sumo $d(d+1)$ prohibiciones.
