# Alcance de Lean para el 153

Desde la raíz de trabajo, con el entorno local de Lean 4.37.0 y Mathlib.

    cd lean
    lake build Erdos.P153Short Erdos.P153Finite

Los módulos de esta cadena compilan. Consulté los axiomas de assembly, bounded_assembly, disjoint_witness, few_bad_words, uniform_all_words, paid_of_bands, sums_card, large_diameter, near_minimum y translated_cost. Sólo se declararon propext, Classical.choice y Quot.sound. No hay hipótesis de investigación añadidas como axiomas.

* [P153](../../lean/Erdos/P153.lean) y [P153Finite](../../lean/Erdos/P153Finite.lean) comprueban el ensamblaje de [máximo](maximo.md) para dos extremos con diferencias disjuntas y un núcleo coloreado. Se prueba la existencia de coloración a partir de una cota de grado y se conserva el cardinal total de listas sin duplicados. No se deduce la existencia probabilística de los paquetes o del núcleo con los grados prescritos.
* [P153Witness](../../lean/Erdos/P153Witness.lean) da la desigualdad de muestreo y el testigo de [arcos §§4–5](arcos.md) a partir del presupuesto finito exacto y de listas de contactos. [P153Bits](../../lean/Erdos/P153Bits.lean) verifica que la uniformidad de hasta d bits da pruebas independientes para etiquetas disjuntas con a lo sumo d posiciones, y una cota de fallo simultánea por conteo del peso dos elevado al número de fallos. Cada grupo de dieciséis pruebas aporta un factor dos. Faltan la cuenta de pendientes, su aplicación al arco, las estimaciones de las etiquetas y el enlace de las cotas asintóticas con ese presupuesto. No se ha formalizado todo el teorema de arcos.
* [P153Gaps](../../lean/Erdos/P153Gaps.lean) cuenta los sitios unitarios de cada hueco. width_consecutive da el valor exacto entre sumas consecutivas y width_max anula la última contribución. Se prueban Cauchy, la adición de cotas inferiores de bandas y la transferencia de marcas a sumas. [P153Problem](../../lean/Erdos/P153Problem.lean) enuncia Problem153 para mínimos en cero, prueba la equivalencia de Sidon para la inclusión de naturales en enteros y cuenta las sumas con los dobles. La normalización por trasladar un conjunto arbitrario de enteros se explica en papel.
* [P153Shift](../../lean/Erdos/P153Shift.lean) y [P153Short](../../lean/Erdos/P153Short.lean) verifican los umbrales finitos de [trasladados](trasladados.md), incluido el caso de diámetro cercano a $n^2$. La deducción secuencial de los umbrales y el ejemplo de intervalos se hacen en papel. La desigualdad se prueba para la energía real del conjunto de sumas definida mediante longitudes enteras, sin hipótesis sobre el perfil de las marcas o los recuentos de ventanas.

Problem153 sigue siendo una definición abierta. Tampoco se han formalizado, entre otros resultados anteriores, el certificado 30.672 ni la construcción completa de [cola](cola.md).

## Coberturas y progresiones

Compilado con `lake build Erdos.P153Box`. Las consultas de axiomas para partial_cover_cost, box_transfer y progression_cost dieron los mismos tres axiomas estándar. [P153Partial](../../lean/Erdos/P153Partial.lean) admite omisiones por pareja y repara una familia seleccionada. [P153Box](../../lean/Erdos/P153Box.lean) deduce el resultado para una progresión sin exigir representaciones únicas, con el conteo de trasladados por división de los índices. Ver [cobertura](cobertura.md) para el detalle y los pasos asintóticos escritos.

## Cambios de etiquetas

La cadena `lake build Erdos.P153Labels` usa [P153Cells](../../lean/Erdos/P153Cells.lean) para el recuento de celdas ocupadas y [P153Travel](../../lean/Erdos/P153Travel.lean) para el coste de recorrer cada copia de una ventana. [P153Compression](../../lean/Erdos/P153Compression.lean) da una versión con saltos truncados y etiquetas aproximadas. [P153Runs](../../lean/Erdos/P153Runs.lean) verifica run_cost para filas con omisiones y [P153Labels](../../lean/Erdos/P153Labels.lean) identifica el número de cambios exacto en las sumas con sus dobles, incluyendo el paso sobre huecos de longitud mayor que uno. Los axiomas de cells_lower, signal_modulus, travel_cost, visible_bound, run_cost, travel_changes y changes_cost sólo incluyen propext, Classical.choice y Quot.sound. Esto cubre los umbrales enteros del [§1 de cambios](cambios.md).

