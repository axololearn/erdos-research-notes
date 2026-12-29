# Cuando queda por jugar una estrella

29 de diciembre de 2026 UTC. Juego de cliques de [Erdős 778 (i)](https://erdosproblemaday.com/problem/778). Se busca comparar las dos posibilidades de mover en una misma posición. Aquí el núcleo ya está **completamente coloreado**. La pregunta es qué puede ocurrir si se aplazan todas las decisiones sobre un vértice.

## Dos victorias estrictas según quién mueva

En $K_{m+1}$ quedan libres exactamente los m radios de un vértice v. El resto del tablero, sobre C, tiene máxima roja y máxima azul del mismo tamaño k. Alternar un radio por turno equivale a reclamar vértices en C. Cada color acaba con máxima k o $k+1$. Obtiene el incremento si y sólo si reclama todos los puntos de alguna de sus máximas de C.

**Proposición.** Para todo $k\ge3$ hay una posición así con $m=4k-3$, el mismo número de aristas de cada color en C, y en que **cualquiera de los dos colores que abra la estrella puede forzar ventaja estricta**. Hay un mismo radio que sirve de apertura ganadora a ambos colores. Si $k\ge4$ se puede hacer que sea la única apertura ganadora de cualquiera de los dos.

Para cada m suficientemente grande se consigue también con
$$
 k=\left\lceil 2\log_2 m-2\log_2\log_2 m+6\right\rceil
$$
y con $\lceil\binom m2/2\rceil$ aristas rojas y las demás azules en C.

Con estos conteos existe una historia de jugadas alternas desde el tablero vacío que llega a la posición. El turno siguiente en una historia concreta ya está determinado. La comparación entre los dos turnos es la de dos valores de la misma posición. No se demuestra que alguien pueda imponer ese historial ante un oponente que lo evite.

## Un radio decisivo

Escribir $h=k-1$. El núcleo tiene un punto x y $2h$ parejas disjuntas $R_i,B_i$ con $1\le i\le h$. Colorear de la siguiente manera.

* Desde x las aristas hacia las $R_i$ son rojas y hacia las $B_i$ azules.
* Cada pareja $R_i$ tiene arista interna azul. Entre distintas $R_i$ todo es rojo. Invertir los colores para las $B_i$.
* Entre $R_i$ y $B_i$ las cuatro aristas son rojas. Entre $R_i$ y $B_{i+1}$ son azules, leyendo los índices módulo h. Entre una $R_i$ y una $B_j$ sin prescripción tomar un emparejamiento perfecto rojo y el otro azul.

Hay tantas aristas rojas como azules, también si $h=2$. Para rojo, una clique que use x tiene a lo sumo k puntos y alcanza k tomando un representante de cada $R_i$. Una clique roja que no use x tiene a lo sumo h puntos si evita las $B_i$. Si contiene un punto de $B_j$, sólo puede usar puntos de esa misma pareja entre las $B_i$ y evita por completo $R_{j-1}$. Su tamaño es a lo sumo $2+h-1=k$ e igualar exige los dos puntos de $B_j$. Para azul vale el argumento simétrico, pues cualquier punto de $R_i$ impide usar $B_i$ en una clique azul. Así toda máxima roja evita x sólo si contiene una pareja $B_j$ entera y toda máxima azul evita x sólo si contiene una pareja $R_i$ entera.

Si rojo abre reclamando x, puede asegurar un representante de cada $R_i$. Ante una jugada azul en una pareja aún intacta de ese tipo, toma su otro punto. Si no hay que responder a tal jugada, puede tomar un punto de una pareja aún no asegurada o jugar donde quiera cuando ya las tiene todas. Consigue su incremento y bloquea simultáneamente toda máxima azul. Azul tiene la misma garantía al abrir por x usando las $B_i$.

Para $k\ge4$ se tiene algo más. Los dos puntos de $B_j$ sólo tienen vecinos comunes rojos entre los $R_i$ en la pareja $R_j$, porque en las celdas mixtas las rojas forman un emparejamiento. Con ambos puntos de $B_j$ se obtienen así a lo sumo tres puntos en una clique roja. Lo mismo vale para una azul con ambos puntos de $R_i$. En consecuencia todas las máximas de los dos colores pasan por x. Si el primero abre en otro punto el segundo puede tomar x e impedirle el incremento. No se necesita esta unicidad para $k=3$.

## Ampliación a cualquier orden grande

Para el k logarítmico reservar los $4k-3$ vértices anteriores y llamar Z a los $z=m-4k+3$ restantes. Desde Z enviar todas las aristas hacia las $R_i$ azules y todas las dirigidas a las $B_i$ rojas. Dar color rojo a la mitad de las aristas desde Z a x y a la mitad de las aristas internas de Z, redondeando ambas mitades de modo que la suma sea el techo de la mitad del total respectivo. Esto siempre es posible, redondeando hacia lados contrarios si ambas cantidades son impares.

Se puede evitar en Z toda clique monocromática de tamaño $l=k-2$. En efecto, elegir al azar el número prescrito de aristas rojas sobre las $M=\binom z2$ aristas. La probabilidad de un color prescrito sobre r aristas dadas es a lo sumo $(1/2+1/(2M))^r\le \mathrm e 2^{-r}$ para $r\le M$. Por la cota de la unión la probabilidad de que falle lo pedido es a lo sumo
$$
 2\mathrm e\binom zl 2^{-\binom l2}
 \le 2\mathrm e\left(\frac{\mathrm e m}{l}2^{-(l-1)/2}\right)^l=o(1),
$$
pues el límite superior del factor entre paréntesis es a lo sumo $(\mathrm e/2)2^{-3/2}<1$.

Una clique roja que toque Z evita todas las $R_i$. Puede usar a lo sumo una de las parejas $B_j$ y en tal caso no utiliza x. Por tanto gana a lo sumo dos puntos fuera de Z y su tamaño no alcanza k. Se aplica el mismo argumento al azul. No aparecen nuevas máximas y las estrategias anteriores siguen funcionando, pues tomar un punto de Z no amenaza ninguna pareja protegida. $\square$

## El primer orden no trivial con el conflicto

Para $2\le m\le8$ no se encontró ningún núcleo que admita las dos victorias estrictas al abrir la estrella. Se verificó exhaustivamente, incluso sin exigir equilibrio del número de aristas. En m igual a uno queda el caso trivial de una sola arista.

El [programa](../../experiments/778/laststar.cpp) enumera los grafos rojos etiquetados con grados en orden no decreciente, colocando en el paso i las aristas desde i a índices mayores. Todos los grafos aparecen al menos una vez salvo isomorfismo por la ordenación de grados. El grado de i ya es definitivo tras el paso i. No se descartan los duplicados. En cada núcleo se calculan ambas máximas sobre todos los subconjuntos quitando un vértice y comparando con la mejor clique que usa ese vértice. Se conservan sólo los empates y se prueba por separado la hipótesis de victoria estricta para cada uno de los dos colores comenzando en la estrella.

En la recursión a y b son los puntos reclamados por el primero y el segundo. El primero gana si ya tomó una máxima propia y toda máxima contraria corta a. Pierde la posibilidad de victoria si ya no existe máxima propia que evite b o si el segundo ya tomó una máxima. Se exploran las demás continuaciones alternando disyunción y conjunción de las jugadas legales. Las claves incluyen ambas máscaras y se cambia el identificador de la búsqueda al cambiar de núcleo o de color inicial.

    clang++ -Wall -Wextra -std=c++17 -O3 experiments/778/laststar.cpp -o /tmp/laststar
    /tmp/laststar

Entre los 602544 grafos ordenados de ocho vértices hay 273690 empates y ningún caso de dos garantías estrictas. El mismo programa comprueba el ejemplo de nueve. Véase el [registro](../../experiments/778/laststar.txt). La [revisión independiente de IA](../review-778-15.md) verificó la minimalidad con otra enumeración y otra recurrencia. La construcción y su ampliación no dependen del programa.

En el juego completo, decidir quién podrá abrir la estrella y si seguirá disponible x requiere controlar las decisiones sobre los radios **antes** de que termine el núcleo. Un empate ordinario en el núcleo, incluso con las cantidades correctas de aristas, no basta como criterio para posponer esa intervención.
