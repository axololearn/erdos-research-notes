# Alcance en Lean del 719

30 de diciembre de 2026 UTC. [P719Order](../../lean/Erdos/P719Order.lean) compila con `lake build Erdos.P719Order`. Los tres `#print axioms` devuelven únicamente `propext`, `Classical.choice` y `Quot.sound`.

* `deletion` verifica la desigualdad condicional para [orden §1](orden.md), multiplicada por los denominadores. Con r, n y t reales y $0\le t\le n-r$, al borrar una posición ajena a un conjunto de mínimo t hay t posiciones que lo reducen en uno y $n-r-t$ que lo mantienen. La función `score` es n veces el coste del conjunto.
* `estimate` suma sobre una subfamilia de una población finita, tomando como entrada la cota para la suma de mínimos que se obtiene al contar filas y agruparlas por suma modular. `conclusion` combina esa hipótesis con $29rD\le nN$ y el margen $T>N(S_{r,n}+1/29)$, y deduce la desigualdad estricta.

No se formalizan el muestreo uniforme de subconjuntos, los recuentos que implican las hipótesis, las construcciones de comparación con Turán, el argumento de caminos ni el enunciado general.

## Tres listas

[P719Cycle](../../lean/Erdos/P719Cycle.lean) compila. Los lemas `help`, `left` y `right` verifican por cancelación en un grupo abeliano la recuperación del punto a partir de la suma y una cara de ayuda de [la construcción](ciclica.md). No requieren axiomas. `lost` prueba por doble conteo que al recorrer una constante común en el grupo finito la pérdida acumulada es la suma de las cantidades de completaciones malas por adición. `charge` verifica la deducción de (1) a partir de (3) y las tres cotas para las listas, con Z, W, N, H y M iguales a q veces z, w, $\nu$, H y M de la nota, L igual a la suma de d sobre las bajas, y P sin escalar. Los dos últimos lemas usan sólo los tres axiomas estándar.

Siguen en papel las particiones de las ternas, los tipos de ayuda que hacen disjuntas las listas por dentro, la identificación de las pérdidas y las cotas de tamaño de los empaquetamientos concretos.

## Dos realizaciones

[P719Roots](../../lean/Erdos/P719Roots.lean) compila. En [raíces §4](raices.md) cada variable en los ciclos incompatibles presenta dos peticiones. La función hits indica si una petición prescribe protección en S. El lema position comprueba la identidad puntual sin axiomas y balance deduce la comparación exacta de pagos sumando las peticiones de todos los ciclos incompatibles. Se supone conocida la cuenta de peticiones a S igual al número de variables más el de ciclos. El lema cross deduce (1) en alguna de las dos realizaciones a partir de las cotas de cubierta y emparejamiento en términos de los óptimos residuales cruzados. Estos dos lemas usan únicamente los tres axiomas estándar. Siguen en papel la construcción de raíces, la selección de peticiones y su recuento mediante las parejas, los isomorfismos residuales, la hipótesis sobre ciclos y la transferencia a las familias.
