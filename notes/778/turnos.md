# Asignaciones durante la partida y certificados de exposiciones anteriores

29 de diciembre de 2026 UTC. Resultado parcial de IA para [Erdős 778 (i)](https://erdosproblemaday.com/problem/778). Con [dictamen adversarial de IA](../review-778-30.md). Se usa el control de [huecos](huecos.md) en un tablero auxiliar, sin trasladar las respuestas de una partida a otra.

## Resultado

Mantener (1) de [huecos](huecos.md), y sus parámetros $x=\log n$, t y $D=\lfloor(\varepsilon/4)\log_2 x\rfloor$. Fijar el entero par $d=1000t$. Bob puede asegurar que se necesitan $\Omega_\varepsilon(n^2/x^2)$ aristas para tocar todas sus cliques azules de tamaño k, y a la vez lo siguiente.

Bob va señalando durante la partida parejas de aristas todavía libres. Son disjuntas y al final cada una contiene azul. Cada señalamiento tiene una destinataria de tamaño q que contiene las dos aristas y aún no contenía una pareja completa. Si una clique U de tamaño q termina roja, se cumple una de dos condiciones.

* Cuando adquirió su arista roja número $\binom q2-D$ **en el tablero grande** ya tenía al menos $D-d$ aristas señaladas anteriormente, de parejas distintas.
* No llegó a ese número de aristas rojas grandes. En ese caso terminó con más de D aristas de parejas distintas.

El tablero grande omite todas las jugadas en parejas señaladas, como se precisa abajo.

Además hay un certificado recursivo para cada colección no vacía de estas cliques rojas finales. Asignarles pesos no negativos de suma b tales que para toda arista del tablero las cliques que la contienen tengan peso total a lo sumo uno. Por ejemplo, se puede tomar una sola roja de peso uno o una familia disjunta en aristas. Hay al menos $c_\varepsilon bD$ señalamientos de clases distintas entre sí, alcanzables retrocediendo desde la colección por la siguiente regla.

* Desde una roja final se puede retroceder a cualquier señalamiento que tenga una arista en ella y que sea anterior a su entrada en el historial, o a cualquiera que tenga una arista en ella si no entró.
* Desde un señalamiento se puede retroceder a cualquiera anterior que tenga una arista en su destinataria.

Las destinatarias de esos $c_\varepsilon bD$ señalamientos tenían ya **todas salvo $O_\varepsilon(1)$ aristas rojas** cuando recibieron su pareja. Por tanto contienen subcliques rojas de tamaño $q-O_\varepsilon(1)$ en ese instante. No se asegura que cada una sea vecina directa de una de las rojas de la colección, ni que la lista de tales rojas sea necesariamente vacía.

## 1. Tablero grande e historial

Las parejas se excluyen permanentemente del tablero grande al señalarlas. Si Alice abre una, Bob contesta en la otra arista. Mientras quede tablero grande, estas dos jugadas se suprimen del registro de jugadas grandes. Si se agota el tablero grande sin que queden más que parejas, Bob contesta en toda pareja intacta que abra Alice y puede jugar en cualquiera si no hay una respuesta obligatoria. Esto deja azul en cada pareja.

En el **historial virtual** de las cliques de tamaño q contar sólo aristas rojas y azules grandes. Las aristas de parejas, incluso las ya jugadas físicamente, siguen virtualmente libres. Cuando una clique llega a D aristas virtualmente libres sin azul grande entra en el historial y permanece en él para siempre. Por tanto, los únicos instantes de entrada son las jugadas rojas grandes, y durante una tanda de señalamientos no hay entradas.

Descartar para las asignaciones futuras a toda clique que contenga una azul grande o una pareja completa. Para las demás, la **disponibilidad** es el número de aristas libres de la clique en el tablero grande, es decir, sin incluir las señaladas. En el instante de entrada, si la disponibilidad es menor que d, declarar a la clique exceptuada. Si no está descartada y su disponibilidad es al menos d, declararla protegida. El estado de exceptuada no requiere tratamiento posterior. Las protegidas se mantienen como tales hasta descartarlas.

## 2. Tandas de asignaciones

Supóngase comprendido el historial virtual en las condiciones estructurales de [huecos, §1](huecos.md#1-clases-y-popularidad). Se mantendrá que después de cada tanda toda protegida no descartada tiene disponibilidad **mayor** que d. Por tanto justo después de una jugada roja grande y la inscripción de sus nuevas entradas, toda protegida no descartada tiene disponibilidad al menos d. Las jugadas azules grandes sólo afectan la disponibilidad de las cliques que descartan.

En ese momento, **antes** de hacer nuevos señalamientos, calcular un sistema provisional de parejas en el tablero grande que cubra a todas esas protegidas. Para ello basta el argumento determinista de [huecos, §1](huecos.md#1-clases-y-popularidad), sustituyendo $D/2$ por d como mínimo de opciones admisibles por miembro y pidiendo una sola pareja completa por entrada. En efecto, una arista disponible en una entrada ahora lo está en cualquier otra que la contenga. En cada bloque especial bastan hasta 21 elecciones evitando a lo sumo 56 aristas de otros especiales, y $d-56-42\ge2$. En b bloques ordinarios la unión de las listas restantes tiene cardinal al menos $b(d-66)/(t-1)\ge2b$, suficiente para dos copias en Hall.

Si hay una protegida no descartada de disponibilidad a lo sumo d, elegir una y señalar permanentemente una pareja provisional que la cubra. Queda descartada. Las demás protegidas que no se descarten siguen conteniendo una pareja provisional completa no señalada. En efecto todas las parejas provisionales son disjuntas y cualquier protegida que pierda una de sus parejas completas por un señalamiento de la misma queda descartada. Repetir con el mismo sistema provisional hasta que no quede ninguna con disponibilidad a lo sumo d. Desechar las propuestas no utilizadas. Cada paso elimina una protegida y no se producen entradas durante el trámite, de modo que la tanda termina con el invariante anunciado. No se decide irrevocablemente la defensa de las entradas de disponibilidad grande al principio de la tanda.

Al agotarse el tablero grande no queda ninguna protegida sin descartar. Si una clique termina roja, todas sus aristas son rojas grandes o pertenecen a parejas. Si tiene menos de $\binom q2-D$ rojas grandes, **no llegó a entrar** en el historial. En ese caso tiene más de D aristas señaladas, siempre de parejas distintas. Si entró, tuvo que ser exceptuada y al entrar contaba más de $D-d$ aristas de parejas anteriores. Como nunca contuvo una pareja completa, esas aristas son de parejas distintas.

## 3. Mantenimiento de los potenciales

Usar R de [huecos, §§2–3](huecos.md#2-testigos-y-costes-locales) sin modificarlo en las jugadas de parejas ni al señalarlas. Añadir un término detenido por cada posible entrada para llevar la cuenta de señalamientos. Sea J la suma de estos últimos, cada uno inicializado en $2^{D-\binom q2}$ y actualizado sólo por jugadas grandes hasta la entrada. Cada entrada producida contribuye uno para siempre. Así, para el número B de señalamientos ya hechos, $B\le J$ en todo instante por la distinción de las destinatarias. Escribir
$$
 W=R+n^{-2}J,\qquad W_0\le n^{-1+o(1)}+2^D A_q/n^2=o(x^{-2}).
$$
En P, con los parámetros $N,T,L$ de [transversal](transversal.md#potencial-azul), anular las cliques que contengan una arista señalada en el momento del señalamiento. Tomar $\lambda=16NL$ y maximizar $P_u+\lambda W_u$ en cada turno grande de Bob. Las jugadas suprimidas no tocan los potenciales. Por [transversal, juego](transversal.md#juego-y-transversal-final), cada ciclo grande cuesta a lo sumo $1/4$ en $P-\lambda W$, cada arista señalada cuesta a lo sumo L en P y nada en W, y la apertura y posible cierre cuestan a lo sumo $2L+\lambda W_0$. Así después de cada roja grande, en sus trámites y al terminar
$$
 P-\lambda R\ge P_0-2\lambda W_0-2L-n^2/16+(\lambda n^{-2}J-2LB)
              \ge (1-o(1))T-n^2/16.
$$
Se usó $\lambda n^{-2}\ge2L$ y $NL=O(Tx^2)$. El lado derecho es positivo con margen de orden T, lo que da $R<1$ por la cota $P\le NL$. En las azules grandes R no aumenta. La cuenta de J hasta cada señalamiento sólo depende de los anteriores y de la entrada ya producida. Esto legitima la aplicación de §2 por inducción. Al final se usa el mismo argumento de borrado de una transversal de [transversal](transversal.md).

## 4. Prueba del certificado

Fijar las rojas finales con pesos como en el enunciado. Tomar la colección $\mathcal B$ de todos los señalamientos alcanzables por los retrocesos indicados y poner $m=|\mathcal B|$. Desde las raíces hay al menos $(D-d)b$ retrocesos ponderados. Cada señalamiento tiene dos aristas y cada una pertenece a rojas de peso total a lo sumo uno. Luego
$$
                       m\ge (D-d)b/2 .                                  \tag{2}
$$
Las raíces que no entraron no disponen de la estructura de [huecos](huecos.md). Desde ahora sólo se usa esa estructura en las destinatarias de los m señalamientos, que sí entraron.

En una misma clase final del historial hay a lo sumo 21 destinatarias. Como en [cascada, §2](cascada.md#2-estructura-y-elección-de-la-siguiente-pareja), cada destinataria posterior a la primera debe omitir al menos un extremo de la pareja señalada en la primera, pues de lo contrario ya se habría descartado. Agrupar las posteriores por uno de esos extremos omitidos e iterar. Los miembros omiten a lo sumo dos vértices del bloque final, y el siguiente extremo elegido es siempre distinto de los ya omitidos, de modo que hay como máximo $1+4+4^2$ elecciones en la clase. Se aplica también cuando algunas entradas estaban todavía en clases distintas en el momento de la elección.

Para cada $i\in\mathcal B$ llamar $s_i$ al número de aristas ya señaladas antes de i que contiene su destinataria. Todas corresponden a señalamientos de $\mathcal B$, por cierre bajo retrocesos. Son distintas y las parejas están disjuntas en el tablero. En las clases finales de las destinatarias consideradas, contar incidencias de los bloques con las a lo sumo $2m$ aristas de los señalamientos. Las aristas no populares tienen cada una a lo sumo $t-1$ incidencias. Las populares con sólo una incidencia en esos bloques se pueden incluir en la misma cota. Las populares con al menos dos suman a lo sumo $10m$ incidencias por [huecos, §1](huecos.md#1-clases-y-popularidad), incluso si tienen además muchas incidencias fuera. Se deduce
$$
                   \sum_{i\in\mathcal B}s_i
                       \le 21(2(t-1)+10)m=:K_t m.                     \tag{3}
$$
Se pueden contar aristas de la propia pareja o de parejas posteriores en el lado derecho aunque no se necesiten en el izquierdo.

Al menos $m/2$ de los señalamientos cumplen $s_i\le2K_t$. Al recibir su pareja la destinataria tenía disponibilidad a lo sumo d y no contenía azul grande. Por tanto al menos $\binom q2-d-2K_t$ de sus aristas eran rojas grandes. Eliminar un extremo de cada arista que falta deja una subclique roja de tamaño al menos $q-d-2K_t$. Se pueden tomar al menos $m/42$ de tales destinatarias de clases distintas, lo cual por (2) prueba la conclusión con $c_\varepsilon=1/168$ para D suficientemente grande. El umbral de n para ello sí depende de $\varepsilon$.

Una lectura equivalente es que cada roja final exige muchas parejas de testigos de entrada anteriores o termina con más de D aristas ya señaladas. La escasez de incidencias populares proporciona muchos testigos de gran densidad roja en el conjunto alcanzable. No prohíbe que una raíz aislada recoja una arista de cada uno de muchos señalamientos anteriores.
