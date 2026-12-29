# Torneos de incidencia para el grado seis

29 de diciembre de 2026 UTC. [Comparación de fuentes](frontera.md). Denotamos por H el cuadrado del grafo lineal de G. Una clique fuerte Q en G es una clique de H. Coloreamos de rojo sus aristas y llamamos soporte al subgrafo de G **inducido por todos los extremos de las rojas**, sin olvidar las aristas que no son rojas.

**Teorema.** Todo grafo simple finito de grado máximo a lo sumo seis sin triángulos ni pentágonos admite una coloración fuerte de aristas con 45 colores. Esto incluye todos los bipartitos de ese grado, de cualquier tamaño. Más generalmente se permiten pentágonos en ausencia de triángulos si el subgrafo inducido por los vértices de pentágonos y sus vecinos no contiene un $K_{2,3}$ como subgrafo.

## 1. De un grafo al soporte

El [criterio de cambios](cambios.md) con $q=22$, $a=1$, $\tau=1/61$ pide una suma de pesos a lo sumo dos en cada Q cuyos elementos tienen grado al menos 45 en H. El grado está acotado por 60. Por tanto la suma de $\tau$ en una vecindad cerrada es a lo sumo uno y los pesos permitidos son al menos $\tau$.

Fijar $uv$ roja. En el soporte las demás rojas tocan a u, a v o a un vecino de uno de ellos. Todos los vértices se pueden unir a la arista uv por caminos de longitud a lo sumo dos dentro del soporte. Tomar un árbol con uv central y dos niveles a cada lado, por distancias mínimas. Cada camino en el árbol tiene longitud a lo sumo cinco. Si la bipartición del árbol falla, alguna arista crea con el árbol un ciclo impar de longitud a lo sumo seis. En ausencia de triángulos es un pentágono. Su camino de longitud cuatro en el árbol toca por lo menos un extremo de uv, pues cada rama que queda al borrar u y v tiene diámetro a lo sumo dos.

Luego, o el soporte es bipartito, o cada roja toca un pentágono del soporte. En la segunda alternativa, bajo la hipótesis más general, el soporte está libre de triángulos y de $K_{2,3}$. Las rojas siguen siendo una clique fuerte en él. Por [el argumento de firmas](bifurcacion.md) hay a lo sumo trece, y su peso no supera $13\cdot3/20<2$.

## 2. Paletas y torneos

En una matriz bipartita cada color de una coloración fuerte ocupa posiciones que están solas en sus filas y columnas y cuyos cruces están vacíos en la matriz de adyacencia. Si se mira la paleta de cada fila, en una columna se debe escoger para cada fila un color ausente en todas las demás paletas incidentes, sin repetir ninguno en la fila. La propuesta inicial de separar filas en cinco grupos con paletas disjuntas de nueve colores falla ya en $K_{6,6}$, pues dos filas deberían compartir grupo y sus doce posiciones requieren colores distintos. El cálculo que sigue usa la condición de cruce en las familias de posiciones obligadas a recibir colores distintos.

Supongamos el soporte bipartito y tomemos como filas la parte menor, de tamaño n, y como columnas la otra, de tamaño b. Todas las filas y columnas tienen rojas. Para cada pareja de filas i,k orientar $i\to k$ si todas las columnas rojas de i son adyacentes a k, eligiendo en caso de empate. Siempre existe dirección. En efecto, si faltan las dos, elegir en cada una una roja no cruzada con la otra. No pueden compartir columna, y no hay adyacencias entre filas ni entre columnas. Esto contradice el conflicto.

Sea $P_i$ la fila i junto con sus salientes en ese torneo. Está contenida en cada columna donde i tiene roja, luego tiene cardinal a lo sumo seis. La salida media $(n-1)/2$ está acotada por cinco. Intercambiando los lados se obtiene a la vez
$$1\le n\le b\le11.$$

En cada columna con conjunto de rojas I conservar como vecindad sólo
$$ S=\bigcup_{i\in I}P_i,\qquad R=\{i:P_i\subseteq S\}.$$
Marcar como rojas todas las posiciones de R. Tenemos $I\subseteq R\subseteq S$, la unión de los $P_i$ con $i\in R$ vuelve a ser S y se conservan todos los cruces necesarios. Ningún grado del soporte ha aumentado. El multiconjunto de los pares $(R,S)$ cubre todas las filas por las R y usa cada fila en a lo sumo seis S.

## 3. Pago por cuadrados

