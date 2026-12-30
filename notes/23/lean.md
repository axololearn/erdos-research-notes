# Alcance formal del 23

29 de diciembre de 2026 UTC. [Erdos.P23Pairs](../../lean/Erdos/P23Pairs.lean) compiló con lake build. Comprobé por separado los axiomas de las diez declaraciones. Sólo figuran propext, Classical.choice y Quot.sound.

* cancel demuestra la cancelación de sumas dobles finitas para una relación simétrica y masas arbitrarias. local_pair es (1) de [parejas](parejas.md) con $s=2/3,K=3$.
* no_pentagon y cheap son las dos estimaciones locales de [precio §5](precio.md). maximize, condition y cubic demuestran el máximo en t y las desigualdades racionales para $b=200/5931$. bound combina el tramo pequeño y el grande. lower_root verifica la factorización por sustitución utilizada en el caso del máximo real.
* combine deduce $\beta\le200/5931$ de las dos estimaciones agregadas por arista tras multiplicar por M. Sus hipótesis incluyen esas estimaciones en un único mínimo y la simetría de la relación. Se usa una masa total estrictamente positiva para el último paso.

No están formalizados la traducción de grafos a esas sumas, la construcción de cortes, el argumento de masas fraccionarias, la inducción ni los resultados con pentágonos deducidos del programa y fuentes externas. El módulo no verifica el teorema completo.

## Aritmética de la versión sin fuentes externas

[Erdos.P23Rates](../../lean/Erdos/P23Rates.lean) compiló y se verificaron sus cinco declaraciones mediante la misma consulta de axiomas. En [precio §6](precio.md), cycle verifica la cota por $7/125$ a partir de la expresión en p. small, first y second dan la cota por $47/1250$ en los dos tramos de M, con certificados de cuadrados independientes del programa. threshold comprueba la deducción de $1/25$ a partir de la cota agregada y el supuesto sobre P y H. El recuento de paseos y la prueba de esa cota agregada permanecen en papel.

## Cinco cortes del núcleo

[Erdos.P23Core](../../lean/Erdos/P23Core.lean) compiló y sus ocho declaraciones pasan la consulta individual de axiomas con los tres usuales. Para [núcleo](nucleo.md), extremum acota el valor de (2) tras concentrar en una arista. first y second verifican (3). charging prueba (5) para una matriz simétrica de pesos en un conjunto finito, con masa total de vértices positiva, cotas de fila y la desigualdad de extremos requerida. Usa charge como paso escalar. finish trata los dos tramos de D después de la agregación y constants verifica las constantes del 6.36%. Para [sustitutos](sustitutos.md), balances verifica (2) a partir de las dos identidades y de la cuenta de costes agregados. La concentración que reduce a una arista, la realización de los cinco cortes y el intercambio en los pentágonos siguen en papel.

## Cubierta por casos

[Erdos.P23Cover](../../lean/Erdos/P23Cover.lean) compiló con los tres axiomas usuales en sus cuatro declaraciones. En [censo](censo.md), branch comprueba la disyunción de dos casos por comparación, neighbor el signo de la columna auxiliar, cover la conclusión de la hoja para conjuntos finitos arbitrarios de filas y columnas, con una función auxiliar que se supone de producto escalar no negativo, y density la sustitución numérica final. No se incluyen la generación, los árboles concretos, la comprobación de sus datos ni el teorema externo en Lean.

## Dirección de arista

[Erdos.P23Gram](../../lean/Erdos/P23Gram.lean) compiló y las siete declaraciones pasan la consulta de axiomas usual. Para [esfera](esfera.md) se comprueban la identidad del polinomio, las dos cotas puntuales de la aproximación cuadrática de la adyacencia y el paso final desde el coeficiente 546 con el umbral .31244. Para [Gram](gram.md) se comprueban los presupuestos escalares de las raíces cuadradas y el paso final con los gastos de los dos momentos y la ganancia del primero con signo negativo. No se formalizan las integrales, el redondeo ni el teorema espectral.

La ampliación del mismo archivo ya compila con dieciséis teoremas en total, todos con los tres axiomas usuales. Para [Gram §4](gram.md), q_nonedge y q_edge dan los dos errores del nuevo polinomio cúbico. triangle y triangle_loss pasan de la cota sobre la suma de tres productos al control de la pérdida. unrestricted verifica la última cuenta con los presupuestos actualizados. Para [igualdad](igualdad.md), equality_masses resuelve el sistema lineal de masas. positive_part, attain y dual dan el certificado cuadrático de la optimización sobre los autovalores y su suma en un conjunto finito. La equivalencia entre la formulación espectral y la matricial bajo las simetrías sigue en papel.

## Variaciones en los pesos y el soporte

[Erdos.P23Variation](../../lean/Erdos/P23Variation.lean) compiló y se consultaron las cuatro declaraciones con `#print axioms`, con propext, Classical.choice y Quot.sound. Para [inserción §1](insercion.md), insert_bounds deduce las dos cotas de (2) de la desigualdad de mezcla, del mínimo en los costes y de la media de las cargas antiguas. Para [margen §§2–3](margen.md), separation deduce la separación a partir del control de masa y Mantel, variation prueba la identidad del segundo momento para sumas finitas y field_zero comprueba la anulación numérica del término positivo. No se formalizan minimax, grafones, compacidad, las perturbaciones admisibles ni el paso a soporte finito. En [siete](siete.md) la homología, los programas y la cota de rango permanecen fuera de Lean.

## Vecindades comunes

[Erdos.P23Codegree](../../lean/Erdos/P23Codegree.lean) compiló y las cinco consultas de axiomas devolvieron propext, Classical.choice y Quot.sound. Para [holgura §5](holgura.md), threshold da las tres comparaciones del umbral, maximum y consecutive las dos inferencias de (6) bajo la cota de gasto conjunto, charges y cost la cota cuadrática en ocho posiciones y el presupuesto escalar para el corte. Faltan en Lean las inclusiones y disjunciones de vecindades, la clasificación, el argumento espectral y la construcción del corte.

## Umbral estricto de dos diecisieteavos

[Erdos.P23Sharp](../../lean/Erdos/P23Sharp.lean) acompaña [diecisiete](diecisiete.md). Los lemas threshold, firstCase, propagation, losses, residual y cost resuelven los presupuestos escalares en el extremo mejorado. classification genera directamente las dieciséis cuaternas maximales de cuatro índices diferentes del modelo de Clebsch recorriendo posiciones crecientes, comprobando la falta de aristas entre ellas y que tocan todo vértice restante. allWitnesses comprueba en cada cuaterna una etiqueta débil con dos testigos que sólo ven a ésta dentro de la cuaterna y que entre las dieciséis ninguna que sea disjunta de la dada puede contener a ambos. Aquí y en grotzsch se usa reducción del núcleo, sin evaluación nativa. grotzsch comprueba sobre once índices la masa total diecisiete, simetría, ausencia de lazos y triángulos, la distinción de vecindades y el mínimo dos de vecinos comunes ponderados para las no aristas.

La identificación de las clases de un grafo arbitrario con el modelo finito, la traducción de la tabla a la desigualdad para cada clase y la justificación de los gastos y cortes generales siguen en papel.
