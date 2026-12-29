# Alcance de Lean para el problema 600

Desde la raíz del proyecto se puede compilar la cadena sin depender de los ensayos.

    cd lean
    lake build Erdos.P600Fractional

Los catorce módulos usan Lean 4.37.0. Los últimos cuatro de la cadena también usan Mathlib. No usan axiomas añadidos, pruebas omitidas ni evaluación nativa.

* [P600](../../lean/Erdos/P600.lean) expresa los grafos sobre Fin n como relaciones simétricas e irreflexivas. AtMost cuenta por eliminación de un elemento y Enough exige una inyección de 2m etiquetas en aristas orientadas. Maximum tiene testigo y cota superior universal. Se prueban existencia, unicidad y monotonía en el índice de los máximos. Divergence y RatioOne **son enunciados abiertos**. La inserción de un emparejamiento dentro de una vecindad que tenga ya a lo sumo dos testigos por objetivo se prueba en gain_from_insert.
* [P600Switch](../../lean/Erdos/P600Switch.lean) verifica el cambio de centros por involuciones coherentes sobre incidencias exteriores. switched_admissible conserva la condición de un triángulo por arista, enough_switched conserva la cota inferior y gain_from_switch combina cambio e inserción.
* [P600Clauses](../../lean/Erdos/P600Clauses.lean) construye el emparejamiento de la vecindad en partners_exist. La condición Hard impone igualdad sobre aristas de cada soporte, suficiente para constancia por componentes. Soft impone a lo sumo un fallo exterior por objetivo. gain_from_clauses prueba la proposición de [componentes](componentes.md) para cualquier tabla de bits con estas condiciones.
* [P600Owners](../../lean/Erdos/P600Owners.lean) prueba el criterio suficiente de asignación de cada cláusula salvo una por objetivo a una componente incidente distinta en gain_from_owners. La tabla de asignaciones es constante sobre cada componente activa y se exige no repetir parejas.
* [P600Packing](../../lean/Erdos/P600Packing.lean) verifica la combinación de fórmulas individuales con una fila compartida por cada pareja y una única tabla por objetivo. En obstruction_cover se obtiene una lista de representantes de las parejas excluidas de longitud a lo sumo el doble de la diferencia. Fuera de esas parejas, ninguna fórmula entre parejas distintas admite un fallo o menos.
* [P600Blocks](../../lean/Erdos/P600Blocks.lean) prueba en gain_from_cut que el intercambio sobre un corte cerrado de los soportes permite usar ambos centros de una pareja en dos objetivos si se cumple la separación. En cut_unique se verifica que o es el único testigo de cada arista nueva. Esta regla se usa en [cuádruplas](cuadruplas.md).

* [P600Transport](../../lean/Erdos/P600Transport.lean) prueba local_inv, local_edge y local_iso, luego local_transport, que lleva la condición de testigos a todas las aristas que tocan un vértice exterior, para cualquier r.
* [P600General](../../lean/Erdos/P600General.lean) verifica en general_switch_insert y gain_general el [criterio general](transporte.md), con la cota de los testigos interiores como hipótesis y objetivos emparejados a distancia mayor que dos en la vecindad.
* [P600Sources](../../lean/Erdos/P600Sources.lean) elimina en gain_from_two_sources la hipótesis sobre las aristas interiores viejas al pasar del índice tres al cuatro si cada arista interior tiene a lo sumo dos procedencias. Se verifica también que basta escoger entre la identidad y una involución fija si se cumple la coherencia.

* [P600Recolor](../../lean/Erdos/P600Recolor.lean) prueba en Coloring.valid que se preservan uno o dos testigos al asignar emparejamientos inducidos de aristas huérfanas con capacidad dos y retirar las no asignadas.
* [P600Count](../../lean/Erdos/P600Count.lean) comprueba el recuento de incidencias, la equivalencia entre masa de aristas orientadas y Enough y la asignación de partida para un conjunto independiente.
* [P600Gain](../../lean/Erdos/P600Gain.lean) demuestra la cota de ganancia de dos por duplicada menos tres por perdida.
* [P600Draw](../../lean/Erdos/P600Draw.lean) y [P600Fractional](../../lean/Erdos/P600Fractional.lean) verifican la asignación truncada en dos y el promedio de propuestas. En gain_fractional se prueba la cota entera de [fraccionaria](fraccionaria.md) y en reward_formula la expresión cerrada del numerador de la contribución esperada por arista antes de restar tres. Se toma L igual a todo el conjunto de centros. La correspondencia de listas de emparejamientos con pesos fraccionarios y el paso al límite son escritos.

Quedan fuera en esta etapa el uso de Hall para obtener una obstrucción, las construcciones algebraicas y los resultados anteriores de las fichas 001 a 027 salvo las partes indicadas. No se han probado las dos preguntas de Erdős. Los controles ejecutables del proyecto son evidencia separada.

## Levantamientos del segundo cambio

[P600Lift](../../lean/Erdos/P600Lift.lean) se compila con la orden adicional

    lake build Erdos.P600Lift

Es una rama desde P600Count. Para todo grupo finito B, una etiqueta permitida d en xy une $(x,i)$ con $(y,id)$ para todo i. La condición LiftLaw controla las soluciones simultáneas $b\in L_{xz}$ y $d^{-1}b\in L_{yz}$ en $(z,b)$. Se prueban ambas direcciones de la equivalencia con Admissible del grafo levantado en LiftLaw.admissible y law_of_admissible, su masa exacta en glift_mass y la cota para el máximo en lift_bound. La ley permite bucles de la base con etiqueta distinta de la identidad, aunque los usos escritos toman todas esas listas vacías. El criterio cubre la correspondencia de signos de [binario](binario.md) y [privado](privado.md). Las elecciones de signos por componentes, el emparejamiento y las construcciones sin invariancia siguen siendo escritas.

## Inserciones y orientaciones del tercer cambio

    lake build Erdos.P600Orient

[P600Wedge](../../lean/Erdos/P600Wedge.lean) verifica en Wedges.valid la inserción simultánea de [tercio](tercio.md) para un grafo simple con cota superior de testigos, limpiando al final las aristas sin testigos. Wedges.gain cuenta las aristas frente al grafo ya limpio. El coste de los borrados iniciales y el muestreo de clases están escritos.

[P600Orient](../../lean/Erdos/P600Orient.lean) prueba turn3_constant y turn3_inverse en el tipo de tres letras, y la desigualdad de orientación parcial orientation_bound de la sección 5 de la nota. La construcción del corte y su relación con la expansión, las cuentas de probabilidades y los pasos asintóticos son escritos. En las tres nuevas ramas hasta aquí se auditaron los axiomas de los resultados principales. Sólo aparecen los habituales propext, Classical.choice y Quot.sound.
