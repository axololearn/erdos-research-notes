# Dos vértices especiales sobre un bosque lineal

29 de diciembre de 2026 UTC. Cuarta vía del retorno al 84. El antecedente sobre [dos ápices de Davis y Codex](https://itsdavis.com/solved-conjectures/results/botsford-cycle-spectra/two-hubs/) trata un camino, vecindades de paridades opuestas y un enlace de longitud dos entre los ápices. Usamos su [análisis de estabilidad para diferencias](https://itsdavis.com/solved-conjectures/results/botsford-cycle-spectra/differences/) y su comparación de los recuentos de entradas y salidas con bits justos. Aquí se permiten muchos caminos, vecindades de igual paridad, y decisiones locales de paridad independientes para las distintas componentes. Véase [frontera](frontera.md).

## 1. Enunciado

Tomar dos vértices u,v en un grafo simple G de orden n. Permitir que sean adyacentes o no. Suponer que suprimirlos deja una unión disjunta de caminos, incluidos puntos aislados. En cada camino los vecinos de u han de estar en una sola clase de paridad de sus posiciones. Se pide lo mismo para v. Las clases se eligen libremente por camino y por vértice, sin exigir que sean distintas. Se permiten vecindades locales vacías o con vértices comunes.

**Proposición.** Hay $\Theta(2^{n/2})$ espectros de longitudes de ciclos simples de estos grafos. Si en cada camino **ninguno** de los dos tiene exactamente un vecino, la cota superior baja a $2^{(1/2-c)n}$ para cierto c positivo absoluto. Más generalmente, fuera de la presencia de un solo camino con al menos $(1-\delta)(n-2)$ vértices y una vecindad local de tamaño uno, se obtiene esa pérdida, con c dependiente de cualquier $\delta>0$ fijo suficientemente pequeño.

La cota inferior se logra con un camino de $n-2$ vértices, la arista uv, la arista de v al extremo de posición cero y aristas de u a un subconjunto arbitrario de las posiciones pares. Las longitudes impares son tres más las posiciones elegidas y las recuperan incluso si hay otros ciclos. El caso de igual paridad en todos los caminos incluye grafos que quedan bipartitos al quitar la arista uv y en los que ésta pertenece a muchos ciclos impares de distintas longitudes.

## 2. Dos registros por camino

En cada componente P guardar el registro de longitudes de rutas de u a v con interior en P, y las longitudes de ciclos usando P y uno o ambos vértices especiales sin la arista uv. Denotar los dos registros por R y C. R tiene una sola paridad y C sólo tiene números pares. Todo el espectro de G es la unión de los C y de las sumas $R_i+R_j$ con i y j componentes distintas. Aquí se incluye como componente virtual $R_0=\{1\}$ si existe uv. En efecto, un ciclo que pasa por ambos vértices se descompone en dos rutas disjuntas en interiores. En componentes distintas la disjunción es automática.

En un camino con m vértices por clase salvo redondeo, usar coordenadas $2a+\alpha$ para los vecinos de u con $a\in A$ y $2b+\beta$ para los vecinos de v con $b\in B$, con $\alpha,\beta\in\{0,1\}$ y $A,B\subseteq[0,m]$. La variación de una unidad en m por redondeo es inofensiva. Escribir $D(A)$ para las diferencias positivas. Usaremos como registros locales normalizados
$$
 O=R-2=\{|2a+\alpha-2b-\beta|:a\in A,b\in B\},\qquad
 E=\{\ell/2-1:\ell\in C\}.
$$
Cada uno dispone de $m+O(1)$ posiciones. Se cumple $D(A)\cup D(B)\subseteq E$. Además por dos segmentos disjuntos con un extremo de cada clase de vecino se puede añadir a E la unidad más la semisuma de sus longitudes. Se permiten segmentos de longitud cero si la posición está en ambos vecindarios. Se obtiene así exactamente E, por la descomposición de rutas. Para $a<b<c<d$ con $a,d\in A$ y $b,c\in B$ se tiene en particular
$$
                    1+b-a+d-c\in E ,                             \tag{1}
$$
pues los dos desplazamientos de paridad se anulan.

Llamaremos singular a un camino en el que una de las dos vecindades tiene tamaño uno. Si tiene l vértices, hay a lo sumo $O((l+1)2^{l/2})$ registros en el caso singular, eligiendo la posición única y la otra lista binaria. El objetivo local es probar para los demás caminos una cota $2^{(1/2-c_0)l+O(1)}$ con $c_0>0$.

## 3. Los contenedores para un camino no singular

Podemos eliminar las colas sin vecinos de u ni v. No cambian los registros. Una pérdida exponencial en la longitud restante da la misma conclusión al sumar sobre las posibles longitudes. Los casos sin vecinos o de un solo punto son triviales. En adelante ambas esquinas del camino tienen alguna marca.

Supongamos por contradicción que hay $2^{m-o(m)}$ registros distintos en una sucesión de caminos no singulares. Se puede tomar una subfamilia de ese tamaño y fijar ambas paridades. Para cada registro elegir una entrada A,B. Las cuatro partes de un hipergrafo son las posiciones posibles de A, de B, de las ausencias en E y de las ausencias en O. Las ternas prohibidas expresan que un par en A o en B fuerza la diferencia correspondiente de E y que un par cruzado fuerza la distancia de O. Cada pareja de vértices está en un número acotado de ternas y cada vértice en $O(m)$. Por el algoritmo de la sección 3 de [escalera](escalera.md), válido con cualquier cota constante de codegrado, hay $2^{o(m)}$ contenedores con $o(m^2)$ ternas cada uno.

Fijar uno que conserva $2^{m-o(m)}$ registros. Escribimos $U,V$ para los soportes de las entradas y $F_E,F_O$ para las posiciones de salida ya forzadas, es decir, complementos de las dos partes de ausencias del contenedor. Entonces
$$
          |U|+|V|\ge m-o(m),\qquad |F_E|+|F_O|\le m+o(m),            \tag{2}
$$
pues el par de entradas determina el registro, y también lo determinan los bits de salida no forzados.

Se pueden quitar $o(m)$ posiciones de U y V y añadir $o(m)$ posiciones a $F_E,F_O$ de modo que las inclusiones de todas las diferencias y distancias cruzadas de los soportes en los respectivos conjuntos se cumplan exactamente. Esto usa el [lema de eliminación aritmética de Green, teorema 1 en Král’, Serra y Vena](https://arxiv.org/abs/0804.4847) como en el análisis de Davis y Codex. Para diferencias usar copias de U y $-U$ y la parte negada de las ausencias, y análogamente para V. Para cruces usar $2U+\alpha$, $-2V-\beta$ y cada elección de signo de las ausencias de O, incluyendo el cero si corresponde. En cada caso hay $o(m^2)$ soluciones de suma cero en el grupo cíclico de orden $10m+11$ y no hay vueltas modulares. Combinar las pérdidas de las distintas copias. Las añadiduras a F se usan sólo en las cuentas de tamaño o forma y **no** se consideran forzadas en los registros. Las posiciones suprimidas de las entradas se conservan como $o(m)$ bits aparte.

Denotar los tamaños de U y V tras esa operación por a y b, respectivamente. Cada conjunto de talla t aporta al menos $t-1$ diferencias. Si $a,b\ge1$, los cruces firmados aportan al menos $a+b-1$ valores por el principio elemental de suma de enteros, y la toma de valor absoluto pierde a lo sumo un factor dos. Así (2) impone
$$
               a=b=m/2+o(m),\qquad |F_E|=|F_O|=m/2+o(m).          \tag{3}
$$
La única alternativa es que uno de los dos soportes se vacíe al eliminar posiciones.

### 3.1. El caso de un soporte vacío

Supongamos que V queda vacío. Entonces $a=m+o(m)$, E tiene sólo $o(m)$ bits no fijados y B tiene $2^{o(m)}$ posibilidades. Fijar B. Si B es vacío, tampoco hay libertad en O. Si no lo es, tiene al menos dos posiciones distintas por no ser singular. Elegir dos. En los $m+O(1)$ sitios posibles de O, las imágenes de todas las posiciones potenciales de A respecto de esos dos vecinos dan $2m-O(1)$ incidencias, ignorando la posible coincidencia en un punto medio. Cada sitio tiene a lo sumo cuatro preimágenes. Por tanto hay $\Omega(m)$ sitios con al menos dos preimágenes distintas. De ellos se pueden escoger $\Omega(m)$ con parejas testigo disjuntas, pues cada posición de A incide en a lo sumo dos sitios.

Con bits justos independientes en A, cada uno de los sitios elegidos aparece en O con probabilidad al menos $3/4$ gracias a su pareja, y los sucesos de acierto por las parejas son independientes. Si menos de $5/8$ de esos sitios están presentes, se pierde un factor $2^{\Omega(m)}$ en las entradas. Si al menos $5/8$ lo están, se pierde ese factor en las salidas por comparación con bits justos sobre O. Ambas afirmaciones son la desigualdad elemental de cola binomial, y contradicen las tallas requeridas. Si U es el que queda vacío se intercambian los papeles.

### 3.2. Forma en la igualdad

Queda (3). U y V difieren en $o(m)$ puntos de sendas progresiones de tamaño $m/2+o(m)$ y paso uno o dos. Recordamos el argumento de [Davis y Codex](https://itsdavis.com/solved-conjectures/results/botsford-cycle-spectra/differences/). Para U, trasladar su mínimo a cero y dividir por el máximo común divisor de sus diferencias para obtener T de máximo h. Por el tamaño de $F_E$, $|T-T|\le2|T|+o(m)$. Proyectar T módulo h en R. Los conjuntos T y $T-h$ están en $T-T$, tienen unión de tamaño $2|T|-1$ y la misma proyección R. Por tanto $|R-R|\le|R|+o(m)<3|R|/2$. Para cada $d=x-y$ con $x,y\in R$, los conjuntos $R-x$ y $R-y$ se intersecan en más de la mitad de $|R|$. Así más de la mitad de R admite traslación por d dentro de R. Para dos diferencias se tiene un origen común y su resta está en $R-R$. Este conjunto es subgrupo y por la normalización es el grupo entero. Se sigue $h=|T|+o(m)$, suficiente para la afirmación. Lo mismo vale para V.

El paso debe ser el mismo en ambas progresiones. La de paso uno obligaría en $F_E$ a casi toda la mitad baja y la de paso dos a casi todos los pares. Cada afirmación se sigue de restar el mínimo de la progresión ocupada, perdiendo a lo sumo $o(m)$ posiciones. La unión sería demasiado grande. Con paso uno, los extremos iniciales de las dos progresiones difieren en $o(m)$, pues de lo contrario los cruces aportarían a $F_O$ más de $m/2+o(m)$ valores. Más explícitamente, los intervalos de diferencias firmadas entre dos intervalos de longitud $m/2+o(m)$ y separación inicial t cubren desde $t-m/2+o(m)$ hasta $t+m/2+o(m)$, perdiendo sólo $o(m)$ valores extremos por los huecos. En coordenadas físicas se multiplica por dos y se desplaza por $\alpha-\beta$. Al tomar módulos quedan al menos $m/2+|t|-o(m)$ valores, ya que $|t|\le m/2+o(m)$.

### 3.3. Las dos rutas incompatibles con la igualdad

En los dos casos vamos a producir $\Omega(m)$ sitios **fuera** del $F_E$ original, cada uno obtenido por $\Omega(m)$ realizaciones de (1) con bits de entrada disjuntos para ese sitio. Entonces, salvo un factor $2^{-\Omega(m)}$ de entradas, todos esos sitios estarán presentes. En efecto, con bits independientes en los soportes, la probabilidad de perder un sitio es exponencialmente pequeña usando sus realizaciones independientes, y hay sólo $O(m)$ sitios. En las salidas, imponer todos esos sitios deja $2^{m-\Omega(m)}$ opciones por (3). La estimación de entradas también vale dejando libres los $o(m)$ bits retirados. Se contradice así la talla del contenedor.

* Para paso dos, $F_E$ tiene sólo $o(m)$ impares y los soportes ocupan sendas paridades salvo $o(m)$ huecos. En (1) tomar $a,b,c,d$ próximos a $m/10,2m/10,5m/10,7m/10$ respectivamente, con las paridades apropiadas. La expresión da impar. Fijar a,b,c cerca de esos centros y variar d con su paridad en un intervalo de radio $m/100$ junto al suyo. Esto da $\Omega(m)$ valores. Para cada uno trasladar los cuatro índices simultáneamente por enteros pares de módulo a lo sumo $m/100$. Se obtienen listas disjuntas de bits de entrada al variar la traslación, y sólo $o(m)$ fallan por los huecos. El cálculo usa $a,d$ del mismo soporte y $b,c$ del otro.
* Para paso uno se tiene un intervalo común $[t,t+m/2]$ salvo $o(m)$ errores de soporte. Reflejar el camino si hace falta para tener $t\ge m/4-o(m)$, y llamar A al color de la marca de la esquina izquierda, con $0\in A$. Es posible fijar esa elección entre un número constante de casos. El ancla cero se fija incluso si se retiró en la eliminación aritmética. Tomar $a=0$ y $b,c,d$ próximos a $t+m/4,t+3m/8,t+7m/16$ respectivamente. Variar d en un intervalo de radio $m/200$. La expresión (1) está por encima de $m/2+m/25$ para m grande. Para cada valor trasladar los tres últimos índices por $(j,2j,j)$ con $|j|\le m/200$. Se conserva el valor y son disjuntos los triples de bits aleatorios para distintos j. Sólo $o(m)$ fallan por huecos. El conjunto $F_E$ tiene sólo $o(m)$ sitios sobre esa frontera.

En ambos casos la disjunción sólo se necesita **dentro** de cada sitio, no entre los sitios. Las aproximaciones a centros fijos iniciales pueden tomarse con error dos. Esto termina la cota local no singular.

## 4. Descartar dos componentes macroscópicas

De aquí en adelante medir el coste de un camino de l vértices por $m=l/2$, admitiendo semienteros. Poner $N=(n-2)/2$. Las cantidades de bits indicadas con radios o fronteras reales se redondean con un error acotado en cada uso. Las coordenadas enteras de la sección anterior cambian a lo sumo en una unidad.

Los multiconjuntos de registros de caminos con coste total q tienen a lo sumo $2^{q+o(q)}$ posibilidades. Para verlo, fijar un umbral L. Los caminos de hasta L vértices dan tipos finitos y se registran por multiplicidades con $O_L(\log(q+2))$ bits. Los otros se conocen por sus longitudes, con códigos autodelimitados de $O(\log(l+2))$ bits cada uno, y sus registros, con $l/2+O(\log(l+2))$ bits por la cota local y la cuenta singular. Dividir el error por q y luego hacer crecer L. El orden de las componentes no importa por la sección 2. Se puede incluir el bit de uv. En particular, si no hay caminos singulares, el mismo argumento con el ahorro local da directamente pérdida exponencial.

Fijar $0<\delta<1/10$. Si hay un camino de coste al menos $(1-\delta)N$ no singular, se aplica el ahorro local a éste y el recuento de multiconjuntos a los otros, con pérdida exponencial. Supongamos ahora que todo camino tiene coste a lo sumo $(1-\delta)N$ y aun así hay $2^{N-o(N)}$ espectros globales distintos en una sucesión de órdenes. Elegir una realización por espectro. Para el máximo coste m de una componente, todas las longitudes se acotan por $4m+O(1)$, luego $m\ge N/4-o(N)$ tras fijar m con pérdida polinómica.

Llamar grandes a los caminos de coste al menos $\eta N$, con $\eta=\delta/10$. Hay a lo sumo $1/\eta$. Fijar sus tamaños y si son singulares. Cualquier grande no singular daría ya pérdida exponencial por los dos recuentos. Para los grandes singulares fijar cuál es el vecino único y la paridad de la otra lista, con coste logarítmico por camino. Se puede suponer que la otra lista es una colección arbitraria de bits, permitiendo casos adicionales si ambas listas eran unitarias.

Salvo $2^{N-\Omega_\delta(N)}$ descripciones, se cumplen las dos propiedades siguientes para cualquier $\xi>0$ fijo, con la constante de pérdida dependiente también de $\xi$.

1. En la componente máxima están presentes todas las longitudes pares desde cuatro hasta $2m-2\xi N$. En efecto, para cada diferencia de índices hasta $m-\xi N-1$ hay $\Omega_\xi(N)$ parejas disjuntas de la lista libre con esa diferencia, tomando un emparejamiento en una unión de caminos.
2. Para cada dos componentes grandes, su suma de registros R tiene a lo sumo $O(\xi N+1)$ bits indeterminados. Los valores posibles de R en cada una forman una progresión de paso dos desde 2 o 3 hasta su máximo posible según la posición del vecino único. Cada uno se obtiene con probabilidad al menos $1/2$ y estos sucesos son independientes dentro del camino por disjunción de preimágenes. La progresión tiene al menos la mitad del coste de la componente menos una constante de términos. Si $\xi<\eta/10$, cada término de la suma distinto de los $\lceil\xi N\rceil$ primeros y últimos tiene $\Omega_\xi(N)$ representaciones con índices disjuntos en cada lista. La probabilidad de ausencia es exponencialmente pequeña.

En la primera propiedad, si el redondeo en un extremo consume una unidad basta acortar la frontera por dos. Los otros caminos se cuentan por multiconjuntos, de modo que estas pérdidas sobre entradas no presuponen independencia de las salidas reales. Una vez guardadas las sumas entre grandes, las demás longitudes sólo pueden variar hasta $2m+2\eta N+O(1)$. Ya se conocen casi todas las pares iniciales. Esto deja a lo sumo
$$
                 m+2\eta N+O(\xi N/\eta^2)+O_\eta(1)
$$
bits, incluyendo los de los extremos de las sumas. Tomando $\xi$ pequeño en función de $\delta$ hay pérdida lineal, contradicción.

## 5. Una componente dominante con un único vecino

Nos falta sumar con precisión, sin perder un factor que crezca con n. Supongamos que un camino singular de coste m domina y que los demás tienen coste total $q=N-m\le\delta N$. Elegiremos $\delta$ suficientemente pequeño. Llamar A a la lista variable de la componente dominante y v a su vértice especial con un solo vecino. Sean h la parte entera de la mitad de la distancia del vecino único al extremo más próximo del camino, y $\sigma$ la paridad de sus rutas. Podemos fijar qué lado se usa, qué vértice es v y las paridades locales con un número constante de opciones por h. Escribimos $P=R_{\rm dom}$ y $C_*=C_{\rm dom}$. Entonces

* P se escribe en una progresión de paso dos de $m-h+O(1)$ posiciones, desde 2 o 3 hasta el máximo físico correspondiente. Sus bits son independientes con probabilidad de uno al menos $1/2$ bajo A uniforme. La lista de A tiene $m+O(1)$ bits y $0\le h\le m/2$.
* $C_*$ se compone sólo de las diferencias de A, duplicadas y aumentadas en dos. No hay dos rutas disjuntas porque compartirían el vecino único.
* Los demás registros de rutas, incluida la posible arista uv, se agrupan según su paridad. Sea S la **unión** de los de paridad $\sigma$ y T la de los de paridad opuesta. Cada una dispone de a lo sumo $q+O(1)$ sitios al principio de su progresión. Todas las longitudes impares son exactamente
$$
                          (P\cup S)+T.                            \tag{5}
$$
En efecto cada suma de paridades opuestas usa componentes distintas. Los ciclos locales son pares. Todas las longitudes pares superiores a $2q+4$ se conocen a partir de A y S, pues sólo pueden venir de $C_*$ o de $P+S$.

Probaremos una cota uniforme $O(2^{N-c(q+h)})$ por q,h con c absoluto positivo, y será sumable en ambos índices. Fijar una pequeña constante $\tau>0$ y poner $t=\lfloor\tau(q+h)\rfloor$. Excepto para $O(2^{m-c_1t})$ entradas A con $c_1>0$ absoluto, $C_*$ contiene todas las posiciones pares desde cuatro hasta $2m-2t-4$. Para cada diferencia d entre índices la probabilidad de ausencia se acota por $(3/4)^{(m-d-O(1))/2}$ usando otra vez un emparejamiento. La suma en d hasta el umbral es una serie geométrica. Las entradas excepcionales, combinadas con $2^{q+o(q)}$ multiconjuntos, ya satisfacen la cota requerida tras reducir c. Aquí y abajo cualquier factor $2^{o(q)}$ puede acotarse por $C_\gamma2^{\gamma q}$ para cada $\gamma>0$ fijo.

Quedan las entradas con ese prefijo de pares completo. Si $h\ge q/16$, guardar P y los bits de $C_*$ por encima del prefijo y todos los registros restantes. El coste en bits es
$$
                         m-h+t+q+o(q)+O(1).
$$
Como $q+h\le17h$, esto basta con $\tau$ pequeño. En adelante $h<q/16$. Quedan a lo sumo $q+t+O(1)$ bits pares libres y la frontera del prefijo está más allá de $2q+4$ para n grande.

**Si T es vacío**, no hay longitudes impares y basta esa cuenta de pares.

**Si T tiene al menos dos miembros**, fijar sus dos primeros valores en $O(\log(n+2))$ bits para la cuenta de salidas. Sus diferencias no exceden $2q+O(1)$. Sobre la parte común de las dos traslaciones de P hay $m-h-q-O(1)$ o más longitudes impares posibles, cada una con dos preimágenes distintas en P. Extraer $\Omega(m)$ parejas de preimágenes disjuntas, pues cada posición se utiliza en a lo sumo dos parejas. Se puede tomar por ejemplo $\lfloor m/8\rfloor$ parejas para $\delta$ pequeño. Si menos de $5/8$ de esos sitios están presentes, hay pérdida $\Omega(m)$ en A por cola binomial, incluso antes de multiplicar por las opciones de los otros registros. Si hay al menos $5/8$, hay pérdida $\Omega(m)$ entre los $N+O(1)$ bits impares de salida con las dos traslaciones fijas. Esto absorbe también los $q+t+O(1)$ bits pares eligiendo $\delta$ menor que una constante absoluta. Las parejas de prueba pueden elegirse por orden creciente, en función sólo de las dos traslaciones y de los intervalos posibles.

**Si $T=\{z\}$**, guardar z con $O(\log(q+2))$ bits. En el dominio de S permitir todas las palabras sobre la progresión de paridad $\sigma$ desde uno o dos, según corresponda, hasta $2q+4$. En $q-O(1)$ sitios fijos coinciden estos sitios potenciales de S con los de P. Tomar A y S como listas de bits justos mutuamente independientes. El número efectivo de parejas no puede superar el de este modelo. En los sitios comunes $P\cup S$ tiene bits independientes con probabilidad de uno al menos $3/4$. Si menos de $5/8$ están presentes, se pierde $\Omega(q)$ en las $2^{m+q+O(1)}$ parejas. Basta contar esas parejas porque A, S y z ya determinan el espectro entero mediante (5), el prefijo par completo y los pares superiores a $2q+4$. En el caso de al menos $5/8$ se pierde $\Omega(q)$ en las salidas impares, que por (5) disponen sólo de $m+O(1)$ posiciones para z fijo. En efecto $S$ sólo alcanza el tramo inicial y $P$ no supera el máximo impuesto por su camino. Sumando los $q+t+O(1)$ bits pares, basta tomar $\tau$ menor que la constante de pérdida, pues $q+h\le17q/16$. El coste logarítmico de z se absorbe también, ajustando la constante para q acotado.

Las constantes se pueden fijar primero para las colas binarias con proporciones $1/2,5/8,3/4$, luego para $\tau$ y finalmente para $\delta$. La suma geométrica sobre los q semienteros y h enteros da $O(2^N)$. Esto termina la cuenta. El caso de una transversal impar arbitraria sin hipótesis de bosque lineal sigue abierto en esta vía.
