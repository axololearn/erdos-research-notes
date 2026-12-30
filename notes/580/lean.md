# Cobertura formal de 580

29 de diciembre de 2026 UTC. Lean 4.37.0. Compilé con `lake build Erdos.P580Threshold` y comprobé por separado con `#print axioms` las declaraciones two, three, no_budget y threshold. Sólo aparecen propext, Classical.choice y Quot.sound.

* [P580Charges](../../lean/Erdos/P580Charges.lean) comprueba las cotas de dos y tres o más hojas de [excesos §4](excesos.md) en los racionales. La variable t del módulo es la proporción $h/(d-1)$, D vale $d-1$ y q es la cota condicional de la próxima extracción.
* [P580Sum](../../lean/Erdos/P580Sum.lean) define la pérdida en un conjunto de vecinos, cero para los de tamaño menor que $\mu$. vertex_loss la controla multiplicada por $2\mu(\mu-1)$ con el déficit de grado de dichos vecinos y el exceso del grado ordinario. no_budget suma sobre los k ordinarios y usa $k\ge31E$ para contradecir el presupuesto tras aplicar las cotas locales.
* [P580Threshold](../../lean/Erdos/P580Threshold.lean) conecta ambas partes. En threshold, S asigna a cada ordinario su conjunto de vecinos altos, T indexa los terminales de B y w es el exceso de cada carga sobre uno. f es el pago por incidencia y terminal multiplicado por el grado d del ordinario. RankBound permite el pago entero o las cotas de los rangos en la prueba para dos o más hojas. Para un terminal sin exceso basta pago cero. El coste c por ordinario es como mínimo $2\sigma$ si es de grado bajo y al menos la suma de esos pagos dividida por d en el resto. Las hipótesis high y ordinary son las dos partes de (7), en high basta la cota restringida a cada vecindario. De esas hipótesis, las desigualdades de tamaños, el exceso total y el presupuesto se deduce False.

La obtención de los datos desde un huésped que omita T, la teoría de árboles y permutaciones, el acoplamiento y la estimación de las probabilidades siguen en papel. No hay afirmación formal de la inclusión de un árbol en un grafo. [Órdenes](ordenes.md) tampoco está formalizado.

## Corte y asignaciones de Hall

[Erdos.P580Rows](../../lean/Erdos/P580Rows.lean) compiló con lake build. La comprobación individual de high_Hall y remaining_Hall dio propext, Classical.choice y Quot.sound.

* high_Hall verifica la desigualdad de Hall para cada Q en [justa §2](justa.md) cuando F es no vacío. A representa la clase sin los puntos pospuestos y U los altos libres. N v son los vecinos aún por colocar del vértice v de F, B v los altos prohibidos por su imagen. La hipótesis forest es la cota de aristas del bosque en Q y F. La hipótesis sep exige el patrón de disjunción con el punto de grado máximo en F. Se deduce que la unión de lugares permitidos para Q tiene cardinal al menos el de Q.
* remaining_Hall verifica la otra desigualdad de Hall para los puntos en B que quedan en justa §3. Se toma la suma de excesos en Q inferior a b y B x designa ahora las plazas prohibidas por los vecinos ya colocados de x.

Quedan en papel las asignaciones previas, el paso al emparejamiento, la deducción de las premisas a partir del árbol y los cortes y la aplicación del lema. Tampoco hay verificación en Lean de las enumeraciones de particiones de tamaños de ramas, de las demás notas de corte, ni de los teoremas de Liu.

## Permuta de dos imágenes

[Erdos.P580Switch](../../lean/Erdos/P580Switch.lean) compiló con lake build. Revisé mediante #print axioms las cuatro declaraciones siguientes, sin más axiomas que propext, Classical.choice y Quot.sound.

