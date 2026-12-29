# Alcance de Lean para el 761

29 de diciembre de 2026 UTC. [P761](../../lean/Erdos/P761.lean) demuestra por compresión de una coordenada la desigualdad de recuento de [orientaciones §1](orientaciones.md).

Fijar el conjunto E de aristas, una dirección de referencia en cada una y una familia C de pares (soporte, conjunto de signos positivos). Un elemento A de la potencia de E registra las aristas con signo positivo. Para cada ciclo simple se incluyen ambas orientaciones cíclicas en C. Evitar todos los patrones es entonces exactamente ser acíclica. La conversión de un grafo a esta familia de patrones queda en papel.

En `Avoid C Q A` los patrones prohibidos se cambian obligando a tener signo positivo en todas las coordenadas de Q que pertenecen a su soporte. El lema `force_one` demuestra que agregar una coordenada e a Q no baja el número de asignaciones admisibles. Se conserva cada asignación si sigue permitida, y si deja de estarlo se quita e de A. Si dos preimágenes chocaran, serían A y A sin e, ambas admisibles originalmente. En tal caso cualquier nuevo patrón que prohibiera A habría prohibido originalmente a una de esas dos, según el signo de e. El teorema `orientations_le_forests` itera la compresión y obtiene como cota el número de subconjuntos de E que no contienen ningún soporte de C.

Se ejecutaron `lake build Erdos.P761` y `#print axioms Erdos.P761.orientations_le_forests`, con las dependencias habituales `propext`, `Classical.choice` y `Quot.sound`. El módulo no verifica la parte probabilística de [bosques](bosques.md), la densidad de grafos críticos ni la inducción en el número de colores.

## Comparación con el árbol regular

[P761Support](../../lean/Erdos/P761Support.lean) comprueba el signo de la forma cuadrática una vez calculado el hessiano de [exacto §1](exacto.md), tras multiplicarlo por $d(d-1)^2$, y la suma algebraica de §3. El lema `support_sum` admite además una reserva local no negativa como la de §4. En su notación tomar $a=\alpha$, $L=\lambda$, $y=y_*$ y para cada grado b el término de reserva igual a $b g_b/2$. Las hipótesis de monotonía global, recta local y condiciones de poda se introducen como desigualdades reales. El paso al límite, las derivadas, la verificación de esas hipótesis en el grafo y el acoplamiento probabilístico quedan en papel.

Se ejecutaron `lake build Erdos.P761Support` y `#print axioms` sobre los tres lemas. Sólo se usan `propext`, `Classical.choice` y `Quot.sound`.

## Desplazamientos de ternas

[P761Triple](../../lean/Erdos/P761Triple.lean) y [P761Alphabet](../../lean/Erdos/P761Alphabet.lean) demuestran la cota constructiva $L\le V_3(q)$ de [tuplas §§1–2](tuplas.md). En el primer módulo se parte de una sucesión de ideales con un par distinto de maximal y color por cada repetición salvo la última. Se muestra que, al dar a cada terna la etiqueta de la construcción, todo conjunto finito monocromático no vacío tiene un vértice de grado a lo sumo uno. El predicado de adyacencia sobre ternas válidas es la disyunción de los dos sentidos de desplazamiento. La condición sobre todos los conjuntos equivale a inducir bosques. De haber un ciclo sus vértices tendrían grado mínimo dos, y todo bosque finito no vacío tiene un vértice de grado a lo sumo uno.

El segundo módulo construye esa sucesión para todo tipo finito no vacío C de colores. El alfabeto tiene un símbolo por ideal booleano y otro por cada par formado por un maximal y uno de sus colores. El orden se obtiene por cardinal decreciente, colocando dentro de un mismo tamaño las copias con par antes de las copias terminales y completando los desempates por una numeración inyectiva. No se necesita contigüidad de un mismo ideal entre ideales del mismo tamaño. Se pasa por isomorfismo de orden a los enteros de cero a L menos uno. El teorema final es `Erdos.P761.Triple.triples` y no presupone la existencia de bloques. La equivalencia abstracta de la propiedad de grado con ser bosque, los cálculos asintóticos, el caso de tuplas de longitud distinta de tres y las cotas superiores quedan en papel.

Se ejecutaron `lake build Erdos.P761Alphabet` y `#print axioms Erdos.P761.Triple.triples`. Las dependencias son `propext`, `Classical.choice` y `Quot.sound`.

## Recuperación de controles de Kneser

