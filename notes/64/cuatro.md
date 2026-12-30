# Cuatro salidas de una arista en un expansor 3-conexo

30 de diciembre de 2026 UTC. [Antecedentes y comparación](frontera-bloques.md). Adaptación de [Fangtang §§4 y 7–9](https://hexagonmath.org/pdf/2612.07229v1). Se conservan las ideas de reservas, inversión residual, parejas de ajustes y tres rutas de cierre. La parte local se obtiene por submodularidad y cuatro salidas de una arista en vez del árbol inducido de profundidad 60. Los ciclos son simples y pueden tener cuerdas.

## 1. Enunciado

Fijar $0<c\le1$, $d\ge0$, $0<\epsilon\le1$. Sea G un grafo simple 3-conexo de orden n suficientemente grande, grado máximo a lo sumo $n^{1-\epsilon}$, y con vecindad exterior
$$
 |N(S)|\ge \frac{c|S|}{\log_2^d(2|S|)}
                   \qquad (1\le |S|\le n/2).                         \tag{1}
$$
Entonces hay ciclos de **todas las longitudes pares** en
$$
               [C(\log_2 n)^{2+2d},\ n^{\epsilon/4}],                \tag{2}
$$
con C suficientemente grande en función de los parámetros. En particular hay una longitud potencia de dos, sin hipótesis de cintura. Para grado máximo constante puede tomarse cualquier $\epsilon<1$ fijo. No se afirma la existencia de todas las longitudes de (2) en grafos de orden arbitrario.

Usaremos $L=\lceil\log_2(2n)\rceil$, $\alpha=c/L^d$, $\nu=\alpha/4$, $H=\lceil20L/\nu\rceil$, $M=\lceil20/\nu\rceil$, $D=100(H+1)$. Sean además $P=\lceil n^{\epsilon/4}\rceil$, $B=\lceil P L^{d+3}\rceil$ y $t=100P$. Se permiten redondeos al alza en tamaños auxiliares.

## 2. Reservas y expansión después de retiradas

Para $Z$ de tamaño a lo sumo $n^{.9}$ elegir determinísticamente un inducido $E(Z)$ en $G-Z$ con expansión al menos $\nu$ hasta la mitad de su orden y
$$
                        |V(G)\setminus V(E(Z))|\le 3|Z|/\alpha.       \tag{3}
$$
Basta retirar sucesivamente conjuntos de tamaño a lo sumo la mitad del orden actual cuya vecindad exterior actual sea menor que $\nu$ veces su tamaño. La unión U de las retiradas, aparte de Z, tiene $|N_G(U)|\le |Z|+\nu|U|$. Mientras $|U|\le n/2$, vale $|U|\le2|Z|/\alpha$. Si por primera vez se supera $n/2$, aún $|U|\le n/2+2|Z|/\alpha$. El conjunto $V(G)\setminus(U\cup N_G(U))$ podría no ser grande para expansión por vértices. En su lugar tomar un subconjunto de U de tamaño $\lfloor n/2\rfloor$. Su frontera tiene tamaño a lo sumo $|Z|+\nu|U|+2|Z|/\alpha+1<\alpha\lfloor n/2\rfloor$, contradicción. Esto prueba (3).

En E una búsqueda que empieza en al menos m vértices y en cada ronda alcanza todos los vecinos externos salvo a lo sumo $\nu m/2$ de ellos supera $n/2$ vértices en a lo sumo H rondas. Hasta alcanzar la mitad de E crece por factor $1+\nu/2$. Pasada esa mitad basta aplicar la expansión a un subconjunto de tamaño $\lfloor|E|/2\rfloor$ de los alcanzados. Si m es mayor que dicho piso se usa como presupuesto de pérdidas $\nu\lfloor|E|/2\rfloor/2$ en vez del anterior. La ronda adicional sobrepasa $n/2$ por (3), ya que $n^{.9}/\alpha=o(\nu n)$.

Escoger t reservas $T_i$ disjuntas de B vértices, cada una con un árbol de diámetro a lo sumo $2H$, de modo que
$$
 \left|T_i\cap V\left(E\left(\bigcup_{j\ne i}T_j\right)\right)\right|
                         \ge B/2.                                    \tag{4}
$$
Para ello escoger primero $m_0=\lceil n^{3\epsilon/5}\rceil$ candidatas disjuntas. En cada paso trabajar en E tras excluir las ya escogidas y tomar los primeros B vértices de un recorrido en anchura con su árbol. Esto es posible porque $m_0 B\le n^{.9}$ para n grande. Tomar una lista uniforme de t candidatas sin reemplazo. Dadas todas las posiciones salvo i, por (3) a lo sumo $6t/\alpha$ candidatas pierden más de B/2 vértices en el E correspondiente. La probabilidad de algún fallo es a lo sumo $6t^2/(\alpha(m_0-t+1))=o(1)$.

Dos reservas distintas se conectan por un camino de longitud a lo sumo $2H$ con interior fuera de todas las reservas y de cualquier conjunto X exterior de hasta $100P$ vértices. Desde cada una aplicar (4) y la búsqueda en su E, con $m\ge B/2$, omitiendo X. Los alcanzados se cortan. Recortar el paseo entre reservas a un camino que sólo las toque por sus extremos. Se usó $100P<\nu B/4$.

## 3. Encontrar la arista

Fijadas cuatro reservas destino y cualquier X como antes, poner $Z=X\cup\bigcup_i T_i$ y $R=E(Z)$. Se busca una arista ab en R para la que todo conjunto conexo S de R de tamaño entre 1 y M que contenga alguno de sus extremos cumpla
$$
               |N_R(S)|\ge3,\qquad
               |N_R(S)|\ge4\quad\text{si contiene ambos}.               \tag{5}
$$

Excluir del recuento los vértices de R que estén en algún conjunto conexo S de ese rango con frontera en R de tamaño a lo sumo tres y que toque algún vértice eliminado de G. Hay $O((M+4)^4\,\Delta(G)\, |V(G)\setminus V(R)|)$ vértices excluidos. Para verlo fijar un punto inicial del conjunto que tenga vecino eliminado. Crecer el conjunto desde él, probando el primer vecino sin decidir de lo incluido, según un orden fijo. Al aceptar se incluye, al rechazar se registra como exterior. Interesa sólo S conexo, de modo que el proceso descubre exactamente S y su frontera al agotar la vecindad. Se aceptan a lo sumo $M-1$ más y se rechazan a lo sumo tres. Basta codificar las posiciones de los rechazos, a lo sumo tres entre $M+2$ pasos, porque el final del proceso es determinista. Así hay $O((M+4)^3)$ conjuntos por punto inicial. La cota de excluidos es $o(\nu n)$ por (3), pues $|Z|=O(n^{\epsilon/2} L^{d+3})$.

Queda una componente de vértices no excluidos de tamaño superior a M. Si no, unir componentes hasta reunir entre $n/4$ y $n/4+M$ puntos violaría la expansión de R. En todo conjunto conexo de tamaño a lo sumo M con frontera de tamaño a lo sumo tres que contenga un punto de esa componente, las fronteras en R y en G coinciden, luego tienen tamaño tres por 3-conexión.

Supongamos que cada arista de la componente tiene sus dos extremos en un conjunto conexo de tamaño a lo sumo M con frontera a lo sumo tres. Crecer una unión por las aristas de un árbol generador en orden conexo. La frontera de cada unión sigue teniendo tamaño a lo sumo tres hasta la primera vez en que la unión tiene al menos M puntos. En efecto $S\mapsto|N_R(S)|$ es submodular por ser tamaño de vecindad cerrada menos $|S|$. En la intersección hay un punto de la componente y la componente de ese punto dentro de la intersección tiene a lo sumo M vértices y frontera contenida en la de la intersección. Esta última tiene por tanto tamaño al menos tres. Al parar, la unión tiene entre M y $2M$ puntos, imposible por la expansión $\nu M>3$. Esta contradicción prueba (5).

## 4. Cuatro salidas cortas

Hay cuatro caminos, dos desde a y dos desde b, que terminan en las cuatro reservas destino en algún orden. Salvo por los inicios repetidos son disjuntos, sus interiores evitan X, los inicios y todas las reservas, y su longitud total es a lo sumo $4(2M+4H+2)$.

Usar una red con un superorigen que entra en a y en b por sendos arcos de capacidad dos. Cada reserva destino tiene una puerta con salida de capacidad uno hacia el supersumidero. Son ordinarios los vértices exteriores a X, a las reservas y a $\{a,b\}$. Cada ordinario v se desdobla en entrada y salida con un arco $v^-\to v^+$ de capacidad uno. Se permiten arcos de capacidad cinco desde los inicios a las entradas vecinas, de cada salida a las entradas vecinas, y de cada salida a las puertas de las reservas destino vecinas, con un vecino testigo elegido. No se necesitan arcos directos entre inicios o de inicio a puerta.

Supongamos que ya hay $j<4$ caminos dirigidos válidos que llevan una unidad cada uno. En la red residual cada arco con capacidad restante se puede recorrer hacia delante a coste uno y los usados también en sentido inverso a coste cero. Trabajar sin supernodos. Elegir un inicio con capacidad libre y una puerta aún no usada.

**Desde el inicio.** Considerar alcanzado un ordinario al llegar a su salida. Se permite revertir un flujo hasta su propio inicio, incluso si éste no era el elegido. Mantener un conjunto conexo C en R de alcanzados, empezando por el inicio elegido, ampliándolo en rondas de coste dos. Incluir los vecinos de C en R alcanzables con el nuevo presupuesto, y siempre el segundo inicio si es alcanzable, pues a y b son vecinos en R.

Entre los vecinos ordinarios de C en R, todos salvo a lo sumo j son alcanzables en la ronda. Sus entradas son accesibles a coste adicional uno, y los ordinarios libres dan acceso a su salida. Para cada camino ya usado que encuentre alguno de esos vecinos, ir hasta la entrada del **último** de ellos en orden de flujo. La inversión gratuita del camino permite alcanzar las salidas de todos sus vecinos anteriores de C, es decir, los demás vértices del camino que están en $N_R(C)$, y además el propio inicio de dicho camino. La inversión puede salir de R. Sólo el último vecino puede quedar sin alcanzar en cada camino.

Mientras $|C|\le M$, si están ambos inicios hay más vecinos que las tres pérdidas posibles por (5). Si sólo hay uno, o entra el otro en esta ronda, o ningún camino del otro inicio encuentra a esos vecinos ordinarios de C. En tal caso se puede perder el otro inicio y a lo sumo **un** vecino ordinario, porque del inicio elegido sólo puede salir un camino ya usado. La primera parte de (5) basta. Así en a lo sumo M rondas se alcanza tamaño al menos M. A continuación se aplica la expansión de R durante H rondas, omitiendo a lo sumo tres vecinos por caminos usados y uno por el otro inicio. El conjunto de alcanzados en R supera $n/2$.

**Desde la puerta.** Trabajar en $E(\bigcup_{j\ne i}T_j)$ para la reserva destino libre $T_i$, partiendo de su intersección con ella, de tamaño al menos $B/2$. Crecer en sentido inverso, considerando incorporados los ordinarios desde cuya entrada se puede llegar a la puerta en la red residual. Desde las salidas de los vecinos ordinarios basta un paso más para llegar a una entrada ya incorporada o a la puerta, por el arco a la reserva. Para los vecinos libres anteponer el arco interno. En cada camino usado que toca esos vecinos, el **primero** en orden de flujo permite incorporar a todos los posteriores, pues desde la entrada de uno posterior se puede retroceder gratuitamente hasta la salida del primero. Se pierden a lo sumo tres vecinos por caminos usados, dos inicios y $|X|$ puntos excluidos. Bastan H rondas por (4) y $100P+5\le\nu B/4$ para n grande.

La intersección de los dos conjuntos tiene un ordinario v porque el primero evita todas las reservas y el segundo no añade inicios. Si v está usado, conectar la llegada a $v^+$ y la salida de $v^-$ con el arco residual inverso. Si no, la llegada tuvo que pasar por $v^-$ y se trunca allí. Se obtiene un paseo residual de coste a lo sumo $2M+4H$. Recortar a camino simple y añadir los dos arcos de los supernodos. Aumentar en una unidad el flujo y retirar las circulaciones. El incremento de la suma de flujos de todos los arcos es a lo sumo $2M+4H+2$, pues los pasos en reversa sólo disminuyen el flujo. Al descomponer en caminos, las capacidades internas y las de las puertas dan la disjunción exigida y cada arista de G utilizada procede de un arco de flujo. Esto demuestra la afirmación tras cuatro aumentos.

## 5. Emparejar ajustes de dos unidades sin exigir tres puntos consecutivos

Preparar $2000D^2$ grupos de cinco reservas distintas, disjuntos entre sí. Cada grupo se utilizará una sola vez. Aplicar §4 con las primeras cuatro, llamando $T_0,T_1$ a las alcanzadas desde a y $T_2,T_3$ a las alcanzadas desde b. Usar dos conectores de §2, uno de $T_0$ a $T_2$ y otro de $T_0$ a la quinta reserva $T_4$. En la construcción sucesiva se excluyen en X todos los puntos **fuera de las reservas** ya utilizados, incluidos los de los cuatro caminos y los interiores de los conectores previos cuando corresponda.

En el árbol de $T_0$ marcar el contacto del camino desde a y las dos salidas de los conectores. Sea w la mediana de esos tres puntos, el punto común a los tres caminos entre ellos. Los tres brazos sólo se cortan en w, admitiendo brazos de longitud cero cuando los contactos coinciden. En el árbol de $T_2$ unir los contactos del primer conector y del camino desde b.

Esto da un ciclo simple formado por la arista ab y dos arcos de a y b hasta w, de longitudes respectivas u y v. Del ciclo salen tres caminos disjuntos desde a, b y w hasta sus respectivos contactos en las reservas **libres** $T_1,T_3,T_4$. No vuelven a tocar el ciclo y no se tocan otras reservas. La suma de longitudes del ciclo y de los tres caminos es a lo sumo
$$
             1+4(2M+4H+2)+4H+6H\le D.
$$
Los puntos usados fuera de las reservas en los $2000D^2$ grupos suman $O(D^3)=o(P)$.

Clasificar las piezas por $u-v$, entre $-D$ y D. Hay al menos $600D$ de una misma clase. En una pieza podemos ir de la reserva libre de a a la de w usando en el ciclo u o $1+v$. En otra de la reserva libre de b a la de w usando v o $1+u$. Para una pareja con $u_1-v_1=u_2-v_2$ el paso de la elección $(u_1,v_2)$ a $(1+v_1,1+u_2)$ suma **exactamente dos**. Se mantienen los mismos contactos externos. Los caminos libres no usados de cada pieza se descartan.

## 6. Cierre

Fijar p par con $2000D^2\le p\le n^{\epsilon/4}$. Reservar dos árboles terminales nuevos $T,T'$. Construir tres rutas de T a $T'$ con $100D$ parejas de ajuste diferentes para cada ruta. Las rutas pueden tocarse sólo en los terminales. Cada ruta sigue en orden sus $200D$ piezas en la primera elección, insertando los conectores de §2 y los caminos dentro de los árboles libres correspondientes, y partiendo por un conector desde T. Cada conector aporta a lo sumo $2H$ pasos y cada trayecto dentro de un árbol libre otros $2H$. En T y $T'$ se detienen las rutas al primer contacto.

Al alcanzar el contacto de salida de la última pieza el coste de esta ruta base es a lo sumo $800D^2<p/2-30D$. Mientras su longitud sea menor que $p/2-30D$, añadir un conector hacia una reserva nueva, incluyendo el trayecto necesario en el árbol de partida. Cada incremento es positivo y a lo sumo $4H$. Al llegar al umbral añadir el enlace final hacia $T'$ a igual coste máximo. La longitud base queda en
$$
                        [p/2-30D, p/2-26D].
$$
El número total de reservas extra necesarias es a lo sumo $3P$ para n grande, pues cada paso añade al menos una arista. El gasto en X sigue siendo admisible porque fuera de las reservas sólo se añade al coste de las piezas el de los interiores de conectores de las tres rutas, a lo sumo $3P$. Todos esos interiores, igual que todos los de §5, se excluyen para las elecciones siguientes. Los árboles distintos de los terminales se asignan a un único uso, con el posible encuentro de tres brazos de §5 ya resuelto. Así cualquier combinación de ajustes conserva la simplicidad y la disjunción interna.

Cada pareja de rutas se cierra usando los dos caminos de árbol entre sus contactos respectivos en T y $T'$, incluso si uno o ambos tienen longitud cero. Se obtiene un ciclo simple. De las tres parejas alguna tiene longitud base total par, pues al sumar las tres longitudes cada ruta figura dos veces y en un árbol la suma de las tres distancias mutuas es par. Ese ciclo tiene longitud entre $p-60D$ y $p-50D$, usando $4H\le2D$ para los cierres. Bastan como máximo $30D$ ajustes para obtener p. Esta última etapa es el cierre de paridad de Fangtang.

Como $D=O_c(L^{1+d})$, aumentar C da (2). Para n suficientemente grande el cociente de extremos supera dos. El argumento no exige que $G$ esté libre de ciclos cortos y tampoco que existan subgrafos de grado mínimo tres y cintura grande.