* En [intercambios §§1 y 2](intercambios.md) se identifican los vértices de la parte ya insertada con sus posiciones. R es la relación simétrica e irreflexiva del árbol colocado y E la relación simétrica del huésped. flip_inj comprueba la inyectividad de la transposición y flip_edges que conserva las aristas de R dadas las adyacencias requeridas.
* switch_exists recibe un conjunto C de candidatos buenos, un conjunto F que contiene las posiciones que pueden impedir la permuta y una relación de incidencia N en forma de conjuntos. Si la suma de grados en F es menor que el tamaño de C, elige un candidato, permuta conservando todas las aristas y fija los demás puntos.
* enough_mobile da la desigualdad de suma de grados a partir de la cuenta de candidatos móviles de [irregular §5](irregular.md) con la holgura $d+4q\le b$. A y B representan allí los números $L_A,L_B$. En F basta registrar los impedimentos de B de la prueba, sin incluir todas las posiciones del huésped no adyacentes.

Las cuentas de las pérdidas y de los grados a partir del grafo no están formalizadas. Tampoco lo están la minimalidad del subárbol imposible, la inserción de los hijos finales, el recorrido ni la composición de las dos fases.

## Elección de la ventana

También compilé [Erdos.P580Window](../../lean/Erdos/P580Window.lean) con lake build. La declaración many_blocks tiene únicamente propext, Classical.choice y Quot.sound. En la notación de [irregular §§3 y 5](irregular.md), W indexa las ventanas, C los puntos marcados y V los que tienen el grupo completo de repeticiones dentro de una ventana dada. Partiendo de la cota inferior de apariciones de cada marcado, de las cotas de período y suma de grados, y de cualquiera de los dos pares de cotas sobre las cantidades de marcas y el ancho de la ventana, la doble cuenta produce una ventana con al menos $6q-1$ bloques completos. Construir el recorrido, justificar las hipótesis a partir de él y deducir la zona del árbol quedan en papel.

## Control determinista de las urnas

[Erdos.P580Urn](../../lean/Erdos/P580Urn.lean) compiló por lake build, con las cuatro comprobaciones #print axioms dando únicamente propext, Classical.choice y Quot.sound. Comprueba los siguientes pasos de [dos urnas](dos-urnas.md).

* bad_rows prueba por doble cuenta $|B|(|Z|+1-t)\le|Z|D$ para filas no útiles con menos de t vecinos en Z y pérdidas de incidencia a lo sumo D en cada columna de Z. La resta es natural.
* mark_chance comprueba la comparación de las probabilidades de marca en el caso de empate, por productos cruzados de enteros. La interpretación como fracciones exige denominadores positivos fuera de este enunciado.
* failed_batch deduce que el número final de marcas de la segunda urna más el grado de la fila que falla es menor que la demanda m. Incluye tanto la detención antes del horizonte como después. Presupone la cuenta de hijos por insertar, el fallo y la dominación con el número máximo de marcas adicionales al completar.
* tail_index obtiene el extremo $4D-k-7$ de §4 usando la alternativa entera al teorema de empaquetamiento y las identidades de tamaños.

Quedan fuera de Lean el teorema de Kaul y Reiniger, los árboles y la construcción de los acoplamientos, Hoeffding, las sumas exactas por programa y la inclusión de árboles. Las notas [urna](urna.md) y [filas](filas.md) usan algunas de las mismas desigualdades, pero no hay una formalización independiente de sus conclusiones.

## Ampliación de estrellas

[Erdos.P580Stars](../../lean/Erdos/P580Stars.lean) compiló con lake build y las tres declaraciones dan sólo propext, Classical.choice y Quot.sound. Usa bad_rows de P580Urn.

* star_next comprueba en conjuntos finitos que se encuentra una columna con t vecinos en las plazas libres elegidas cuando se satisfacen las desigualdades de [estrellas §2](estrellas.md). Se aplica también en el segundo intento de [reinicio](reinicio.md).
* star_ceiling obtiene las dos desigualdades de longitud y plazas para los techos de estrellas.
* star_remaining usa el fallo de una columna útil en todo el conjunto Y para deducir $k+1+\ell\le2p+a$ en [reserva §1](reserva.md), dadas las cantidades de hijos y plazas de la prueba.

