# Revisión de la extracción con árbol de bloques en 644

29 de diciembre de 2026 UTC. Revisé [extracción](644/extraccion.md) junto a la [selección inicial y el potencial](644/entropia.md). No hallé fallo en la transversal de las filas originales, la construcción del árbol ni las constantes. El resultado no elimina por sí solo los ejemplos completos de transversal lineal.

## Transversales antes y después de restringir

La reducción finita aplica el árbol de profundidad $\lceil\epsilon k\rceil-1$ a las filas originales, con todos sus puntos. La subfamilia obtenida exige al menos $\lceil\epsilon k\rceil$ puntos y aún tiene la propiedad local. Denotando por T su transversal mínima, se tiene $T>6$, de modo que todas las selecciones menores también se cubren con dos puntos.

En la primera rama de la mejora de constante cinco se exige explícitamente $\tau$ de las **filas originales** con traza de tamaño al menos $T/5$. En la segunda, el descarte de las filas cortadas por D pierde como máximo $|D|<3T/5$ en la transversal original de la familia de trazas pequeñas, inicialmente mayor que $4T/5$. Las restantes se intersectan de hasta tres en tres por el argumento de los dos testigos. Por ello, para B en esta familia, $B\cap A$ ya corta a todas sus filas originales y tiene más de $T/5$ puntos. Si no hay primer testigo se obtiene el mismo resultado sin D. En ninguna rama se usa la inferencia falsa de que una transversal grande para las trazas implique el mismo límite para las filas que las originan.

En la iteración, $b=\tau(\mathcal B)$ siempre se calcula sobre las filas originales. Dos copias de la misma traza generan el mismo vector y satisfacen exactamente las mismas pruebas, sin forzar una identificación de sus índices ni de sus posibles puntos exteriores. El incremento en la entropía usa sólo que cada vector de la subfamilia elegida falle la prueba y que quede alguna fila. El parámetro $\theta=\alpha k/m$ se mantiene fijo y en $[\alpha,1]$ durante toda la iteración. Por tanto hay a lo sumo N reemplazos.

## Recurrencia y selección

Si $x=\log(8qk/b)$ se cumple $x\ge\log8$ por $b\le m\le k$. De (3) se deduce $x'<(1+q(h-1))x+\log4\le(h+1)qx$ incluso para $q=1$. Tras detenerse, (1) implica $8qk/b\le4k$, de donde $b\ge2q$. En el extremo $b=2q$ los bloques de tamaño uno siguen siendo válidos. El redondeo $\lfloor b/(2q)\rfloor\ge b/(4q)$ da el tope de hijos, y $1+\lceil4qk/b\rceil\le6qk/b$. El número total de nodos es a lo sumo $(1+L)^q$, por el binomio. En cada elección $1+i$ está acotado por dicho total porque todavía queda al menos el nodo actual por visitar.

El número de pruebas se controla codificando J con ceros de relleno hasta longitud $h-1$. El umbral al detenerse se aplica a cada prueba por separado. Las transversales de las familias prohibidas se pueden tomar en todo el suelo. Su unión tiene tamaño a lo sumo $b/4$, y al agregar los bloques de un camino se llega a lo sumo a $3b/4$. Esto es estrictamente menor que el valor b de las filas originales. Una fila que evite esa unión satisface cada prueba activa y las restricciones de camino. Al quitar de J el índice más tardío, su producto previo tenía media al menos $F/4$, por lo que la prueba correspondiente fue efectivamente activa. En todos los tamaños hasta h se obtiene al menos $F/4$ y, como los factores no superan uno, la intersección tiene al menos $m\theta^h/4\ge\alpha^h k/4$ puntos ya dentro de B.

## Puntos externos y límites

Una transversal global de tamaño a lo sumo q cortaría la fila de cada nodo. En cada nivel se elige un punto suyo en la fila actual y se desciende por el bloque que lo contiene, aunque ese punto no esté en B. Todos los descendientes evitan el bloque **entero**. El recorrido consumiría un punto distinto en cada nivel y aún necesitaría uno para la hoja a profundidad q. Las filas repetidas entre ramas no cambian la noción de transversal ni las intersecciones exigidas para los miembros distintos. Si se hubiesen partido sólo las trazas en B este argumento no controlaría los puntos exteriores. El texto parte correctamente las filas completas.

Para $q=\lfloor c(\log k/\log\log k)^{1/N}\rfloor$ con h y $\epsilon$ fijos, el lado izquierdo de (1) es asintótico a $((h+1)c)^N\log k/N$ y basta c pequeño. Al usar la potencia $1/(N+1)$, el mismo cálculo sobre q veces el lado izquierdo da $c^{N+1}(h+1)^N\log k/(N+1)$, compatible con $|\mathcal S|\le4k$. Para q y h fijos la cota de tamaño también depende de $\epsilon$, como se fijó al inicio, sin dependencia de k.
