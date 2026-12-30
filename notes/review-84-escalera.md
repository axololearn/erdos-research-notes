# Lectura adversarial de las escaleras con cierre

29 de diciembre de 2026 UTC. Revisé [escalera](84/escalera.md). No encuentro una objeción invalidante en la demostración escrita.

## Caminos y registros

Para dos o más peldaños, el cierre debe usarse entero si se usa. Quitarlo de un ciclo deja un camino simple entre esquinas, y cada corte intermedio tiene exactamente dos aristas de carril en el grafo restante. El número cruzado es impar y por tanto uno. El peldaño en cada transición está determinado por el cambio de carril, incluidos el primero y el último. Las prolongaciones de las esquinas son fijas y las que no llegan a una esquina son colgantes. Para cero o un peldaño el grafo tiene a lo sumo un ciclo, incluso si el cierre tiene longitud uno.

## Compresión de T

Las contribuciones exteriores de cada bloque de dos bits dependen sólo de uno de los bits y se anulan en la diferencia de cuatro costes. La transición interior da $-2$. Los bloques de comienzos separados por tres no se interfieren porque las transiciones afectadas no se comparten. La suma de cotas se controla por $\sum_i w_i$ más tres por bloque y hay a lo sumo $r/3$ bloques salvo redondeo. En particular es a lo sumo $2n$ para r grande por $2r\le n$. Tras el primer corte quedan al menos $r/8$ cambios de tamaño a lo sumo $16n/r$. Hay a lo sumo $32n/r$ diferencias con signo admisibles, de donde la multiplicidad anunciada. Si el paso es negativo la progresión se lee al revés. Toda progresión conserva la paridad de su extremo inicial al menos en la mitad de las posiciones. Un salto impar permite empezar desde ambos tipos de paridad.

Para cada paso, los intervalos máximos dentro de las clases de residuos son disjuntos, y entre todos los pasos se pueden solapar sin afectar la codificación. El número de longitudes posibles de un ciclo simple está acotado por n, de modo que las cotas de bits se conservan al incluir el número de intervalos.

## Contenedores y estabilidad

En el hipergrafo de diferencias una pareja del primer tipo determina la diferencia y una pareja mixta determina a lo sumo dos posibilidades. Cada registro de tipo dos añade a lo sumo dos incidencias por vértice restante al grafo auxiliar. Su grado queda por tanto por debajo de $\sqrt n+2$ salvo la igualdad admisible. Eliminar primero vértices de grado alto nunca lo aumenta. Cada arista que se pierde en la eliminación de un extremo no vuelve a ser candidata. Así los intentos de inserción se pagan a lo sumo dos veces por arista creada, aun cuando ya estuviera en el grafo auxiliar. Se puede simular la elección con el conjunto de registros y los desempates fijados. Los vértices suprimidos como vecinos no pertenecen al independiente.

Tras fijar contenedor y T, la cota sobre $|A|$ usa que cada S determina un único registro para ese T. La cota sobre la unión forzada usa los bits del registro completo y no el tamaño de S. Al trasladar $A-a$ sólo se pierden hacia índices negativos los puntos descartados antes de elegir a, y como máximo el cero adicional. Las parejas consecutivas disjuntas de A rebajarían el número de opciones por un factor $3/4$ cada una. Junto con la densidad de A esto da alternancia salvo $o(n)$ incidencias, sin presuponer una paridad global.

En la deducción de (3), cada excepción de alternancia local afecta a $O(n)$ parejas y cada pareja mala de puntos elegidos afecta a lo sumo cuatro parejas de índices. Las dos diferencias posibles desplazadas en una unidad tienen signo opuesto a la central. En la aplicación a $i,i+h,i+2h$, cualquier pareja dada sólo puede ocupar los dos lados o el diámetro, a lo sumo tres usos. Por tanto una proporción fija de pares numéricos ausentes en F costaría orden $n^2$ de progresiones, incluso concentrándolos en la zona de mayores diferencias. Las dos contradicciones finales distinguen correctamente las realizaciones con pocos y muchos peldaños.

La construcción final sin cierre necesita $n-2$ como extremo superior de los saltos. Con esa restricción cada diferencia impar es exactamente un elemento impar del conjunto elegido, y dos elementos impares no crean otras diferencias impares. La pérdida es de tamaño constante en el exponente.