[P761Kneser](../../lean/Erdos/P761Kneser.lean) prueba el paso de [Kneser §1](kneser.md) que recupera los extremos grandes D a partir de las ausencias libres F y los extremos pequeños C. El predicado Controls exige que F sea disjunto de los controles, que todo elemento de C preceda a todos los de D y que cada extremo de ambos conjuntos esté en una pareja de rangos iguales con $2c$ símbolos ocupados en el intervalo circular. El lema recover_rank calcula el rango desde la derecha eliminando las ausencias de F. El lema rank_lt prueba la monotonía estricta allí donde se necesita, y recover_large la unicidad de D. No se exige unicidad de controles para una misma arista.

Se ejecutaron lake build Erdos.P761Kneser y #print axioms Erdos.P761.Kneser.recover_large con sólo propext, Classical.choice y Quot.sound. La existencia de controles es parte de la definición de Kaiser y Stehlík usada en papel. La inversión de intercambios, la cromaticidad del testigo, el recuento y las cotas probabilísticas permanecen en papel.

## Parejas frecuentes en Kneser

[P761Stars](../../lean/Erdos/P761Stars.lean) comprueba el paso de [estrellas §2](estrellas.md) que obliga a cortarse dos parejas frecuentes. El predicado Sparse exige que para cualesquiera dos subfamilias disjuntas de una clase, de tamaño al menos $\ell$ cada una, exista un miembro de la primera que intersecta estrictamente más de un cuarto de la segunda. Se deduce de la propiedad A en papel tomando $\ell$ miembros de la primera. El lema count_touch excluye a lo sumo $|a|D_3$ miembros del núcleo de una pareja para evitar tocar un conjunto a disjunto de esa pareja. El teorema frequent_intersect prueba la intersección usando el umbral $16(kD_3)+4\ell$. No se formalizan la existencia de la orientación, los estados mínimos, las deducciones asintóticas ni la fórmula de colores.

Se ejecutaron lake build Erdos.P761Stars y #print axioms Erdos.P761.Stars.frequent_intersect con sólo propext, Classical.choice y Quot.sound.

## Capas de Mycielski

[P761Layers](../../lean/Erdos/P761Layers.lean) verifica la parte discreta de [esfera §§3–4](esfera.md). En cada coordenada se da el estado m y un booleano op que indica si el signo de la coordenada difiere del signo del punto. La función layer usa la paridad de la diferencia con la altura. Allowed deja variar las reservas entre cero y uno. Near expresa que los estados difieren a lo sumo en uno, los indicadores de signo son distintos cuando algún estado es positivo y al reservar un índice en un lado el otro queda sin reserva y a estado cero. El lema adjacent obtiene la regla de conservación de una arista. En complete se añade que el ápice posterior corresponde a un estado final del grupo anterior, sin reserva y con indicador de signo opuesto. El resultado prueba la condición (2) para cualesquiera dos miembros.

Se ejecutaron lake build Erdos.P761Layers y #print axioms Erdos.P761.Layers.complete con sólo propext, Classical.choice y Quot.sound. La interpretación del predicado Linked como arista del grafo se demuestra en papel. Permanecen en papel la elección de índices y reservas sobre la esfera, la proximidad y las cotas de estados, Tucker, el lema local y las conclusiones de número de colores.

## La clase de capas pares

[P761Even](../../lean/Erdos/P761Even.lean) comprueba la deducción del criterio de bosque para la última clase de [esfera §6](esfera.md). Se dan el índice de nacimiento, la lista de capas y la relación de adyacencia. Los supuestos de EvenGraph expresan alturas positivas, paridad, índices de nacimiento distintos entre vecinos, la condición (2) en el orden de nacimiento y unicidad del descendiente del ápice posterior dada su lista de capas. Este último supuesto sólo se exige para índices posteriores al de algún vértice, porque en el índice inicial puede haber distintos vértices del prefijo. El lema zeros muestra que las capas de una arista posteriores al segundo nacimiento son cero. El teorema EvenGraph.degree_one obtiene un vértice con a lo sumo un vecino en cada subfamilia finita no vacía. Un ciclo sería incompatible con ese criterio.

Se ejecutaron lake build Erdos.P761Even y #print axioms Erdos.P761.Layers.EvenGraph.degree_one, con sólo propext, Classical.choice y Quot.sound. La verificación de los supuestos para los descendientes, la partición por capas impares y el recuento de colores siguen en papel.
