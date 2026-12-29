# Revisión del enlace de prisma y la restitución del conjunto rojo

29 de diciembre de 2026 UTC. Revisé [prisma](151/prisma.md), el código de generación de configuraciones, la combinación de costes y el corolario de restitución, incluidos los dos usos de la prueba [sin clique de cuatro](151/cincuenta-tres.md). Bajo las hipótesis de la nota no encontré una objeción invalidante. Preciso las entradas asumidas, ya que el alcance de la conclusión depende de ellas.

## Hipótesis y alcance

Se suponen para **cada** clique de cuatro en el grafo mínimo de orden 53 los perfiles, la ausencia de trazas de tres o más y las cuentas de coste mixto con sus precios, incluida la posibilidad de ampliar simultáneamente un residual. No reaudité la cadena previa de otros autores que lleva a esas restricciones ni los teoremas externos de Ramsey ni el caso de Porto a 28 vértices para grafos arbitrarios. En el cierre sin coloración de J uso el censo, la compensación y el análisis de igualdad de la nota sin clique de cuatro. La comprobación aquí afecta a la transferencia desde ese caso. En particular el nuevo argumento no elimina por sí solo la dependencia de la reducción previa.

## Borrados y tipos locales

Al borrar una arista ij de Q, las cliques maximales antiguas que no la contenían siguen siendo maximales. Para una clique de cuatro que la contenía queda un triángulo maximal por la ausencia de trazas triples aplicada a esa clique. La arista ij sola no era maximal. Para que falle el borrado queda por tanto un triángulo maximal ijp cuyas dos aristas supervivientes no se hacen maximales. Cada una ha de tener un vecino que la extienda sin utilizar la arista borrada. El vértice p no está en Q y tiene traza ij. Si dos posiciones de la misma traza fueran adyacentes, ninguna de las dos daría el triángulo maximal requerido. Esto demuestra también que dos cliques de cuatro no pueden compartir una arista, pues sus otros dos vértices serían precisamente esas posiciones adyacentes o habría traza triple.

Al retener aristas de i sólo a un independiente interno que corte las cliques maximales no triviales, incluir los aislados inactivos y, si procede, el otro compañero j externo al soporte. Los extremos retenidos son independientes también respecto a j porque se omite su grupo entero. Las aristas retenidas son maximales. Cada triángulo antiguo formado con un compañero de Q y una posición de pareja queda cubierto o por el compañero retenido o por la posición. Para cliques que sólo usaban posiciones y la ancla basta la transversal interna. Los compañeros restantes cubren Q incluso si se retiene j porque se borraron al menos dos aristas de Q. El borrado de una arista hacia un extremo unitario de una componente aislada de dos unitarios funciona por la misma razón, usando el otro extremo como arista ahora maximal.

Los triángulos interiores son disjuntos en vértices por la intersección de las cliques de cuatro. Para un vértice de tal triángulo, su grado en el enlace de i completo suma al interno un vecino exactamente cuando es posición de pareja. Usando el perfil de la otra clique recibe dos vecinos del triángulo y uno o dos de pareja, con a lo sumo un aumento colectivo. Esto justifica los límites de tres, cuatro y suma diez. El grado interno máximo cinco usa el grado residual ocho y al menos tres vecinos en Z. Al retirar un vértice del soporte y sus vecinos de Z, cualquier clique que impidiera reinsertarlo en un libre estaría íntegramente en el soporte y se extendería con j. La cota de 28 se aplica al grafo residual inducido, que puede tener cliques de cuatro.

## Presupuesto

La suma X cuenta dos veces las incidencias de pareja hacia Z, de donde $2e+X+\delta=11z+C$ con los tipos definidos. Los tres puertos de cada soporte aportan H al descuento correspondiente. Los seis puertos globales admiten a lo sumo nueve vecinos de Z menos los dos grados de soporte, sin intersección por la exclusión de dos posiciones adyacentes de la misma traza. Si hay extra, multiplicar por dos su cota ocho menos el máximo de los dos grados resta por lo menos la suma de esos grados. Esto da exactamente $2C\le16W-12-\sum_i(2H_i-6+a_i)$.

En la inserción, un índice con soporte ausente en la vecindad de un vértice de Z no puede ser saturado, pues se añadiría el vértice a los once vecinos de la ancla. Hay a lo sumo un índice así. Agrupar los índices de vecino único cobrado según el vértice que lo aporta y elegir uno por grupo. Cada grupo pesa a lo sumo dos. Si el total de índices candidatos superase tres por contar el ausente, hay como máximo cuatro índices, todos distintos. El cobro máximo es entonces cinco con ausente y cuatro sin él, de modo que bastan tres incluso tras truncar. No hay vecino común de dos índices retenidos en la vecindad y cada arista al único vecino queda extendible. En la sustitución para unitarios inactivos se pueden insertar a la vez todos sus propietarios una vez retirado el unitario, pues toda clique formada sólo por éstos se extiende en el unitario común y no ven otros miembros de la vecindad retenida.

