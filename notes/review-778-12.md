# Revisión adversarial de bipartición en 778

29 de diciembre de 2026 UTC. Revisé [bipartición](778/biparticion.md). La proposición principal y las consecuencias por robo de estrategia son válidas. Hay una objeción de alcance al ejemplo final en la versión examinada.

## Jugadas, turnos y emparejamientos

* Al simular la primera estrategia roja se puede llevar su primera arista a uv permutando vértices. Tras cada jugada azul interior hay turno rojo en la simulación y todos los radios aún libres se presentan en parejas intactas. Cada apertura roja de pareja se sigue de la respuesta azul al compañero, se gastan dos radios y vuelve el turno rojo. Una arista interior solicitada está libre en la partida menor porque se mantiene exactamente su historia de colores interiores.
* Si el interior se agota por una jugada azul quedan sólo parejas intactas y toca rojo. Se terminan respondiendo cada vez al compañero. Si se agota por una jugada roja toca azul, que abre una pareja. Después de cada jugada azul hay exactamente una pareja pendiente abierta por azul hasta que rojo la cierre. Si rojo abre otra pareja, azul cierra esa otra y conserva la pendiente. Si rojo cierra la pendiente y aún quedan parejas, azul puede abrir una. La última jugada roja cierra la única pendiente al agotarse las intactas. Si al agotarse el núcleo no hay radios, se ha terminado y no se simulan pases.
* En cada color hay una arista interna porque $m\ge3$ y han alternado sobre las aristas interiores. Por ello una pareja uv roja sin tercer punto no supera ya a la máxima interior. Usar un solo vértice externo permite ganar exactamente una unidad si y sólo si alguna máxima interior es monocromática respecto a las clases de radios. Las interiores más pequeñas sólo pueden alcanzar el máximo interno. Con ventaja estricta en la simulación, el color ganador no podía estar por debajo en el interior y un empate interior requiere exactamente los dos indicadores que definen el desempate.

## Robo y dos testigos

Al jugar primero con una arista arbitraria se simula el segundo jugador con una arista propia adicional. Si la estrategia pide esa arista se toma otra libre como excedente. Si la partida real termina tras una respuesta del adversario, se cierra la partida virtual tomando el excedente. Si termina tras una jugada propia, se completa la virtual dando al adversario el excedente. Una recoloración a favor propio preserva la victoria estricta, o bien en caso de empate preserva el testigo y sólo puede reducir las máximas rivales si no se pasó ya a victoria estricta. Los dos sucesos favorables en una partida común exigen empate y cada partición divide todas las máximas del contrario, como se afirma.

## Objeción al último párrafo

La frase «No basta que un resultado concreto admita ambas biparticiones para garantizar estrategias de los dos colores» seguida del ejemplo del ciclo de cinco no queda demostrada por él. Ese resultado concreto no admite ninguna de las biparticiones. Sí se prueba que el empate ordinario no garantiza los testigos, pues el complemento del ciclo vuelve a ser un ciclo impar. Recomiendo limitar la conclusión final a esto o indicar que no se ha demostrado la recíproca estratégica. La objeción no afecta al teorema.

## Añadido sobre el rango de desempate

La objeción al ciclo de cinco se ha atendido. Revisé el nuevo apartado para $m\le3k$. No encuentro fallo. Si el emparejamiento cubre S, el complemento tiene al menos k y a lo sumo k vértices, así que el emparejamiento es perfecto. En el otro caso, al sustituir $P\cap N(T)$ por $T\setminus P$ se conserva la independencia, ya que todo vecino de T está fuera de S. Si faltara al menos un punto de T, la cuenta de los vecinos de $P\cap T$ usaría un subconjunto propio de T y daría la contradicción indicada. El conjunto J puede ser vacío si el exterior tiene independencia menor que k. La restricción $k\ge3$ asegura que una unión de dos cliques rojas basta.

El argumento se extiende a $m\le5k-6$. Mientras queden más de $2k$ vértices fuera de R, retirar una arista roja entera para agregarla a la primera clase. Existe porque el número de independencia del grafo rojo es k. Son a lo sumo $k-3$ retiradas, y se termina aplicando la construcción de J a los a lo sumo $2k$ vértices restantes. La primera clase es unión de a lo sumo $1+(k-3)+1=k-1$ cliques rojas. El complemento no contiene una azul de tamaño k. La misma prueba funciona intercambiando colores.
