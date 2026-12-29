# Límite de las transferencias que usan sólo la ventaja en el núcleo

29 de diciembre de 2026 UTC. Juego de cliques sin sesgo de [Erdős 778, parte (i)](https://erdosproblemaday.com/problem/778). Las transferencias de [Malekshahian y Spiro](https://arxiv.org/pdf/2410.18304) y [Cambie y Provoost](https://arxiv.org/pdf/2505.03497) motivan preguntar si se puede retirar un conjunto más grande de vértices y usar únicamente una victoria estricta en el resto. A continuación se precisa una limitación. No se requiere que la defensa de Bob en el exterior esté predeterminada.

## Proposición

En $K_{m+d}$ Alice juega roja y empieza. Bob juega azul. Alternan una arista cada uno. En algún momento, antes del primer turno o al acabar cualquier jugada, Bob puede designar un núcleo C de tamaño m **sin ninguna arista roja interior**. Llamar exteriores a todas las aristas que no están dentro de C. Bob puede elegir C basándose en la historia pero una vez elegido lo conserva. Escribir $\omega_R,\omega_B$ para los tamaños de las máximas de cada color.

Para m suficientemente grande y $4\le d\le m^{1/4}$, Alice puede obligar a Bob a renunciar a esa designación o a llegar, tras designar C, a la siguiente situación.

* Se han jugado todas las aristas exteriores. En C sólo se han jugado aristas azules, en número y posición a elección de Bob, sujetos a los turnos.
* Existe una terminación por turnos legales que satisface
$$
 \omega_R(C)=k,\qquad \omega_B(C)=k+1,\qquad
 \omega_R(K_{m+d})\ge k+2,\qquad \omega_B(K_{m+d})=k+1,
 \qquad k=\lceil20\sqrt{md}\rceil .
$$

La misma conclusión vale a lo largo de toda sucesión $d\ge4$ con $d^3=o(m)$.

Para d fijo, si al agotarse el exterior hay a lo sumo una arista azul en C, también existe tal terminación con
$$
 k=\lceil 2\log_2 m-2\log_2\log_2 m+10\rceil+d .
$$

El cuantificador sobre la terminación es **existencial**. La proposición refuta el criterio de que *toda* terminación con ventaja azul estricta dentro de C garantice una victoria azul o un empate en el tablero total. Bob podría exigir información adicional de la estrategia interior que excluyera precisamente estas terminaciones. Tampoco se estudian núcleos cambiantes ni se descarta una transferencia por cuatro mediante un mecanismo diferente.

## 1. Un par rojo exterior con muchos vecinos comunes

Hasta que se anuncie C, Alice toma aristas entre dos vértices sin incidencia de ningún color. En $d+1$ turnos puede hacerlo, porque en cada ronda se han usado a lo sumo cuatro vértices más. Tras $d+1$ rojas disjuntas ya ningún C sirve. En caso de anuncio, desde entonces y hasta agotar el exterior Alice sólo toma aristas exteriores.

Escribir $E=V\setminus C$. Considerar el primer turno rojo tras el anuncio, incluyendo la posible jugada intermedia de Bob. Se han jugado $r\le d$ rojas disjuntas y otras tantas azules. A lo sumo $d-1$ azules están contenidas en E. En efecto, sólo hay que comprobar $r=d$. Entonces E tiene exactamente un extremo de cada roja. La primera azul no puede tener ambos extremos en E, pues E contiene sólo un extremo de la primera roja y las rojas posteriores evitaron ambos extremos de la primera azul.

El grafo sobre E de aristas libres o rojas tiene al menos
$$
 \binom d2-(d-1)>\lfloor 2d/3\rfloor
$$
aristas. Alguna de ellas toca al menos otras dos, pues en caso contrario las componentes no triviales serían aristas aisladas o caminos de dos aristas. Si la arista elegida está libre, Alice la toma. Si ya era roja no consume turno. Entre las otras dos se puede asegurar una roja a pesar de la posible respuesta de Bob. Así en a lo sumo dos turnos rojos se tienen dos aristas rojas $ab,ac$ en E. Cuando la segunda se obtiene por una jugada de Alice dejamos responder a Bob.

Llamar fresco a un punto de C sin arista jugada hacia E. Primero para cada $v\in E$, Alice toma $d$ aristas rojas desde v, eligiendo cada vez un punto fresco de C. Guardar el conjunto W de esos $d^2$ puntos distintos. Cada turno con su respuesta elimina a lo sumo dos puntos frescos. Quedan al menos $m-2d-4-2d^2$.

Después, mientras haya un punto fresco x, Alice toma $ax$ y en su siguiente turno una de $bx,cx$ que quede libre, lo cual es siempre posible. Tras cada par de turnos de Alice y sus respuestas se han gastado a lo sumo tres puntos frescos. Al menos la mitad de estas operaciones dan vecinos comunes rojos del mismo par entre $ab,ac$. Denotarlo por $uv$ y por U el conjunto de vecinos obtenidos, disjunto de W. Así
$$
 |U|\ge(m-2d-4-2d^2)/6\ge m/7
$$
para m grande. Alice sigue con cualquier arista exterior libre hasta que no quede ninguna. El proceso puede acabar tras una jugada de cualquiera de los dos. Si todavía se estaba completando una operación, la arista libre necesaria impedía que el exterior se hubiese agotado antes.

## 2. Elección de los dos conjuntos interiores

Denotar por F el grafo de aristas ya jugadas en C, todas azules. Como cada turno rojo previo ocurrió en el exterior,
$$
 e(F)\le md+\binom d2\le2md .
$$
Así quedan aristas interiores sin jugar. Fijar $k=\lceil20\sqrt{md}\rceil$. Se tiene $d^2=o(k)$, $k=o(m/d)$ uniformemente para $d\le m^{1/4}$. En la extensión a sucesiones ambas relaciones se siguen de $d^3=o(m)$.

Sea H el conjunto de puntos de C con grado en F al menos $m/1000$. Hay a lo sumo $4000d$ puntos en H. Dentro de $U\setminus H$ elegir un conjunto independiente en F de k puntos, que llamaremos R. Es posible porque en un grafo de s vértices y e aristas hay un conjunto independiente de tamaño al menos $s^2/(s+2e)$. Basta ordenar al azar y tomar los vértices anteriores a todos sus vecinos, aplicando Cauchy a la esperanza. Aquí $s\ge m/8$ y $e\le 2md$.

Elegir $T\subset C\setminus R$ de tamaño $k+1$ que incluya $H\cup W$ y tal que cada $x\in C\setminus T$ tenga menos de $k/4$ vecinos de F en T. En efecto, completar $H\cup W$ por muestreo uniforme sin reemplazo en $C\setminus(R\cup H\cup W)$. En cada posición, para un x fijo fuera de H, la probabilidad condicional de escoger un vecino suyo es a lo sumo $1/500$ para m grande. La probabilidad de tener al menos $\lceil k/5\rceil$ éxitos es a lo sumo
$$
 2^{k+1}500^{-\lceil k/5\rceil}.
$$
Esto es $o(1/m)$. Se aplica la cota de la unión y se usa $|H\cup W|=o(k)$.

## 3. Terminación respetando los turnos

Poner $B=C\setminus(R\cup T)$. Hacer roja la clique R y azul la clique T, y colorear de azul todas las aristas entre R y B. Entre T y B dejar las azules de F y colorear de rojo todas las demás. Entre T y R asignar a cada punto de T un destino en R, usando cada destino a lo sumo dos veces. Hacer azules las aristas asignadas y todas las de F, permitiendo coincidencias, y hacer rojas todas las restantes. Esto respeta F y asegura que ningún punto de T es rojo hacia todo R.

En B se han de conservar las aristas azules de F. Entre las libres de B elegir uniformemente el número exacto de rojas que falte para completar $\lceil\binom{m+d}2/2\rceil$ rojas en total. La proporción requerida entre las libres de B es $1/2+o(1)$, pues sólo se han fijado $O(md+mk)=o(m^2)$ aristas en todo el grafo, y $|B|=m-o(m)$. Esto hace posible la elección y garantiza que una vez fijada cada arista se pueda realizar la coloración jugando en el turno correspondiente cualquier arista restante de ese color.

Se puede elegir esa coloración de B sin clique monocromática de tamaño $l=\lceil k/2\rceil$. Cada l-conjunto tiene al menos $\binom l2-2md$ aristas libres y al muestrear sin reemplazo la probabilidad de asignarles a todas un color concreto es a lo sumo $0.51^{\binom l2-2md}$. Como $l\ge10\sqrt{md}$, la cota de la unión $2m^l0.51^{\binom l2-2md}$ tiende a cero.

Una clique roja interior que toque R evita B, toma a lo sumo un punto de T y no puede añadirlo a R entero. Sin R tiene a lo sumo $l$ puntos. Por tanto $\omega_R(C)=k$. En el tablero total $R\cup\{u,v\}$ es roja.

Una clique azul interior que toque B o R tiene menos de $l$ puntos de B, a lo sumo uno de R y a lo sumo $k/4+2$ de T, por el control de vecinos de F y las dos posibles aristas adicionales. Aun agregando d exteriores su tamaño es a lo sumo $k+1$ para m grande. Para una clique azul contenida en $T\cup E$ que toque E, cualquiera de sus puntos en E excluye al menos d puntos de W y por ello de T. Su tamaño también es a lo sumo $k+1$. Esto prueba las cuatro cotas.

## 4. Terminación en escala logarítmica cuando se ha jugado poco en C

Fijar d y suponer $e(F)\le1$. Usar el segundo k del enunciado. Basta escoger R dentro de U evitando los dos posibles extremos de F y T conteniendo W, disjunto de R. En la misma terminación hacer aleatoria la parte libre de B. Ahora la proporción de cada color es $1/2+O_d(k/m)$. Para $l=k-d$ la probabilidad de alguna clique monocromática de tamaño l en B es a lo sumo
$$
 2\binom ml (1/2+O_d(k/m))^{\binom l2-1}
 \le (4+o(1))\left(\frac{\mathrm e m}{l}2^{-(l-1)/2}\right)^l=o(1),
$$
ya que $l\sim2\log_2 m$ y el factor entre paréntesis tiene límite superior a lo sumo $(\mathrm e/2)2^{-9/2}<1$.

La máxima roja interior sigue siendo k. Una clique azul que toque B usa a lo sumo un punto de T y uno de R. Si usa los dos, la arista entre B y T es la única arista de F y obliga a usar sólo un punto de B. Sin uno de ellos, la clique usa a lo sumo l puntos interiores. Una azul que toque R y evite B tiene a lo sumo tres puntos interiores, pues R evita los extremos de F. En todos estos casos añadir d exteriores no supera $k+1$. La verificación en $T\cup E$ no cambia. $\square$