Multiplicar por dos la primera desigualdad de grados y sustituir la cota **inferior** de $2\delta$ da
$$
             4e+X\le14z+2C+\sum_i(1+d_i)(b_i-A_i).
$$
Usar luego el coste mixto como cota **inferior** de $4e+X$ da los signos anunciados. Los totales de unitarios ponderados son 20, 23 y 18. Los precios iniciales suman 380, 407 y 416. Se obtienen 46, 36 y 38. En los enlaces deficientes de tipo 1 sólo caben cuatro unitarios. Los incrementos descontados a 31 son 0, 1, 7 y 10 y a 32 son 0, 6 y 9. El tamaño 35 está excluido por el precio 140 sin contar las aristas internas ya presentes.

## Comprobación del censo

Ejecuté desde la raíz los dos mandatos.

~~~sh
python3 -B experiments/151/prism.py ruta/a/geng
python3 -B experiments/151/check_prism_alt.py ruta/a/geng
~~~

La [segunda implementación](../experiments/151/check_prism_alt.py) lee los grafos en conjuntos de vecinos y genera los independientes por ramificación de incluir o excluir, las posiciones con sus grupos y la tabla de mínimos. Comparte el generador geng y por tanto no verifica su exhaustividad de forma independiente. Ambas devolvieron los tres datos siguientes por perfil, en el orden mínimo sin centro, mínimo con centro y exceso de activos, y máximo de activos bajo presupuesto.

| Perfil | Sin centro | Con exceso de activos | Máximo de activos |
|---|---:|---:|---:|
| 0 | 54 | 47 | 7 |
| 1 | 55 | 59 | 2 |
| 2 | 42 | 40 | 5 |

En el código original los tres puertos son forzosamente no aislados por sus testigos. El extra se prueba tanto aislado como no aislado, asignado sucesivamente a cada grupo. Si está aislado, se imputa el sitio omitido en la cuenta de tamaño, y no cambia las vecindades que se han de evitar. El caso A igual a cero con tres puertos sin extra y un triángulo fuerza el enlace del enunciado cuando la ancla no es deficiente. La combinación de perfiles no exige que los grafos internos de las cuatro anclas sean totalmente consistentes, lo cual sólo puede debilitar las cotas de coste. Los mínimos parciales por clave son lícitos porque los incrementos posteriores sólo leen el recuento de ampliaciones y el coste aditivo. La columna de máximo no se deduce por sí sola de los otros dos mínimos en el perfil 1. Se verificó directamente ese máximo en ambas cuentas.

## Restitución roja y caso sin coloración

Si J admite la coloración, añadir a las rojas de J las aristas globalmente maximales no crea triángulos, pues ninguna de éstas está en un triángulo de G. Quedan cubiertas las cliques maximales no triviales completas en J, de tamaño dos o tres. Para restituir v, considerar como no rojas las incidencias a ausentes garantiza una pareja no roja en el primer triángulo. Sus dos extremos no son vecinos de la posición complementaria de la otra cara. Los cinco aislados del enlace tampoco inducen aristas en el conjunto retenido. Al recortar esta selección a los extremos presentes no se crea triángulo rojo. Cada clique maximal de G que se completa ahora contiene a v y corresponde a una clique maximal del enlace. La selección toca ambas caras, los tres pares emparejados y los aislados. Cuando una de esas cliques está entera, el extremo que la toca necesariamente está presente. Esto vale con cualquier orden, sin exigir que las ausencias se coloquen en una cara. Al terminar, un independiente de doce del grafo rojo sobre los 53 vértices es libre en G bajo la condición $H(53)\ge12$.

Si J no admite la coloración, el núcleo y todos sus enlaces, grados comunes y pesos de compensación se forman en J. Esta precisión es necesaria porque G puede tener diagonales o vecinos comunes adicionales fuera de J, pero no nuevas adyacencias **entre** puntos de J. En la estrella y el cuadrado se descartan en G todos los vecinos no retenidos de las esquinas, cobrando once por grado. En cada esquina los retenidos son independientes en J y por inducción de subgrafo también en G. Cada arista retenida está en un triángulo de J y por tanto de G. Así al reinsertar las esquinas sólo puede quedar una arista con ellas como posible clique del conjunto y no es globalmente maximal. Las intersecciones de borrados descontadas con codegrados de J se conservan. Los vecinos adicionales exteriores no se descuentan y no requieren nuevas correcciones por cuádruple intersección. Es válido el mismo criterio de coste 25 **si se dispone del resultado para todo grafo de 28 vértices**, no bastaría la versión sin clique de cuatro. En el cierre de Wagner la saturación de los enlaces concierne al núcleo F, por lo que las posibles aristas extra de G fuera de J no impiden contradecir la minimalidad de F.

La deducción de esta última parte es válida bajo las entradas expresas. Para aplicarla a un grafo original hay que tener la reducción al grafo mínimo y los perfiles para cada clique de éste, además del caso sin clique de cuatro. No aporta por sí sola los casos de otros órdenes.
