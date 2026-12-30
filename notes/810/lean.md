# Alcance de la formalización para el 810

30 de diciembre de 2026 UTC. [P810Centers](../../lean/Erdos/P810Centers.lean) se compiló con lake build Erdos.P810Centers. Las consultas de axiomas de disagreement, recover e induced dan lista vacía. Para distance se obtienen propext, Classical.choice y Quot.sound.

El predicado Matrix formaliza inyectividad de los emparejamientos de cada color y exclusión de una pareja de esquinas opuestas del mismo color en todo rectángulo lleno. Para los lemas no hace falta formalizar unicidad del color de una celda, que sí se tiene en la aplicación. forward y backward indican la existencia de un testigo para los dos productos de [centros §3](centros.md). En la aplicación valen cero o uno porque el color es un emparejamiento.

* disagreement comprueba la discrepancia positiva por camino alternativo. recover recupera los extremos con sólo fijar el centro y el color.
* induced verifica el paso local para la extracción. Un par conservado en la etiqueta y no conecta dos extremos cubiertos por otra etiqueta w si se han excluido los caminos por ella. No se formaliza el coste global de borrar.
* distance verifica [colisiones (2)](colisiones.md) con X,Y las listas de etiquetas que cubren los dos extremos antes de complementar los bits de la derecha. El índice i es la etiqueta de la arista y se borra de la intersección para obtener las interferencias.

El promedio de paletas, las otras cuentas globales, el muestreo, la estimación de entropía y las conclusiones de densidad permanecen en papel.

## Comprobación finita adicional

[centers.py](../../experiments/810/centers.py) aprovecha las 1282 matrices propias del censo de energy.py y el testigo de orden 14. Suma las entradas, las discrepancias D, los defectos de soporte L y las incidencias del camino alternativo. En el orden tres verifica también la primera separación para todas las sublistas de centros y todos sus órdenes, por comparación exacta con la esperanza. Se obtuvo

~~~text
1282 [5355, 10452, 7620, 864]
(84, 534, 0, 163)
~~~

El testigo de catorce ilustra que las discrepancias de soporte nulas no impiden otras discrepancias. Estas pruebas finitas no intervienen en las cotas asintóticas.

## Corona separada

[P810Shell](../../lean/Erdos/P810Shell.lean) se compiló con lake build Erdos.P810Shell. En un grupo abeliano, Edge representa los pares cuya diferencia tiene el color fijado. unique da unicidad del color, rainbow la propiedad Matrix anterior cuando no hay ternas no constantes en el conjunto de diferencias. En un espacio de coordenadas reales, parallelogram y separated dan [el paso geométrico de una corona §2](una-corona.md), con R el radio exterior al cuadrado y gap la separación en distancia cuadrada. Las consultas de axiomas dan ninguno en unique, propext y Quot.sound en rainbow, y los tres habituales propext, Classical.choice y Quot.sound en los dos últimos. No están formalizados el cambio a enteros, el promedio, los volúmenes, la optimización ni las cotas asintóticas.

## Productos y acciones

[P810Products](../../lean/Erdos/P810Products.lean) se compiló mediante lake build Erdos.P810Products. Las consultas de axiomas dieron propext para opposite y square, propext y Quot.sound para lift y además Classical.choice para stabilizer.

* opposite y square verifican el paso final del [cuadrado de productos §4](productos.md). La igualdad de los productos en el conjunto de entradas implica igualdad de colores bajo la premisa product. La geometría de la línea combinatoria queda en papel.
* En [acciones §1](acciones.md), lift construye la permutación h y verifica que fija la base y da la identidad (2). stabilizer cuenta los traslados disjuntos de H dentro de un conjunto Q que en la aplicación es la quinta potencia del grupo aproximado. Las premisas fijan las evaluaciones, la inclusión de los productos y los testigos de la acción.

No se han formalizado Tao, Breuillard–Green–Tao, Hales–Jewett, las podas, los argumentos de energía ni los corolarios asintóticos.

## Separación por una banda vacía

[P810Gap](../../lean/Erdos/P810Gap.lean) compiló con lake build Erdos.P810Gap. Consulté from_band, equiv, coherent, unique, local_assoc y cancel, todos con propext, Classical.choice y Quot.sound. El módulo comprueba las desigualdades locales de [escala §5](escala.md) en una distancia de valores reales. L representa la potencia 500 de T. La premisa band de from_band se tiene al aplicar la banda vacía de la potencia 2000 al producto del inverso de dos representantes y un tercero. Se requieren la ley de grupo ambiente, identidad en L, la desigualdad triangular, simetría, diagonal nula, biinvariancia y radio no negativo. Los lemas dan la equivalencia, la independencia de representantes, la unicidad de la clase resultante, la asociatividad si ambas asociaciones están definidas y la cancelación izquierda. No se construyó en Lean el cociente local ni la cobertura ni el caso de distancias con valor infinito.

## Reflexiones y crecimiento del número de matrices

[P810Reflect](../../lean/Erdos/P810Reflect.lean) compiló con lake build Erdos.P810Reflect. Las consultas de axiomas a step, growth y matrices dan propext, Classical.choice y Quot.sound. El signo positivo corresponde a true. flip es la reflexión por una biyección de las orillas. twice y complement verifican la involución y la inversión de los signos sobre la propia biyección. dist y triangle acotan el coste en Hamming total y marks cuenta los negativos en una familia disjunta de colores inicialmente positivos.

En [reflexiones §2](reflexiones.md), step da el crecimiento de una capa a la siguiente contando pares de matriz y letra admitida. growth lo itera. matrices deduce al menos $3^L$ matrices de una familia de permutaciones disjuntas inicialmente positivas con coste de reflexión de a lo sumo $ng$ por color y $0<8Lg\le d$. Las capas están definidas por todas las transiciones sin filtrar. La prueba cuenta sólo las que conservan más de la mitad de positivos en el color fijado antes de reflejar. El valor del coste en la variante perfecta a partir de la ausencia de rectángulos repetidos, el sondeo de filas, la conclusión asintótica y [la ampliación](casi-perfectas.md) siguen en papel.
