# Reservas sucesivas y umbrales explícitos para la comparación de cliques

29 de diciembre de 2026 UTC. Prueba candidata de IA para el [778 (i)](https://erdosproblemaday.com/problem/778), con lectura adversarial de otra IA documentada en REVIEW.md. Sin revisión humana ni formalización. Esta versión usa el potencial azul de [densidad](densidad.md) con una selección inicial y los testigos detenidos de [bosque](bosque.md). El argumento de las reservas es distinto en cada una de las versiones. Aquí se usan parejas fijas desde su asignación y una regla que da prioridad a las clases con pocas aristas compartidas.

## Resultado

En $K_n$ Alice juega una arista roja y Bob una azul, alternadamente y empezando Alice. Escribir
$$
 x=\log n,\qquad A_j=\binom nj 2^{-\binom j2},\qquad
 f(n)=2\log_2 n-2\log_2\log_2 n+2\log_2\mathrm e-3.
$$
Hay una constante absoluta $c>0$ con la siguiente propiedad para todo n suficientemente grande. Si k es entero, $|k-f(n)|\le2$, $q=k+1$ y
$$
 A_k\ge (1/16+n^{-1/4})n^2,\qquad
 A_q\le c\,n^2/x^4,                                                        \tag{1}
$$
Bob puede a la vez construir una clique azul de tamaño k e impedir toda clique roja de tamaño q. Esto garantiza el empate o la victoria por tamaño para Bob.

La elección de k no tiene que coincidir con la parte entera de f. La cuestión pendiente se acota así a una franja de multiplicación por $O((\log n)^4)$ en la masa $A_j$ del tamaño crítico. Al final se traduce la franja a órdenes del tablero. La restricción $|k-f|\le2$ se usa sólo para disponer de constantes uniformes.

## 1. Reservas y entradas

Tomar $D=64$, $r=\lfloor q/100\rfloor$. Una pareja reservada consta de dos aristas libres que se retiran para siempre del tablero grande. Si Alice abre una pareja, Bob responde en la otra arista. Ninguna de estas dos jugadas cuenta en el tablero grande, ni modifica el historial que describimos. El resto de la partida se llama grande. Después de cada jugada roja grande se tramitarán todas las reservas necesarias, antes de otra jugada grande. Al terminar el tablero grande se garantiza azul en cada pareja. Si le toca abrir a Bob, puede elegir una arista de una pareja intacta. Si Alice abre otra intacta, se contesta en ella. Las parejas que ya contienen azul no requieren atención.

En esta parte se consideran cliques de q vértices. Una clique queda descartada si ya contiene una arista azul grande o las dos aristas de alguna pareja reservada. En las demás, contar las aristas libres **no reservadas**. Cuando ese número llega por primera vez a D o menos, la clique entra en el historial y queda pendiente hasta ser descartada. Cada jugada roja grande o asignación de una pareja da lugar a una lista de entradas que se registran sucesivamente, en cualquier orden, antes de asignar otra pareja. Al empezar, $\binom q2>D$. En el instante de entrada una clique tiene D o $D-1$ aristas libres no reservadas, ya que una operación le quita como máximo dos y se tramitan todas las entradas. El historial nunca se reduce, aunque se descarten sus miembros.

Mientras haya pendientes se asignará una pareja dentro de una de ellas. La elección debe dejar margen a todas las demás pendientes y puede causar una nueva serie de entradas por la reducción de aristas disponibles. La justificación de que el trámite termina con éxito requiere un dominio sobre las intersecciones del historial.

## 2. Estructura y elección de la siguiente pareja

Exigimos las propiedades siguientes en cada historial.

* La relación de intersección en al menos $q-2$ vértices es de equivalencia. La unión de vértices de cada clase tiene a lo sumo $q+2$ elementos. Los miembros de clases distintas comparten a lo sumo cuatro vértices.
* El soporte de una clase es la unión de las aristas de sus miembros. Formar el grafo bipartito con las clases en un lado y las aristas del tablero de sus soportes en el otro, unidas por pertenencia. En cada componente hay a lo sumo r clases y se puede obtener un bosque borrando a lo sumo cinco incidencias.

Cada clase ha recibido a lo sumo 21 asignaciones de parejas propias, contando toda su historia. En efecto, si la unión tiene $q+a$ vértices, $a\le2$, tras la primera asignación toda destinataria posterior debe omitir al menos uno de los cuatro extremos de la pareja. Agrupar las siguientes según uno de esos extremos omitidos por cada una. Dentro de cada grupo usar el mismo argumento con el vértice omitido ya eliminado. El límite es $1+4+4^2=21$, con una sola asignación posible cuando quedan q vértices. Se aplica a las clases en su estado actual aunque se hayan incorporado nuevos miembros. Cada asignación se carga a la clique que la recibió directamente.

Supongamos terminado el registro de las entradas de la última operación. Si hay pendientes, considerar las t clases con alguna pendiente y conservar en su grafo sólo los nodos de aristas que pertenecen a por lo menos dos de esas clases. El número b de tales nodos y el número m de incidencias conservadas cumplen $2b\le m$. Si hay s componentes en el subgrafo, se tiene $m-t-b+s\le5s$. En efecto, dentro de cada componente de origen bastaba borrar cinco incidencias para dejar un bosque, y al tomar un subgrafo el número de ciclos independientes no aumenta. Así $m\le2t+8s\le10t$.

Hay una clase con a lo sumo diez aristas compartidas con las otras clases pendientes. Elegir cualquier pendiente de esa clase. Desde su entrada pudo perder aristas libres no reservadas por asignaciones dentro de su clase actual, a lo sumo 42 aristas. No las perdió por asignaciones en otras clases actuales si cada asignación se hizo sin tocar el soporte de ninguna otra clase pendiente de entonces. Las clases sólo se fusionan, no se dividen. Además, mientras había pendientes no se jugó en grande. Quedan por tanto al menos
$$
                       D-1-42-10\ge2
$$
aristas libres no reservadas en la clique que evitan todas las otras clases pendientes. Reservar una pareja cualquiera de ellas. Esto prueba inductivamente la regla de elección.

Cada asignación reduce el tablero grande y elimina al menos una pendiente. El trámite termina, supuesto el dominio de las intersecciones tras cada nueva entrada. Al acabar la partida, una clique que nunca fue descartada tendría cero aristas libres no reservadas y por tanto habría entrado y seguido pendiente. De aquí se deducirá la defensa roja.

## 3. Estructura después de una entrada

Sea U una nueva clique. Recoger todas las componentes del historial anterior que comparten alguna arista con U. Si h es su número total de clases, $0\le h\le r\binom q2$ porque los soportes de componentes distintas son disjuntos en aristas.

Registrar cada clase recogida mediante un bloque de $a=q,q+1$ o $q+2$ vértices, la unión de su clase. Registrar a lo sumo tres miembros que los cubran. Basta uno inicial y uno más por cada vértice exterior a éste. La unión de sus aristas omite como mucho cinco aristas del bloque. Cada vértice añadido está unido, en su miembro, a todos salvo a lo sumo dos vértices del miembro inicial. Se indica cuáles de las aristas que faltan están en el soporte real. En un bloque de q vértices el soporte es completo y se registra sólo su miembro único.

Dentro de cada componente elegimos primero un bloque que comparta arista con U y que, entre ellos, tenga el mayor número de vértices comunes con U. Usamos un árbol generador de las clases de esa componente mediante aristas compartidas de sus soportes, enraizado en ese bloque. Enlazar todos los primeros bloques con U y ordenar los hijos en cada nodo. El árbol plano con raíz U permite fijar el orden de registro, visitando cada padre antes que sus hijos y cada rama antes que la siguiente.

Para cada bloque, sea l el número de sus vértices que aparecen en U o en los bloques anteriores **de su misma componente antigua**. Hay $l\ge2$ por la arista con su padre. Salvo en un primer bloque, $l\le0.8q$. En efecto, dos bloques antiguos comparten a lo sumo ocho vértices al borrar hasta dos de cada uno para reducirlos a sendos miembros. Si el bloque en cuestión tiene cuatro o más vértices comunes con U comparte alguna arista con ella, pues le faltan a lo sumo cinco. En tal caso no puede superar $(q+8)/2$ vértices comunes con U salvo siendo primero. Se agregan a lo sumo $8r$ vértices comunes con los bloques anteriores y se obtiene el límite indicado.

Para cada bloque definir
$$
 d_i=\begin{cases}
   \min(3,a-q+l-2),& l\le0.8q,\\
   \min(3,a-l),& l>0.8q .
 \end{cases}                                                               \tag{2}
$$
En la segunda línea el bloque es primero y $a-l\ge1$ porque U es nueva. Llamamos ordinarios a los bloques con $d_i=0$, equivalentes a $a=q$ y $l=2$.

**Afirmación.** Si $h<r$ y $\sum_i d_i\le2$, se conserva la estructura de la sección 2.

Para verlo, si hay un bloque en la segunda línea de (2), su unión con U tiene $q+a-l\le q+2$ vértices, así que todos sus miembros y U forman una clase única. No puede haber dos de esos bloques porque dos bloques antiguos comparten a lo sumo ocho vértices. Usar esta clase fusionada como raíz, o U sola si no hubo fusión. Los demás bloques comparten con U a lo sumo cuatro vértices. Las clases antiguas distintas tenían sus intersecciones ya controladas. Se conserva la equivalencia y hay a lo sumo $h+1\le r$ clases.

Al añadir cada bloque no fusionado, se unen sus incidencias al grafo construido a través de al menos una arista del tablero, la compartida con su padre. Se comparten a lo sumo $\binom l2$ aristas del tablero con lo ya construido porque dos componentes antiguas distintas no comparten aristas. Esto sigue valiendo si el bloque fusionado se colocó al principio, pues su soporte es sólo la unión de su soporte antiguo y las aristas de U. Por tanto cada incorporación añade a lo sumo $\binom l2-1$ ciclos independientes. Con $l=2$ no añade ninguno, con $l=3$ a lo sumo dos y con $l=4$ a lo sumo cinco. En total son a lo sumo cinco por (2). Queda probada la afirmación.

## 4. Potencial de las descripciones

Tomar todas las descripciones estáticas de U y del árbol anterior que satisfacen las restricciones de registro, sin exigir su realización. Las ramas de la raíz representan componentes antiguas distintas. En particular se requiere que sus soportes declarados sean disjuntos en aristas. Llamar mala a una descripción si $h\ge r$ o $\sum_i d_i\ge3$. En cada descripción se vigila U y los miembros registrados de los bloques, a lo sumo $1+3h$ cliques. Sea F la unión de sus aristas. Asignar un término de valor inicial
$$
                   2^{B_h-|F|},\qquad B_h=(1+3h)D+42h.
$$
Mientras una arista se exija en algún miembro vigilado que aún no haya entrado en el historial, jugar azul grande en ella anula el término y jugar rojo grande lo duplica. Al entrar un miembro, se deja de exigir su parte, sin modificar el valor. Las aristas reservadas nunca se contabilizan como jugadas grandes.

En una descripción realizada al entrar U, no hubo azul grande en una arista mientras se la exigía. Cada arista de F que no contó una duplicación era libre no reservada o pertenecía a alguna reserva al entrar la última clique vigilada que la requería. Las primeras cuestan a lo sumo $(1+3h)D$ aristas. Las segundas provienen de asignaciones dirigidas a cliques del historial anterior cuya clase se recogió en el árbol. En efecto, o bien la arista pertenece a U, o bien pertenece a un representante recogido y la clase que la reservó está en su misma componente antigua. Esto cuesta a lo sumo $42h$ aristas. Se cuenta cada arista de la unión sólo una vez. Por tanto una descripción realizada tiene valor al menos uno desde entonces hasta el final. Las detenciones no cambian valores ni siquiera en descripciones que nunca se realizarán.

Sea R la suma de los términos de todas las descripciones con coeficiente $n^{-2}$, más los de las malas con coeficiente uno. Si se mantiene $R<1$, es imposible que una entrada sea la primera en violar la estructura. Su descripción, que sólo usa las hipótesis sobre el historial anterior, no puede ser mala y vale la afirmación de la sección 3. Cada entrada proporciona además una descripción distinta por su U. El total de entradas, y por tanto de asignaciones de parejas, está acotado por $n^2R$ en cualquier instante donde la estructura se haya mantenido. Al tramitar entradas y reservas el valor de R no cambia.

## 5. Masa inicial roja

Probaremos, para $c$ suficientemente pequeño en (1), con constantes absolutas,
$$
                        R_0\ll A_q/n^2+n^{-1+o(1)}.                         \tag{3}
$$
Primero se fija la forma del árbol con raíz U. Hay a lo sumo $4^h$ formas para h bloques, por la codificación en un recorrido de ida y vuelta de cada arista. La ordenación de los hijos ya está incluida en esta cuenta. La masa de U es $A_q$. El presupuesto $2^{B_h}$ y las formas cuestan juntos a lo sumo $C_0 C_1^h$ con constantes absolutas. Basta dar costes uniformes para el siguiente bloque en el orden del árbol.

Sus representantes aportan al menos $\binom a2-\binom l2-5$ aristas nuevas. Sólo pueden repetirse aristas con U y con los bloques anteriores de su propia componente. Para un bloque ordinario se conoce además que los dos vértices repetidos son una arista de su padre. No hay elección de representantes ni de aristas ausentes. Su coste sumado es a lo sumo
$$
 2\binom{q+2}2\binom n{q-2}2^{-\binom q2}
                 \ll A_q q^4/n^2\ll c.                                     \tag{4}
$$
Es esencial el padre señalado por el árbol. Un coeficiente dependiente de h en (4) podría hacer perder la cota pretendida.

Para todo $d=1,2,3$ el coste sumado sobre todos los registros de un bloque con $d_i=d$ es
$$
                              \le n^{-d+o(1)}.                               \tag{5}
$$
Las opciones de a, l, representantes y marcas de aristas ausentes conocidas las de los representantes cuestan en total $x^{O(1)}$. En efecto, un miembro del bloque se especifica por hasta dos vértices omitidos y sólo hay que marcar a lo sumo cinco aristas. Con $l\le0.8q$, aparte de ese coste queda como máximo
$$
 2^5 \binom{(r+1)(q+2)}l\binom n{a-l} 2^{-\binom a2+\binom l2}
     \le 2^5 A_a\left(\frac{2(r+1)(q+2)a}{n}\right)^l 2^{\binom l2}.
$$
Se tiene $A_a\le n^{2-(a-q)+o(1)}$ usando (1) y $A_{j+1}/A_j=(n-j)2^{-j}/(j+1)=n^{-1+o(1)}$ para $j=q,q+1$. Para $l\ge b=\max(2,2+d-(a-q))$, el factor tras $A_a$ es a lo sumo $n^{-b+o(1)}$. Su logaritmo es convexo entre b y $0.8q$, con valor $-\Omega(x^2)$ en el segundo extremo por $q=2\log_2 n+O(\log x)$. Esto da (5).

Para $l>0.8q$, el bloque es primero y debe elegir los l vértices repetidos en U. Poniendo $z=a-l$, la expresión se acota ahora por
$$
 2^5\binom ql\binom nz 2^{-\binom a2+\binom l2}
        \le 2^5(an)^z 2^{-az+z(z+1)/2}.
$$
Por convexidad entre $d\le z\le0.2q+2$ se obtiene de nuevo (5), incluyendo las opciones $x^{O(1)}$ de registro. Los errores son uniformes pues los gastos no dependen del número de otras componentes.

Incluyendo $C_1$ en (4) y (5), el coste total por bloque ordinario se puede hacer menor que $e^{-500}$ tomando c suficientemente pequeño. Para n grande el coste por bloque de cualquier tipo sumado sobre los cuatro tipos es menor que $e^{-400}$. Con coeficiente $n^{-2}$ la serie geométrica da $O(A_q/n^2)$. Sin el coeficiente, los tamaños $h\ge r$ cuestan $O(A_q e^{-400r})=o(n^{-2})$, pues $r\ge x/50$ para n grande. Para las malas por $\sum d_i\ge3$, sustituir el coste de cada bloque de tipo d por el mismo coste multiplicado por $n^{(1-\eta_n)d}$, donde $\eta_n\to0$ suficientemente despacio para mantener la suma de costes por bloque menor que $1/2$ por (5). La serie con ese cambio tiene suma $O(A_q)$. Volviendo a los costes originales para esas malas se gana un factor $n^{-3+o(1)}$. Esto da (3).

## 6. Selección azul y acoplamiento

Escribir $T=\min(A_k,n^{5/2})$. En el tablero grande, una familia F de aristas tiene peso $w(F)$ nulo si contiene una arista roja o reservada, y $2^{-j}$ en otro caso si le quedan j aristas libres. Para una lista de cliques de tamaño k sea
$$
 P=\sum_C w(C)
 -2\sum_{|C\cap C'|\ge2} w(C\cup C')
 -\mu\sum_{|C\cap C'|\ge1} w(C\cup C').
$$
Las intersecciones se miden en aristas y las parejas son no ordenadas de miembros distintos de la lista. Usar
$$
 \kappa=\begin{cases} n^{-1/3},& A_k\le n^2,\\
                       \kappa_0,& A_k>n^2,
       \end{cases}\qquad
 \mu=\kappa n^2/(T x^4),\qquad \lambda=32 n^2/\mu,                           \tag{6}
$$
con $\kappa_0$ constante positiva suficientemente pequeña. En particular $0<\mu\le1$.

**Masa inicial.** Hay una lista con
$$
             P_0\ge T\big(1-O(\kappa)-n^{-1/2+o(1)}\big).                    \tag{7}
$$
Seleccionar independientemente cada clique con probabilidad $T/A_k$. La primera suma tiene esperanza T. Para cada primera clique, el coste de las segundas con al menos tres vértices comunes es $A_k n^{-3+o(1)}+n^{-1+o(1)}$ como cota superior por la sección 1 de [densidad](densidad.md). Para al menos dos vértices comunes se añade a lo sumo $O(A_k x^4/n^2)$ por el término exacto de dos vértices. Los cálculos usan sólo $k=2\log_2 n+O(\log x)$. Al condicionar en la primera clique seleccionada, cada segunda conserva su probabilidad de selección. Así el coste esperado de las penalizaciones dividido por T es a lo sumo
$$
 O(T n^{-3+o(1)}+n^{-1+o(1)})+O(\mu T x^4/n^2),
$$
lo que demuestra (7) por promedio. Esta selección evita una penalización excesiva cuando $A_k$ se aproxima a $n^3$.

**Incrementos.** Un subíndice u o uv en P restringe las sumas con signo a los términos que contienen esas aristas. Para u,v libres distintas se cumple
$$
          P_{uv}\le 1/4,\qquad P_u\le 2/\mu,\qquad
          P\le2\binom n2/\mu .                                              \tag{8}
$$
Para la primera cota, sea t la suma de pesos de las cliques que contienen ambas. Cada una pesa a lo sumo $1/4$, y la unión de cada pareja pesa al menos cuatro veces el producto, ya que se repiten dos aristas libres. Por tanto
$$
             P_{uv}\le t-4(t^2-t/4)=2t-4t^2\le1/4.
$$
Las otras dos cotas son las de [densidad](densidad.md). En una lista de pesos de suma t la suma de las uniones por parejas es al menos $(t^2-t)/2$. Se aplica a las cliques que contienen u, o se asigna a cada clique una arista suya y se aplica por separado a las asignadas a una misma arista para el total. El coeficiente $\mu$ basta para ambas cotas.

**Juego.** Para R los subíndices restringen a las aristas aún exigidas. Al jugar en grande Bob elige una arista libre u que maximice $P_u+\lambda R_u$. Considerar $Z=P-\lambda R$. La apertura de Alice cuesta a lo sumo $2/\mu+\lambda R_0$. Entre una jugada grande u de Bob y la siguiente jugada grande v de Alice no se modifica ningún potencial por intercambios de reserva. Antes del trámite de entradas y reservas por v se tiene
$$
 \Delta Z=(P_u+\lambda R_u)-(P_v+\lambda R_v)-P_{uv}+\lambda R_{uv}\ge -1/4.
$$
Los términos que exigían ambas aristas quedan anulados. En P se usa la misma identidad con los signos de los coeficientes y en R se tiene $R_{uv}\ge0$. Las detenciones no modifican el valor de R. Cada pareja reservada cuesta a lo sumo $4/\mu$ en P, evaluando cada una de sus dos eliminaciones sucesivamente. Si hay una última azul grande sin roja grande posterior, se puede borrar esa última arista del cálculo azul con pérdida de $2/\mu$ y su jugada en rojo sólo disminuye R.

**Presupuesto.** Escribir $R=R_{\rm malas}+n^{-2}R_{\rm todas}$ según la sección 4. Si se han hecho B reservas, $B\le R_{\rm todas}$ por los testigos permanentes. Sumando los costes anteriores y usando a lo sumo $\binom n2/2$ ciclos,
$$
 \begin{aligned}
 P-\lambda R_{\rm malas}
 &= Z+\lambda n^{-2}R_{\rm todas}\\
 &\ge P_0-2\lambda R_0-4/\mu-n^2/16-4B/\mu+32R_{\rm todas}/\mu\\
 &\ge P_0-2\lambda R_0-4/\mu-n^2/16.                                      \tag{9}
 \end{aligned}
$$
Esta forma de pagar las reservas usa la observación del [dictamen sobre listas](../review-778-6.md). **No hace falta mantener $Z\ge0$**. Basta la positividad del último renglón de (9), que por (8) da directamente $R_{\rm malas}\le1/32$. Esto excluye cada primera entrada mala. En la sección 4 para excluir entradas malas se puede sustituir $R<1$ por $R_{\rm malas}<1$, ya que los testigos de ellas están en esa suma con coeficiente uno. El pago $B\le R_{\rm todas}$ sólo emplea la estructura de los historiales ya tramitados, y se aplica antes de cada nueva entrada. En las asignaciones cambia P pero no R, y el coste de la asignación se cubre con la entrada previa de su destinataria. Se obtiene así una inducción sin presuponer el éxito de trámites futuros.

Si $A_k\le n^2$, tenemos $A_q/n^2\le n^{-1+o(1)}$, luego $\lambda R_0/T\le n^{-2/3+o(1)}$ por (3) y (6), y $(1/\mu)/T=n^{-5/3+o(1)}$. La pérdida relativa de (7) es $O(n^{-1/3})$, menor que el margen de (1) frente a $n^2/16$. Si $A_k>n^2$, tomar $\kappa_0$ suficientemente pequeño para que (7) dé al menos $3T/4$ y luego disminuir c en (1) para obtener $2\lambda R_0\le T/4$ por (3), pues $\lambda/T=32 x^4/\kappa_0$. Aquí $1/\mu=o(T)$ y $T\ge n^2$. En ambos casos el último lado de (9) es positivo.

Por ello el historial siempre mantiene sus propiedades y al final $P>0$ en un tablero sin aristas libres en el cálculo azul. Alguna clique de la lista es efectivamente azul. La regla de la sección 2 impide todas las rojas de tamaño q, lo que completa la demostración. ∎

## 7. Localización de las excepciones

Para todo n grande elegir el mayor k con $A_k\ge (1/16+n^{-1/4})n^2$. La cuenta de Stirling en [bosque](bosque.md) da, uniformemente para $|j-f(n)|\le3$,
$$
                    \log(A_j/n^2)=(f(n)-j)\log n+O(\log\log n).
$$
Aplicada a $\lfloor f(n)\rfloor-1$ y $\lceil f(n)\rceil+1$ y usando el cociente decreciente de masas consecutivas, asegura que $|k-f(n)|\le2$. Por (1), toda posible excepción suficientemente grande pertenece a una ventana
$$
       c/(\log n)^4< A_j/n^2<1/16+n^{-1/4},\qquad j=k+1.
$$
En tal caso $j=f(n)+O((\log\log n)/\log n)$ por la misma cuenta.

En particular, en el intervalo de órdenes de una ventana de índice j, la longitud relativa es a lo sumo
$$
                  (2\log 2+o(1))\frac{\log\log n}{\log n}.
$$
En efecto, si $a\le b$ son dos órdenes en la ventana, $f(b)-f(a)=o(1)$ da primero $b/a=1+o(1)$ por la derivada respecto a $\log n$. Se puede interpolar $A_j$ por el producto de j factores lineales dividido por la constante $j!2^{\binom j2}$. La derivada del logaritmo de $A_j/n^2$ respecto a $\log n$ está entre $j-2$ y $j-2+O(j^2/a)$ en $[a,b]$. El cambio total en ese logaritmo es a lo sumo $4\log\log a+O(1)$. Dividir por $j-2=(2/\log 2+o(1))\log a$ da la afirmación. Entre índices sucesivos de ventanas no vacías la razón de órdenes es al menos $\sqrt2-o(1)$, de nuevo por la derivada de f y el hecho de que los índices distan al menos uno. Descartando los órdenes hasta $N/(\log N)^2$ y sumando geométricamente las demás ventanas, la cuenta de posibles excepciones hasta N resulta a lo sumo
$$
         \left(\frac{2\log2}{1-2^{-1/2}}+o(1)\right)
                     \frac{N\log\log N}{\log N}.
$$
En cada ventana se puede añadir una unidad por redondeo, sin modificar el resultado asintótico.
