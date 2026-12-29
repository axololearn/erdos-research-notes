# Alcance de Lean en el 128

[P128Half](../../lean/Erdos/P128Half.lean) contrasta los pasos locales de [volumen](volumen.md). Los nombres se encuentran en Erdos.P128.Half.

* transfer y both dan la desigualdad de traslación de §3 con umbral t arbitrario no negativo, incluidos los dos vectores de cargas con extremos de aristas indexados. La identificación de la cuota con los mayores pesos al elegir el umbral ordenado, así como el traslado desde el grafo a sus fibras, siguen en papel.
* endpoint da la desigualdad cuadrática de §1 para el desplazamiento en las dos direcciones. No formaliza la existencia del óptimo ni la iteración del redondeo.
* Example.split, coeff y bounds comprueban las dos cargas del primer reparto de §6 y su control incluso para un tamaño menor en la clase 0. La lista explícita de aristas está orientada por índice creciente, por lo que sólo el primer extremo puede ser 0. El reparto está en sextos y los costes multiplicados por 36.
* Example.mono verifica por reducción en el núcleo las dos listas de aristas interiores del segundo reparto. Example.eleven da el control numérico por $N^2/52$ escribiendo $Z=N-18t$. El paso de productos de tamaños de clase a los costes mayorados en ese lema es el recuento escrito de §6.

El módulo no certifica la tabla ni la generación por nauty ni el teorema para todo grafo sin triángulos. No se introducen hipótesis sobre el funcionamiento del programa en Lean.

Compilación local con lake build Erdos.P128Half y consulta de axiomas para los ocho enunciados descritos. Sólo figuran propext, Classical.choice y Quot.sound o subconjuntos.

## Dos capas y estabilidad

[P128Double](../../lean/Erdos/P128Double.lean) compila sin avisos. Las consultas de axiomas de sus ocho lemas dieron sólo propext, Classical.choice y Quot.sound. Los nombres están en Erdos.P128.Double.

* interpolate da la cota del término adicional al interpolar los costes de las dos medias partes de H en (2) de [doble](doble.md). discriminant comprueba la desigualdad cuadrática suponiendo la identidad de discriminante nulo y la positividad del parámetro.
* larger trata (4) cuando $h\ge p$, a partir de $4z\le ap$. remove comprueba la implicación estricta de (5). slope compara las dos ramas para $(B+E)/l$, usando como entradas las desigualdades de coste escritas para cada rama.
* certificate comprueba la implicación desde las dos últimas alternativas de §4 hasta la no negatividad que contradice (6). Las alternativas se **suponen en este paso local**. Su prueba por cajas está en Python y no se incorpora como axioma de Lean.
* low verifica la cota (8) de [estabilidad](estabilidad.md) a partir de la desigualdad del coste y de los intervalos de los parámetros. final_step verifica la disponibilidad de masa y la desigualdad final en la tercera mitad.

Siguen en papel la selección de vértices y capas, el promedio y la varianza, la inducción, la derivación de los intervalos numéricos, el ensamblaje de todas las desigualdades y el redondeo. El alcance de estos lemas es local, no constituyen una formalización del teorema para cintura impar siete.

## Caracteres de orden cinco

[P128Five](../../lean/Erdos/P128Five.lean) se compiló y verifiqué sus siete lemas por consulta de axiomas, obteniendo sólo propext, Classical.choice y Quot.sound. En Erdos.P128.Five, linear comprueba (2) de [cinco](cinco.md), positive la identidad y el signo de la cúbica y cost la conclusión estricta para la expresión (3). shifted, shifted_mean y shifted_range comprueban la carga, la media y el intervalo de la corrección dentro de una clase. Se introducen en esos pasos las masas y los márgenes de las aristas dirigidas y del indicador independiente. round suma la forma de las cinco clases y el coste de la corrección y aplica las cotas anteriores.

Los teoremas de Cai y colaboradores y de Reiher y Zotova son dependencias del argumento en papel. El módulo no establece la hipótesis espectral, la identificación de los márgenes por regularidad, la clasificación, la existencia del carácter, la del independiente o el redondeo final del grafo. Comprueba implicaciones numéricas y de sumas finitas sin añadir axiomas.

## Siete clases

[Erdos.P128Seven](../../lean/Erdos/P128Seven.lean) compila. En el espacio de nombres Erdos.P128.Seven, upper trata la rama que paga E, equitable cierra la cota de .2176 y forcing y quotient dan la reducción escalar de [siete](siete.md) en .2323. El segundo de estos últimos muestra que, una vez reducido a $B\le 3/7$, un fallo fuerza $A>3/14$, $A+B>4/7$ y $C>0$ si $A\le2/7$. Los cuatro usan sólo propext, Classical.choice y Quot.sound. No formalizan el paso de grafos a clases, los resultados externos, las raíces cúbicas, el argumento con Kneser y la progresión, ni el redondeo.

## Una arista

En [P128Edge](../../lean/Erdos/P128Edge.lean) compilé y revisé seis enunciados, todos con propext, Classical.choice y Quot.sound. La referencia es [arista](arista.md).

* larger actualiza el cuadrado completado al coeficiente siete. mix da (7) con la tangente como entrada y b como integral del déficit ponderado.
* small verifica el caso $h\le p$ del pago, usando C para $B/q^2$. bad verifica el coste de un fallo de la segunda condición cuando $h\ge m$, bajo la desigualdad de umbral para w.
* edge_exists formaliza el argumento de suma que fuerza una arista buena. Se introduce como hipótesis el doble recuento de grados si no la hubiera, y se requieren la cota inferior puntual y la superior de la suma. fill verifica la cota sobre el coste de cubrir la masa faltante dividida por $y/2$, usando K para $4q/k$.

La inducción, el recuento desde el grafo, las exclusiones por paseos, la selección de conjuntos y las dos verificaciones de intervalos siguen en papel o en el programa. El teorema completo no está en Lean.

Para [residuo](residuo.md) agregué después dos lemas en P128Edge. independent da la cota de la masa de un independiente en un resto a partir de la desigualdad condicional para su coste y la holgura del cuadrado. remainder_small verifica el límite inferior de pago final con las entradas del argumento de la derivada. Recompilé los ocho enunciados y comprobé los mismos tres axiomas. La verificación de las cajas se mantiene en Python.

Última compilación conjunta del 29 de diciembre, 21:49 UTC, con lake build Erdos.P128Half Erdos.P128Double Erdos.P128Five Erdos.P128Seven Erdos.P128Edge. Completada sin errores.
