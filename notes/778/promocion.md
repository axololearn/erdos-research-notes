# Promoción de centros y saldo sobre aristas exteriores

29 de diciembre de 2026 UTC. Candidata auxiliar de IA para [Erdős 778 (i)](https://erdosproblemaday.com/problem/778). Se conservan las hipótesis y los parámetros de [exposición](exposicion.md) y [reloj](reloj.md), incluyendo $n^2/x^{0.001}\le A_s\le n^2$, $x=\log n$, $q=s+1$, $d=\lfloor0.01\log_2 n\rfloor$. [Lectura adversarial de IA](../review-778-23.md). Sin verificación humana o formal.

## Resultado

Fijar $0<\gamma<1$ y usar el corte de reloj en un núcleo B de b vértices y h centros exteriores U. Bob puede construir una clique azul s y, durante la partida, determinar un grafo bipartito rojo E entre B y U tal que
$$
 |E|\le L+1,\qquad
 \deg_E(v)\le D=\lceil n/x^\gamma\rceil\quad(v\in U),
 \qquad |E(C)\cap E|>d\quad\text{para toda clique roja C de tamaño q}.
$$
Aquí $E(C)$ son las aristas de C. El control vale simultáneamente para todas las cliques al terminar. En particular, una q roja con un solo centro v exige al menos $d+1$ vértices de B en el conjunto de a lo sumo D vecinos que v registró antes de su promoción o del final de la primera etapa.

En realidad, Bob puede declarar activas aristas exteriores de manera creciente, incluso adaptativa, sujeto a las dos restricciones siguientes. Se exige que las aristas entre centros sean activas desde el principio. Durante la primera etapa se pueden activar en total a lo sumo $N x^{-1-\tau}$ aristas exteriores para alguna constante $\tau>0$. Deben seguir sin activar todas las aristas entre B y cada centro de algún conjunto de tamaño $(1-o(1))h$ al final de esa etapa. En esta versión se mantienen la cota de $|E|$ y la condición sobre las cliques. El límite de grado se obtiene mediante la regla particular que sigue.

## Regla y contabilidad

En el tablero grande, toda arista libre de B es jugable por Bob. En el exterior, inicialmente sólo son activas las aristas entre dos centros. Las restantes aristas exteriores son neutras. Alice puede jugar en cualquier arista grande libre. Registrar en E cada neutra que tome en grande, incluso la apertura si procede. Cuando un centro alcanza D registros, promoverlo activando todas sus aristas restantes hacia B. El símbolo D de esta nota se refiere al grado, sin cambiar el umbral de 64 aristas de cascada. Las activaciones tienen efecto después de la jugada roja, sin modificar registros, colores ni precios anteriores. Bob puede elegir en el núcleo o en las activas exteriores, nunca en las neutras. Aplicar la regla de reservas de exposición en todo el tablero y sin cambio de prioridades. Las respuestas en reservas no cuentan como jugadas grandes.

El reloj y las excepciones de la defensa se rigen ahora por las jugadas rojas grandes **neutras** en lugar de todas las exteriores. Los aumentos sólo ocurren tras la apertura. El cambio se hace con los umbrales (2) de reloj, M siempre referido a las aristas grandes libres de B. El total de activas exteriores, incluidas las que se hayan jugado tras activarse, es a lo sumo
$$
                  h^2+n(L+1)/D=O(Nx^{\gamma-2}\log x+N x^{-2}\log^2 x)
                          \le N x^{-1-\tau}
$$
para $0<\tau<1-\gamma$ y n grande. Los centros promovidos son a lo sumo $(L+1)/D=o(h)$. El argumento siguiente permite cualquier regla de activación con las dos restricciones del resultado y que tome sus decisiones entre ciclos grandes o antes de la apertura.

En el potencial W de exposición no se duplican términos por jugadas rojas grandes neutras. En todas las activas y en el núcleo se usan las actualizaciones ordinarias de cascada. Se ignoran para la defensa las cliques que pasan de d registros antes de entrar en el historial. La misma prueba de exposición §1 mantiene el coste inicial $W_0\le n^{-0.99+o(1)}$, la protección de descripciones realizadas y el pago de reservas. Al terminar la primera etapa ya no hay neutras, sin cambiar la clasificación de ninguna jugada previa.

## Saldo

Sea c el valor común de $b_e$ entre las aristas grandes libres del núcleo antes de un ciclo. Existe porque todas se iniciaron con uno, y las que aún están libres han tenido exactamente las mismas actualizaciones (3) de reloj. Mantener una cuenta I inicialmente cero. Si se toma en grande una arista **exterior activa**, añadir c por azul y restar c por roja. Para la apertura se usa $c=1$. No se cambia I por otros motivos. Usar
$$
        V=P+(T/N)I-R-\lambda W,\qquad \lambda=n^{3.65}.
$$
Aquí P, R y T tienen el significado de exposición. En cada ciclo Bob maximiza, sobre aristas grandes libres disponibles para él,
$$
 \begin{cases}
 P_u+R_u+\lambda W_u & u\text{ del núcleo},\\
 cT/N+\lambda W_u & u\text{ activa exterior}.
 \end{cases}
$$

La suma de capacidades tiene ahora la cota **exacta**
$$
                       \sum_{e\subset B} r_e b_e + I\le N.                 \tag{1}
$$
La apertura nunca la aumenta. Una azul grande eleva la suma en c, por uno u otro sumando. Una respuesta grande no neutra resta c. Una respuesta neutra deja ese incremento, pero al aplicar (3) de reloj se resta $c(M+\alpha)/M$, donde $\alpha$ es uno si Bob jugó en B y cero si jugó fuera. Se actualiza $b_e$ en las aristas libres de B registradas antes del ciclo y sólo en ellas. Las reservas en B reducen la suma y las demás no la modifican. Esto prueba (1) en cada prefijo tras el ciclo y durante los trámites.

Con $|I|\le N x^{-1-\tau}$ y la cota (6) de reloj para parejas resulta
$$
                    S+(T/N) I\le (1+O(x^{-4}))T,\qquad S\le 2T .          \tag{2}
$$
En efecto al sumar $S_e$ se obtiene $a S$ y $\mu_2=aT/N$. No se requiere que la suma sin I esté próxima a N con error relativo $o(x^{-3})$.

## Crecimiento

Si la respuesta no es neutra, la comparación de las dos cargas en el máximo da pérdida a lo sumo $x^{O(1)}$ en V. Para u o v exterior falta el término doble de P y R. El de W sigue ayudando y en la cuenta I no hay términos dobles.

Si la respuesta es neutra, la ganancia antes de actualizar T y los multiplicadores es al menos $\sum_{e\in F}P_e/M$ por comparación con el promedio en las aristas libres F del núcleo antes del ciclo. La actualización aporta (8) de reloj, incluso si Bob jugó fuera, pues en ese caso no hay que sustituir valores de términos de P por los previos a la azul. La cuenta $(T/N)I$ gana además $g(T/N)I$ con el I posterior al ciclo, que es mayor o igual que el anterior cuando la roja fue neutra. Así V crece por el factor $1+g$ salvo el mismo error de reloj. No se ha supuesto que el promedio de cargas de P sea comparable a $gT$.

La apertura en una activa exterior cuesta a lo sumo $T_0/N+\lambda W_0$. El coste por reserva no cambia. Con (2) en lugar del límite superior antiguo se aplica la inducción de exposición §2. En cada prefijo al acabar el ciclo o durante sus trámites se tiene
$$
           V\ge (1-o(x^{-6}))T,\qquad W\le n^{-0.65+o(1)},\qquad
           J\le n^{1.35+o(1)} .                                          \tag{3}
$$
En particular la tramitación está justificada y $R\le2T$.

## Momentos en el cambio

De (2) y (3) se obtiene $S/T=1+O(x^{-1-\tau}+x^{-4})$ y
$$
               \sum_e|S_e-\mu_2r_e b_e|=O(x^{-4})aT.                     \tag{4}
$$
En efecto el exceso positivo se acota por (6) de reloj y (1). La suma con signo es $aS-\mu_2\sum r_e b_e\ge a(S+TI/N-T)\ge -o(x^{-6})aT$. Para las cotas sin $b_e$, la pérdida relativa sigue siendo $O(x^{-1.9})$. Elegir $0<\xi<\min(\tau,0.8)$.

La discrepancia inferior en todo interior o corte de B sigue siendo $-O(n^{3/2})$, pues R usa únicamente el núcleo y las aristas reservadas son a lo sumo $2J$. En el balance global y en cada conjunto histórico $F_t$, la suma de $r_e$ difiere de la cantidad inicial de aristas correspondiente a lo sumo por
$$
                 O(1+L+J+N x^{-1-\tau})=O(N x^{-1-\xi}).
$$
Basta contar las jugadas grandes exteriores desde el registro. Por tanto en (11) de reloj y su versión ponderada el error bilateral se puede tomar $O(N x^{-1-\xi})$. La cota unilateral inferior conserva el error menor.

Al dividir (4) por S y reemplazar T por S en el término principal sin $b_e$ se obtiene error relativo $O(x^{-1-\xi})$. La suma de errores de vértices tras normalizar es así $O(k x^{-1-\xi})=o(1)$. Esto conserva (13), (14) y (15) de reloj con las mismas potencias de error de esas tres fórmulas. En (14) la cota de ternas tiene ahora el factor adicional $T/S=1+O(x^{-1-\xi})$. En (15) el balance histórico pierde a lo sumo $O(x^{-1-\xi+0.060})$ en la proporción al pasar de N a $M_t$.

Para (16) usar primero (4) con $b_e$ y **sin cambiar T por S**. El error absoluto después de dividir por S es $O(a x^{-4})=o(1)$. Dentro de H, $\mu_2|H|^2/S=O(1)$, luego se pueden quitar $b_e$ con error $o(1)$ y usar $T/S=1+o(1)$ en el principal. La discrepancia inferior con error $O(n^{3/2})$ da la cota inferior de $F_2$. La superior $F_2=O(1)$ se obtiene de $r_e\le2$. Nada más cambia en la prueba de los momentos.

Usar los centros que aún conservan sin activar todas sus aristas hacia B. Son $(1-o(1))h$. Para sus conjuntos de vecinos prohibidos cuentan sólo las jugadas rojas grandes neutras y las reservas anteriores. El gasto conjunto es a lo sumo $L+1+2J$. Quedan por tanto suficientes centros para [exposición §3](exposicion.md#3-segundo-tramo). Al cambiar se desecha la cuenta I, que ya no se necesita, y se reanuda W sobre todas las aristas grandes libres. El segundo tramo prueba el resultado.

## Límite

Se puede concentrar E en vecindarios pequeños elegidos adaptativamente. Ni el control de grados ni la exposición exigida impiden una roja q que pase por un solo centro. El argumento tampoco exige que E abarque las jugadas exteriores de Alice en reservas, que se han tratado siempre por separado.
