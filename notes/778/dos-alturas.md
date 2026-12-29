# Dos umbrales de entrada y tope para las exposiciones a parejas

29 de diciembre de 2026 UTC. Resultado parcial de IA para [Erdős 778 (i)](https://erdosproblemaday.com/problem/778), con [revisión adversarial de IA](../review-778-31.md). Se emplean las parejas provisionales de [turnos](turnos.md) y los árboles de [huecos](huecos.md).

## Resultado

Sea $x=\log n$, $|k-f(n)|\le2$, $q=k+1$ y $\varepsilon>0$ fija. Para n grande y
$$
             A_k\ge(1/16+\varepsilon)n^2,\qquad
             A_q\le n^2/x^{3+\varepsilon}                             \tag{1}
$$
Bob puede garantizar simultáneamente lo siguiente.

* Se necesitan $\Omega_\varepsilon(n^2/x^2)$ aristas para tocar todas las cliques azules k.
* No hay clique roja de tamaño $q+1$.
* En el sistema de parejas que se señala durante la partida, cada clique roja de tamaño q acaba con más de $D-d$ y menos de $H/2$ aristas de parejas distintas, donde
$$
       D=\left\lfloor\frac{\varepsilon}{4}\log_2 x\right\rfloor,\quad
       H=\left\lceil 1000B_\varepsilon x/\log x\right\rceil,\quad d=1000t
$$
con $B_\varepsilon=100(1+1/\varepsilon)$ y t un entero como en [huecos](huecos.md). Vale también el certificado de retrocesos de [turnos](turnos.md#4-prueba-del-certificado), permitiendo que cada destinataria tenga tamaño q o $q+1$.

Además, en cualquier prefijo las cliques de tamaños q y $q+1$ sin azul grande ni pareja completa y con a lo sumo H aristas libres no señaladas contienen menos de $H/2$ aristas de parejas. La cota superior se demuestra sin conocer el tamaño final de la familia de cliques de ese prefijo.

## 1. Historial de dos tamaños

El tablero grande, las respuestas y las disponibilidades son los de [turnos](turnos.md). Contar como virtualmente libres todas las aristas señaladas. Las cliques de tamaño q entran al llegar a D huecos virtuales sin azul grande, y las de tamaño $q+1$ al llegar a H huecos virtuales sin azul grande. Para toda entrada sin pareja completa, proteger si su disponibilidad al entrar es al menos d y exceptuar en otro caso. Las parejas se fijan durante las tandas exactamente como en [turnos, §2](turnos.md#2-tandas-de-asignaciones).

Para esta familia mixta exigir las mismas propiedades estructurales de [huecos, §1](huecos.md#1-clases-y-popularidad). En particular el criterio de pertenencia a la misma clase sigue siendo la intersección en al menos $q-2$ vértices y el bloque de una clase tiene a lo sumo $q+2$ vértices. Todavía basta omitir a lo sumo dos para describir un miembro de una clase y por tanto siguen valiendo las cuentas de 21 señalamientos en cada clase y de 56 aristas al evitar a los demás bloques especiales. La demostración de parejas provisionales usa sólo la disponibilidad en el instante en que se eligen y los soportes de las clases, que no cambian durante la tanda.

Para verificar el coste del control estructural se hacen las siguientes modificaciones a [huecos, §§2–3](huecos.md#2-testigos-y-costes-locales). Cada representante de tamaño $q+1$ aporta un factor $2^H=n^{o(1)}$ en vez de $2^D$ en el término detenido. El tope para representantes de tamaño q se deja en D.

1. Al excluir dos entradas con intersección entre cinco y $q-3$, el coste de la primera es a lo sumo $n^{2+o(1)}$. Para la segunda de tamaño a con l vértices repetidos, el coste es a lo sumo $2^H\binom{q+1}l\binom n{a-l}2^{-\binom a2+\binom l2}$. Si $l\le0.8q$ la misma convexidad lo limita por $n^{-3+o(1)}$. En el otro caso $z=a-l\ge3$, $\binom{q+1}l\le(q+1)^{z+1}$ y se usa el extremo $z=3$ en la cota por convexidad. Así se obtiene de nuevo la transitividad. Si una clase supera $q+2$ vértices, tomar hasta cuatro miembros cuya unión supere ese umbral por primera vez. Los saltos pueden ser ahora de tres vértices y por ello se admiten uniones de tamaños $q+3,q+4,q+5$. Sólo faltan $O(1)$ aristas en su unión y el coste total es $n^{-1+o(1)}$ como cota superior.
2. Cada bloque de tamaño $q+c$ se cubre con $\le1+c$ representantes. El ordinario con $c=0$ necesariamente tiene un solo miembro de tamaño q. En los especiales están permitidos los dos tamaños de miembros. Las elecciones de representantes y las primas por huecos virtuales cuestan $n^{o(1)}$ en las incorporaciones de coste entero positivo. Los soportes cubiertos omiten a lo sumo cinco aristas por el mismo argumento, ya que todo miembro tiene al menos q vértices. Se conservan los límites para vecinos especiales y las incorporaciones de coste positivo.
3. Para cada incorporación ordinaria del árbol con dos vértices repetidos y arista de unión ya fijada vale el coste $O(x^{-1-3\varepsilon/4})$ por (1) y el valor D. La cuenta de árboles con a lo sumo seis nodos de arista con menos de $t-1$ hijos sigue así con margen. En total, el potencial rojo estructural empieza en $\le n^{-1+o(1)}$.

## 2. Tope para los señalamientos en una clique cercana

Añadir testigos de la siguiente situación. Una raíz U de tamaño q o $q+1$ no tiene azul grande ni pareja completa, su disponibilidad es a lo sumo H y contiene $m\ge H/2$ aristas señaladas. Le quedan a lo sumo $m+H$ huecos virtuales. Para cada m entre $\lceil H/2\rceil$ y $\binom{q+1}2$, vigilar U hasta que tenga a lo sumo $m+H$ huecos virtuales sin azul grande, deteniéndola desde el inicio si su presupuesto cubre todo el soporte. Este testigo es independiente de la entrada normal de U y no usa que U pertenezca al historial.

Las m aristas corresponden a señalamientos distintos. Sus destinatarias ya pertenecen al historial. Por las propiedades de §1 y el límite de 21 hay al menos $m/21$ bloques distintos con arista común con U. A lo sumo uno de ellos puede compartir con U más de $0.75q$ vértices porque dos bloques se cortan en a lo sumo ocho. Fijar
$$
              s=\left\lceil B_\varepsilon (m+x)/\log x\right\rceil,
$$
con la constante del enunciado. Para n grande se pueden escoger s bloques de los restantes, pues $s/m\le B_\varepsilon/\log x+2/1000+1/m$ y así $s\le m/21-1$. Para cada uno incluir sus representantes del historial. Vigilar todas las listas **no ordenadas** de s bloques con esas propiedades, sin exigir que realmente sean destinatarias. La raíz cuesta $2^{m+H}A_{|U|}$ sumando sobre U. Como en [huecos, §2](huecos.md#2-testigos-y-costes-locales), iniciar cada término con el inverso de dos elevado al número de aristas de la unión y multiplicar por los factores de los presupuestos. Las detenciones de los representantes son al entrar cada uno en su propio umbral. Si la situación ocurre, el término correspondiente alcanza al menos uno aunque los señalamientos y la detención de U sucedan en instantes diferentes.

**Coste por bloque.** Se puede recorrer la lista en cualquier orden. Sea $a=q+c$ el tamaño del bloque siguiente y l el número de vértices en la unión de los anteriores y U. En el caso $l=2,c=0$ los dos vértices son de U. Sumando las posibilidades para ellos e incluyendo el factor dos de una arista ya utilizada se obtiene
$$
        2^{D+1}\binom{q+1}2\binom n{q-2}2^{-\binom q2}
                       = O(x^{1-3\varepsilon/4}).                     \tag{2}
$$
En los demás casos con $l\le0.8q$ el coste es $\le n^{-1+o(1)}$ por la misma cuenta de huecos, pues $s=O_\varepsilon(x^2/\log x)$ y el número de vértices ya registrados es polinómico en x. Se paga $n^{o(1)}$ por representantes y huecos y se usa $c+l\ge3$.

Si $l>0.8q$, la estimación por $\binom l2$ de las aristas ya contadas podría ser demasiado grande. En cambio sólo hay
$$
                  \binom{\lfloor0.75q\rfloor}2+28s
                         \le(0.75^2+o(1))q^2/2
$$
aristas repetidas, por la intersección del bloque con U y las intersecciones individuales con los demás bloques. Los vértices viejos se eligen de $\exp(O_\varepsilon(q\log x))$ maneras como máximo, y para los nuevos se paga a lo sumo $n^{0.2q+2}$. Frente a ello se ganan al menos $(1-0.75^2-o(1))q^2/2$ aristas nuevas, descontando ya las cinco que puedan faltar en el bloque. Como $q\log 2=2x+O(\log x)$, el coste es $\exp(-\Omega(x^2))$. Todo esto es uniforme para los m considerados.

**Suma.** Después de sumar las posibilidades de l y c se puede usar $x^{1-\varepsilon/2}$ como límite por incorporación para n grande. La suma de las listas no ordenadas se obtiene dividiendo la de las ordenadas por $s!$, ya que los bloques son distintos y las restricciones no dependen del orden. Con $s!\ge(s/\mathrm e)^s$ y $s\gg_\varepsilon x/\log x$, el coste total para m fijo es a lo sumo
$$
    2^{m+H}n^{2+o(1)}
       (\mathrm e x^{1-\varepsilon/2}/s)^s
       \le 2^{m+H}n^{2+o(1)}\exp(-B_\varepsilon \varepsilon (m+x)/3).
$$
Por $H\le2m$ y la elección de $B_\varepsilon$ la suma sobre todos los m es $o(n^{-4})$. La presencia de x además de m en el numerador de s paga el factor $n^{2+o(1)}$ de la raíz incluso en el extremo inferior de m.

## 3. Juego y conclusión

En [turnos, §3](turnos.md#3-mantenimiento-de-los-potenciales) usar R con ambas familias de esta nota y contabilizar en J las entradas de ambos tamaños. Sigue siendo válido $R_0\le n^{-1+o(1)}$ y
$$
         n^{-2}J_0=n^{-2}(2^DA_q+2^H A_{q+1})=o(x^{-2})
$$
por (1) y el cociente de masas vecinas. El argumento de pago no cambia, de modo que se obtiene la transversal azul y se mantiene $R<1$. Primero se aplica el control estructural de §1, que no presupone el tope de §2. Luego, en toda situación de §2, los señalamientos anteriores cumplen el límite de 21 por clase y por tanto existiría el testigo prohibido. Así se obtiene el tope en cada prefijo y también durante el trámite de parejas.

Ninguna clique de tamaño $q+1$ que quede sin azul grande ni pareja completa puede estar exceptuada al entrar, porque en tal caso tendría disponibilidad menor que d y al menos $H-d+1>H/2$ aristas de parejas. Tampoco puede agotar el tablero grande sin entrar y sin ser descartada, pues entonces contendría más de H aristas señaladas y no tendría disponibilidad alguna. Si se protegió, el invariante de disponibilidad la descarta antes del agotamiento o al agotarse. Esto impide toda roja de tamaño $q+1$.

La misma prueba con D como umbral da la cota inferior de [turnos](turnos.md) en cada roja q. Al agotarse el tablero grande la disponibilidad es cero y se aplica la cota superior de §2. La demostración del certificado de retrocesos no usa que las destinatarias sean de tamaño exacto q, sólo que cada una ocupa todos salvo a lo sumo dos puntos de su bloque y recibe la pareja con disponibilidad a lo sumo d. Por eso se conserva la misma conclusión.

La cota superior sobre exposiciones sigue estando muy por encima de D. El argumento del factorial aprovecha que el coste en (2) es una potencia de x **estrictamente menor que uno en el exponente** y que s es por lo menos de orden $x/\log x$. Para reducir la exposición hasta D no bastaría aplicar la misma cuenta con s de orden $\log x$. En particular la nota no garantiza el empate.
