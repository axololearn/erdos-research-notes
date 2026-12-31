# Lean en la segunda ronda de 616

31 diciembre UTC. [P616Colors](../../lean/Erdos/P616Colors.lean) verifica el recuento (2) de [colores](colores.md) y las dos reglas numéricas de cambio de pareja en §2. En keep, need es la hipótesis de que no bastan n+1+k colores para todas las etiquetas. Tomamos n como el número de bloques prohibidos. El nivel tier indica i y bad escoge un bloque que invalida la etiqueta cuando no es admisible pero su coste está dentro del presupuesto. Se asumen (1) y el coste adicional específico de compartir un bloque. Resulta que no bastan k colores en las etiquetas buenas. move usa la cota sobre la suma de los excesos de los nuevos pares. No se formalizaron la conexión a las familias, el teorema de Lovász, el ahorro de un color en h=0, las trayectorias ni los ejemplos. Compilé sin avisos y verifiqué con #print axioms que ambos lemas usan sólo propext, Classical.choice y Quot.sound.

## Núcleo de talla 3t

[P616Layer](../../lean/Erdos/P616Layer.lean) corresponde a [capa](capa.md) y [partición](particion.md). Compilación sin avisos y #print axioms de los cinco lemas con propext, Classical.choice y Quot.sound.

* alternative deduce el exceso exterior ≤2 o el salto (3) de la desigualdad al añadir la cuarta fila. propagate recorre cualquier grafo conexo de parejas donde cada paso obedece a las condiciones numéricas de una terna plena o conserva el solapamiento. Se suponen las relaciones entre costes y la conexión. Para stop, i y j son los defectos de las filas de intersección mínima y p,q sus dos solapamientos con G. Se prueba la contradicción final con la cota numérica de la cuarta fila en §2.
* strict verifica la desigualdad polinómica estricta en una posición para z distinto de uno. quadratic prueba que la diferencia de formas de segundo orden es definida positiva.

Siguen en papel la construcción de filas y del grafo, la prueba de conexión, la transferencia de las desigualdades a las entropías, las estimaciones uniformes y espectrales, los teoremas externos y la conclusión del criterio.

## Isometrías

[P616Masks](../../lean/Erdos/P616Masks.lean) compila sin avisos, con propext, Classical.choice y Quot.sound en los tres lemas. Formaliza el argumento finito exacto de [isometrías §3](isometrias.md). Las tallas k,d sustituyen a z y δ antes de normalizar. Para same, si se paga la distancia entera dentro de U, coinciden los exteriores. En impossible, Z es la imagen de la entrada con C y F(A) la imagen de la entrada con A. Se asumen las propiedades de tamaños, exclusión e isometría necesarias para estas entradas y se demuestra la contradicción por los dos cambios. quarters es la cuenta de las tallas ocupadas en e,f,g para la primera forma de §4. No se formalizan las otras comparaciones, la construcción de las entradas, el tratamiento de errores ni las consecuencias asintóticas.

## Pivotes y vecino

[P616Pivot](../../lean/Erdos/P616Pivot.lean) compila limpio y los tres lemas usan sólo propext, Classical.choice y Quot.sound según #print axioms. En changes de [pivotes §3](pivotes.md), p representa la talla final en P y a,b,d,e,f las cinco holguras de A,B,C,E,F. Se asumen la cota inferior y la cota superior combinada con (3). En overlap de [una §4](una.md), u,v son las cantidades de índices en I y fuera de I compartidos por las dos parejas. Se deduce (5) de sus cotas individuales y la maximalidad del tipo. exceptional muestra la única salida aritmética de §5 usando la cota de redondeo y el coste de las cuatro filas. No se formalizan los pasos combinatorios, probabilísticos ni de paso al límite, ni la deducción de las hipótesis desde la condición local.
