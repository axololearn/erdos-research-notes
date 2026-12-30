# Alcance de Lean en Tuza

29 de diciembre de 2026 UTC. El [módulo P167](../../lean/Erdos/P167.lean) comprueba el paso de [cuatro §§3–4](cuatro.md) de los costes por piezas y las propiedades de sus triángulos a la desigualdad global para hasta cuatro aristas compartidas. Ejecuté lake build Erdos.P167 y comprobé los axiomas de Erdos.P167.four. Sólo aparecen propext, Classical.choice y Quot.sound.

En la estructura Data, I y S son los conjuntos finitos de piezas y aristas compartidas. b y f son la base y los incrementos de empaquetamiento de Davis y Codex y t es el mínimo coste de cubierta de la restricción. G y C son el incremento global y la cubierta global respectivamente. La relación touch i U significa que un triángulo de la pieza i corta a S exactamente en U.

Son hipótesis la normalización de la base, la desigualdad de Tuza local, la unión de empaquetamientos disjuntos en S de una y dos piezas, y las dos cotas de cubiertas. buy compra el complemento de T y cubre lo restante por piezas. single se aplica cuando todos los triángulos con una o dos aristas compartidas están en una pieza. También se suponen la existencia de un triángulo nuevo cuando haya un incremento, la consecuencia de la igualdad de §2 al incorporar un triángulo y la implicación geométrica de la estrella en §4, concentrando los seis pares si cada uno es intersección con algún triángulo.

La conclusión es $C\le 2(\sum_i b_i+G)$. La definición de los números a partir de grafos, la realización de esas hipótesis, los resultados de Aharoni y Haxell, Narins y Szabó y los refuerzos sobre la conservación de la igualdad y la evitación de parejas siguen fuera de Lean.

## Parejas cruzadas

[P167Rows](../../lean/Erdos/P167Rows.lean) prueba cross_cover del último apartado de [diferencia](diferencia.md). Dos familias finitas no vacías de parejas sobre un mismo tipo, con intersección no vacía entre toda pareja de la primera y toda pareja de la segunda, admiten una transversal de tamaño dos si su unión no contiene los seis pares de ningún conjunto de cuatro elementos. El argumento formal toma en cada familia un par y otro disjunto de él bajo la hipótesis de que no hay tal transversal. Se simplifica así la primera alternativa del papel, pues cuando una familia es intersectante basta cualquier pareja suya.

La premisa missing es la exclusión de los seis pares. La justificación geométrica de esa premisa en el grafo, el lema de las filas y el resto de [diferencia](diferencia.md), [medio](medio.md) y [tercios](tercios.md) siguen en papel. Ejecuté lake build Erdos.P167Rows y #print axioms sobre Erdos.P167.cross_cover, con los tres axiomas usuales propext, Classical.choice y Quot.sound.

## Aritmética de los patrones

[P167Pattern](../../lean/Erdos/P167Pattern.lean) formaliza tres reducciones numéricas en [tercios](tercios.md). En unidades de $1/60$ los ahorros comparados son enteros y el déficit estricto de dos tercios se convierte en una desigualdad estricta con 40. No hace falta que x mismo sea múltiplo de $1/60$.

* pieces supone el ahorro inicial de HKT y que el número de estructuras no alcanza $\nu-2$. Excluye las dos piezas grandes de clique, dejando el caso de una rueda con una sola unión o un solitario, o las piezas menores con $s+2d+l\le6$.
* short_parallel recibe como hipótesis el ahorro extra por comparación entre las h pesadas reales y el presupuesto de una componente con r uniones entre las s globales. Para $r<s$ utiliza el presupuesto inferior $2r$, suficiente aunque la componente pudiera incluir la primera unión. Demuestra $r\le2$ cuando hay solitarios. El cálculo se aplica a componentes con uniones. Para las que no las tienen la conclusión ya es trivial.
* final_patterns supone que $l>d$, la cota inicial, el fallo del criterio por diferencia usando sólo el número de estructuras, la nueva cota en estructuras y diamantes, y los ahorros mínimos de los solitarios. La conclusión reduce a los dos casos de §§3–4 con $s=0$, a saber tres solitarios y ningún diamante sin margen de $1/6$ adicional, o dos solitarios y un diamante sin margen de $1/2$ en los solitarios.