Quedan en papel la elección inicial y el recorrido del árbol, la selección de las plazas, el traslado de ocupantes y el reinicio. La probabilidad y su comprobación finita de reserva quedan fuera de Lean.

## Giro de tres posiciones e incidencias dirigidas

[Erdos.P580Cycle](../../lean/Erdos/P580Cycle.lean) compiló con lake build. rotate_inj usa sólo propext. Las otras cinco declaraciones usan propext, Classical.choice y Quot.sound.

* En [tres sitios](tres-sitios.md), rotate_inj y rotate_edges comprueban el giro $z\to y\to u\to z$ como composición de transposiciones, y que conserva las aristas dadas las condiciones de separación de los tres ocupantes y los tres requisitos locales de adyacencia. Para u libre su fila de aristas obligatorias estará vacía. cycle_candidate comprueba $D+b+s<k+t$, con b el número de posiciones no aptas, partiendo de $b(f-t)\le fD$ y los parámetros de §2.
* En [dos libres](dos-libres.md), two_targets comprueba la desigualdad de j con el exceso sobre dos bajo las exigencias de una y dos incidencias. pair_counts obtiene la última desigualdad de (2) y cycle_bound combina (1) y (2) dando $6k+12\le20D$.

La elección de posiciones y los argumentos de minimalidad, existencia de una arista entre las plazas libres, movimiento simultáneo a esa arista y traducción de la incidencia del árbol a los recuentos de §2 se justifican en papel.

## Selección simultánea de la segunda plaza

[Erdos.P580Joint](../../lean/Erdos/P580Joint.lean) compiló con lake build y ambas declaraciones dan sólo propext, Classical.choice y Quot.sound.

* joint_slot comprueba la doble cuenta de [varios libres §1](varios-libres.md) a partir de las cotas de tamaño de B y P, la suma de tamaños de los conjuntos de vecinos que impiden el movimiento y la desigualdad estricta de cada conjunto de excepciones. Cuando el padre está entre esos vecinos se usa el conjunto vacío de excepciones. Se obtiene una misma posición de P con a lo sumo un y excepcional.
* joint_bound comprueba $2k+4\le5D+2s$ y $4k+6\le13D$ a partir de las dos cotas de incidencias, las de L y b y el resultado numérico del giro de tres posiciones.

Los argumentos de obstrucción mínima, la procedencia de estas cotas y la asignación de cada y no excepcional a un vecino concreto quedan en papel.

[Erdos.P580Together](../../lean/Erdos/P580Together.lean) cubre el movimiento simultáneo de [varios libres §1](varios-libres.md). En el código S son las posiciones ocupadas más z, que se usa como nombre de la hoja pendiente. W denota el conjunto más pequeño de bloqueadores del vértice elegido, escrito $A_y$ en la nota. P denota las plazas libres que cumplen simultáneamente los contactos necesarios. assign_free las asigna a los bloqueadores siempre que haya suficientes. place_inj comprueba la inyectividad al pasar la hoja a y, el ocupante de y a z y sus bloqueadores a las plazas escogidas. together comprueba a la vez todas las aristas del árbol resultante, suponiendo las condiciones locales y que los bloqueadores son independientes. Queda en papel la derivación de esas condiciones a partir del árbol y de la inserción incompleta.

## Dos vecinos por marca y posiciones fijas

30 de diciembre de 2026 UTC. [Erdos.P580Trim](../../lean/Erdos/P580Trim.lean) compiló por lake build. Las dos declaraciones sólo usan propext, Classical.choice y Quot.sound.

* next_two_star demuestra la existencia de la siguiente columna con dos vecinos libres en [recorte §3](recorte.md), por doble cuenta de aristas. La condición numérica es ahora $4r\le k$ como en [cuarto §2](cuarto.md). Se presupone la cuenta de plazas y el grado disponible tras descontar los centros ya usados.
* trim_switch comprueba el conteo y la transposición de [recorte §4](recorte.md). T da las aristas obligatorias del subconjunto mínimo y F las ausencias entre las posiciones de R, con la diagonal. Se parte de una asignación con un fallo en x, grado obligatorio de x a lo sumo dos, cota D en las ausencias relevantes y la cota de suma de grados de los ocupantes en las ausencias de x. El y obtenido da una transposición inyectiva que fija todo lugar no móvil y repara todas las aristas obligatorias.

