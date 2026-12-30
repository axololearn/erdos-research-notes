# El umbral de dos tercios

29 de diciembre de 2026. [Contexto](frontera.md). Se mantienen las definiciones, la entrada bibliográfica [HKT](https://kostochk.web.illinois.edu/docs/accepted/frac-ht.pdf) y las pruebas auxiliares de [medio](medio.md). Se precisan los cambios para extender la proposición.

**Teorema.** En un grafo simple finito con $x=2\nu-\tau^*<2/3$ se tiene $\tau\le2\nu$.

## 1. Piezas adicionales

No hay pieza $K_5$. Si hay $K_5^-$, aporta $3/5$, luego sólo quedan estructuras de un bloque y se aplica [diferencia](diferencia.md) porque su cuota es dos. Si hay una rueda $W_5$, su aporte es $1/2$. Sólo pueden acompañarla estructuras y a lo sumo un solitario, sin diamantes. La cuota de la rueda es dos.

Si no hay solitario, pagar cuatro radios de la rueda. Si lo hay, pagar sus tres aristas y tres radios de la rueda dejando fuera dos no consecutivos. Los dos radios omitidos no pueden estar juntos en un triángulo sin cubrir. Lo cerraría una cuerda del pentágono. Con la cuerda, el centro y los tres vértices consecutivos que determina la cuerda forman un bloque, y los otros dos vértices del pentágono forman con el centro un triángulo disjunto del bloque. Si la cuerda es libre o pertenece a una estructura, podemos respectivamente crear una nueva estructura o ampliar la existente, conservando las cuotas con el triángulo adicional y una cara del nuevo bloque. Esto mejora el patrón. Si pertenece al solitario ya está pagada.

Comprar en estructuras las parejas de [medio §2](medio.md). En cualquier triángulo todavía sin cubrir, la rueda sólo puede perder dos aristas del borde, un radio con una arista del borde incidente, una arista cualquiera o nada. Por el lema 4 de HKT se conservan dos triángulos en la rueda. Se recobran las demás cuotas como en medio §2, contradicción. Se ha pagado como mucho cuatro por la rueda y dos por el solitario, en total.

## 2. Clases de paralelismo y ahorro

Quedan estructuras, diamantes y solitarios. Con las letras de medio,
\[
             s+2d+l\le6,\qquad \nu=y+s+d+l.
\]
Suponer $s+d+l\ge3$, o se aplica diferencia. Si $d\ge l$, pagar los centros, todas las aristas de solitarios y las parejas en estructuras de medio §2. Cada arista que falta en un diamante, si existe en el grafo, es centro de otro diamante o pertenece a un solitario. En efecto, si es libre, de estructura o lado de otro diamante se mejora el patrón como en medio §3. Así quedan pagadas todas las aristas necesarias de medio §2. El coste adicional a las estructuras es $d+3l\le 2(d+l)$.

Resta $l>d$, luego $d\le1$. Cada componente del bosque de pasos definido en medio §3 tiene como mucho tres pasos. Para comprobarlo, obsérvese que cada componente empieza con una pareja de aristas opuestas y crece en una hoja por unión en esa misma componente. En una estructura de k bloques con $k\ge2$ el presupuesto de HKT asigna tres pesadas a la componente de la primera unión, y dos pesadas adicionales por cada una de las $k-2$ uniones restantes. Las componentes sin uniones no tienen pesadas. Si una componente acumula $r\ge3$ uniones contiene sólo $r+2$ nodos. Si contiene la primera unión, le habíamos presupuestado $3+2(r-1)$ pesadas, y si no, $2r$. En ambos casos sobra al menos una, mientras que para las demás componentes la regla inductiva de HKT no permite exceso. Cada pesada ahorrada rebaja el peso en $1/5$. Si $s\ge4$, sumar esta rebaja al ahorro de $(s+l)/10$ da $x\ge7/10$, imposible. Si $s=3$, las tres uniones son de la misma componente que contiene la primera unión y sobran **dos** pesadas, también imposible. Para $s<3$ no caben cuatro pasos.

Se aplica por tanto la prueba de medio §3 desde la exclusión de aristas incidentes paralelas a distancia uno, dos o tres. Reponderamos las estructuras a $1/3$, con ahorro $s/3$. El resto de la prueba de cobertura permanece válido, y tenemos
\[
              x\ \ge\ s/3+d/5+\sum_{U\text{ solitario}}(2-\phi(U)).          \tag{1}
\]
Las exigencias posibles sobre un solitario son las de la tabla de medio §4.

## 3. Sin diamante

Si $s\ge2$ cada solitario pesa como mucho dos y (1) contradice la hipótesis. Si $s\le1$ pesa como mucho $11/6$ por medio §4. Por (1) se requiere $2s+l<4$ y como $s+l\ge3$, sólo queda $s=0,l=3$. Cada solitario tiene entonces peso $11/6$, pues el siguiente valor posible es $5/3$ y daría $x\ge2/3$.

Cada uno tiene dos aristas de peso $2/3$. Sus testigos tienen un ápice común w, dos radios marcados en bloques distintos y un radio libre en el vértice compartido por esas dos aristas, como en medio §4. Escribir el solitario como $abz$, con $aw,bw$ en bloques A,B y $zw$ libre. Afirmamos que **cualquier** triángulo diferente sobre cualquiera de sus aristas que no use otras aristas solitarias tiene ápice w. Compararlo con un testigo de una de las dos aristas de peso $2/3$ distinta de la considerada. Si los ápices difieren, los triángulos son disjuntos. Las aristas que puedan usar ambos en un bloque tienen que ser adyacentes, porque el bloque contiene a lo sumo un vértice del solitario y cada radio toca uno. Al no haber uniones, se conserva una cara por bloque y se sustituye el solitario por dos triángulos, imposible.

Para cada bloque con marcas considerar los pares de opuestas en que están sus marcas. Si algún bloque tiene sólo uno o dos pares marcados, dar peso $1/2$ a las aristas de esos pares y distribuir lo que falte para que los tres pesos de parejas sumen uno entre los pares restantes. Bajar a $1/2$ los pesos de las aristas solitarias testificadas por las marcas de ese bloque. El resto no cambia. Cada cara interna conserva peso uno, y no existe ningún triángulo exterior sin aristas solitarias porque al usar a lo sumo una arista por bloque se añadiría al empaquetamiento. Con dos o más aristas solitarias se alcanza uno. Con exactamente una, el ápice es w como se acaba de probar. Si usa el radio libre, su otro radio es una marca, ya tenida en cuenta. Si usa dos marcas, ambas pesan al menos $1/3$. La rebaja de al menos $1/6$ fuerza $x\ge2/3$.

En otro caso cada bloque con marcas tiene los tres pares marcados. Como hay seis incidencias de marca y cada solitario usa dos bloques distintos, hay exactamente dos bloques y cada uno recibe tres marcas en pares diferentes. Los tres ápices coinciden porque son el único vértice de intersección. Los extremos a de las tres marcas de un mismo bloque son distintos, y también los extremos b en el otro bloque. Las tres aristas ab de peso $1/2$ son disjuntas por vértices. Se puede bajar su peso a $1/3$ simultáneamente. Una página sin otra arista solitaria sólo puede ser abw, que tiene las dos marcas de peso $1/3$. Un triángulo con otra arista solitaria debe contener alguna de peso $2/3$ porque no caben dos de las ab. De nuevo (1) queda mejorada lo suficiente para contradicción.

## 4. Un diamante

Aquí $2\le l\le4,\ s+l\le4$. Para $s=0$ el límite de $11/6$ de medio §4 da $x\ge2/3$ si $l\ge3$.

Si $s\ge1$ cada solitario pesa como mucho dos por el último párrafo de medio §4, que es local a cada solitario. Más precisamente, si $s=1$ pesa a lo sumo $29/15$. Para verlo, si no hay entrada de $3/4$ o superior, las únicas entradas posibles son $1/2,3/5,2/3$. No se pueden tener tres de $2/3$, por el argumento de tres testigos de medio §4 que usa exclusivamente radios libres y de estructuras, y mantiene el diamante intacto. El máximo es por tanto $2(2/3)+3/5=29/15$. Si hay entrada de al menos $3/4$, no puede haber dos así por el lema 9 original. No puede haber entrada de $3/5$ en otra arista por medio §4. Tampoco una de $2/3$ en otra arista, pues los dos testigos tendrían que compartir ápice para no aumentar el empaquetamiento. Su radio común sería el libre. Los otros dos radios serían un lado del diamante y una arista de estructura. Degradando el diamante a un triángulo que evite el lado, se puede entonces adjuntar el bloque formado por el solitario y esos tres radios a la estructura. Esto mejora el patrón. Así en este último caso el peso es a lo sumo $4/5+1$. Con $s=1$ se concluye $x\ge1/3+1/5+2/15=2/3$, y con $s=2$ ya basta el límite dos.

Queda $s=0,l=2$. Elegir un solitario U que no contenga la arista faltante del diamante. Al menos uno lo permite. U comparte a lo sumo un vértice con el diamante. Si pesa $3/2$ se obtiene $x\ge1/5+1/2$, imposible. Por la tabla, alguna arista uv de U tiene testigo de ápice w con uw en un bloque o como lado del diamante y vw libre. Escribir $U=uvz$. Comprar el centro, las tres aristas del otro solitario, uv y uz. En cada bloque se podrá elegir una pareja opuesta.

Toda página sobre vz distinta de U que todavía quede sin cubrir tiene necesariamente ápice w. En efecto, con ápice distinto se puede sustituir U por la página y el testigo. La pieza de uw, sea bloque o diamante, no contiene v ni z y la nueva página no usa ninguna de sus aristas. Todo otro bloque permite evitar la única arista que pueda usarse. El diamante también, pues vz no es su arista faltante y su centro está pagado. Esto produciría $\nu+1$. Si la página vzw existe y sigue pendiente, wz no puede ser libre, porque U y sus radios crearían entonces un bloque nuevo, adjunto al de uw si corresponde y degradando el diamante si uw es lado suyo. Si wz es lado del diamante, uw debe pertenecer a un bloque porque U tiene a lo sumo un vértice en el diamante, y degradar ese diamante y adjuntar al bloque produce la misma mejora. Resta wz en un bloque. Se escoge allí la pareja opuesta que la contiene. Queda todo cubierto, con coste adicional de seis para un diamante y dos solitarios. Esto prueba el teorema.