Para cada posición roja $(i,j)$ de la matriz reducida, contar
$$ l_{ij}=\sum_{k\ne j,\ i\in S_k}(|S_j\cap S_k|-1).$$
Son cuadrados distintos. Para una roja original el grado en H no supera $60-l_{ij}$, porque en la cuenta de otras diez aristas incidentes y hasta cincuenta extensiones, la arista opuesta de cada cuadrado aparece dos veces. Todas esas opuestas son distintas y los cuadrados persisten en G. Se tiene $0\le l_{ij}\le25$. Un mayorante de la suma de pesos de las posiciones originales de grado al menos 45 se obtiene sumando sobre **todas** las rojas nuevas y antiguas la función
$$F(l)=\begin{cases}180/[61(20+3l)]&0\le l\le15,\\0&16\le l\le25.\end{cases}$$
En efecto es el peso del criterio para grado $60-l$ cuando éste alcanza 45. El resto de aristas no puede aportar, y las posiciones añadidas sólo suman términos no negativos.

## 4. Comprobación finita

Desde la raíz ejecutar `python3 experiments/149/torneo.py` con un compilador C++17 compatible con GCC o Clang. El [controlador](../../experiments/149/torneo.py) no usa nauty ni paquetes de Python externos. La [salida](../../experiments/149/torneo.txt) da n, número de torneos, llamadas del recorrido, multiconjuntos finales y cota superior del peso multiplicada por $10^9$.

* El [generador](../../experiments/149/torneos.cpp) añade al final un vértice de máxima salida, probando todos los conjuntos de hasta cinco victorias y verificando que los demás no superen su salida. Por inducción todo torneo admisible se obtiene al borrar e insertar un vértice así. Sólo se descarta por duplicación cuando se construye una biyección que respeta todas las orientaciones. Las claves aritméticas sirven para seleccionar parejas a comparar, cualquier coincidencia accidental requiere igualmente la biyección.
* Dos validaciones adicionales comprueban el número de clases por [Burnside](../../experiments/149/review_tournaments.py) y su distinción por [etiquetado canónico](../../experiments/149/review_canon.cpp). Se describe la justificación en [la revisión](../review-149-torneo.md).
* El [recorrido de columnas](../../experiments/149/pesos.cpp) genera los subconjuntos no vacíos de filas iguales a su conjunto R y con unión S de tamaño a lo sumo seis. Los toma en orden no decreciente, permitiendo repeticiones. Termina una rama tras once columnas y rechaza las adiciones que exceden capacidad seis o no pueden cubrir las filas restantes ni con todos los tipos posteriores. Comprueba cada longitud desde n que cubra las filas. Suma con enteros de 64 bits el techo de $10^9 F(l)$ en cada incidencia. Hay a lo sumo 66 incidencias y cada término está por debajo de $10^9$.

Se obtienen 96 897 torneos y 11 844 349 multiconjuntos con su torneo. El máximo de los techos sumados, en seis filas, es 1 746 227 776, estrictamente menor que dos mil millones. Esto cierra el caso de soporte bipartito y la prueba.

El método depende de ese cálculo y del criterio de cambios. Un soporte no bipartito con pentágonos y muchos vecinos comunes puede sobrepasar el límite de dos, como se detalla en [el ejemplo de frontera](frontera.md). No se afirma una coloración con 36 colores en los bipartitos ni la resolución general del 149.

## 5. Pentágonos que no comparten un camino de dos aristas

También bastan 45 colores para grafos de grado a lo sumo seis sin triángulos en que ningún par de pentágonos distintos comparta dos aristas consecutivas. Se pueden mezclar las condiciones por soporte. En grado seis sin triángulos basta que cada soporte no bipartito que contiene un $K_{2,3}$ tenga algún pentágono sin tal solapamiento en ese soporte.

En un soporte no bipartito fijar un pentágono C, que existe por §1. Basta que **ese** C no comparta dos aristas consecutivas con otro pentágono del soporte. No tiene cuerdas. Un punto exterior tiene a lo sumo un vecino en C, pues dos serían no consecutivos y el camino largo que los une en C se completaría a otro pentágono. Dos puntos exteriores adyacentes con vecinos respectivos en C deben tenerlos en vértices consecutivos de C. Si coincidiesen habría un triángulo y si distasen dos se cerraría otro pentágono con el camino corto de C.

