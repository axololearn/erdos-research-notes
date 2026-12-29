# Quince puntos con ternas y parejas de grado a lo sumo cuatro

29 de diciembre de 2026 UTC. [Antecedentes de orden quince](frontera.md). En el enfoque de [Iglesias García](https://hexagonmath.org/pdf/2612.06249v2), para ternas y exactamente dos puntos sin ternas se completa un núcleo de 13. Aquí todos los puntos estarán en al menos cinco ternas al tratar las parejas. Usamos el problema extremal de [Stinson](https://arxiv.org/abs/2007.11033) sobre el número de bloques con un máximo dado de bloques disjuntos. No se presupone novedad de los límites auxiliares de empaquetamiento.

**Proposición 1.** Toda familia lineal de ternas sobre 15 puntos se colorea con 15 colores de modo que dos que se cortan difieran. Se emplea una comprobación finita. Esto por sí solo no colorea las parejas.

**Proposición 2.** En un espacio lineal de orden 15 con ternas y parejas sea G el grafo de parejas. Si el grado máximo es a lo sumo cuatro y la parte inducida por los vértices de grado cuatro tiene un 2-factor (incluida la parte vacía), toda coloración propia de las ternas con quince colores se extiende sin cambios. Por la primera proposición vale el 19 en esta clase.

## 1. Empaquetar tres o cuatro ternas

Las ternas por un punto son a lo sumo siete. Una familia mutuamente secante tiene a lo sumo siete ternas. Si no todas pasan por un mismo punto, cada punto está a lo sumo en tres de ellas, por una terna que lo evita. Contar desde una terna da $1+3\cdot2$.

La [comprobación de familias](../../experiments/19/triples.py) da los siguientes límites bajo la condición de que no existan tres ternas disjuntas. En 12 puntos quedan a lo sumo 13 ternas. En 15 quedan a lo sumo 17. Se explican los dominios completos de la comprobación.

Si se superan las cotas hay dos ternas disjuntas A y B. Los otros n puntos forman U, con n igual a seis o nueve. No se permiten ternas dentro de U. Las de un punto en A y dos en U dan una familia X de parejas etiquetadas por el punto en A. Cada etiqueta da un emparejamiento. Dos parejas con etiquetas distintas se cortan, pues si no ellas y B darían tres ternas disjuntas. Análogamente se obtiene Y para B. No hay parejas repetidas entre X e Y. Las demás ternas usan un punto de cada una de A,B,U, luego hay a lo sumo nueve.

Se toma $|X|\ge|Y|$. En cada familia ordenar las etiquetas por número de parejas decreciente. Para la primera etiqueta de X y sólo para ella se puede fijar el emparejamiento por permutación de U. Si la primera etiqueta tiene tres o más parejas las demás están vacías. En los otros casos se recorren todos los emparejamientos compatibles de las etiquetas restantes. En la representación binaria, la igualdad entre suma y unión de máscaras equivale a disjunción dos a dos. Se incluyen las familias vacías. Para n igual a seis las listas X e Y tienen respectivamente 64 y 1576 elementos. Para nueve se tienen 137 y 14212.

En cada una de las nueve casillas $(x,y)\in A\times B$ se admite dejar la casilla vacía o elegir $z\in U$. Se eliminan opciones que repiten pareja de X o Y o forman tres ternas disjuntas con una de X y otra de Y. Cada elección elimina el mismo z de la fila y la columna. Se comprueba que ninguna nueva terna forma una terna de bloques disjuntos con dos anteriores. Omitir A,B en esta última comprobación es lícito porque la nueva terna corta ambas. Omitir configuraciones con menos casillas disponibles que las exigidas es inmediato. Para refutar una cota c harían falta $c-1-|X|-|Y|$ casillas. Se puede parar al alcanzar esa cantidad. Ninguna de las búsquedas lo hizo. La [salida](../../experiments/19/triples.txt) recoge el número de ramas iniciales.

En 15 puntos, 31 ternas lineales contienen cuatro disjuntas. Basta tomar una subfamilia de 31. Alguna terna tiene suma de grados a lo sumo 19. En efecto si todas suman al menos 20, cada punto no aislado tiene grado seis o siete, y no hay aislados pues entonces todos tendrían grado a lo sumo seis. Hay doce de grado seis por la suma 93. Ninguna terna puede contener dos de ellos, lo que contradice $12\cdot6>31$. La terna encontrada corta a lo sumo otras $19-3=16$. Quedan al menos 14 que la evitan. Están sobre 12 puntos y por lo anterior hay tres disjuntas.

## 2. Rematar las clases pequeñas

Retirar grupos de cuatro ternas disjuntas mientras queden más de 30 y después grupos de tres disjuntas mientras queden más de 17. Asignar un color propio a cada grupo. Quedan r ternas. En una coloración mínima de ellas sean a y b las cantidades de clases de tamaños uno y dos. Las a ternas solas se cortan dos a dos. En cada clase doble alguna de las dos ternas corta a las a solas. De lo contrario cada una podría emparejarse con una sola distinta ahorrando un color, o se podría agregar la misma sola a la clase doble.

Si $a\ge4$, hay a lo sumo tres ternas adicionales que corten a todas las solas. Basta fijar cuatro solas. Si concurren, las demás que las cortan deben pasar por el mismo punto. Si tres concurren y la cuarta no, no se puede agregar otra por el centro ya que la cuarta pasa por tres puntos de esas tres. Para cortarlas fuera del centro se elige un punto de cada una. Exactamente uno ha de pertenecer a la cuarta. Esa elección determina los otros dos, dando a lo sumo tres opciones. Si no concurren tres, las cuatro tienen seis puntos de intersección, y éstos son todos sus puntos. Una terna adicional que las corte a todas debe usar una pareja de intersecciones opuestas. En efecto las intersecciones elegidas son aristas de un grafo completo de cuatro vértices y han de cubrir los cuatro. Sin dos disjuntas se necesitaría una estrella de tres, que reproduce una terna original. Las parejas opuestas quedan así con sólo tres posibilidades y sin repetición de pareja.

Si $a\ge6$, se tiene $b\le7-a$. Para una estrella ya se vio. Para seis solas no concurrentes, los grados en ellas valen a lo sumo tres y cada una tiene cinco intersecciones contadas con multiplicidad. En cada una los grados son entonces 3,3,2. En total hay tres puntos de grado dos. Una séptima no puede pasar por uno de grado tres, pues se formaría una familia secante no concurrente con grado cuatro. Debe unir los tres puntos de grado dos. Con siete solas no cabe ninguna adicional.

Si se retiraron h grupos al principio, bastan
$$
 h+a+b+\lfloor(r-a-2b)/3\rfloor
$$
colores. El bucle final del programa verifica que esta expresión es a lo sumo quince para cada tamaño inicial de cero a 35, $a\le7$, $a+2b\le r$, $b\le3$ si $a\ge4$ y $b\le7-a$ si $a\ge6$. El límite inicial es $\binom{15}2/3=35$.

## 3. Las parejas

Los grados de G son pares pues cada terna por un punto consume dos de sus catorce parejas posibles. Para una arista de grados d,e, al quitar los colores de las ternas por sus extremos quedan al menos $1+(d+e)/2$ colores. Se tienen por tanto listas de 5,4,3 para tipos 44,42,22.

Aplicar [Juvan, Mohar y Škrekovski, teorema 3.1](https://www.sfu.ca/~mohar/Reprints/1999/BM99_JGT32_Juvan_5EdgeChoosable.pdf#page=7) a los puntos de grado cuatro. Cada arista de tipo 44 se conserva como propia. Cada arista 42 se deja como semiarista en el extremo de grado cuatro. Si dos semiaristas llegaban al mismo punto de grado dos, se emparejan mediante la involución del teorema para exigir colores diferentes. Las restantes son libres. Los grados son cuatro contando las semiaristas y el 2-factor exigido es de aristas propias. Las listas exceden los mínimos dos y tres de las semiaristas y alcanzan el cinco de las propias. Ninguna cadena abierta puede ser crítica porque no hay lista de dos colores en sus extremos. Por el lema 2.3(a) no hay cadena cerrada crítica pues las aristas propias tienen cinco colores y las semiaristas al menos cuatro. El teorema da la coloración. Basta entonces colorear las parejas 22 en cualquier orden, ya que cada una tiene a lo sumo dos vecinas y tres colores.
