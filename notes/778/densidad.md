# Bob gana el juego de cliques para un conjunto de órdenes de densidad uno

29 de diciembre de 2026 UTC. Prueba candidata de IA para un resultado parcial en [Erdős 778 (i)](https://erdosproblemaday.com/problem/778). Con [lectura adversarial de otra IA](../review-778-4.md). Sin formalización ni revisión humana.

## Resultado

Alice y Bob colorean alternativamente de rojo y azul las aristas de $K_n$, una por turno, empezando Alice. Escribamos

$$
 f(n)=2\log_2 n-2\log_2\log_2 n+2\log_2 \mathrm e-3,\qquad
 k=\lfloor f(n)\rfloor,\qquad \theta=f(n)-k.
$$

**Teorema.** Fijado $0<\delta<1/2$, para todo n suficientemente grande con $\delta\le\theta\le1-\delta$, Bob tiene una estrategia simultánea que impide toda clique roja de tamaño $k+1$ y construye una clique azul de tamaño k. En particular los órdenes en que Bob gana tienen densidad uno.

El resultado no alcanza de momento los órdenes en las ventanas donde $f(n)$ está arbitrariamente cerca de un entero. [Malekshahian y Spiro](https://arxiv.org/pdf/2410.18304) obtienen densidad inferior al menos $3/4$. El umbral f procede de Beck en el juego auxiliar de construir cliques contra un rival que sólo intenta bloquearlas. Los ingredientes que adaptamos de su [monografía, secciones 24, 25 y 38](https://www.cs.umd.edu/~gasarch/COURSES/752/S22/Combgamesttt.pdf#page=358) son la resta de potenciales de uniones y la separación entre tablero grande y reservas. Se dan las pruebas necesarias. La cuestión aquí es que la defensa y la construcción las ejecuta el mismo jugador en los mismos turnos.

## 1. Conteo de uniones

Para una familia de conjuntos de aristas, con repeticiones si se especifica, la masa inicial es la suma de $2^{-|F|}$ sobre sus miembros F. Sean $q=k+1$ y

$$
 A_j=\binom nj 2^{-\binom j2}.
$$

Por Stirling,

$$
 A_k=n^{2+\theta+o(1)},\qquad A_q=n^{1+\theta+o(1)}. \tag{1}
$$

En efecto, poniendo $t=\log_2 n$, para $j=k,q$ se tiene

$$
 \log_2 A_j=j\left(t-\log_2 j+\log_2\mathrm e-(j-1)/2\right)+O(\log j).
$$

Usamos clases de parejas de cliques. Dada una clique de tamaño j, el coste adicional de unir a ella otra de tamaño j con l vértices comunes, sumado sobre todas las opciones, es

$$
 c_j(l)=\binom jl\binom{n-j}{j-l}2^{-\binom j2+\binom l2}.
$$

Para cualquier entero fijo $a\ge2$ se tiene

$$
 \sum_{a\le l\le j/2}c_j(l)\le A_j n^{-a+o(1)}.
$$

En efecto, se divide por $A_j$ y se usa que una j-selección uniforme contiene l vértices fijados con probabilidad a lo sumo $(j/n)^l$. La cota por término es $(j^2/n)^l 2^{\binom l2}$, de logaritmo convexo en l. El extremo $j/2$ da $n^{-\Omega(\log n)}$ y el otro extremo da lo afirmado. Para cualquier entero fijo $b\ge1$,

$$
 \sum_{j/2<l\le j-b} c_j(l)\le n^{-b+o(1)}.
$$

En efecto, con $u=j-l$ se usa $(jn)^u2^{-ju+u(u+1)/2}$ y la misma convexidad entre $b$ y $j/2$. Los factores de orden logarítmico se absorben en los exponentes. Todos los $o(1)$ de esta nota admiten dependencia en $\delta$ y son uniformes en la fracción $\theta$ indicada.

## 2. Control rojo de las amenazas acumuladas

Tomar enteros constantes $r=\lceil 4/\delta\rceil$ y $D=100r^2$. Una clique candidata de q vértices se vuelve peligrosa cuando Alice ha tomado en el tablero grande exactamente $\binom q2-D$ de sus aristas, sin que Bob haya tomado ninguna de ellas en ese tablero. Las reservas no contarán como jugadas grandes. El historial de cliques que llegaron a ser peligrosas sólo aumenta, aunque después se bloquee alguna.

Para llevar ese historial usaremos testigos. En cada clique de una configuración elegimos exactamente D aristas para omitir, independientemente de las otras cliques. El testigo es la unión de las aristas no omitidas. Contamos todos los testigos con multiplicidad, indexados por la configuración y las omisiones. Si todas las cliques de una configuración han estado en peligro, aunque sea en momentos distintos, al menos un testigo pertenece ya por completo a Alice en el tablero grande y seguirá así para siempre. En una configuración de h cliques esto aumenta la cota de masa inicial de la unión completa a lo sumo por un factor

$$\left(2^D\binom{\binom q2}{D}\right)^h=n^{o(1)}$$

para h acotado. Se consideran cuatro tipos de configuraciones prohibidas. El cuarto admite un número variable de cliques y sus omisiones se detallan por separado.

1. Dos cliques con l vértices comunes, $4\le l\le q-2$. La masa de las uniones es a lo sumo
$$A_q(A_q n^{-4+o(1)}+n^{-2+o(1)})\le n^{-\delta+o(1)}.$$
2. Tres cliques distintas con un mismo núcleo de $q-1$ vértices. Tras la primera se elige el núcleo y dos vértices nuevos. Aportan $2(q-1)$ aristas nuevas. La masa es a lo sumo $A_q qn^2 2^{-2(q-1)}\le n^{-\delta+o(1)}$.
3. Una clique central y r cliques distintas de ella y entre sí, cada una con dos o tres vértices de la central, y con a lo sumo tres vértices en común entre cada dos de las r. Al añadir la hoja número i su intersección con la unión anterior tiene tamaño l entre 2 y $3i$. Basta elegir esos vértices entre a lo sumo $iq$ y los restantes libremente. El peso adicional por hoja, sumado sobre sus opciones, es a lo sumo
$$
 \sum_{l=2}^{3i}\binom{iq}{l}\binom n{q-l}2^{-\binom q2+\binom l2}
 \le A_q n^{-2+o(1)}\le n^{-\delta+o(1)}.
$$
El exponente es uniforme porque $i\le r$ es acotado para $\delta$ fijo. Por (1) el coste total es a lo sumo $n^{2-r\delta+o(1)}$.

4. Una clique central C y $t=\lceil j/(10r)\rceil$ cliques de q vértices distintas de C, cada una con alguna arista en C y **disjuntas dos a dos en aristas**. Se incluyen todos los enteros $D<j\le\binom q2$. En este tipo se omiten j aristas en C y D en cada hoja. Aquí no se exige que C haya sido peligrosa.

Para justificar la última incorporación, fijar C. El coste adicional de una hoja completa respecto a C, sumado sobre todas las hojas, es
$$
 \sum_{l=2}^{q-1}c_q(l)\le A_q n^{-2+o(1)}+n^{-1+o(1)}\le n^{-\delta+o(1)}.
$$
Para una lista de hojas disjuntas en aristas, las aristas añadidas fuera de C no se repiten entre hojas. Por ello se multiplican los costes relativos a C, y se puede acotar la suma de esos productos por la potencia del coste de una sola hoja. No se cuentan dos veces las aristas que una hoja comparte con la central. Las omisiones en C y en las hojas incrementan el coste a lo sumo por $(2q^2)^{j+Dt}$. Como $j\le10rt$ y D y r son constantes, la masa total para ese j es a lo sumo
$$
 A_q (n^{-\delta+o(1)})^t\le n^{2-t\delta/2}
$$
para n suficientemente grande, uniformemente en j. Aquí $t>D/(10r)=10r$, de modo que la suma sobre los $O((\log n)^2)$ índices j es $o(n^{-\delta})$.

Definir R como el potencial rojo de todos estos testigos con coeficiente uno, más los testigos de cliques individuales de q vértices con coeficiente $n^{-2}$. Cada testigo vale cero si contiene una arista azul grande. En caso contrario vale dos elevado al negativo del número de sus aristas todavía sin jugar en el tablero grande. Una arista reservada sigue para siempre sin jugar para este cálculo, incluso después de que alguien la tome. Por lo anterior el valor inicial es

$$R_0\le n^{-\delta+o(1)}. \tag{2}$$

En todo instante en que $R<1$ las tres primeras configuraciones están ausentes de todo el historial. Tampoco puede haberse completado ningún testigo del cuarto tipo en rojo grande. Además el número de cliques que alguna vez estuvieron en peligro es a lo sumo $n^2R$.

### Reservas necesarias

Cada vez que una clique entra en peligro se le asigna una pareja de aristas libres, si no contiene ya una pareja reservada. Cuando entran varias a la vez se tramitan en cualquier orden. Las dos aristas elegidas pasan definitivamente al tablero de reservas. Si Alice toma una, Bob contesta en la otra. La presencia de esa pareja basta para impedir la clique roja. Las reservas siguen registradas incluso después de jugarse.

Justificamos que siempre hay dos aristas disponibles mientras falten las tres configuraciones en el historial. Dos cliques que comparten $q-1$ vértices se llaman gemelas. Tomando también la igualdad forman clases de equivalencia. En efecto, dos gemelas de una misma clique comparten al menos $q-2$ vértices, y la primera configuración excluye el valor $q-2$. Cada clase de más de una clique está contenida en un conjunto de $q+1$ vértices. Fijadas dos gemelas, una tercera distinta de ambas y gemela de ambas debe estar en su unión o contener su núcleo común con un tercer vértice nuevo. Lo segundo es la configuración 2.

Por cada clase se asignan a lo sumo cinco parejas nuevas. La primera clique de esa clase a la que se asigne pareja propia tiene dos aristas reservadas. Toda otra que requiera pareja propia debe omitir alguno de los a lo sumo cuatro extremos de esas dos aristas. En el conjunto de $q+1$ vértices cada omisión determina a lo sumo una clique. Este argumento vale en el historial acumulado hasta el instante considerado.

Ahora una clique C en peligro toca por una arista a cliques de menos de r clases ajenas. De cada una de r clases ajenas podríamos elegir una representante que comparte arista con C, produciendo la configuración 3. En consecuencia, contando la clase propia, a lo sumo $5r$ parejas ya asignadas tienen alguna arista dentro de C. En efecto, la clique para la que se asignó cada pareja que la toca necesariamente comparte esa arista con C. Se excluyen a lo sumo $10r$ aristas entre las D todavía sin jugar en el tablero grande de C. Las demás están físicamente libres y no reservadas. Esto prueba que la asignación es posible.

## 3. Un potencial azul con incrementos acotados

En el cálculo azul, toda arista reservada se elimina inmediatamente de las disponibles, como si fuera roja. Una familia F de aristas tiene peso $w(F)=0$ si contiene una arista roja grande o eliminada, y en otro caso $2^{-u}$ si le quedan u aristas libres. Se toman todas las cliques de k vértices, que identificamos con sus conjuntos de aristas. Para parejas no ordenadas de cliques distintas se permiten las dos sumas siguientes, de modo que una pareja puede aparecer en ambas. Poner

$$
 \epsilon=\delta/8,\qquad \mu=n^{-\theta-\epsilon},
$$

$$
 P=\sum_C w(C)
 -\sum_{|C\cap C'|\ge2} w(C\cup C')
 -\mu\sum_{|C\cap C'|\ge1}w(C\cup C'). \tag{3}
$$

**Aquí las intersecciones se miden en aristas.** En el segundo término hacen falta al menos tres vértices comunes y en el tercero al menos dos. Inicialmente, por la sección 1, la suma central es a lo sumo $A_k(A_k n^{-3+o(1)}+n^{-1+o(1)})=o(A_k)$. El último término incluido su coeficiente es a lo sumo $\mu A_k(A_k n^{-2+o(1)}+n^{-1+o(1)})=o(A_k)$. Por tanto

$$P_0=(1-o(1))A_k. \tag{4}$$

Para un potencial lineal en pesos de conjuntos escribimos un subíndice x para retener sólo los términos cuyo conjunto contiene la arista x, y dos subíndices para exigir que contenga ambas. Se conservan los signos y las multiplicidades. Para cualesquiera aristas libres distintas x e y se tienen cotas unilaterales

$$P_{xy}\le2,\qquad P_x\le 2/\mu,\qquad P\le 2\binom n2/\mu. \tag{5}$$

Para verlas, en una lista de cliques con pesos de suma t, las uniones de sus parejas tienen suma de pesos al menos $(t^2-t)/2$, pues $w(C\cup C')\ge w(C)w(C')$ y los pesos individuales son a lo sumo uno. Para $P_{xy}$ usar la lista de cliques que contienen ambas aristas. Todas sus parejas se restan con coeficiente al menos uno. Los demás términos negativos sólo ayudan. Así $P_{xy}\le t-(t^2-t)/2\le2$. Para $P_x$ basta el coeficiente $\mu$ y se tiene $t-\mu(t^2-t)/2\le2/\mu$. Para el total asignar a cada clique una sola de sus aristas, incluso si ya está jugada. Agrupar por la arista asignada y aplicar la última cota a cada grupo. Ninguna pareja se cobra dos veces en esta estimación.

Al eliminar de las disponibles una arista x reservada, P disminuye en $P_x$, por tanto pierde a lo sumo $2/\mu$. Al eliminar dos sucesivamente la segunda se valora ya con los pesos actualizados. En particular no se presupone que $P_x$ sea positivo.

## 4. Ambos objetivos en un turno

Poner

$$
 \lambda=n^{2+\theta+\delta/2},\qquad Z=P-\lambda R.
$$

Por (1), (2) y (4), $Z_0=(1-o(1))A_k$. La apertura roja disminuye Z a lo sumo en $2/\mu+\lambda R_0=o(A_k)$, pues $P_x\le2/\mu$ y $0\le R_x\le R_0$.

El orden de ejecución en el tablero grande es el siguiente.

* Justo después de cada arista roja grande, incluida la apertura, se tramitan las reservas de la sección 2. Sólo se altera P en este trámite.
* Si quedan aristas grandes libres, Bob toma una x que maximice $P_x+\lambda R_x$. Entre esta jugada de Bob y la próxima roja grande, Alice puede iniciar cuantas parejas reservadas desee. Bob siempre completa la pareja inmediatamente. En estos turnos no se mueve ninguno de los dos potenciales.
* Si hay una siguiente arista roja grande y, se vuelve a tramitar lo que corresponda inmediatamente después de y. No hay nuevas reservas entre x e y.

En el turno combinado x seguido de y, con todos los subíndices evaluados justo antes de x, se cumple exactamente

$$
 \Delta P=P_x-P_y-P_{xy},\qquad
 \Delta R=-R_x+R_y-R_{xy}.
$$

En efecto, los términos que contienen ambas aristas acaban anulados y los que contienen sólo una se duplican o se anulan según el color. Sirve también para pesos con signo en P. Por la maximización de Bob y $R_{xy}\ge0$ se obtiene

$$
 \Delta Z=(P_x+\lambda R_x)-(P_y+\lambda R_y)-P_{xy}+\lambda R_{xy}\ge-2. \tag{6}
$$

### Presupuesto acumulado

Consideremos los instantes inmediatamente posteriores a las rojas grandes y los trámites de reserva. Mientras $Z\ge A_k/2$, por (5)

$$
 R\le \frac{2\binom n2}{\mu\lambda}
 \le n^{-3\delta/8}. \tag{7}
$$

La propiedad vale en la apertura para n grande. En particular todas las decisiones de reserva son posibles en esos instantes. Desde el principio se habrán asignado como mucho $n^{2-3\delta/8}$ parejas, porque cada una proviene de una clique que llegó a ser peligrosa y se conserva el testigo rojo correspondiente. Su coste azul acumulado es a lo sumo

$$
 4n^{2-3\delta/8}/\mu=4n^{2+\theta-\delta/4}=o(A_k). \tag{8}
$$

No hay circularidad. Ante una primera caída por debajo de $A_k/2$ tras una roja grande, las reservas anteriores ya cumplían (8) y todos los turnos combinados, incluido el que acaba de ocurrir, sólo han perdido en total $O(n^2)=o(A_k)$ por (6). Junto con la apertura esto es imposible. Ante una primera caída durante la tramitación de reservas, (7) ya valía al comenzar ese trámite y R no cambia durante él. Por tanto (8) sigue cubriendo todas las nuevas reservas y se llega a la misma contradicción. Esto mantiene la cota en todos los instantes requeridos. Entre ellos sólo Bob juega en grande antes de la próxima roja, por lo que R no aumenta en el paso intermedio.

### Final de partida

Al agotarse las aristas grandes, Bob completa las reservas de la manera siguiente. Si Alice abre una pareja intacta, contesta en la otra arista. Cuando le toca mover sin tal obligación, en particular si la última arista grande fue roja, toma cualquier arista libre. Así cada pareja contiene al menos una arista azul al terminar. Si el último turno grande es de Bob y no tiene una roja grande posterior, antes de jugarlo sólo queda una arista grande. Su respuesta no aumenta R. Para comprobar la existencia de la clique azul basta eliminar esa última arista del cálculo azul en vez de contabilizarla como azul. Se pierde a lo sumo $2/\mu=o(A_k)$ por (5). En todos los casos queda $P>0$ sin aristas libres en el cálculo azul. Por (3) esto exige al menos una clique efectivamente azul de k vértices.

Supongamos que al final existe una clique roja C de q vértices. No estuvo en peligro en ningún momento, pues de lo contrario contendría una pareja reservada y por tanto una arista azul. Así el número j de aristas de C en las reservas es mayor que D. En efecto, si fuese a lo sumo D, el número de sus aristas rojas grandes habría pasado por $\binom q2-D$ sin que Bob hubiera tomado ninguna arista de C.

Las j aristas reservadas proceden de al menos $j/2$ cliques peligrosas distintas a las que se asignó una pareja propia. De esta lista se pueden elegir al menos $\lceil j/(10r)\rceil$ disjuntas dos a dos en aristas. Basta tomar una y borrar de la lista todas las que la tocan en una arista, incluyéndola a ella misma. Cada elección elimina a lo sumo $5r$ de ellas por las cotas de clases y de parejas por clase de la sección 2. Cada elegida comparte una arista con C y es distinta de C. Al omitir en C las j aristas reservadas, y en las elegidas las D aristas que les faltaban cuando entraron en peligro, queda un testigo del cuarto tipo enteramente rojo en el tablero grande. Esto contradice (7). Terminamos así la defensa roja y la prueba del teorema para el intervalo de fracciones indicado.

## 5. Densidad

En cada intervalo $[X,2X]$ con X grande, f es creciente con derivada entre $c/X$ y $C/X$ para dos constantes positivas absolutas. Su imagen toca un número acotado de intervalos unitarios. Por tanto el número de enteros en ese bloque cuya fracción $\theta$ queda fuera de $[\delta,1-\delta]$ es $O(\delta X+1)$ con constante absoluta. Para $\delta$ fijo sumamos en bloques diádicos, excluyendo además un tramo inicial finito permitido por el teorema. La densidad superior de los órdenes excepcionales es a lo sumo $O(\delta)$. Hacer tender $\delta$ a cero prueba la densidad uno. ∎
