# En el juego de grados Bob no puede pasar pronto a un emparejamiento fijo

29 de diciembre de 2026 UTC. Prueba de IA para la parte (iii) del [problema 778](https://erdosproblemaday.com/problem/778). No hay revisión humana ni formalización. La convención es que Alice gana sólo con grado máximo estrictamente mayor.

## Afirmación

Hay una constante $c>0$ tal que para $n$ suficientemente grande Alice tiene una apertura en $K_n$ con la propiedad siguiente. **Tras cada una de las primeras $T=\lfloor c n^{6/5}\rfloor$ rondas**, y también en la posición vacía, cualquiera que sea la defensa de Bob hasta allí, no hay emparejamiento fijo ganador de Bob para las aristas restantes. Por tanto no basta una estrategia que garantice pasar definitivamente a respuestas emparejadas en ese plazo, ni siquiera si se eligen el instante y el emparejamiento según el historial.

Un emparejamiento fijo divide las aristas pendientes en parejas y a lo sumo una arista suelta. Cada vez que Alice abre una pareja Bob toma la otra arista. Alice deja la suelta para el final, así que se puede considerar roja de antemano. Para descartar cada estrategia basta dar una partida que la derrote. La afirmación no da una estrategia ganadora de Alice contra Bob sin restricciones.

La prueba usa dos hechos. Primero, en cualquier posición con desequilibrios pequeños, una defensa fija tendría que emparejar también casi todos los vértices y compensar sus puntuaciones. Segundo, una apertura de Alice impide esa compensación. Usamos puntuación roja menos azul por vértice. Al terminar, Alice gana si el máximo y el mínimo de las puntuaciones suman un número positivo.

## 1. La restricción en las filas

Fijemos un emparejamiento. Sean $s_i$ las puntuaciones iniciales incluyendo la arista suelta si existe, con $|s_i|\le M$. Para cada pareja de aristas ponemos una columna igual al vector de incidencias de la primera menos el de la segunda. Denotamos por $a_i$ la fila del vértice $i$ y por $D_i=\|a_i\|_1$ el número de entradas no nulas. Alice realiza cualquier vector terminal $s+A\xi$ con signos $\xi\in\{-1,1\}^{\#\text{parejas}}$, eligiendo primero la arista que quiere roja de cada pareja.

Un hecho elemental de redondeo de discrepancias, del tipo de Beck y Fiala, servirá también después de fijar algunos signos. En las columnas libres siempre se pueden elegir signos con contribución de valor absoluto a lo sumo 8 en cada fila. Se empieza en cero en el cubo $[-1,1]$ de las variables libres. Mientras queden variables interiores, se preserva el valor de las filas que tengan al menos cinco entradas no nulas en variables interiores. Hay menos restricciones que variables interiores, pues cada columna toca a lo sumo cuatro filas. Nos desplazamos en una dirección nula hasta fijar otra variable en el borde. Al dejar de preservarse una fila sólo le quedan cuatro variables o menos, con cambios a lo sumo dos cada una. Esto prueba el hecho sin suponer independencia de las puntuaciones.

Escribamos $p(x,y)$ para el número de columnas en que $a_x$ y $a_y$ tienen entradas opuestas no nulas. Para $y,z$ distintos de $x$ y entre sí,

$$p(x,y)+p(x,z)\le D_x+1. \tag{1}$$

En efecto, una columna contada dos veces tiene a $y,z$ del mismo lado de la pareja de aristas y debe contener la única arista $yz$.

**Lema de emparejamiento de vértices.** Poner $L=2M+8$. Si Bob empata o gana frente a toda elección de signos, hay una familia de parejas disjuntas de vértices que cubre todo $x$ con $D_x>10(L+1)$. Para cada pareja $xy$ de esa familia,

$$s_x+s_y+\|a_x+a_y\|_1\le0. \tag{2}$$

**Prueba.** Fijar un $x$ con esa desigualdad para $D_x$. Orientar todas las columnas que tocan su fila para darle $+1$ en cada una y redondear las libres como arriba. Tiene puntuación $s_x+D_x>0$. Para no perder, Bob necesita un $y$ con puntuación a lo sumo su opuesta. Esto implica $p(x,y)\ge D_x-L$, y (1) da unicidad. Si maximizamos de igual manera la fila de $y$, tenemos $D_y\ge p(x,y)$ y $s_y+D_y>0$. El vértice con $p(y,z)\ge D_y-L$ sólo puede ser $x$, otra vez por (1) y $p(y,x)>L+1$. Así también $D_y-p(x,y)\le L$. Esta reciprocidad impide que $y$ se asigne a otro vértice de fila grande y da parejas disjuntas.

Volvemos a maximizar $x$, y en las columnas restantes que tocan $y$ maximizamos $y$. Son a lo sumo $L$ columnas adicionales. El resto se redondea. Todo tercer vértice $z$ tiene puntuación al menos $-M-(L+1)-L-8$, que es mayor que $-(s_x+D_x)$, por (1) y el umbral elegido. Sólo $y$ puede testimoniar el empate o la victoria de Bob. Pero los signos elegidos maximizan simultáneamente la suma de esas dos puntuaciones, ya que donde ambas filas se oponen la suma es cero. Resulta (2). ∎

Si $a_x+a_y=0$, la arista $xy$ debe estar ya coloreada. Si aún estuviese en una pareja, su columna daría una entrada de valor absoluto al menos uno en la suma, ya que la otra arista no puede tener ambos extremos $x,y$.

## 2. Apertura de Alice

Fijar $d=\lceil T^{1/3}\rceil$, un depósito $S$ de $d^2$ vértices y un conjunto de vértices activos inicialmente igual a $S$. Cada activación es permanente. Las cantidades implícitas en las cotas O son absolutas e independientes de $c$.

Alice abre con una arista de relleno dentro de $S$. Tras cada jugada de Bob se aplica la siguiente regla para elegir la siguiente arista roja, si todavía hace falta. Se distinguen dos tipos de aristas azules según el conjunto activo **antes** de la jugada.

* Si los dos extremos son inactivos, anotamos una unidad de carga $b_i$ a cada extremo y respondemos con otra arista de relleno dentro de $S$. Todas las cargas parten de cero.
* Si hay al menos un extremo activo, llamamos a la jugada azul y su respuesta roja una ronda auxiliar. En estas rondas mantenemos un vector $v$, inicialmente nulo, con la puntuación roja menos azul contando sólo las aristas de estas rondas. Tras restar la arista azul, Alice elige una arista libre con algún extremo activo que minimice la suma de los dos valores de $v$ en sus extremos. Añade entonces esa arista a $v$.

Después de la respuesta se activa a todo vértice aún inactivo con $b_i\ge d$ o $v_i\le-d$. Para una posición evaluada justo tras la última arista azul, antes de la respuesta, contamos esa arista azul en $b$ o en $v$, sin necesidad de activar todavía a sus extremos.

Las aristas de relleno se eligen siempre entre vértices que hasta ese momento hayan recibido menos de $10d$ incidencias de relleno. A lo sumo $2T/(10d)\le d^2/5$ vértices están excluidos. Quedan aristas libres porque $\binom{\lfloor 4d^2/5\rfloor}{2}>2T$ para $T$ grande. Esto también garantiza opciones en la minimización. En todo momento las incidencias de relleno $f_i$ satisfacen $0\le f_i\le10d$ y se anulan fuera de $S$. Cada carga cumple $b_i\le d$. Hay $O(T/d+d^2)=O(d^2)$ activos, pues cada promoción exige al menos $d$ incidencias azules previas en ese vértice.

### Energía de las rondas auxiliares

Afirmamos que en cada prefijo

$$\sum_i v_i^2=O(T). \tag{3}$$

Numeramos sólo las rondas auxiliares completas. Sean $v^{j-1}$ los valores antes de la j-ésima y $e_j,g_j$ los vectores de incidencia de sus aristas azul y roja. Ponemos $m_j=\langle v^{j-1},g_j\rangle$. El incremento de energía es

$$2(m_j-\langle v^{j-1},e_j\rangle)+\|g_j-e_j\|_2^2
\le 2(m_j-\langle v^{j-1},e_j\rangle)+4.$$

Si $j\ge2$ y $e_j$ ya era elegible durante la elección de $g_{j-1}$, entonces

$$\langle v^{j-1},e_j\rangle\ge m_{j-1}-2.$$

En efecto, la minimización se hizo con el vector $v^{j-2}-e_{j-1}$, cuya suma en $g_{j-1}$ difiere de $m_{j-1}$ en a lo sumo dos. Añadir $g_{j-1}$ no disminuye la suma en $e_j$. Las aristas de relleno no modifican $v$.

En caso contrario hubo al menos una activación desde la elección anterior y ambos extremos de $e_j$ eran inactivos en esa elección. Al empezar aquella ronda ambos valores eran mayores que $-d$ y después de su arista azul al menos $-d$. Por ello $\langle v^{j-1},e_j\rangle\ge-2d$. Esta excepción ocurre sólo $O(T/d)$ veces. Para todo j tenemos además $m_j\le O(d)$. En efecto $\sum_i |v_i|\le4T$, así que en $S$ al menos $d^2/2$ vértices tienen valor absoluto a lo sumo $8d$ tras la arista azul, y hay una arista libre entre ellos para la minimización. Volver al vector previo altera la suma en a lo sumo dos.

Tomando $m_0=0$, en la primera ronda el producto con $e_1$ es cero. En las demás, sustituir el producto por $m_{j-1}$ en la cota superior de incremento cuesta a lo sumo una constante, salvo $O(T/d)$ veces en que cuesta $O(d)$. Al sumar, los $m_j-m_{j-1}$ telescopan y dan (3). Una última arista azul auxiliar sin responder aumenta la norma euclídea a lo sumo $\sqrt2$, sin afectar el orden de magnitud. También $|\sum_i v_i|\le2$.

## 3. Por qué ninguna continuación fija funciona

Consideremos cualquier punto de decisión de Bob para fijar todas las parejas restantes, justo antes de que vuelva a mover Alice. Suponemos que el emparejamiento evita una victoria de Alice. Sumamos de antemano la arista suelta si procede, con vector de incidencia $w$ o vector cero. Tenemos

$$s_i=v_i+f_i-b_i+w_i,\qquad \sum_i s_i\in\{0,2\},\qquad \max_i |s_i|=O(\sqrt T).$$

Aplicamos el lema de la primera sección con $M=\max_i|s_i|$. Hay a lo sumo $O(\sqrt T)$ vértices no cubiertos. Para verlo, si $B$ es el conjunto de esos vértices, cada $D_i$ allí es $O(\sqrt T)$ y

$$\binom{|B|}{2}\le 2T+1+\sum_{i\in B}D_i.$$

Las aristas entre vértices de B ya coloreadas son a lo sumo $2T+1$. Una columna con una sola arista interior a B deja al menos una incidencia no cancelada en B y una columna con dos de ellas deja al menos dos. Despejar da la cota.

Por (3) y Cauchy,

$$\sum_{i\in B}s_i\le O(\sqrt{T|B|}+d|B|+1)=O(T^{5/6}).$$

De (2) y $\sum s_i\ge0$ resulta

$$0\le \sum_{xy\ \mathrm{emparejados}}\|a_x+a_y\|_1
\le \sum_{xy\ \mathrm{emparejados}}(-s_x-s_y)\le O(T^{5/6}). \tag{4}$$

Sea $I$ el conjunto de inactivos. Tomemos la unión $J$ de todas las parejas de vértices contenidas enteramente en I. A lo sumo $O(d^2+\sqrt T)$ vértices quedan fuera de J, contando a los activos, sus eventuales compañeros y los no cubiertos. Entonces

$$\sum_{i\in J}v_i\le2+\sqrt{|V\setminus J|\sum_i v_i^2}=O(T^{5/6}). \tag{5}$$

Sin embargo, todas salvo $O(T^{5/6})$ parejas de J tienen filas opuestas por (4) e integridad. Su arista interna está coloreada. Para inactivos actuales, también inactivos en todos los turnos anteriores, la única posibilidad aparte de la arista suelta es una arista azul de las que cargan una unidad a cada extremo. Así

$$\sum_{i\in J} b_i\ge n-O(T^{5/6}).$$

Como los inactivos no reciben incidencias de relleno, (4) muestra que

$$\sum_{i\in J}v_i=\sum_{i\in J}(s_i+b_i-w_i)\ge n-O(T^{5/6}),$$

en contradicción con (5) para la constante $c$ suficientemente pequeña. Las cotas usan el horizonte común T incluso para la posición vacía. Queda demostrada la afirmación.

## Alcance y barrera de la estimación

El exponente $6/5$ equilibra dos costes. Los $O(\sqrt T)$ vértices sin compañero pueden absorber $O(d\sqrt T)$ de exceso positivo a través del relleno. Los $O(T/d)$ activos y otros tantos compañeros pueden transmitir $O(T/\sqrt d)$ por (3). Con $d\asymp T^{1/3}$ ambos son $O(T^{5/6})$. No se ha probado una cota del mismo orden en sentido inverso.

Al intentar aumentar el depósito para reducir el primer coste, no basta equilibrar la suma de las discrepancias de todas las aristas entre depósito y complemento. En (5) hace falta una estimación sobre los inactivos que no quedan emparejados con el depósito. Los compañeros excluidos pueden seleccionarse después de conocer las puntuaciones. Ésta es la dificultad del intento de llegar a exponente $4/3$ por separación de tableros.
