# Un núcleo equilibrado que decide el juego por la arista entre dos vértices nuevos

30 de diciembre de 2026 UTC. [Erdős 778 (i)](frontera2.md). Se examina una restricción de la estrategia de espejo. Tras dejar aparte dos vértices, no basta saber que el resto terminó empatado, incluso con la cantidad correcta de jugadas de cada color. El ejemplo difiere del de [una estrella final](ultima.md), en el que quedaba un solo vértice.

## 1. Configuración

C es un completo de m vértices ya coloreado, con máximas cliques roja y azul del mismo tamaño k. Añadir u y v con todas sus aristas sin colorear. En las aristas restantes se juega alternando de una en una. Llamaremos conflicto a la propiedad de que, sea cual sea el color al turno, puede tomar $uv$ y garantizar una ventaja estricta, aunque su rival comience sobre las $2m$ aristas hacia C. Equivalentemente, se puede considerar $uv$ tomada en la apertura y una partida que aplaza todas las aristas desde u y v hacia C.

Hay un conflicto con $m=8,k=3$ y exactamente 14 aristas por color en C. Es mínimo para $m\ge2$ entre núcleos empatados, incluso sin exigir equilibrio en el recuento, por el cálculo finito de §5. Además, para todo m suficientemente grande hay conflicto con
$$
                 k=\left\lceil 2\log_2m-2\log_2\log_2m+10\right\rceil
$$
y números de aristas de cada color en C que difieren a lo sumo en uno. Si m es 0 o 1 módulo cuatro hay equilibrio exacto y puede llegarse por un historial legal desde la posición vacía con $uv$ como primera arista roja y todo C después. No se demuestra que nadie pueda imponer ese historial.

## 2. Regla del jugador que tomó uv

Describir la regla para rojo. Hay $h=k-1$ parejas disjuntas $P_i$ de vértices del núcleo, llamadas activas. Se necesitan tres propiedades.

1. Fijado cualquier vértice de cualquier pareja activa, es posible elegirlo junto con un representante de cada otra pareja activa formando una clique roja de tamaño h.
2. Entre los vértices restantes hay una lista de parejas disjuntas que intercepta todas las cliques azules de tamaño k, en el sentido de que cada una de esas cliques contiene una pareja completa de la lista.
3. Si se toma al menos un vértice de cada pareja de la lista, cualquier pareja activa completa puede completarse con los vértices tomados hasta una clique roja de tamaño k.

Hay dos filas de posiciones hacia C, una desde u y otra desde v. En cada fila garantizar un representante rojo de cada pareja de la lista de 2 respondiendo con su compañero. Las dos filas de una pareja no se mezclan en esta regla. Esto impide que azul supere k, ya que no puede incluir a la vez u y v. Basta que rojo complete cualquier pareja activa en una fila por 3, o que reúna en ambas filas los mismos h representantes de 1. En el segundo caso los dos vértices nuevos completan la clique de tamaño $k+1$.

Sobre las posiciones activas empieza azul. Supongamos que elige x de $P_j$ en la primera fila. Elegir por 1 una transversal roja que tome en esa pareja el otro punto y. En cada una de las $2h-1$ parejas de fila todavía intactas, tomar el representante elegido para su índice. Tras cada toma, azul está obligado a cerrar esa pareja en la jugada activa siguiente, pues si deja al alcance el otro punto, rojo puede tomarlo y gana por 3. Finalmente rojo toma y en la primera fila. La transversal queda completa en ambas.

Las tres regiones son las posiciones activas, las parejas de 2 y las posiciones extra. Las dos primeras tienen tamaño par. En la tercera se puede emparejar arbitrariamente, pues también es par. Azul abre cada una de las tres y rojo responde en la misma. Abrir otra región no altera la alternancia en la primera. Tras conseguir una pareja activa completa se mantiene la regla de 2, y sólo dejan de importar las decisiones activas.

## 3. Ocho vértices sin cálculo

Tomar como parejas rojas $P_1=\{0,7\}, P_2=\{5,6\}$ y azules $Q_1=\{3,4\}, Q_2=\{1,2\}$. Dentro de las cuatro posiciones P colorear todo rojo salvo 05. En las cuatro posiciones Q colorear todo azul salvo 14. Entre $P_i$ y $Q_i$ poner todo rojo, y todo azul entre $P_i$ y $Q_j$ para $i\ne j$.

Hay seis aristas de cada color en las dos partes internas juntas, cinco en una de ellas y una en la otra. Hay ocho de cada color entre ellas. En total son 14 por color. Cada triángulo rojo contiene alguna $P_i$ entera, y ésta se extiende con cualquiera de $Q_i$. En efecto, dentro de P esto es inmediato, y los dos extremos de la arista roja 14 no tienen vecino rojo común en P. El argumento azul intercambia los índices de los pares opuestos. No hay clique de cuatro de ningún color. Las propiedades de §2 resultan con las Q como lista para rojo, y las P para azul. La única arista de excepción en cada parte no impide elegir un representante del otro par adyacente a cualquier punto fijado. Esto demuestra ambas estrategias.

