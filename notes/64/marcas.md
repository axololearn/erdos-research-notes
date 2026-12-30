# Una pieza mínima que expande no necesita cota de grado máximo

30 de diciembre de 2026 UTC. [Antecedentes](frontera-bloques.md). Se utilizan las reservas y el cierre de [cuatro](cuatro.md), en la escala de [dos](dos.md), y la idea de excluir caminos entre marcas de Nostos, apéndice B. Aquí las marcas pueden ser numerosas. Se usa la minimalidad de [pieza](pieza.md) para limitar su número en separaciones de orden a lo sumo dos.

## 1. Enunciado y marcas

Sea G un grafo como H de [pieza](pieza.md), de orden n mínimo entre los grafos no vacíos sin ciclos de longitud potencia de dos, de grado mínimo dos y con a lo sumo dos vértices de grado dos. No se requiere minimalidad secundaria. Si n es suficientemente grande, **existe** un conjunto S de entre uno y $n/2$ vértices con
$$
                           |N_G(S)| < n^{-1/40}|S|.                \tag{1}
$$
Aquí y en lo sucesivo la vecindad es exterior. No se supone ninguna cota sobre los grados ni sobre la cintura.

Suponer lo contrario. Tomar $\alpha=n^{-1/40}$, $P=\lceil n^{4/25}\rceil$ y los demás parámetros $L,\nu,M,H,D,t,B,m_0$ de [dos §2](dos.md), H ahora la cota de rondas. La construcción de reservas, los conectores y el presupuesto para $X$ de tamaño a lo sumo $100P$ se conservan, pues se cumplen las cuentas de dos con $\epsilon=16/25$, y ese paso no usa los grados. En particular $D^3=o(P)$.

En cada construcción local, poner $Z=X\cup\bigcup_i T_i$, $R=E(Z)$, $Q=V(G)\setminus V(R)$. Se tiene $|Q|=O(P^2 L^3/\alpha^2)$. Marcar los vértices de grado dos de R que tienen vecino en Q. Formar un conjunto de excepciones A en R poniendo en él los de grado menor que tres en G y los que tienen al menos dos vecinos en Q. Son a lo sumo $2+\binom{|Q|}2$ por ausencia de cuadrados. Fuera de A el grado en R es al menos tres salvo en las marcas.

Para cada potencia $4\le t'\le M+4$, escoger una familia maximal de caminos de esa longitud con extremos distintos en Q e interior en R, disjuntos interiormente dentro de la familia. Son a lo sumo $\binom{|Q|}2$, pues repetir extremos daría ciclo de longitud $2t'$. Añadir a A los interiores de todos los caminos escogidos, con lo que
$$
                      |A|=O(1+M|Q|^2).
$$
En $R-A$ ningún camino de longitud $t'-2$ puede unir marcas distintas. En efecto si al agregar un vecino en Q en cada extremo son el mismo, se forma un ciclo prohibido. Si son distintos se amplía la familia. Esto incluye la prohibición de distancia dos aun con cuerdas. En particular en cualquier subgrafo de $R-A$ de orden a lo sumo $M+2$ se puede añadir un vértice nuevo unido a cualesquiera marcas sin crear ciclos prohibidos.

Se tiene $|A|=O(n^{.765}L^6)=o(\nu n)$. Hay un subgrafo 2-conexo de $R-A$ de orden mayor que $M+2$. En efecto, si todos sus bloques tuviesen orden a lo sumo $M+2$, bastaría eliminar a lo sumo $M+2$ vértices más para dejar componentes de orden a lo sumo $|R|/2$. Si una componente es mayor, tomar el árbol de incidencia de sus bloques y vértices de corte, asignando cada vértice de corte a su propio nodo y los demás a sus bloques. Un centroide por peso se obtiene avanzando siempre hacia el lado de más de la mitad del peso, si lo hay. Borrar el nodo central, es decir su vértice o todos los del bloque. Esto da la separación prometida. Se podrían reunir componentes hasta sumar entre $|R|/4$ y $|R|/2$, contra la expansión. Aquí se permite elegir primero una sola componente si ya cae en ese rango.

