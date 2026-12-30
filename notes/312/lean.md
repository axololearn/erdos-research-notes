# Alcance de Lean para el 312

30 de diciembre UTC. Se compiló [P312](../../lean/Erdos/P312.lean) y se comprobó con #print axioms que las tres declaraciones usan propext, Classical.choice y Quot.sound.

* En [masa §3](masa.md), samples verifica el conteo por incidencias. H representa los enteros redondeados, S las muestras de primos y A las listas de residuos permitidas. Cada entero ha de pasar al menos una fracción 1/r de las muestras y para cada muestra el código debe ser inyectivo en los que pasan. La probabilidad sin reposición y la inyectividad por el teorema chino se prueban en el texto.
* En [frecuencias §2](frecuencias.md), outside da el argumento de unión para elegir una proyección. Se da por entrada la cota de cardinal de la intersección de cada hiperplano con la caja de coeficientes.
* En [frecuencias §3](frecuencias.md), degree suma las cotas de grado de los cortes elegidos desde sus cantidades, usando $8a+jb\le d$ como entrada. La selección de ecuaciones y las estimaciones asintóticas son escritas.

No se formalizan en este módulo la estimación de las curvas, el análisis de Fourier ni la implicación para multiconjuntos.

## Control finito separado

Se ejecutó con Python 3 [check_sampling.py](../../experiments/312/check_sampling.py). Con doce primos y muestras de tres sin reposición toma $0\le h<1001$ y radios uno, dos, tres y cuatro. Resultan 5, 40, 194 y 441 enteros que pasan al menos la mitad de los tests, con 500, 1605, 6204 y 14906 incidencias respectivamente. Se comprueban las cuotas, la inyectividad en cada muestra y el resultado combinado. También se verifica la norma de coeficientes de los polinomios de Chebyshev hasta grado mil. Estos ensayos son finitos, independientes de los tres resultados de Lean.

## Cocientes y separación

[P312Windows](../../lean/Erdos/P312Windows.lean) se compiló con un hilo y #print axioms para ambas declaraciones dio propext, Classical.choice y Quot.sound. Son dos variantes **enteras** de [proyecciones §§4–5](proyecciones.md). Se pueden tomar como radios los techos de los anchos y como x el piso del parámetro real al aplicar estos dos lemas. En efecto la cota (2) se mantiene, $2\lceil H\rceil<m$ para x real suficientemente grande y $\sum_i1/\lceil H_i\rceil$ pierde a lo sumo un factor dos.

* nearest da la unicidad de cada coordenada con error mínimo a partir de la cota multiplicada por m.
* apart deduce la separación $3p/4$ si se entrega una coordenada con combinación entera no nula, suponiendo la cota de errores multiplicada por x y el presupuesto $4\sum_i|b_i|H_i\le x$. Con los redondeos se pide este presupuesto sobre los techos de los radios y el piso de x. La versión sin redondeo está demostrada en el texto, sin formalizar aquí.
* No se formalizan el paso desde el cuerpo, los teoremas externos de planitud y pendientes, ni la extracción de las formas independientes.

Ensayo separado [width.py](../../experiments/312/width.py), Python 3 y fracciones exactas. Con seis primos de 11 a 29, todas las multiplicidades $p-1$ y $\epsilon=1/12000$, se generan formas no negativas por redondeo en centros de 1 a 60000. Entre ellas, tras los filtros de amplitud, mediana y ancho, quedan once formas distintas de ancho menor que cinco. Se comprueba la desigualdad por transferencia de capacidad, la estabilidad del redondeo al centrar en la mediana y 660 desigualdades de separación por parejas antes de imponer el presupuesto. Es un control local de §§4–5 de proyecciones, sin pretensión de que el cuerpo del ensayo carezca de puntos enteros.

## Sustituciones en cajas

[P312Batches](../../lean/Erdos/P312Batches.lean) compiló con un hilo. #print axioms dio propext, Classical.choice y Quot.sound en ambas declaraciones. En [lotes §1](lotes.md), two demuestra que dos parejas consecutivas no pueden ser inútiles a la vez mediante la construcción del cuarto subconjunto. En small se toman las primeras $2r+1$ posiciones de la lista estrictamente ordenada con $r=2^{n-1}-1$. Se recibe como hipótesis que en cada terna empleada sólo su posición intermedia puede tener valor estrictamente entre los otros dos para subconjuntos del primer elemento. Se concluye la existencia de un paso útil con pérdida a lo sumo S/r. El alcance no incluye el caso de empates, el cambio material de coordenadas ni la iteración y sus aplicaciones.

[Lotes en Python](../../experiments/312/lotes.py) construye candidatos de un paso para (4) de la nota. Se ensayaron 900 cajas enteras de uno a nueve interiores con semilla 312, y los 27 ejemplos de aproximación al factor óptimo con los mismos tamaños y $M_0=5,30,10000$. Todos los candidatos elegidos alcanzaron algún borde con descenso entre cero y la cota. El programa no demuestra la cota general. La mejora de §4 no se formalizó en los dos lemas anteriores.

## Crecimiento de potencias

[P312Powers](../../lean/Erdos/P312Powers.lean), seis lemas compilados con un hilo, con propext, Classical.choice y Quot.sound por #print axioms. Se verifica el paso de Plünnecke con penalización de [potencias §2](potencias.md) sobre cualquier álgebra conmutativa de dimensión finita sobre un cuerpo. En el texto se aplica a las funciones reales sobre un conjunto finito y se puede redondear $K=12l^A$ hacia arriba al entero m, sin cambiar los exponentes para n suficientemente grande.

* cut demuestra la identidad de dimensión con núcleo restringido. increment deriva la fórmula al añadir un generador. transports verifica el transporte del espacio de solapamiento al multiplicar por V, sin exigir que el generador sea invertible.
* growth deduce (1) para todo espacio Z por inducción sobre un conjunto finito de generadores, bajo la condición Minimal que sólo compara con subespacios del elegido. powers itera. select elige el subespacio y demuestra simultáneamente $m(\dim V-\dim U)\le\dim(V^2)$ y $\dim(UV^k)\le m^k\dim V$ para todo k.

La restricción al soporte común y las partes de la prueba por proyecciones, trazas y valores singulares siguen en papel, igual que la aplicación a fracciones unitarias.