Quedan en papel la selección de marcas en caminos verticales, la obtención de la asignación parcial con conflicto por minimalidad y el paso desde la transposición hasta la incrustación del árbol.

## Recolocación de las estrellas

30 de diciembre de 2026 UTC. [Erdos.P580Third](../../lean/Erdos/P580Third.lean) compiló por lake build. Las tres declaraciones sólo usan propext, Classical.choice y Quot.sound. Se usa el margen mejorado de [tercio §4](tercio.md).

* bad_used suma las ausencias de las columnas usadas malas C en W y deduce la primera cota del §4. Se parte de la cota fila a fila para las ausencias en C, de las intersecciones de tamaño a lo sumo uno en W de las columnas no usadas B y del número máximo D de contactos en W de una mala.
* free_budget deduce $|A|(t+1)>k+t$ usando el tamaño suficiente de A, el límite de las malas, las cuotas de f y el margen $3r+4D\le k+3$.
* available_pair demuestra la existencia de una columna con dos filas accesibles por la última doble cuenta, dados los grados mínimos de las filas hacia B y la desigualdad estricta.

Se usa la transposición anterior una vez colocadas las estrellas. Quedan en papel la selección, el bosque contraído, los traslados de hasta dos ocupantes del §2 y la obtención de las hipótesis combinatorias a partir del huésped.

[Erdos.P580RowsFree](../../lean/Erdos/P580RowsFree.lean) cubre la elección de los destinos de los traslados en [tercio §4](tercio.md). shift_one da una fila compatible fuera de las prohibiciones y de la reserva cuando el contacto adicional o bien tiene menos de D prohibiciones, o bien alguna prohibición fuera de F, o bien pierde la propia reserva. shift_two elige dos filas distintas cuando las prohibiciones del segundo movimiento dependen del resultado del primero. La identificación de la diagonal con una prohibición y la conservación de las demás aristas del bosque al usar esas dos filas se mantienen en papel. Compilación por lake build y comprobación de los tres axiomas usuales.

## Núcleo de filas emparejadas

30 de diciembre de 2026 UTC. [Erdos.P580Pairs](../../lean/Erdos/P580Pairs.lean) importa la equivalencia finita de Hall de P19Hall. Compilación y revisión de los tres axiomas usuales.

* paired_rows comprueba [parejas §1](parejas.md), desde las dos partes de igual tamaño y mínimo hacia la segunda, hasta la elección de filas R con biyección f hacia la unión completa de sus vecindades y la cota d por fila, incluyendo su propia etiqueta.
* paired_next encuentra una nueva etiqueta y su columna, ambas sin usar, para colocar un paso de dos aristas desde una fila ya ocupada. U incluye las etiquetas reservadas y se supone de tamaño menor que d.

La construcción del digrafo, las contracciones del árbol, el uso de los teoremas orientados y la iteración de los pasos hasta colocar el prefijo o el árbol entero se mantienen en papel.

## Coste de los cambios de sentido

30 de diciembre de 2026 UTC. [Erdos.P580Drift](../../lean/Erdos/P580Drift.lean) compilado con los tres axiomas usuales.

* prefix_transfer prueba la desigualdad para los dos conjuntos de vecinos de [desbalance §4](desbalance.md), dados los límites de las probabilidades de prefijo por posición, la comparación entre prefijos de dos posiciones y la cota del primer cambio. Toma una probabilidad estricta máxima e inserta ese umbral común en las dos sumas. Sirve también con L uno para la transferencia no ponderada.
* paired_all deduce el umbral del árbol orientado de la cota uniforme para el emparejamiento en §3, dados los límites de a, b y u. En el código g es ya el grado medio de salida, por lo que la media de los grados cruzados es g+1.

La deducción de las hipótesis sobre los prefijos desde los órdenes, la inducción de saltos y la contracción de P quedan en papel.
