# Toda roja que supere a la construcción azul necesita una exposición exterior temprana

29 de diciembre de 2026 UTC. Candidata auxiliar de IA para [Erdős 778 (i)](https://erdosproblemaday.com/problem/778). Se presuponen las demostraciones de [reloj](reloj.md) y [cascada](cascada.md), con los cambios especificados aquí. [Lectura adversarial de IA](../review-778-22.md). Sin revisión humana o formal.

## Afirmación

En las hipótesis de reloj añadir $A_s\le n^2$. Fijar su núcleo B y llamar exterior a toda arista que no esté dentro de B. Usar el tablero grande y las parejas reservadas de cascada. Con $q=s+1$, Bob puede conseguir simultáneamente

* una clique azul de tamaño s,
* que **cada clique roja de tamaño q contenga más de $d=\lfloor 0.01\log_2 n\rfloor$ aristas exteriores tomadas por Alice en grande durante la primera etapa**.

La primera etapa termina tras una roja grande al cumplirse (2) de reloj, midiendo M después de tramitar las reservas de la última roja, contando únicamente ciclos grandes y considerando que las aristas reservadas dejan de estar libres. La apertura roja grande cuenta para la exposición y no para los aumentos. En total hay a lo sumo $1+L$ jugadas rojas grandes exteriores en esa etapa. La conclusión, por ejemplo, excluye toda roja q interior y obliga a que cada roja de tamaño $t\ge q$ tenga más de $d\binom t2/\binom q2$ aristas exteriores tempranas por promedio.

## 1. Cambios en la defensa

Se ignora para la defensa una clique de tamaño q si antes de entrar en el historial pasa de d jugadas rojas grandes exteriores tempranas. Si ya entró se mantiene todo el protocolo sin cambiar nada. Las jugadas rojas reales, incluyendo las ignoradas en el cálculo de pesos, sí quitan aristas libres. El registro de entradas se efectúa después de comprobar qué cliques se ignoran. Las condiciones de intersección y el procedimiento de asignación de [cascada §§1–3](cascada.md#1-reservas-y-entradas) siguen siendo suficientes, pues el argumento sobre una primera violación sólo usa miembros que entraron. Toda clique que nunca es ignorada acaba descartada si la tramitación se completa.

Llamar W al potencial rojo R de cascada, con coste por descripción multiplicado inicialmente por
$$
                         2^{(1+3j)d}
$$
para un árbol con j bloques además de la raíz. Durante la primera etapa no se actualizan los términos en aristas exteriores. Después se usan todas las aristas grandes libres como allí. Si un miembro vigilado se ignora antes de entrar, se puede congelar para siempre el término entero sin cambiar su valor. Esa descripción no se podrá realizar. En una descripción realizada hay a lo sumo $1+3j$ miembros vigilados, cada uno con a lo sumo d jugadas de las omitidas hasta entrar. Aunque haya más jugadas exteriores en ese miembro después, cada duplicación omitida que hubiese correspondido al término se carga a uno que aún exigía la arista. El sobrecoste inicial cubre todas. Así $W_{\rm malas}<1$ basta, y el número J de reservas ya hechas es a lo sumo $W_{\rm todas}\le n^2 W$ mientras sea válido el historial. Los términos realizados mantienen su valor.

Se tiene
$$
                   W_0\le n^{-0.99+o(1)}.
$$
En efecto $A_q=O(nx)$, con $x=\log n$. El coste de la raíz es a lo sumo $n^{1.01+o(1)}$. Por las cuentas de [cascada §5](cascada.md#5-masa-inicial-roja), incluyendo las constantes de árbol, el bloque ordinario cuesta $n^{-1+0.03+o(1)}$ y cada bloque con $d_i=1,2,3$ cuesta $n^{-d_i+0.03+o(1)}$. Con coeficiente $n^{-2}$ se obtiene la cota afirmada para todas. Las malas de muchos bloques son despreciables por la razón geométrica y el umbral $\lfloor q/100\rfloor$. Para las restantes malas multiplicar los costes de cada bloque por $n^{0.95 d_i}$. Siguen siendo $o(1)$ y al deshacer el cambio se gana $n^{-2.85}$, suficiente.

## 2. Primer tramo

Usar $P,R,T$ de reloj, donde R es la discrepancia, y elegir dentro del núcleo una arista grande libre que maximice
$$
               P_u+R_u+\lambda W_u,\qquad \lambda=n^{3.65}.
$$
Los subíndices en W restringen a términos aún activos y que exigen la arista. Tomar $V=P-R-\lambda W$. Toda reserva en el núcleo se considera roja en P y **neutra** en R, sin factor de actualización en este último. Aplicar la actualización (3) de reloj, si corresponde, y su recorte tras la respuesta roja antes de cargar las reservas nuevas. Los trámites de entradas pendientes siguen antes de otra jugada grande. Volver a recortar al quitar cada arista reservada.

En ciclos grandes internos la pérdida en V sigue siendo $x^{O(1)}$ porque $\lambda W_{uv}\ge0$. En ciclo de aumento la roja grande exterior no eleva W. La cota por promedio de reloj §4 sigue válida ya que $W_u\ge0$. La actualización de los multiplicadores no afecta W. Como R y W son no negativos, se obtiene el mismo incremento de al menos $gV-O(x^{O(1)}/n)$ antes de pagos de reservas. En la apertura se añaden a la pérdida anterior a lo sumo $\lambda W_0$ y el valor inicial de V ya incluye $-\lambda W_0$.

El coste en V de una reserva es a lo sumo $n^{1.1}$ por las cargas simples de reloj §4, pues ni R ni W cambian y se retiran a lo sumo dos aristas. Esas cotas sólo usan el recorte y (6) de reloj. En particular no exigen aún ninguna cota inferior positiva para V. Para justificar simultáneamente las demás cotas procedemos por prefijos mientras $J\le n^{1.4}$. Los balances para $\sum r_e$ y $\sum_{e\in F_t}r_e$ de reloj §3 tienen ahora un error adicional $O(J)$, despreciable en (7) por $J/N\le n^{-0.6+o(1)}$. Se usan sólo estados entre ciclos completos o durante sus trámites. El error en discrepancia al pasar del cálculo neutro al color rojo de esas aristas es $O(J)=o(n^{3/2})$. Se mantienen (7), la cota superior para S y las estimaciones de error de las actualizaciones.

En consecuencia, tras cada recorte y en cada trámite, dividiendo por el T vigente al efectuar cada pago,
$$
 \frac VT\ge 1-o(x^{-6})-\frac{2\lambda W_0+n^{1.1}J}{T_0}
          =1-o(x^{-6}).
$$
En efecto las pérdidas de ciclos y apertura no rojas de reloj son ya $o(x^{-6})$ tras la normalización. De $P\le S\le2T$ se sigue $W\le 2T/\lambda\le n^{-0.65+o(1)}$. Esto excluye una primera entrada mala. Antes de una reserva más la entrada que la paga ya está hecha, por lo que incluso contándola el número es a lo sumo $n^2W\le n^{1.35+o(1)}$. Queda cerrada la inducción. Antes de alcanzar el cambio hay más de $Nx^{-0.060}$ aristas grandes libres en B, así que ningún ciclo queda incompleto.

Las estimaciones (10)–(16) de reloj se aplican sin otra variación, por los balances y el error de discrepancia indicados. Para cada centro incluir en $H_v$ tanto las rojas grandes anteriores como las aristas entre el centro y B pertenecientes a cualquier reserva anterior, incluso jugada. La suma de los tamaños es a lo sumo $1+L+2J$, con $J=o(L)$. Se conserva una proporción positiva de centros adecuados y todos los radios exigidos son grandes libres.

## 3. Segundo tramo

En el potencial Q de reloj añadir otra penalización por cada pareja no ordenada de candidatas distintas que comparten al menos una arista, igual a $\nu=n^{-0.1}$ veces el producto de sus coeficientes por el peso de la unión. Denotar por $Q'$ el resultado. Si H es la suma simple al cambio, $H\gg h2^{-k}T$, esa pérdida adicional es $o(H)$. En efecto las parejas con al menos dos aristas compartidas ya se estimaron en reloj. Con una sola arista común la unión cuesta como máximo dos veces el producto de los pesos simples y la suma se acota por $O(\nu\sum_e H_e^2)$, donde $H_e$ cuenta las candidatas por e aun si e ya es azul. Se tiene
$$
                 \max H_e\le x^{O(1)},\qquad \sum H_e=\binom s2 H.
$$
Para una arista interna usar $h2^{-k}S_e$ y (6) de reloj. Para una exterior usar $2^{-k}S_u^*$ en el extremo interior u y $S_u^*\le b\max_e S_e/(k-1)$.

En todo estado posterior $Q'_{uv}\le1/4$, $Q'_u\le2/\nu$ y $Q'\le2\binom n2/\nu$ por [cascada §6](cascada.md#6-selección-azul-y-acoplamiento). La prueba allí es válida con los coeficientes entre cero y uno, pues el peso individual con coeficiente sigue siendo a lo sumo uno y el coste por unión lleva el producto de ambos coeficientes.

Elegir en todo el tablero grande maximizando $Q'_u+\lambda' W_u$ con $\lambda'=n^{2.25}$. En $Q'-\lambda'W$ se pierde a lo sumo $1/4$ por ciclo, $4/\nu$ por reserva y $2/\nu$ por la posible última azul grande sin respuesta. El coste inicial $\lambda'W$ al cambiar es $\le n^{1.60+o(1)}=o(H)$. El coste por ciclos es $o(H)$ según las dos posibilidades de parada de reloj §7. Las reservas se pagan al volver a sumar $\lambda'n^{-2}W_{\rm todas}$, pues $\lambda'n^{-2}>4/\nu$. Así durante todo el tramo $Q'-\lambda' W_{\rm malas}>0$ después de cada ciclo o trámite. Al comprobar entradas no se usa ninguna entrada futura para pagar reservas anteriores. Puesto que $Q'\le 2\binom n2/\nu=o(\lambda')$, se excluye toda primera violación. Con $Q'>0$ al cierre hay una clique azul y queda probada la afirmación.

## Obstáculo

En esta reducción una sola estrella de radios rojos tempranos puede superar d. Las aristas de una clique con un único centro ya pueden alcanzar $s>d$. Elevar el coste inicial para cubrir todas ellas sin cambiar el resto de la prueba agota el margen de potencias. Un cambio de enfoque consiste en buscar certificados de alta exposición que se puedan cobrar una sola vez por familia de cliques, con independencia de la cantidad de extensiones interiores.