## Rangos ordenados

Compilado con `lake build Erdos.P153Rectangles`. [P153Slopes](../../lean/Erdos/P153Slopes.lean) enumera las marcas por el cardinal de las estrictamente menores. small_slopes y large_slopes obtienen los dos conjuntos de índices de [cambios §2](cambios.md). [P153Rectangles](../../lean/Erdos/P153Rectangles.lean) prueba la cota de ventana rank_window con división entera. En lugar de enumerar tramos, a cada suma s se le asigna el número de cambios hasta s más $\lfloor 8s/n\rfloor$. Esta cantidad es inyectiva sobre las parejas del rectángulo. sparse_rank_cost verifica que si $p=2^{289K}$, $32p\le n$ y $8p(T+1)\le n^2$ entonces $Q\ge K$. Verifiqué los axiomas de rank_window y sparse_rank_cost, sólo propext, Classical.choice y Quot.sound. El [refinamiento ponderado](ponderado.md) queda escrito por separado.

## Comparación de órdenes

`lake build Erdos.P153Spread` comprueba front_select y rear_large, los barridos de [órdenes](ordenes.md). La comparación de adyacencias, la identificación geométrica de W y la aplicación a la energía quedan en papel. También queda escrita la [extensión a etiquetas no monótonas de variación lineal](variacion.md), con [revisión](../review-153-variacion.md).

## Intercalado

`lake build Erdos.P153Mesh` compila [P153Mesh](../../lean/Erdos/P153Mesh.lean). El teorema interlaced usa los dos paquetes E y F con mesh inferior hasta R y el núcleo con malla en ambas orientaciones de paso R y ocupación a lo sumo d en cada intervalo de longitud $2T$ con extremos. Verifica una lista Sidon sin repeticiones de la longitud conjunta con cada hueco entre sumas consecutivas a lo sumo $10(3d+1)(2g+2)$, g el paso de malla de los paquetes. Se comprueban tanto el límite de grado de los conflictos como la cobertura mixta y la transferencia a sumas tras las etiquetas. El control de axiomas dio propext, Classical.choice y Quot.sound. La elección de los núcleos y la cola simultánea de [intercalado](intercalado.md) se justifican en papel.

### Elección explícita de los tres conjuntos

La [variante elemental](intercalado.md#5-variante-elemental-con-constante-explícita-verificada) está comprobada hasta la existencia para **cada cardinal** $n\ge400$. [P153Packet](../../lean/Erdos/P153Packet.lean) demuestra la unicidad de sumas de la parábola entera, el corte por paridad con diferencias disjuntas, la cobertura y el número de marcas. packet_extension construye el Sidon final desde cualquier núcleo que cumpla las cotas. [P153RootGap](../../lean/Erdos/P153RootGap.lean) verifica esas hipótesis para un núcleo parabólico propio, dando square_root_gap para primos en los intervalos indicados. [P153AllGap](../../lean/Erdos/P153AllGap.lean) elige parámetros y primos con el teorema de Bertrand de Mathlib. root_gap_all da el máximo $79000\lfloor\sqrt n\rfloor$ para todo $n\ge400$ sin otra hipótesis, con una lista de n enteros distintos, Sidon y huecos definidos directamente por ausencia de sumas intermedias. Esta cadena no verifica la distribución de los huecos del núcleo de Davis.

Se pasó toda la familia P153 a módulos con declaraciones públicas. Recompilé con `lake build Erdos.P153AllGap Erdos.P153Spread Erdos.P153Box`. Los resultados interlaced, packet_extension, square_root_gap, root_gap_all, sparse_rank_cost y rear_large sólo dependen de propext, Classical.choice y Quot.sound según `#print axioms`.