## 4. Ampliación logarítmica

Para k grande se dan las tres propiedades a ambos colores a la vez. Se distinguen grupos de puntos, todos ellos partidos en parejas.

* El grupo P tiene h parejas activas para rojo. Marcar un punto principal de cada una. Son rojas todas las aristas que tocan a algún principal, y azules las que unen dos secundarios. Por tanto la máxima roja mide k y contiene una pareja entera. La máxima azul mide h. Se cumple 1 eligiendo principales en todos los demás pares. Hacer un grupo Q de la misma forma con colores opuestos.
* Para cada $P_i$ hay un grupo $U_i$ de $k-2$ parejas, con aristas azules dentro de ellas y rojas entre parejas. Unir $P_i$ a $U_i$ en rojo. El completo sobre $P_i\cup U_i$ tiene máxima roja k, y alcanzarla requiere ambos puntos de $P_i$. Hacer análogamente $V_i$ para $Q_i$ invirtiendo colores.

La unión S de los grupos tiene $4h^2$ puntos. Se pide que las únicas cliques monocromáticas de tamaño k sean las descritas dentro de P o Q o dentro de las extensiones $P_i\cup U_i$, $Q_i\cup V_i$. En este caso no hay cliques de tamaño $k+1$, pues toda k-clique del color correspondiente ha de contener una pareja completa y las formas enumeradas no se extienden. En detalle, una k-clique interna de P tiene todos los principales y un secundario y no admite un punto exterior, pues al quitar el secundario del conjunto extendido se obtendría una k-clique no incluida en la lista. Para una k-clique de $P_i\cup U_i$ al quitar un extremo de $P_i$ quedaría, con el vértice exterior, una k-clique con un punto de cada pareja de $U_i$ y sin la pareja activa completa. Azul es simétrico. Para la regla roja se ponen en la lista todas las Q y todas las parejas de los grupos $U_i$. Para la azul se usan todas las P y todas las parejas de los $V_i$.

### Evitar las demás cliques

Llamar $Z=C\setminus S$. Para cada dos parejas de S en grupos distintos cuya relación no esté ya prescrita, escoger con moneda justa el color de sus cuatro aristas en conjunto. Para cada punto de Z y pareja de S, escoger con moneda justa el color común de las dos aristas, independientemente de todas las demás elecciones. Al final asignar en Z el número exacto de rojas para redondear hacia abajo la mitad del total del tablero C, escogiendo uniformemente entre las opciones. Se puede, pues hay sólo $O(k^2m)$ aristas fuera de Z. Condicionalmente el coste de exigir un color fijo en cualquier conjunto de $b\le k^2$ aristas dentro de Z es a lo sumo $(1/2+O(k^2/m))^b\le2\cdot 2^{-b}$ para m grande.

Para una candidata de tamaño k elegir $j$ puntos de S y $z=k-j$ de Z. Si j es positivo, sea a el máximo número de esos j en un grupo. Para cualquiera de los dos colores, el coste de los puntos de Z y las aristas que los tocan, sumado sobre la elección de esos puntos pero con los j puntos fijos, es a lo sumo
$$
 2\binom mz 2^{-\binom z2-\ell z}
 \ \le\ 2\left(\frac{\mathrm e m\,2^{-(k-1)/2}}z\right)^z
            2^{-(\ell-j/2)z},                                    \tag{3}
$$
donde $\ell$ cuenta parejas distintas que contienen algún punto de esos j. Para $z=0$ se toma la cota 2. Se tiene $\ell\ge j/2$ y $\mathrm e m\,2^{-(k-1)/2}\le k/12$ para m grande. Así el primer factor exponencial de (3) es a lo sumo $\exp(k/12)$, y para $z\ge k/2$ a lo sumo $6^{-z}$.

Si $j\le k^{2/3}$, basta esta última cota, incluso sumando sobre las $|S|^j=\exp(o(k))$ opciones. Para $j>k^{2/3}$ y $a\le19j/20$, hay al menos $j(j-a)/2$ aristas entre grupos y a lo sumo $2j$ de éstas fijadas por los enlaces de parejas activas a grupos auxiliares. Cada moneda restante controla a lo sumo cuatro de las aristas. El coste adicional es $2^{-\Omega(j^2)}$, suficiente aun con $|S|^j$ elecciones.

Si $a>19j/20$, un subconjunto monocromático dentro de ese grupo tan poblado usa al menos $a-1$ parejas distintas. Para P y Q esto se ve separando los principales de los secundarios. Para un grupo auxiliar hay una sola posición por pareja en cualquier clique interna grande. Si $z\ge k/100$, ahora el último factor de (3) absorbe $\exp(O(k\log k))$.

