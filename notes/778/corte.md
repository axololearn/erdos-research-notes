# Ataques necesarios en casi cada vértice de un corte prescrito

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 778 (i)](https://erdosproblemaday.com/problem/778). Se acoplan [el potencial de bases](centro.md) y [las reservas en cascada](cascada.md). A diferencia del intento con un centro, aquí se sostiene la defensa roja durante toda la partida y los centros sobre los que se intentará completar la clique se eligen tras observar las primeras jugadas de ambos colores. [Lectura adversarial de IA](../review-778-20.md), sin revisión humana ni formalización.

## Enunciado

Alice toma una arista roja y Bob una azul, por turnos y empezando Alice, en el grafo completo de orden n. Usar $x=\log n$, $A_j=\binom nj 2^{-\binom j2}$ y
$$
                   f(n)=2\log_2 n-2\log_2\log_2 n+2\log_2\mathrm e-3.
$$
Tomar constantes $a>0$, $0<c<1$ y enteros s en una sucesión con $|s-f(n)|\le2$,
$$
               A_s\le n^2,\qquad
               \liminf_{n\to\infty} A_s s/n^2 > \frac{e^a}{8(1-c)}.          \tag{1}
$$
Sea U cualquier conjunto fijado antes de jugar de $h=\lfloor an/s\rfloor$ vértices y B el resto, de tamaño b. Para n suficientemente grande, Bob puede garantizar simultáneamente lo siguiente.

* Toda clique roja tiene a lo sumo s vértices.
* Hay una clique azul de $s-1$ vértices en B.
* O bien hay una clique azul de tamaño s con un solo vértice de U, o bien, **en todos los vértices de U salvo menos de $\lceil x^8\rceil$**, Alice ha tomado al menos $cn/s$ aristas hacia B en la primera etapa descrita abajo. Esta etapa termina al agotarse las aristas libres no reservadas de B, completando el ciclo en curso.

En particular, para ganar estrictamente frente a esta estrategia Alice tiene que dedicar al corte al menos $(ac-o(1))n^2/s^2$ jugadas rojas antes del cambio de etapa. El gasto es posible. En este rango la pregunta general sigue abierta.

## 1. Recursos de la defensa roja

Se usan **sin cambios** el tablero grande, las parejas reservadas, la regla de entradas y el potencial rojo
$$
                         R=R_{\rm malas}+n^{-2}R_{\rm todas}
$$
de [cascada, secciones 1 a 5](cascada.md#1-reservas-y-entradas), para tamaño objetivo $q=s+1$ en todo el grafo. Se aplican las estimaciones allí probadas con $k=s$ en los conteos rojos. En efecto
$$
                  A_q=A_s(n-s)2^{-s}/(s+1)=O(nx),
$$
pues $2^s\asymp n^2/x^2$. Las hipótesis rojas de la sección 5 se cumplen. Precisamos el error de esa cuenta. Las descripciones con al menos $\lfloor q/100\rfloor$ bloques cuestan $O(A_q e^{-400\lfloor q/100\rfloor})$ sin coeficiente. Las demás malas cuestan $O(A_q n^{-3+o(1)})$ por la suma con el factor $n^{(1-\eta_n)d_i}$ de esa sección, conservando $A_q$ en la raíz en lugar de mayorarlo por $n^2$. Las descripciones con coeficiente $n^{-2}$ cuestan $O(A_q/n^2)$. Por ello
$$
                               R_0=O(x/n).                                \tag{2}
$$

Recordemos los hechos necesarios. Al tomar una arista u azul grande desaparecen los términos rojos que aún la exigen y al tomar v roja grande se duplican los que aún la exigen. Las entradas y las asignaciones no cambian el valor de R. En los turnos de una pareja reservada se responde en la misma pareja y no se actualiza ninguno de los potenciales. Se aplica la regla de cierre de parejas de cascada si se agota el tablero grande. Cada asignación de pareja ya cobrada por una entrada distinta aporta al menos una unidad a $R_{\rm todas}$ mientras se haya conservado la estructura del historial. Así la cantidad J de asignaciones satisface $J\le R_{\rm todas}$. La inducción de [cascada, sección 6](cascada.md#6-selección-azul-y-acoplamiento) sólo requiere mantener $R_{\rm malas}<1$ antes de cada nueva entrada, pues el testigo de una primera violación pesaría al menos uno en esa parte. Esto garantiza que la tramitación es posible y excluye las cliques rojas de tamaño q.

## 2. Primera etapa y estimaciones para las bases

Poner $k=s-1$. Las bases son las cliques de tamaño k en B. Su masa inicial antes de la selección es
$$
 T_* =\binom bk2^{-\binom k2}
      = (e^{-a}+o(1)) A_s s2^k/n .
$$
Aquí $\binom bk/\binom{n-1}k=\exp(-kh/n+o(1))=e^{-a}+o(1)$ al expandir el producto de k cocientes. Fijar dos constantes $\tau,\xi$ con
$$
 \frac{1}{8(1-c)}<\tau<e^{-a}\liminf A_s s/n^2,
 \qquad \xi>0,\qquad (1-(1+\xi)c)\tau>1/8.                                \tag{3}
$$
Usar $T=\tau n2^k\le T_*$, $L=(1+\xi)Tk/b$ y $d=\lceil3\log x/\log(1+\xi)\rceil$.

En la primera etapa el potencial azul P será $h2^{-k}$ veces el potencial (1) de [centro](centro.md#preparación-de-las-bases) en B con estos T,L,d. Se consideran rojas también las aristas reservadas. Para facilitar la comprobación, antes del factor $h2^{-k}$ se suman los pesos de las bases, se restan los pesos de las uniones de parejas distintas no ordenadas con coeficiente
$$
       (2\mathbf1_{l\ge2}+x^{-3}\mathbf1_{l\ge1})2^{-k+l}
                       +x^{-10}\mathbf1_{l\ge3}+n^{-3/2}\mathbf1_{l\ge2},
$$
donde l cuenta los vértices comunes, y se restan con coeficiente $2/L^{d-1}$ los pesos de las uniones de d-tuplas ordenadas cuyas bases se cortan dos a dos exactamente en un mismo vértice. Un peso es cero si hay arista roja o reservada, y $2^{-j}$ si quedan j aristas libres en otro caso.

Por promedio hay una lista de bases con
$$
                          P_0\ge (1-o(1))\tau h n .                        \tag{4}
$$
En efecto, la selección independiente con probabilidad $T/T_*$ da esperanza T para la suma simple antes de escalar. Las cuentas de parejas de centro siguen dando $o(T)$ de pérdida pues $b\sim n$, $k=2\log_2 n-2\log_2\log_2 n+O(1)$ y $T\asymp n^3/x^2$. El coste esperado de las tuplas es a lo sumo $2b L(1+\xi)^{-d}=o(T)$ por disyunción de aristas.

Un subíndice restringe un potencial con sus signos a los términos que exigen la arista o aristas indicadas. Para u,v libres distintas se tiene
$$
       P_u\le 2h2^{-k} n^{3/2},\qquad P_{uv}\le 2h2^{-k} x^{10},
       \qquad P\le 2h2^{-k}n^{3/2}\binom b2.                               \tag{5}
$$
Son las cargas de centro. Para el total asignar cada base a una arista suya y aplicar la primera estimación en cada sublista usando sólo las penalizaciones internas. No se cobra dos veces ningún término. Vale incluso después de jugar las aristas.

Retirar de la lista todas las bases por un mismo vértice de B pierde a lo sumo L antes de escalar. En efecto, si la suma t de los pesos de esas bases supera L y la penalización por parejas que comparten una arista no llega a t, dos bases muestreadas por sus pesos coinciden o comparten alguna arista con probabilidad a lo sumo $(1+2n^{3/2})/t$. Por $L\asymp n^2/x$ y $d=O(\log x)$, con probabilidad al menos $1/2$ las d muestras forman una de las tuplas cobradas. Su penalización total es al menos $t^d/L^{d-1}\ge t$. La cota sigue siendo válida en cualquier lista restante.

## 3. Cambio y segunda etapa

La primera etapa acaba al quedar el núcleo B sin aristas libres grandes. Si ello sucede con una jugada azul, concluir el ciclo con la siguiente roja grande si existe. Después de cada roja grande se terminan primero las entradas y reservas. Si el tablero grande se agota con una última azul sin respuesta, tratar esa azul como roja para el cálculo de P, con la pérdida admitida en (5). Este sacrificio se aplica sólo cuando ya no quedan jugadas grandes. Al cambiar, P se calcula en un núcleo sin aristas libres grandes. En el apartado 4 se probará que P sigue positivo. Queda por ello alguna base realmente azul.

Para cada $v\in U$ contar las aristas rojas grandes de v a B hasta este momento. Escoger los $m=\lceil x^8\rceil$ vértices con los menores conteos, con desempate arbitrario. Si alguno de ellos llega a $cn/s$ se habrá logrado la alternativa de gasto. La estrategia siguiente se aplica aun en ese caso.

Para cada v elegido, retirar de la lista las bases que toquen el extremo en B de una arista roja grande o ya reservada desde v. Se incluyen como reservadas las aristas de todas las asignaciones anteriores, incluso las que ya se hayan jugado. Conservar sólo las bases azules según el cálculo de la primera etapa. Las bases de peso cero no aportaban nada ni a las uniones. Para la lista resultante usar un potencial $P_v'$ de las estrellas de [centro](centro.md#etapa-de-la-estrella). Cada base exige ahora las k aristas desde v a sus vértices. Se suman los pesos simples y se restan los de las parejas con coeficiente $2\mathbf1_{l\ge2}+x^{-3}\mathbf1_{l\ge1}$. Poner
$$
                             P'=\frac hm\sum_v P_v' .
$$
Al principio tratar como libres incluso las aristas azules grandes de esas estrellas. Una unión de dos bases pide $2k-l$ aristas, por lo que su penalización coincide con la de la primera etapa correspondiente multiplicada por $2^{-k}$, salvo términos adicionales que sólo se restaban antes. Para las azules grandes previas, decidir ahora en el cálculo si se admiten como azules o se tratan como rojas. Existe una decisión que no baja el P' inicial, pues si se elige independientemente con probabilidad $1/2$, cada peso tiene esperanza igual a su valor inicial. Una arista ya azul real que se considere roja sólo descarta opciones azules. A partir de aquí las ponderaciones tienen exactamente el mismo mecanismo de duplicación y anulación en las aristas grandes aún libres.

Denotar por I la suma de los m conteos de rojas grandes y por $J_1$ el valor de J al cambiar. Resulta
$$
 P'_{\rm inicio}\ge P-Z-2(h/m)2^{-k}LJ_1,\qquad
                     Z=(h/m)2^{-k}LI .                                     \tag{6}
$$
En efecto cada una de las $J_1$ parejas tenía sólo dos aristas. Se tiene $Z=O(h n x)=O(n^2)$ porque $I\le mb$ y $2^{-k}L=O(x)$.

Las cargas de estrella de centro dan para u,w libres distintas
$$
          P'_u\le 2(h/m)x^3,\quad P'_{uw}\le (h/m)/4,\quad
          P'\le 2h b x^3 .                                                  \tag{7}
$$
Cada arista interviene en una sola de las m estrellas o en ninguna. Para la cota total se asigna cada base a una de sus aristas y se aplica la cota de una carga en cada sublista. La carga doble sólo puede ser positiva si ambas jugadas fueron en la misma estrella elegida. Así, en todos los ciclos de esta etapa, la suma de sus partes positivas cuesta a lo sumo $(h/m)mb/8=hb/8$.

## 4. Contabilidad simultánea

Poner $\lambda=n^3/x^3$. Sea V igual a P en la primera etapa y a $P'+Z$ en la segunda. En cada turno azul grande elegir una arista libre u que maximice $V_u+\lambda R_u$. La constante Z no interviene en ninguna carga. Según (5) y (7), en ambas etapas se tiene uniformemente
$$
       V_u=o(\lambda/n^2),\qquad V\le o(\lambda)
$$
como cotas superiores, sin requerir cotas de sus valores absolutos. En efecto $h2^{-k}=O(x/n)$ y $(h/m)x^3=O(n/x^6)$. También $(h/m)2^{-k}L=O(n/x^8)$. Así el coste en V de todas las reservas incluida la compensación adicional de (6) es a lo sumo $\lambda J/n^2$ en cada prefijo, para n suficientemente grande. Para una pareja se aplican las dos cargas de eliminación sucesivamente. La compensación de (6) sólo se aplica una vez a las anteriores al cambio.

El potencial $V-\lambda R$ pierde en la apertura roja a lo sumo $o(\lambda/n^2)+\lambda R_0$. Cada ciclo azul u y roja w, antes de tramitar las nuevas entradas, produce un cambio
$$
          (V_u+\lambda R_u)-(V_w+\lambda R_w)-V_{uw}+\lambda R_{uw}
                       \ge -V_{uw}.
$$
Se usan los valores anteriores a u y la no negatividad de las cargas rojas. Si hay una última azul grande sin respuesta, eliminarla del cálculo azul a coste $o(\lambda/n^2)$, mientras su juego azul real sólo reduce R. No se emparejan dos jugadas a través del cambio de etapa.

La pérdida total por ciclos en la primera etapa es $O(n^2 h2^{-k}x^{10})=o(h n)$ y en la segunda es a lo sumo $hb/8$ por (7). También $\lambda R_0=O(n^2/x^2)=o(h n)$ por (2). Sumando y usando $J\le R_{\rm todas}$ para pagar las reservas queda
$$
             V-\lambda R_{\rm malas}
             \ge (\tau-o(1))h n-\begin{cases}
                      0&\text{en la primera etapa},\\
                      hb/8&\text{en la segunda}.
                                \end{cases}                               \tag{8}
$$
Esto vale tras la apertura, en cada cierre de ciclo y durante todos sus trámites. La afirmación se encadena como en cascada. Antes de cada nueva entrada sólo se usan las asignaciones ya justificadas, y el coste de una asignación se paga con su entrada anterior. El lado derecho es positivo por (3). Como $V\le o(\lambda)$, ninguna entrada puede ser la primera que viole la estructura. Con ello se garantiza la defensa hasta el final. Antes del cambio, (8) prueba además la positividad del potencial de las bases.

Si los m conteos elegidos fueron todos menores que $cn/s$, entonces
$$
                      Z\le h2^{-k}L cn/s
                               \le ((1+\xi)c+o(1))\tau h n.
$$
Por (3) y (8) queda $P'>0$ al terminar el tablero grande. Una base azul de una de las listas tiene todas sus aristas requeridas realmente azules. Ella y su centro dan la clique de tamaño s, que prueba la disyuntiva. Si en cambio el mayor de los m conteos alcanzó el umbral, sólo los $m-1$ anteriores pueden quedar por debajo de él. En ese caso se conserva igualmente la defensa y la clique en B. $\square$

## Barrera

Se obliga a ocupar una cantidad proporcional a $n^2/s^2$ de aristas del corte, que sólo representa una fracción de orden $1/s$ del propio corte. El gasto se hace antes de acabar el núcleo, pero el argumento no da un rendimiento azul mínimo por cada uno de esos turnos. La desigualdad (8) por sí sola es compatible con que Alice satisfaga la segunda alternativa y obtenga una clique roja de tamaño s.