Fijar tal bloque grande y llamar fuerte a un vértice de grado al menos tres en R. Dentro del bloque cada vértice es fuerte o marca y tiene a lo sumo un vecino marcado. Como el bloque tiene grado mínimo dos, hay una arista ab con ambos extremos fuertes.

## 2. Separadores de orden pequeño

En cualquier conjunto conexo S de entre uno y M vértices de R para el que $S\cup N_R(S)$ evita A, la frontera tiene tamaño al menos dos. Conservar sólo S, su frontera y las aristas incidentes a S. Si la frontera tiene tamaño a lo sumo uno y hay a lo sumo una marca en S, quedan a lo sumo dos vértices de grado uno o dos. Si hay dos o más marcas en S, añadir el vértice nuevo unido a todas ellas, permitido por §1. También quedan a lo sumo dos vértices de grado uno o dos. En ambos casos hay ciclo, pues hay a lo sumo una hoja y no hay aislados. Podar hojas hasta tener grado mínimo dos contradice la minimalidad de G, por [pieza §1](pieza.md). Con el mismo argumento si la frontera tiene tamaño dos, hay a lo sumo dos marcas en S. En efecto de haber tres o más, al añadir el vértice nuevo todos salvo los dos de frontera tendrían grado al menos tres, imposible en un árbol con a lo sumo dos hojas.

Para aplicar estas observaciones, formar la unión U de todos los conjuntos conexos de R de tamaño a lo sumo M y frontera a lo sumo tres que contienen un punto de A. Por el recuento de rechazos de [cuatro §3](cuatro.md),
$$
              |U|=O(M^4|A|)=O(P^4L^6\alpha^{-9})=o(\nu n).
$$
Usar desde el principio **un bloque grande de $R-(A\cup U)$** para elegir a y b, lo que funciona por la misma prueba. Todo S conexo de R de orden a lo sumo M y frontera a lo sumo dos con a o b en S evita A y su frontera también. Si un vecino exterior estuviera en A, el bloque grande tendría a lo sumo un vértice de frontera de S, imposible por su 2-conexión y orden. Esto justifica el uso del párrafo anterior aun cuando algún punto de A tenga muchos vecinos.

Si existe un conjunto así con frontera $\{x,y\}$, el inducido por $S\cup\{x,y\}$ se hace 2-conexo al añadir xy. De lo contrario habría un subconjunto conexo no vacío de S con frontera de tamaño uno dentro del inducido, luego también en R, contradicción por el primer párrafo. El inducido no es un camino porque a o b tiene grado completo de R en él. Las únicas posibles excepciones interiores al grado tres son a lo sumo dos marcas, sin camino de longitud dos entre ellas. Aplicar [bipolar](bipolar.md) para obtener cuatro longitudes con la identidad (1) de allí.

Para unir x e y a dos reservas distintas, aplicar [dos §3](dos.md) con S incluido en los alcanzados. Todo conjunto pequeño en el crecimiento desde un inicio toca a o b, de modo que tiene frontera al menos dos como se exigía. Hay ahora cuatro travesías entre los mismos contactos externos. El conjunto total usado tiene menos de D vértices fuera de las reservas, pues se cobra S una vez.

## 3. Tres destinos desde una región de frontera tres

Resta el caso en el que todo conjunto conexo de R de orden a lo sumo M con a o b tiene frontera al menos tres. Si se cumple (5) de [cuatro](cuatro.md), se usa directamente su construcción de una pieza de ajuste con tres contactos externos. En otro caso elegir un S conexo de tamaño **mínimo** entre los de orden a lo sumo M que contienen a,b y tienen frontera de tamaño tres, digamos $\{x,y,w\}$.

Desde a y b conjuntamente se obtienen cuatro caminos hacia esos destinos, dos por inicio, uno a x, uno a y y dos a w, con interiores en $S-\{a,b\}$ y sin coincidencias salvo los extremos prescritos. Si hay una arista directa a w, ésta podría usarse dos veces, posibilidad admitida que se resuelve abajo utilizando una sola copia. Trabajar en el inducido por S y su frontera, omitiendo ab, con capacidad de vértice uno en los puntos interiores, dos en a,b,w y uno en x,y. Sólo se entra por a,b y se sale por los destinos, sin atravesarlos. Por flujo entero basta verificar los cortes de vértices con esas capacidades, admitiendo inicios y destinos en el corte. Si se suprimen ambos inicios se paga cuatro. Si sobrevive uno, la región alcanzada en S tiene frontera de al menos tres en R, así que además del otro inicio suprimido hay al menos dos vértices suprimidos. Si sobreviven ambos, la región alcanzada en S es conexa en R porque contiene a y b. Si es propia paga cuatro por minimalidad de S, y si es S paga la capacidad total de los tres destinos.