Numerar C cíclicamente módulo cinco. Sea D el conjunto de vértices de C que tienen al menos una roja hacia fuera. Para $i\in D$, la arista entre $i+2$ e $i-2$ no puede ser roja porque no entraría en conflicto con una de esas rojas hacia fuera. Dos puntos distintos de D han de ser consecutivos, pues de otro modo las dos aristas hacia fuera necesitan una conexión de sus extremos exteriores, ya descartada. Si 0 y 1 están en D, las aristas de C incidentes en 3 están prohibidas y 3 no está en D. El vértice 3 no tiene entonces roja alguna, contra la definición de soporte. Por tanto $|D|\le1$.

Si D es vacío, toda arista roja disjunta de C ha de tener entre los vecinos de sus extremos un conjunto de puntos en C que toca todas las rojas de C. Esos vecinos están contenidos en una pareja consecutiva, así que el vértice opuesto a esa pareja carecería de rojas. Si $D=\{0\}$ las dos aristas 12 y 34 son rojas, por ser las únicas posibles incidentes en 2 y 3. Para entrar en conflicto con ambas, una roja disjunta de C debe tener sus extremos unidos respectivamente a 2 y 3, la única elección consecutiva. Ninguno de esos extremos toca 0. Tampoco puede ser vecino de un extremo exterior de una roja por 0, pues 0 no es consecutivo a 2 ni a 3. Por tanto no hay roja disjunta de C en ninguno de los casos.

En conclusión, hay a lo sumo cinco rojas interiores y a lo sumo cuatro exteriores, lo que basta por el criterio. En cualquier contraejemplo de grado seis sin triángulos debería haber un soporte no bipartito con $K_{2,3}$ y con **cada** pentágono compartiendo un camino de longitud dos con algún otro del soporte.

## 6. Limitación de los parámetros y comprobación formal

El mismo procedimiento falla para el grado siete con 61 colores y para seis con 44. En grado d tomar d filas iniciales con vecinos las primeras $d,3,2,1,\ldots,1$ columnas respectivamente y todas las posiciones ocupadas rojas. Es una clique por inclusión. Añadir hojas nuevas distintas hasta completar los grados de los extremos, y completar a d-regular duplicando el grafo y uniendo los correspondientes vértices deficientes hasta terminar. Las aristas añadidas no crean cuadrados nuevos por las rojas. En este grafo bipartito regular las pérdidas son exactamente los cuadrados contados, cuatro rojas con pérdida dos, cuatro con pérdida tres y las $2d-6$ restantes con pérdida cero. Para $(d,q,a,\tau)=(6,22,0,0)$ el peso es $10380/5083>2$, y para $(7,30,1,1/85)$ es $328608/160225>2$. El criterio suficiente de pesos queda fuera de alcance con esos parámetros. El ejemplo no refuta el enunciado del catálogo.

En [P149Tournament](../../lean/Erdos/P149Tournament.lean), el teorema reduce parte de las incidencias, el cruce entre posiciones rojas, la actividad de las filas y la capacidad seis de las columnas. Demuestra el límite de once filas, la existencia de la orientación y la saturación con cruce y contenciones. Para la cota de columnas se invierte la incidencia en papel. El lema squares_mono compara los conteos de cuadrados, y transfer acota la suma de pesos a partir de las cotas de grado por esos cuadrados. Quedan fuera de Lean la construcción del soporte desde G, la traducción del grado, la búsqueda finita en C++, la prueba del criterio de cambios y los argumentos de pentágonos.

## 7. Contraste y estado

Se repitieron las consultas por «degree six», «45», «strong edge colourings», «bipartite», «odd girth», «triangle-free», «C5-free» y «2026» a las 22:16. [Lu y Feng](https://arxiv.org/abs/2612.00031) tienen la cota 45 para grado medio máximo menor que $26/5$. Un grafo bipartito regular de grado seis queda fuera de esa condición. Sus [cotas de compatibilidad](https://arxiv.org/abs/2612.09046) incluyen grado seis birregular de alta densidad relativa, y [Adnan y Wang](https://arxiv.org/abs/2612.15484) tratan la cota de Ore asintótica y el caso sin $S_{1,1,3}$ inducido. [Hao, Yang y Yu](https://arxiv.org/abs/2606.23824) cubren productos suficientemente grandes con otro factor. Estas comparaciones no prueban prioridad. No localicé una cota de 45 para toda la clase aquí considerada. Se hicieron las [lecturas de la enumeración](../review-149-torneo.md) y [de los pentágonos](../review-149-pentagonos.md).