Sólo falta $z<k/100$ con $a>19j/20$. Haría falta un grupo con más de $.94 k$ puntos de una misma clique. Para un punto exterior cualquiera, salvo los enlaces prescritos hacia todo un grupo auxiliar desde su pareja activa, el número de parejas de ese grupo que ve en el color pedido está dominado por uno más una binomial de parámetros k y $1/2$. Se incluye la posible excepción de una sola pareja en P o Q. Con probabilidad tendiendo a uno, ninguna de estas incidencias llega a $.93 k$. Por la cota binomial su probabilidad es a lo sumo $2^{-k(1-H_2(.93)+o(1))}$, con $H_2$ la entropía binaria y $1-H_2(.93)>1/2$, y hay $O(km)$ incidencias posibles. Como $m=2^{k/2+o(k)}$, la unión es despreciable. Pero $a-1>.93 k$ para k grande. Por ello todos los puntos exteriores a ese grupo tendrían que provenir de su pareja activa prescrita, justo el caso permitido.

Así hay una coloración admisible. Los perfiles grandes de esta sección sólo muestran que el caso conflictivo persiste incluso con máximas de orden logarítmico y aristas equilibradas.

## 5. Control finito

El [programa de dos estrellas](../../experiments/778/two_stars.cpp) recorre con su opción sin argumentos los núcleos hasta siete vértices, con grados rojos ordenados, sin exigir equilibrio de aristas. Esto contiene un representante de cada grafo. Calcula los números de clique de ambos colores en cada subconjunto por la alternativa de quitar su primer punto o conservarlo junto con sus vecinos. Para máscaras de posiciones ocupadas por el dueño de uv, con filas X,Y, su tamaño asegurado es
$$
      \max(k,1+\omega(X),1+\omega(Y),2+\omega(X\cap Y)).
$$
Para el adversario sin uv se omite el último término. La búsqueda minimax compara el tamaño asegurado de cada jugador con la cota superior que obtendría el otro si se le concedieran todas las posiciones libres. En caso de igualdad el dueño de uv no ha ganado estrictamente. Las demás posiciones se evalúan recursivamente por todas las jugadas, salvo intercambio de filas cuando los dos colores tienen asignaciones iguales en ambas filas. La memoria ternaria distingue los dos colores y las casillas vacías.

~~~sh
clang++ -std=c++17 -Wall -Wextra -O3 experiments/778/two_stars.cpp -o two_stars
./two_stars
~~~

La [salida](../../experiments/778/two_stars.txt) da cero conflictos hasta siete. Para obtener sólo las clases de isomorfismo se puede usar nauty 2.8.9, por ejemplo con la orden siguiente.

~~~sh
geng -q 8 14:14 | ./two_stars 8
~~~

De 1646 clases equilibradas, 754 tienen máximas iguales y dos son conflictos. La construcción de §3 es una de ellas. La afirmación de existencia no depende del programa.

## Comprobaciones

Lecturas independientes con IA sobre [la regla y el ejemplo mínimo](../review-778-parejas-activas.md), [la extensión a todo m grande](../review-778-ampliacion.md) y [el barrido y su código](../review-778-dos-calculo.md). El mínimo entre núcleos con al menos dos vértices depende del cálculo.

## Alcance de Lean

[TwoStars](../../lean/Erdos/P778TwoStars.lean) ordena los ocho vértices de §3 como 7, 0, 6, 5, 3, 4, 2, 1. Cada pareja empieza por un vértice principal, y las dos excepciones unen los secundarios de cada lado. El color verdadero es el rojo. El núcleo de Lean verifica simetría, 14 aristas rojas, intercepción de los triángulos ordenados por una pareja, ausencia de cuartetos, transversales y extensiones. Como los grupos son intervalos de dos elementos, una pareja de un triángulo ordenado aparece en posiciones consecutivas.

[Strategy](../../lean/Erdos/P778Strategy.lean) comprueba la inducción de §2 sobre las jugadas activas después de x. La lista contiene las parejas de fila intactas con el representante elegido en la primera posición. La posición y sigue libre. La meta se refiere al conjunto de posiciones propias y se supone garantizada tanto si se obtienen dos puntos de alguna pareja como al conseguir y y todos los primeros puntos. Win da certificados inductivos de partida finita. Cada jugada se hace sobre una posición libre y, si aún no se usa la meta, existe al menos una respuesta y se admiten todas las respuestas legales. La interpretación al cierre usa monotonía de la meta.

La traducción de una partida sobre aristas a esas hipótesis, la intercalación de las otras regiones, el modelo aleatorio de §4 y el barrido del §5 quedan fuera del código de Lean.

El [control de correspondencia](../review-778-dos-lean.md) examina la aplicación a una meta intermedia creciente de posiciones activas. La obtención de una clique utiliza además las garantías de las parejas interceptoras al final de la partida.