Si las dos llegadas a w proceden de inicios diferentes, los dos caminos y ab forman el ciclo requerido, con salidas desde a,b hacia x,y y una salida trivial desde w. Si ambas llegan desde a, los otros brazos unen b con x,y. Existe un camino de a a x o y en $R[(S-\{b\})\cup\{x,y\}]$, pues de lo contrario la componente de a sólo saldría hacia b,w. Tomar su primer contacto c con los brazos de b, digamos en el de x, y el último contacto anterior con los brazos de a, digamos z. El subcamino de z a c evita los brazos por su interior. Se permiten $z=a$ y $c=x$, mientras que $z\ne w$, $c\ne b$. Formar el ciclo con ab, el prefijo de b a c, la conexión invertida de c a z y el prefijo de a a z invertido. De c se sale por el sufijo hasta x, de b hacia y y de a por el otro brazo hacia w. Si $z=a$ se usa cualquiera de los brazos hacia w. Así se obtiene siempre el ciclo de la forma de [cuatro §5](cuatro.md), con la arista ab, un tercer punto y tres salidas disjuntas.

Unir ahora x,y,w a tres reservas distintas, evitando S. Adaptar la prueba de [dos §3](dos.md) con las tres capacidades de inicio iguales a uno, tres puertas y S contado auxiliarmente. Hay a lo sumo dos caminos en uso. En el crecimiento desde un inicio libre contar en C también los otros inicios alcanzados al invertir caminos. La vecindad en R tiene tamaño al menos tres para $|C|\le M$. De los otros dos inicios, cada uno que no entra puede costar una pérdida, pero entonces su camino, si lo hay, no encuentra ningún vecino ordinario de C en esa ronda. Cada inicio que sí está incluido o se incorpora cuesta a lo sumo un vecino ordinario por el argumento de inversión del último vecino. Por tanto siempre se crece. Al superar M basta la expansión como antes, y del otro lado se descuentan S y tres inicios además de X y a lo sumo dos pérdidas. La longitud total de los tres caminos es a lo sumo $3(2M+4H+2)$. El coste exterior total, incluido S, sigue por debajo de D.

## 4. Cierre

Preparar los $2000D^2$ grupos de cinco reservas de [cuatro §5](cuatro.md), con las mismas reglas de exclusión. Las piezas de tres contactos del §3 se clasifican por la diferencia de las dos longitudes hacia el tercer punto, como en cuatro. Las del §2 se clasifican **aparte**, por la diferencia $a-c$ de [bipolar (1)](bipolar.md), usando la notación local de esa fórmula. Dos piezas de este tipo y la misma clase permiten pasar de las elecciones c en la primera y d en la segunda a las elecciones a en la primera y b en la segunda. El incremento combinado es exactamente dos. No se exige que ambos incrementos individuales sean positivos. En cada tipo hay a lo sumo $2D+1$ clases. En las piezas del §2 basta incluso $2(M+1)+1$ clases, pues las diferencias se toman dentro del inducido.

Para asegurar $600D$ piezas de una misma clase, aumentar a $4000D^2$ los grupos iniciales. Hay reservas suficientes porque $D^3=o(P)$. El número de vértices usados fuera de ellas sigue siendo $O(D^3)=o(P)$. Usar las parejas de la clase elegida y el cierre en tres rutas de [cuatro §6](cuatro.md). Elegir como longitud objetivo una potencia de dos entre $4000D^2$ y P. El coste de cada pieza inicial y de cada elección alternativa sigue acotado por D, por lo que valen los mismos márgenes de construcción y ajuste. Se obtiene un ciclo prohibido en G, contradicción.

El resultado es una restricción sobre el orden mínimo entre **todas** las piezas con dos excepciones o menos. El argumento no excluye una pieza chica ni elimina la condición de expansión. En particular no prueba por sí solo el 64.
