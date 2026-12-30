# Control independiente del juego sobre dos estrellas

30 de diciembre de 2026 UTC. [Dos estrellas §§1–3](778/dos-estrellas.md), sin evaluar la ampliación probabilística ni el mínimo por cálculo. No encontré un contraejemplo a la regla.

Tras tomar uv el adversario empieza en la unión de regiones pares. Siempre se le responde en su región. En las dos copias de cada pareja interceptora se emparejan las posiciones por separado. Así se impide añadir un vértice nuevo a cualquier k-clique contraria. Añadir ambos requiere uv. Las respuestas extras se dan en parejas fijas y siguen disponibles porque la otra parte siempre inicia una pareja sin tocar. Si la primera toma activa fue x en una fila, queda disponible y en esa fila más $2h-1$ parejas intactas. Tras elegir en una de ellas un punto de la transversal, si la siguiente toma contraria en esa región no es su compañero, éste sigue libre para completar una pareja en una fila. Aunque las parejas interceptoras no estén aún resueltas, la estrategia asegura sus representantes para **el final**, por lo que la propiedad 3 sirve entonces. Si se responde siempre cerrando, se conserva y en la fila inicial hasta la última toma propia. El adversario puede intercalar jugadas extras pero no agotar puestos activos fuera de esos turnos.

Reconstruí las aristas y recorrí de forma independiente los subconjuntos de tres y cuatro. Salen 14 aristas por color, ningún cuatro y exactamente los siguientes triángulos.

* Rojos 037, 047, 067, 156, 256, 567.
* Azules 012, 123, 127, 234, 345, 346.

Cada triángulo lleva la pareja interceptora requerida y cada pareja activa puede completarse con cualquiera de los dos elementos de la pareja opuesta en el color propio. En azul se cruza el índice. En las dos matrices de transversales $2\times2$ sólo falta una entrada, permitiendo empezar desde cualquier extremo.

El ejemplo muestra que una extensión de dos vértices no se decide con el empate del núcleo y sus recuentos. Si el turno de uv es rojo en el tablero de diez, se llega legalmente a la posición correspondiente y se obtiene una ventaja estricta desde ella. También es legal la apertura roja en uv seguida de 14 turnos por persona en el núcleo, empezando por azul, y entonces azul inicia las estrellas. Nada impone al adversario construir ese núcleo ni posponer las dos estrellas. La versión con el otro color al turno es una propiedad de la posición condicionada, sin pretender que ambos turnos sean posibles desde el mismo historial de la partida original. No se infiere victoria desde el tablero vacío.
