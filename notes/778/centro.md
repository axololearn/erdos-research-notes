# Obligar al rival a intervenir en una estrella antes de terminar el núcleo virtual

29 de diciembre de 2026 UTC. Lema auxiliar de IA para [778 (i)](https://erdosproblemaday.com/problem/778), sin revisión humana ni formalización. Se aborda por separado la construcción azul en la franja no cubierta por [cascada](cascada.md). La condición sobre la estrella no se ha eliminado.

## Enunciado

Usar $x=\log n$, $A_s=\binom ns2^{-\binom s2}$ y f como en [cascada](cascada.md). Supóngase $|s-f(n)|\le2$ y
$$
                    A_s\ge (1/8+\varepsilon)n^2/s
$$
para $\varepsilon>0$ fijo. Fijar un vértice v antes de jugar. En el juego con Alice primera y una arista por turno, Bob puede garantizar al menos una de las siguientes conclusiones, para n suficientemente grande.

1. Tiene una clique azul de tamaño s que contiene v.
2. Alice tomó al menos $c_\varepsilon n/s$ aristas incidentes en v entre sus primeras $\lceil\binom{n-1}2/2\rceil$ jugadas.

La segunda alternativa no se puede ignorar. El punto es que la primera se consigue con una masa de orden $n^2/\log n$ si Alice deja la estrella hasta el final, en vez del orden $n^2$ de la prueba general. Este lema por sí solo no impide cliques rojas.

## Preparación de las bases

Escribir $b=n-1$, $k=s-1$. El núcleo es el grafo completo de los b vértices distintos de v. Las bases son las cliques de k vértices en el núcleo. Su masa total es exactamente
$$
       T_*=\binom bk2^{-\binom k2}=A_s s2^k/n.
$$
Podemos suponer $0<\varepsilon<1/4$ reduciéndolo si hace falta. Poner $T=\min(T_*,n2^k)$. Así $(1/8+\varepsilon)n2^k\le T\le n2^k$ y $T\asymp n^3/x^2$.

Se jugará primero sobre un tablero virtual del núcleo. Para una familia de aristas escribir w para el peso cero si hay rojo y $2^{-j}$ si quedan j libres sin rojo. Identificar cada base C con sus aristas para calcular w, pero denotar por l el número de **vértices** en común entre dos bases. Usar listas de bases y el potencial
$$
\begin{aligned}
 P={}&\sum_C w(C) -
 \sum_{\{C,C'\}}\left[
   (2{\bf1}_{l\ge2}+x^{-3}{\bf1}_{l\ge1})2^{-k+l}
    +x^{-10}{\bf1}_{l\ge3}+n^{-3/2}{\bf1}_{l\ge2}
                      \right] w(C\cup C')\\
 &-\frac{2}{L^{d-1}}\sum_u\sum_{(C_1,\ldots,C_d)\in\mathcal B_u}
                                  w(C_1\cup\cdots\cup C_d),
 \qquad L=4Tk/b,\quad d=\lceil6\log_2 x\rceil .
\end{aligned}                                                               \tag{1}
$$
Las parejas de bases distintas no son ordenadas. En la última suma u recorre los vértices del núcleo y se toman las d-tuplas ordenadas de bases cuya intersección dos a dos en vértices es exactamente $\{u\}$. Sus aristas son disjuntas.

Hay una lista con $P_0\ge(1-o(1))T$. Para probarlo, escoger independientemente las bases con probabilidad $p=T/T_*$. La primera suma tiene esperanza T. Como las aristas de las tuplas son disjuntas, su penalización esperada total es a lo sumo
$$
       2b L^{1-d}(Tk/b)^d = 2 b L\,4^{-d}=o(T).
$$
Para las parejas fijar una primera base seleccionada. El coste adicional de las segundas de intersección l, antes de su coeficiente en (1), es
$$
    c(l)=p\binom kl\binom{b-k}{k-l}2^{-\binom k2+\binom l2}.
$$
Para $1\le l\le k/2$, $c(l)\le T(k^2/b)^l2^{\binom l2}$. Por convexidad del logaritmo entre un entero fijo $a\ge1$ y $k/2$, con $\sigma=0,1$,
$$
             \sum_{a\le l\le k/2} 2^{\sigma l} c(l)
                    = O(T x^{2a}/n^a).
$$
Para la suma basta separar el término $l=a$ y aplicar la convexidad desde $a+1$, pagando por los restantes $O(x)$ veces el máximo. Para $k/2<l<k$ la suma de $c(l)$ es $n^{-1+o(1)}$ como cota superior, por la sección 1 de [densidad](densidad.md), y $2^{-k+l}\le1$. En las intersecciones menores, el término con $2^{-k+l}$ de (1) cuesta
$$
             O\left(2^{-k}T\left(x^4/n^2+x^{-3}x^2/n\right)\right)=o(1).
$$
Los otros dos cuestan $O(T(x^{-10}x^6/n^3+n^{-3/2}x^4/n^2))=o(1)$. Esto da la lista por promedio.

## Etapa del núcleo

Un subíndice de arista restringe a los términos de P cuyo soporte exige esa arista, con sus signos. Para aristas libres distintas e y g se tiene $P_e\le2n^{3/2}$ y $P_{eg}\le 2x^{10}$. En efecto, si la lista correspondiente de bases tiene suma de pesos a, las uniones por parejas suman al menos $(a^2-a)/2$, y en el primer caso se aplica el coeficiente $n^{-3/2}$ y en el segundo $x^{-10}$. Compartir dos aristas implica tener al menos tres vértices comunes.

Alice empieza en el tablero virtual y Bob maximiza $P_e$ en sus turnos. En cada ciclo de Bob e y Alice g, el cambio es $P_e-P_g-P_{eg}\ge-2x^{10}$. La primera roja y una posible azul final sin respuesta cuestan en conjunto a lo sumo $4n^{3/2}$, eliminando esta última del cálculo como si fuese roja. La pérdida total es $O(n^2 x^{10})=o(T)$.

Para implementar la etapa se emplean las primeras $\binom b2$ jugadas reales contando ambos colores. Si Alice juega fuera del núcleo o toma una arista ya roja virtual, se registra en su lugar cualquier arista virtual libre del núcleo como roja. Las azules jugadas en el núcleo virtual coinciden con las reales. Las rojas reales del núcleo se incluyen en las virtuales. Una jugada requerida en azul es por tanto legal. Se permite la eliminación auxiliar de una última azul ya explicada.

Sea H el conjunto de extremos distintos de v de las aristas rojas incidentes en v jugadas hasta aquí. Eliminar de la lista todas las bases que contengan algún vértice de H cuesta a lo sumo $L|H|$ en P, incluyendo en la eliminación todos los términos de (1) donde figure alguna base eliminada. En efecto, para un solo u, si la suma de pesos t de las bases que contienen u es menor que L, basta esa cota. Si $t\ge L$ y la penalización sobre sus parejas que comparten dos vértices ya es al menos t, no hay pérdida. En otro caso, entre dos bases elegidas independientemente con probabilidades proporcionales a sus pesos, la probabilidad de igualdad es a lo sumo $1/t$ y la de ser distintas y compartir dos o más vértices es menor que $2n^{3/2}/t$. Como $L\asymp n^2/x$, en d elecciones la probabilidad de una tupla de $\mathcal B_u$ es al menos $1/2$ para n grande. El último término de (1) resta así al menos $t^d/L^{d-1}\ge t$ con esas tuplas solas. El argumento vale después de cualquier número de eliminaciones.

Si $|H|\ge c_\varepsilon n/s$ se ha obtenido la segunda conclusión. En otro caso $L|H|\le 5c_\varepsilon T$. Elegir $c_\varepsilon=\varepsilon/20$. Se conserva
$$
                  P\ge(1/8+\varepsilon/2)n2^k
$$
para n grande, pues $T\le n2^k$ y el margen inicial era al menos $\varepsilon n2^k$.

## Etapa de la estrella

Conservar sólo bases azules según el cálculo virtual, todas realmente azules y ajenas a H. Tomar como tablero las b aristas de la estrella de v salvo las de H. Cada base C requiere ahora sólo sus k aristas de la estrella. Usar pesos sobre este nuevo tablero y el potencial
$$
 P'=\sum_C w(C)-\sum_{\{C,C'\}}
           (2{\bf1}_{l\ge2}+x^{-3}{\bf1}_{l\ge1})w(C\cup C').
$$
En el momento del cambio, todas las aristas requeridas están libres. Una unión de dos bases en la estrella tiene $2k-l$ aristas. Por (1) se tiene $P'\ge2^{-k}P$, pues en el núcleo final las bases y uniones supervivientes valían uno y las penalizaciones adicionales sólo restaban.

La cota $P'_e\le2x^3$ y la de $P'_{eg}\le1/4$ se prueban como en [cascada](cascada.md), sección 6. La segunda usa que una base que exige ambas aristas libres pesa a lo sumo $1/4$ y una unión de dos de esas bases pesa al menos cuatro veces el producto. Maximizar $P'_e$ da pérdida total a lo sumo $b/8+4x^3$, aun si hay que pagar una apertura roja o una última azul eliminada. Si Bob empieza esta etapa no hay coste de apertura. Las aristas restantes del núcleo que pudiera tomar Alice se simulan como rojas libres en la estrella, igual que en la etapa anterior. Hay suficientes jugadas reales para agotar el tablero virtual porque sus aristas estaban físicamente libres al empezar. Al terminar queda $P'>0$, lo que exhibe la clique requerida. ∎

## Barrera de la estrategia

La segunda alternativa exige poco esfuerzo a Alice si se conoce el centro. Para varios centros interesa reutilizar el mismo núcleo. Al dedicar h centros y usar las cliques restantes como bases se pierde un factor cercano a $\exp(-hs/n)$, mientras que para atacar los h centros Alice sólo debe gastar del orden de $hn/s$ aristas. Una posible mejora sería computar esos turnos como incrementos azules gratuitos en el núcleo. Falta una cota inferior para el incremento disponible en todos los turnos elegidos por Alice. Las cotas superiores de carga de [transversal](transversal.md) no garantizan un incremento grande porque los términos negativos de alta multiplicidad inciden en muchas aristas.
