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
