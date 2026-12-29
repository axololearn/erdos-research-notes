# Componentes de amenazas y ventanas de orden log log n sobre log n

29 de diciembre de 2026 UTC. Prueba candidata de IA para [Erdős 778 (i)](https://erdosproblemaday.com/problem/778). Sin revisión humana ni formalización. Se mantienen la notación, las cuentas elementales de solapamientos y el potencial azul de [densidad](densidad.md). La estrategia de atención a los peligros y el potencial rojo son nuevos en esta versión.

## Resultado

Escribir $x=\log n$, $y=\log\log n$ con logaritmos naturales, y

$$
 f(n)=2\log_2n-2\log_2\log_2n+2\log_2\mathrm e-3,\quad
 k=\lfloor f(n)\rfloor,\quad \theta=f(n)-k,\quad q=k+1.
$$

Para una constante absoluta C suficientemente grande y todo n suficientemente grande con

$$\delta=Cy/x\le\theta\le1-\delta,$$

Bob puede a la vez conseguir una clique azul de tamaño k e impedir toda clique roja de tamaño q. En consecuencia quedan fuera de esta garantía a lo sumo $O(N\log\log N/\log N)$ órdenes hasta N, aplicando la cuenta de [ventanas](ventanas.md) con la nueva función $\delta$. Para cada salto cerca de orden X la longitud excepcional es $O(X\log\log X/\log X)$ y la separación entre saltos es de orden X.

La nueva idea es utilizar series de respuestas cortas en lugar de reservas fijas. Se guarda el historial incluso después de neutralizar las amenazas. Las configuraciones que se contabilizan en rojo incluyen todas las componentes antiguas a las que se acaba de unir una nueva amenaza. Así se pueden registrar las jugadas pequeñas que contribuyeron a crearla.

## 1. Jugadas y amenazas

Poner
$$
 r=\lceil 6/\delta\rceil,\quad D=\lceil 10\log_2(2r)\rceil+12,\quad K=\binom q2 .
$$
En particular $D<K$ y $r=o(q)$. Todas las cliques de esta sección y de las siguientes sobre las amenazas tienen q vértices.

Una clique entra en el **historial** cuando llega a tener $K-D$ aristas rojas reales sin ninguna azul. Se cuenta una vez, también si otras entran en el mismo movimiento, caso en el que se tramitan sucesivamente en orden arbitrario. Es **activa** desde ese instante hasta que Bob juegue una arista de ella. Aun entonces sigue en el historial. Sus golpes son las jugadas de Alice dentro de ella posteriores a su entrada y mientras siga activa.

* Si Alice toma una arista de alguna clique que ya era activa, su jugada y la respuesta de Bob son pequeñas. De entre las activas tocadas, Bob elige una con el mayor número de golpes previos y toma cualquier arista libre de ella. Decimos que la respuesta va dirigida a esa clique. Las recién entradas por ese movimiento no compiten en la elección.
* Las demás jugadas de Alice son grandes. Tras una de ellas, si queda alguna arista libre Bob juega en grande, por la regla de potencial de la sección 6. Una jugada grande de Bob también puede neutralizar amenazas.

Se demostrará que siempre queda una arista para la respuesta pequeña necesaria. Cada jugada de Alice dentro de una clique activa es pequeña. La apertura de Alice es grande.

## 2. Estructura que se va a preservar

Los miembros del historial se agrupan en clases por la relación de igualdad o intersección en $q-1$ vértices. Las clases no unitarias se llaman de gemelas. Exigiremos lo siguiente.

1. La relación es de equivalencia, cada clase de gemelas está contenida en un conjunto de $q+1$ vértices y cliques de clases distintas tienen a lo sumo tres vértices comunes.
2. El soporte de una clase es la unión de las aristas de sus miembros. Formar el grafo bipartito entre clases y aristas del tablero contenidas en esos soportes, uniendo por pertenencia. Cada componente tiene a lo sumo r clases, a lo sumo una de gemelas, y queda acíclica al borrar a lo sumo dos incidencias.

A cada clase de gemelas pueden dirigirse a lo sumo tres respuestas pequeñas durante toda su historia hasta el instante considerado. La primera arista azul de una respuesta dirigida a ella deja como únicas posibles destinatarias a las cliques que omiten uno de sus dos extremos en el conjunto de $q+1$ vértices. Hay a lo sumo dos de ellas, incluidas las que puedan haber aparecido después de esa respuesta. Para una clase unitaria basta una respuesta. En particular una componente de h clases ha recibido a lo sumo $3h$ respuestas dirigidas.

### Control de los golpes

En un historial con esas propiedades cada clique activa tiene menos de $6(1+\log_2 r)$ golpes. Para verlo, fijar una activa V. En su componente tomar como vértices de un grafo nuevo todas las clases unitarias y, si V pertenece a una clase de gemelas, esa clase representada sólo por V. En cada clase unitaria se toma su único miembro, aunque ya haya dejado de estar activo. A cada miembro considerado X se le asigna como nivel el número de golpes cuyo intercambio terminó y tras cuya respuesta X seguía activa. En particular se excluye la jugada roja del intercambio que la neutralizó, si lo hubo. Para la clase de gemelas se usa sólo el nivel de V.

Para cada golpe contado en X cuya respuesta pequeña fue dirigida a una clase unitaria Y, poner un arco de X a Y. Aquí se cuentan golpes con respuesta completada, y la afirmación se utiliza en los instantes anteriores a cada jugada de Alice. No hay lazo, ya que X sobrevivió al movimiento. El nivel de Y, medido antes de la jugada que la mató, es al menos el número de golpes previos de X por la regla de Bob. Para cada X se omitieron a lo sumo tres golpes al no usar respuestas dirigidas a gemelas.

Estos arcos, sin orientaciones, se obtienen de un subgrafo del grafo bipartito de incidencias mediante contracciones. Para cada jugada roja pequeña utilizada se conserva su arista del tablero como nodo, con las incidencias hacia todos los X que originan un arco y hacia su destinataria Y. Se contrae la incidencia hacia Y. Los nodos de jugadas rojas distintas son distintos. Se conservan posibles multiplicidades. Por tanto basta borrar a lo sumo dos arcos para obtener un bosque. En efecto, el número de aristas menos el de vértices más el de componentes no aumenta al tomar subgrafos y se conserva al contraer aristas entre vértices distintos.

En el bosque un vértice de nivel d conserva arcos hacia vértices de niveles al menos $i-1$ para todos salvo a lo sumo cinco índices $1\le i\le d$, usando el orden temporal de los golpes. Si $d\ge6$ esto implica que tiene al menos un arco hacia un nivel $d-6$ o superior. Para asegurar dos hijos, usaremos el siguiente recuento preciso. Si $F(d)$ es una cota inferior para el tamaño del árbol orientado alcanzable desde un nivel al menos d, se puede tomar

$$
 F(d)=1\quad(0\le d<6),\qquad
 F(d)=1+\sum_{i=0}^{d-6} F(i)\quad(d\ge6).
$$

En esta suma los índices retenidos en orden creciente tienen niveles al menos $0,1,\ldots,d-6$, aun si se borraron los cinco golpes de mayor índice. Los subárboles son disjuntos por ser un bosque. La sucesión es creciente en sentido amplio y $F(d)\ge2 F(d-6)$ para $d\ge6$, pues $1+\sum_{i<d-6}F(i)\ge F(d-6)$. Así $F(d)\ge 2^{\lfloor d/6\rfloor}$. Al haber a lo sumo r clases se obtiene la cota prometida. En particular quedan al menos dos aristas libres de toda activa antes de un golpe. Esto legitima la respuesta mientras se preserve la estructura.

## 3. Descripción de una entrada en el historial

Supongamos la estructura válida antes de incorporar una nueva clique central U. Recogemos las componentes antiguas que comparten alguna arista con U. Las demás no intervienen. Sea h la suma de los números de clases recogidas. Hay a lo sumo K componentes recogidas porque tienen soportes disjuntos en aristas. Así $h\le rK$. Cada clase se registra como bloque de a vértices, con $a=q$ en una clase unitaria y $a=q+1$ en una de gemelas. En el segundo caso registramos dos de sus miembros, suficientes para cubrir todas las aristas del conjunto de $q+1$ vértices menos a lo sumo una. Para describir el soporte real se indica si esa última arista falta o no. En efecto, una tercera clique distinta aportaría la arista que falta. Dos bloques de clases distintas comparten a lo sumo cinco vértices, pues quitar de cada uno a lo sumo un vértice deja cliques de clases distintas.

Ordenar los bloques dentro de cada componente recogida. Empezar por el que comparte más vértices con U y continuar en orden conexo respecto a aristas compartidas entre soportes. Para cada bloque registrar el número l de vértices de su intersección con la unión de U y los bloques anteriores **de su misma componente**. Siempre $l\ge2$. Salvo en el primer bloque se cumple $l\le0.8q$ para n suficientemente grande. En efecto, dos bloques no pueden repartirse más de $q+5$ incidencias con los vértices de U, y el segundo o posterior comparte con U a lo sumo $(q+5)/2$. Las intersecciones con los anteriores cuestan a lo sumo $5r=o(q)$ más.

Asignamos a cada bloque un número $d_i$ según esta tabla, en la que $l=q$ con $a=q$ no es posible pues U es nueva.

| Tamaño a | $d_i=0$ | $d_i=1$ | $d_i=2$ |
| --- | --- | --- | --- |
| q | $l=2$ | $l=3$ o $l=q-1$ | todos los demás |
| $q+1$ | ninguno | $l=2$ o $l=q$ | todos los demás |

**Afirmación combinatoria.** Si $h<r$ y $\sum d_i\le1$, la nueva componente conserva toda la estructura de la sección 2.

En efecto, salvo un bloque todos son de tamaño q y repiten dos vértices. Si la excepción repite tres y es de tamaño q, su soporte comparte a lo sumo tres aristas con los anteriores y U. En los demás casos ordinarios se comparte una sola arista, que existe por la conexión de la componente o por la elección del primer bloque. Un bloque inicial con $l=2$ y tamaño $q+1$ podría no compartir arista con U si hay empate en la elección del primero y la única arista de la intersección es la ausente. Para evitarlo se desempata a favor de un bloque que comparte una arista cuando el máximo de l es dos. Cada componente recogida tiene uno así en ese caso. Como los soportes de componentes anteriores distintas no comparten aristas, al construir el grafo de incidencias a partir de U cada bloque ordinario se une a la parte construida a través de sólo una arista del tablero, salvo el posible bloque con tres vértices repetidos que añade a lo sumo dos ciclos independientes. Un único bloque de tamaño $q+1$ con dos vértices repetidos sólo introduce una clase de gemelas.

Queda el caso de una intersección de $q-1$ para $a=q$ o de q para $a=q+1$. Sólo puede ser un primer bloque, y se incorpora junto con U como **una sola clase** en el conjunto de $q+1$ vértices. En el segundo caso U es uno de los subconjuntos de tamaño q de ese conjunto y distinto de todos los anteriores. Los demás bloques son ordinarios y vuelven a colgar por una sola arista. Si el bloque fusionado pertenece a otra componente anterior, una arista de su soporte que comparta con un bloque de la componente considerada debe proceder de U, pues los soportes anteriores eran disjuntos. Las intersecciones en vértices entre cliques antiguas de clases distintas ya estaban controladas, y con U lo están por los valores de l. Así se conservan también las condiciones de clases. El número de clases es a lo sumo $h+1\le r$. Esto prueba la afirmación.

## 4. Testigos rojos con detención

Considerar todas las descripciones de la sección 3, incluyendo la central U y los bloques de las componentes, con las restricciones anteriores de solapamientos, soportes, orden y tamaños. No se exige que hayan sucedido realmente. Se permite $h=0$. Los miembros que deben vigilarse son U y los representantes registrados de los bloques, a lo sumo $1+2h$ cliques. Sea F la unión de las aristas de estos representantes y U. Para cada descripción se reserva un presupuesto

$$ B_h=(1+2h)D+3h+1. $$

Su término inicial en el potencial rojo vale $2^{B_h-|F|}$. Un término se anula al jugar Bob en grande en una arista todavía exigida. Cada arista roja grande todavía exigida duplica el término. En el cálculo rojo ambas aristas de cada intercambio pequeño quedan virtualmente sin jugar. Cuando una de las cliques vigiladas entra en el historial, se la deja de exigir. Si una arista aparecía en varias, se exige hasta que haya entrado la última de esas cliques. **Al dejar de exigir aristas se mantiene el valor del término sin aumentarlo ni reducirlo.** Si se han retirado todas las exigencias, el término conserva ese valor hasta el final. Para una jugada grande se computan los incrementos sobre las aristas exigidas en las cliques aún vigiladas y no jugadas en grande.

La interpretación exacta es que se gasta un bit de $B_h$ por cada arista que deja de exigirse estando virtualmente libre. Incluso si se supera la reserva para alguna descripción no realizada, se mantiene la regla de valor constante. Si toda la descripción se ha realizado, cada una de sus cliques vigiladas habrá entrado en el historial y ningún movimiento azul grande anterior a esa entrada habrá tomado una arista de ella. Las aristas exigidas que se han retirado sin ser rojas grandes se reparten en dos clases.

* Cuando una clique entra, le quedan D aristas físicamente libres. Hay a lo sumo $(1+2h)D$ costes de este tipo.
* Las aristas físicamente rojas de jugadas pequeñas en los representantes o en U proceden de golpes conectados por **esa misma arista** a alguna clique ya activa. Ésta pertenece a una de las componentes recogidas, pues, si el golpe estaba en un representante, su soporte y el de la destinataria comparten esa arista. Si estaba en U, esa arista pertenece a U y al soporte de la destinataria. Cada clase antigua es destinataria a lo sumo tres veces. Cabe además una respuesta todavía pendiente durante la tramitación de la entrada central. Por tanto hay a lo sumo $3h+1$ aristas de coste adicional.

Aquí se cuenta cada arista una sola vez, aunque se haya usado en muchas cliques testigo. Si una clique se incorpora durante una respuesta pequeña, se entiende su entrada inmediatamente después de la jugada de Alice, antes de la respuesta de Bob. Se concluye que **cada descripción realizada tiene valor al menos uno** al terminar de tramitar su entrada. Lo conserva después, aunque se unan componentes o mueran las amenazas. No se requieren elecciones previas de qué D aristas quedarán libres en cada clique.

Llamaremos malas a las descripciones con $h\ge r$ o $\sum_i d_i\ge2$. El potencial R suma todos los términos descritos con coeficiente $n^{-2}$, y añade además con coeficiente uno todos los de las descripciones malas. Si $R<1$, no puede realizarse la primera entrada que viole la estructura. El número acumulado de entradas del historial es a lo sumo $n^2R$, ya que cada entrada tiene su propia U y por tanto proporciona una descripción distinta que persiste en la suma. Cada jugada roja pequeña con respuesta completada se puede cargar a la clique a la que se dirigió la respuesta, que nunca vuelve a estar activa. De ahí que el número acumulado de intercambios pequeños también sea a lo sumo $n^2R$.

## 5. Masa inicial roja

Todas las constantes O de esta sección son absolutas. Para $j=k,q,q+1$, el cálculo de Stirling en [densidad](densidad.md) da

$$ A_j=\binom nj 2^{-\binom j2}=n^{2+\theta-(j-k)}\exp(O(y)). $$

En efecto $\log_2 j=1+\log_2\log_2 n+O(y/x)$, por lo que el error al multiplicar el paréntesis de Stirling por j es $O(y)$, incluyendo el término logarítmico. La central U cuesta por ello $A_q\le n^{2-\delta}\exp(O(y))$.

Para un h dado tenemos $h\le rK=O(x^3)$, $D=O(y)$ y $q=O(x)$. Las elecciones de la partición en componentes ordenadas, tamaños de bloques, índices l, especificación de hasta dos representantes por bloque una vez conocidos sus vértices y la opción de la arista ausente cuestan a lo sumo $\exp(O((h+1)y))$ en conjunto. Esto cubre incluso un factor $h!$. El factor $2^{B_h}$ queda incluido en otra pérdida de ese orden.

Contemos ahora las elecciones de los vértices de un bloque de a posiciones y su coste adicional en la masa de la unión. Las aristas de los representantes están contenidas en el soporte real declarado. Por tanto no puede haber repetición de una de esas aristas con una de otra componente antigua. Las repeticiones con U y con los bloques anteriores de la componente propia sólo pueden ocurrir entre los l vértices contabilizados. El bloque aporta al menos
$$\binom a2-\binom l2-1$$
aristas nuevas, donde el uno contempla los dos representantes de un bloque de gemelas. Al sumar el coste adicional sobre todas las opciones de vértices se obtiene la cota

$$
 2\binom{(r+1)(q+1)}l\binom n{a-l}2^{-\binom a2+\binom l2}.           \tag{1}
$$

Para el primer bloque de una componente se reemplaza el primer argumento binomial por q, pues se elige sólo en U. La disjunción entre componentes ya se usó para acotar el número de aristas nuevas. Podemos después sobrecontar las opciones de vértices, sin imponer restricciones con otras componentes.

Afirmamos que (1), con el ajuste para primeros bloques, es a lo sumo

$$ n^{-\max(\delta,d_i)}\exp(O(y)).                                                   \tag{2}$$

Para $l\le0.8q$ se divide por $A_a$ y se acota por
$$2\left(2(r+1)(q+1)a/n\right)^l2^{\binom l2}.$$
Por convexidad del logaritmo en l entre cualquier extremo fijo $b=2,3,4$ y $0.8q$, el máximo para $l\ge b$ es $n^{-b}\exp(O(y))$. En el extremo derecho el logaritmo tiene orden negativo $-\Omega(x^2)$. Usando $A_q$ y $A_{q+1}$ salen todos los casos de (2) en este rango. Para $l>0.8q$ sólo cabe primer bloque. Poner $u=a-l\ge1$ y usar $\binom ql\le\binom al\le a^u$. La expresión (1) es a lo sumo $2(an)^u2^{-au+u(u+1)/2}$. Su máximo para $u\ge b$ con $b=1,2$ y $u\le0.2q+1$ es $n^{-b}\exp(O(y))$ por la misma convexidad. Esto termina (2).

Por tanto para cada h la masa inicial de todas las descripciones, antes de aplicar los coeficientes, se acota por el máximo del siguiente mayorante para las listas de gastos admisibles, incluyendo ya el recuento de esas listas:

$$ n^{2-\delta-\sum_{i=1}^h\max(\delta,d_i)}\exp(O((h+1)y)). $$

Escoger C suficientemente grande absorbe el factor exponencial en $n^{(h+1)\delta/16}$. Con coeficiente $n^{-2}$ resulta una serie geométrica de primer término $n^{-15\delta/16}$. Para las malas con $h\ge r$, el término con coeficiente uno queda acotado por $n^{2-15(h+1)\delta/16}$, sumable desde $r\ge6/\delta$. Si $\sum_i d_i\ge2$, se tiene $h\ge1$ y
$$\sum_i\max(\delta,d_i)\ge2+\max(0,h-2)\delta.$$
Los casos $h=1,2$ cuestan a lo sumo $n^{-13\delta/16}$ cada uno y los posteriores decrecen geométricamente. Como $\delta x\to\infty$, en suma

$$ R_0\le n^{-3\delta/4}. \tag{3}$$

## 6. Acoplamiento con el objetivo azul

Usamos el potencial azul P de la sección 3 de [densidad](densidad.md), con idénticas definiciones de $\epsilon=\delta/8$, $\mu=n^{-\theta-\epsilon}$ y $\lambda=n^{2+\theta+\delta/2}$. Las aristas de cada par de movimientos pequeños, de ambos colores, se eliminan del cálculo azul según el calendario de abajo. En el rojo quedan virtualmente sin jugar. Se mantienen las cotas

$$ P_{uv}\le 2,\qquad P_u\le 2/\mu,\qquad P\le 2\binom n2/\mu $$

para las sumas con sus signos restringidas a términos que contienen las aristas indicadas. La demostración de $P_0=(1-o(1))A_k$ también vale. En las cotas de sumas de solapamientos con extremos fijos, las pérdidas $n^{o(1)}$ de [densidad](densidad.md) se pueden tomar $\exp(O(y))$ por la convexidad allí usada y el cálculo de Stirling anterior. Con C suficientemente grande son absorbidas incluso por $n^\epsilon$.

En cada jugada grande de Bob, elige una arista libre u que maximice $P_u+\lambda R_u$, donde $R_u$ sólo cuenta los términos que todavía exigen u. Partimos de $Z=P-\lambda R$ y $Z_0=(1-o(1))A_k$. La apertura roja de Alice cuesta a lo sumo $2/\mu+\lambda R_0=o(A_k)$.

### Orden exacto de actualización

Un ciclo consiste en una jugada grande u de Bob y la siguiente jugada grande v de Alice, con los intercambios pequeños intermedios que haya. En rojo se actualizan los términos de inmediato. En azul **las eliminaciones de los intercambios pequeños se difieren hasta inmediatamente después de contabilizar v**, antes de otra jugada grande de Bob. Por ello, salvo esas eliminaciones, la variación de P es exactamente $P_u-P_v-P_{uv}$, con todos los valores referidos al comienzo del ciclo. Cada eliminación posterior se evalúa con los pesos ya actualizados y cuesta a lo sumo $2/\mu$.

En rojo la jugada u provoca el descenso $R_u$. Entre u y v el valor de R no cambia. Las detenciones ocasionadas por jugadas pequeñas sólo retiran exigencias. Así la subida en v es a lo sumo $R_v-R_{uv}$, pues se perdieron los términos que exigían ambas aristas y los restantes pueden haber dejado de exigir v. Las nuevas detenciones no cambian el valor. Se concluye, como en [densidad](densidad.md), que antes de las eliminaciones la variación de Z es al menos

$$
 (P_u+\lambda R_u)-(P_v+\lambda R_v)-P_{uv}+\lambda R_{uv}\ge -2.
$$

No se usa el signo de $P_u$ en un paso aislado. El coste posterior por intercambio pequeño es a lo sumo $4/\mu$.

### Verificación de que el proceso no se atasca

Mientras $Z\ge A_k/2$ al inicio de un ciclo,

$$ R\le 2\binom n2/(\mu\lambda)\le n^{-3\delta/8}. $$

Entre u y v, R no aumenta. El control del historial es entonces válido incluso para una incorporación que pudiera ser la primera en destruir la estructura. En efecto, la descripción que se usa para ella sólo presupone las propiedades de las componentes antiguas. Si fuese mala, su testigo valdría al menos uno. Si no, la afirmación de la sección 3 mantiene las propiedades. La cota de golpes antes de cada turno de Alice asegura que los intercambios pequeños pueden completarse.

Hasta ese momento el número de intercambios pequeños está acotado por $n^{2-3\delta/8}$. Para el tramo intermedio se usa la misma cota de R que al inicio, pues R sólo bajó tras u. Las eliminaciones cursadas a lo largo de toda la partida hasta e incluyendo las del ciclo considerado cuestan a lo sumo

$$ 4n^{2-3\delta/8}/\mu=4n^{2+\theta-\delta/4}=o(A_k). $$

Como todos los ciclos juntos añaden una pérdida de a lo sumo $O(n^2)=o(A_k)$, la cota $Z\ge A_k/2$ se mantiene tras v y sus eliminaciones. Se tramitan las entradas por v con la cota de R ya asegurada, sin variar su valor. El razonamiento arranca desde la apertura, o sea sin ningún supuesto sobre entradas futuras.

Si la partida termina después de una jugada grande de Bob y una serie posiblemente vacía de intercambios pequeños, no hay v. En el cálculo azul eliminar u y luego las aristas de los intercambios pendientes en vez de usar un ciclo. Se pierde el presupuesto ya indicado más $2/\mu=o(A_k)$. En rojo, u sólo disminuye R, y el historial sigue bajo control. Si termina después de v, los cálculos ya estaban completos.

En todo caso $P>0$ en un tablero sin aristas pendientes en el cálculo azul, y por tanto existe una clique realmente azul de tamaño k. Una clique roja de tamaño q habría pasado por el estado de D aristas libres y permanecido activa hasta recibir D golpes, imposible por la sección 2 y la respuesta a cada golpe. Se obtiene la victoria de Bob. ∎
