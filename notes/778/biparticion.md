# Una condición de bipartición en el juego de cliques

29 de diciembre de 2026 UTC. Parte (i) de [Erdős 778](https://erdosproblemaday.com/problem/778). El emparejamiento tras retirar la primera arista aparece ya en la [prueba de la transferencia por dos de Malekshahian y Spiro](https://arxiv.org/pdf/2410.18304). Aquí se sigue el juego en sentido inverso, conservando la información de las extensiones de las cliques máximas.

## Un desempate auxiliar

En un completo sobre el conjunto C se colorean las aristas de dos colores como en el juego sin sesgo. Llamemos favorable a rojo un resultado terminal si ocurre una de estas dos cosas.

* La mayor clique roja es estrictamente mayor que la mayor azul.
* Ambas máximas tienen tamaño k y existe una partición de C en dos clases, posiblemente vacías, con una clique roja de tamaño k contenida en una clase y con todas las cliques azules de tamaño k cortando ambas clases.

Intercambiando los colores se define ser favorable a azul. Los dos sucesos no son complementarios, ya que cada color puede tener su propia partición.

**Proposición.** Si Alice gana estrictamente en $K_{m+2}$, $m\ge3$, entonces en $K_m$ jugando **segunda** puede forzar un resultado favorable a su color.

**Prueba.** Usar rojo para Alice y simular su estrategia ganadora sobre C más dos nuevos vértices u y v. Por simetría su primera arista puede ser uv. En el núcleo C abre azul y se le deja jugar arbitrariamente. Mientras después de una jugada azul en C la estrategia roja pida un radio de u o v hacia un punto de C, se contesta de azul con el otro radio al mismo punto. Sólo se comunica al juego en C la siguiente jugada interior que pida la estrategia roja. Como los radios se retiran por parejas y hay un número finito de ellos, la jugada interior existe si quedan aristas en C.

Al agotarse C se completan los radios con un color en cada pareja. Si toca rojo, azul sigue contestando con el compañero. Si toca azul y queda alguna pareja, azul abre una de ellas y después responde a cada apertura roja de pareja nueva con el compañero. Si rojo toma el compañero de la apertura azul, azul abre otra pareja. En todo instante hay a lo sumo una pareja iniciada por azul sin cerrar, y ninguna iniciada por rojo sin cerrar después de responder. Así la partida simulada es completa y legal.

Clasificar los puntos x de C según cuál de $ux,vx$ quedó roja. Una clique roja que use u y v no tiene tercer punto y una azul no usa los dos. Fuera de esa excepción, para ambos colores una clique interior se extiende por un vértice exactamente cuando todos sus puntos están en una misma clase. Para rojo el vértice de extensión es el que envía radios rojos a esa clase, para azul es el otro. Como cada máxima interior tiene tamaño al menos dos, la excepción no aumenta el tamaño máximo. El pago de cada color en la partida simulada es entonces su tamaño máximo interior más el indicador de que alguna de sus máximas esté dentro de una clase. Por la victoria estricta de rojo, el resultado interior es favorable a rojo. $\square$

## Consecuencias y límite

Un resultado favorable es monótono al añadir al propio color aristas antes rivales. Cuando se conserva el empate y el tamaño de las máximas, persiste la clique propia elegida y sólo se pueden perder cliques rivales. Así, por el argumento ordinario de robo de estrategia, cualquiera de los dos colores puede garantizar un resultado favorable incluso abriendo con una arista interna arbitraria.

Si Alice gana en $K_{m+2}$, enfrentar ambas garantías sobre $K_m$ produce un empate con dos biparticiones. Cada una exhibe una máxima propia y divide a todas las rivales. Su refinamiento común en a lo sumo cuatro clases divide simultáneamente a todas las máximas. No se ha probado que las dos biparticiones puedan imponerse iguales. El paso de los dos testigos separados a un testigo común sería contradictorio y es la dificultad de esta reducción.

Un empate concreto puede no admitir ninguna de las dos biparticiones. Por ejemplo, en un ciclo rojo de cinco vértices con las demás aristas azules, todas las máximas son aristas. Ninguna bipartición divide todas las máximas de un color porque ambos grafos son ciclos impares. Así el empate ordinario en ese tablero tampoco implica el desempate auxiliar.

## Una zona donde el desempate es automático

Para cualquier bicoloración de $K_m$ con ambas máximas del mismo tamaño $k\ge3$ y $m\le3k$, toda máxima roja R se puede incluir en una clase de una bipartición que corta todas las máximas azules. Vale también la afirmación simétrica. Por ello en ese rango no basta analizar la mera existencia de estas biparticiones para descartar un empate.

Usamos el siguiente hecho elemental. En un grafo de a lo sumo $2k$ vértices con número de independencia k, hay un punto o una pareja adyacente que corta todos los conjuntos independientes de tamaño k. Para verlo, fijar uno de estos conjuntos S. Buscar un emparejamiento entre S y su complemento que cubra S. Si existe, hay exactamente $2k$ puntos y cada conjunto independiente de tamaño k elige un extremo de cada una de las k aristas del emparejamiento. En caso contrario, por el teorema de Hall existe un conjunto no vacío $T\subseteq S$ con menos de $|T|$ vecinos exteriores. Elegirlo minimal y escribir N para los vecinos exteriores a S.

Todo conjunto independiente máximo P contiene T. En efecto, en caso contrario poner $L=T\setminus P\ne\varnothing$. Por maximalidad de tamaño de P se tiene $|P\cap N(T)|\ge |L|$, pues se podrían retirar esos vecinos y añadir L. Por minimalidad de T se tiene $|N(T\setminus L)|\ge |T\setminus L|$, también para el conjunto vacío. Estos últimos vecinos son ajenos a P por independencia. Así $|N(T)|\ge |L|+|T\setminus L|=|T|$, contradicción. Cualquier punto de T sirve.

Aplicar el hecho al grafo rojo fuera de R si allí hay una clique azul de tamaño k. Se obtiene un punto o pareja roja J que corta todas esas cliques. Si no las hay tomar J vacío. La clase $R\cup J$ no admite triángulo azul pues es unión de dos cliques rojas. En la otra clase no hay clique azul de tamaño k por elección de J. Esto da la bipartición anunciada.

El revisor propone ampliar la zona a $m\le 5k-6$. Mientras queden más de $2k$ puntos fuera de R, retirar y guardar una pareja roja, que existe por la cota k sobre las cliques azules. Hacen falta a lo sumo $k-3$ parejas. Entre los puntos restantes formar J como antes. La clase formada por R, las parejas guardadas y J es unión de a lo sumo $1+(k-3)+1=k-1$ cliques rojas. Por tanto evita una azul de tamaño k, al igual que su complemento. Se mantiene toda la conclusión.