Se trata de una verificación de las cuentas bajo hipótesis explícitas. La estructura de los patrones, las cotas de pesos, los intercambios y las cubiertas finales siguen en papel. Ejecuté lake build Erdos.P167Pattern y #print axioms en los tres resultados, sólo con los mismos tres axiomas usuales.

## Etiquetas de Cayley

[P167Cayley](../../lean/Erdos/P167Cayley.lean) verifica tres pasos de [cayley](cayley.md) con tipos y grupos abstractos.

* balanced es la igualdad módulo cinco de las cuentas de orígenes y destinos en cada etiqueta. cycle_orders prueba que tres pasos sin lazos en equilibrio sólo admiten los dos órdenes cíclicos. directed parte de ese equilibrio y del cierre en el grupo y exige que los dos pasos sucesivos por tres etiquetas distintas no conmuten. Obliga al orden correcto.
* recover obtiene el traslado de tres vértices cuando dos pasos sucesivos usan ya el mismo parámetro de pendiente. Se toma como $p(x,i)$ la etiqueta grupal ampliada $(p_i,ix)$ de la prueba. unique_copy muestra que dos copias que contengan una misma arista orientada son idénticas si los pasos ampliados identifican sus dos extremos de plantilla y su pendiente.

La construcción de la ley mediante producto exterior, la inyectividad de pasos y la falta de conmutación en ese grupo concreto, la esfera de Behrend, las igualdades de los óptimos y la estimación de vecinos comunes siguen en papel. Ejecuté lake build Erdos.P167Cayley y consulté los axiomas de directed, recover y unique_copy. Sólo apareció propext. El [ensayo finito](../../experiments/167/cayley.py) usa todas las aristas de seis etiquetas, incluyendo diferencias divisibles por cinco.

## Redondeo y estados de los bloques

[P167Dual](../../lean/Erdos/P167Dual.lean) verifica tres pasos de [dual](dual.md). another_odd se aplica a las aristas incidentes con un extremo de una presunta frontera de tamaño uno. Cada cara contribuye una suma par, luego si una arista tiene carga uno debe haber otra de carga impar. components suma las estimaciones de los empaquetamientos sobre componentes con la pérdida indicada y rounding da (2) y la consecuencia entera bajo el conteo de cargas, la cota de empaquetamiento y la de corte. La aplicación del teorema de independencia, el análisis geométrico, la reconstrucción finita de enlaces, la cuenta de cargas y el argumento de corte quedan fuera del módulo.

[P167Jota](../../lean/Erdos/P167Jota.lean) verifica la composición de [jota §3](jota.md). En compose, I son los índices de bloques, U los triángulos exteriores contenidos en la unión de sus aristas y ask i t la intersección de t con el bloque i. Se suponen tres unidades por petición global, la validez del estado inicial, la inclusión del estado en la compra, el precio y la propiedad de transición cuando la petición queda sin cubrir, incluyendo la petición vacía. Se toma una subfamilia X de tamaño máximo con estados válidos, peticiones disjuntas por bloque y carga total tres veces su tamaño. Se deduce que sus cubiertas en conjunto tocan U y que la suma de precios no supera $7|I|+12|X|$. El lema estimate prueba la cuenta final de (1) a partir de la cota de empaquetamiento y las de las dos cubiertas. El verificador finito local de J, la cobertura de cada triángulo interno, la posibilidad de conservar cinco triángulos por bloque y el uso del corte y del resto R siguen fuera de Lean.

Ejecuté lake build de los dos módulos y consulté los axiomas de los cinco enunciados mediante #print axioms. Sólo dependen de propext, Classical.choice y Quot.sound.
