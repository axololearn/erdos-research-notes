# Intercambios por componentes y cadena de Lean hasta Owners

29 de diciembre de 2026 UTC. Lectura adversarial por IA de [componentes](600/componentes.md) y [alcance formal](600/lean.md). No encontré error invalidante. El criterio es suficiente y la conclusión de Hall es necesaria para no poder insertar. La divergencia y el límite del cociente permanecen abiertos.

## Intentos de objeción

* Si las parejas de centros comparten un vértice exterior, cambiar ambas podría crear un triángulo con dos centros. Esto requeriría una arista entre los centros, luego son de la misma pareja y una permutación dentro de ella sigue dando sólo una incidencia. Para una arista exterior con dos incidencias a una pareja, las dos puntas están en el mismo soporte y en la misma componente porque son adyacentes. Se conserva la igualdad o desigualdad de sus centros. Un triángulo con o se conserva por completo. La operación repetida con los mismos bits es la identidad.
* Una arista antigua podría ganar un triángulo en cada extremo si ambos son objetivos. En ese caso es la pareja original y la tercera marca, vecina en U de un extremo por una arista antigua, tendría que ser el otro extremo. La condición de emparejamiento en D también excluye que dos nuevas pertenezcan a un triángulo. Así se gana a lo sumo un testigo por arista antigua. Para las nuevas, o proporciona uno y las cláusulas fallidas cuentan exactamente los demás.
* El borrado de una cláusula por objetivo no es uno global. Las fórmulas para un emparejamiento auxiliar tienen variables disjuntas incluso si sus testigos se solapan, porque las variables llevan la etiqueta de la pareja. Los extremos de un emparejamiento máximo cubren todas las aristas del auxiliar. La posición ficticia de Hall es única dentro de cada fórmula y se comparte entre todas las cláusulas de esa fórmula. Al eliminar una variable pura no se afectan las cláusulas restantes. Toda asignación del resto se extiende sin añadir fallos.
* Si no hay aristas o la vecindad es vacía, D también lo es. El argumento admite componentes sin ninguna cláusula asignada. El valor arbitrario de su bit no perjudica el control de los objetivos que ya satisfacen sus cláusulas con otra componente.

## Correspondencia con Lean

Compilé `lake build Erdos.P600Owners` desde lean con el entorno local y consulté `#print axioms` para maximum_exists, gain_from_insert, switched_admissible, route_inv, partners_exist, gain_from_clauses y gain_from_owners. Los únicos axiomas declarados fueron propext, Classical.choice y Quot.sound.

* [P600](../lean/Erdos/P600.lean) cuenta aristas orientadas con una inyección desde Fin (2*m). Un grafo simple de m aristas aporta las dos orientaciones sin puntos fijos. AtMost elimina cualquier testigo que se elija, condición equivalente a la cota de cardinalidad. La existencia de máximos no depende de las dos preguntas todavía enunciadas como proposiciones. old_edge_cross formaliza la primera obstrucción en la inserción por ambos extremos.
* [P600Switch](../lean/Erdos/P600Switch.lean) usa una involución de pares que puede depender de la otra punta. La coherencia en triángulos se demuestra en ambas direcciones, necesaria para no perder ni añadir testigos. enough_switched transporta una cota inferior. La igualdad exacta del número se ve en route_inv y la definición de Switched, aunque no es la conclusión de enough_switched.
* [P600Clauses](../lean/Erdos/P600Clauses.lean) controla la igualdad de bits sobre aristas en el soporte, lo que implica igualdad a lo largo de cualquier camino. La posible inclusión de o en Touch es inocua porque no tiene aristas a otros exteriores. Las condiciones Hard se pueden completar fuera del soporte poniendo ceros. Soft exige unicidad del fallo si existe, sin exigir existencia.
* [P600Owners](../lean/Erdos/P600Owners.lean) permite que las dos componentes reclamen una misma cláusula, una relajación inocua. Una tabla constante en cada componente activa sólo puede reclamar una posición, y la condición Exclusive impide que la pareja contraria reclame otra mediante un bit compartido. Una inyección da dicha tabla extendiéndola por el valor o para las componentes sin encargo. El testigo w en allButOne puede ser o si no hay excepción. El corolario de emparejamientos, la extracción de esta tabla por Hall y la eliminación de signos puros siguen siendo argumentos en papel.

## Una prueba adicional con signos

En una fórmula que sigue siendo imposible con un fallo, incluso tras la eliminación de variables puras, sea m el número de cláusulas restantes. Escribamos $x_i,y_j$ para las elecciones independientes en las componentes de cada lado, con valores ±1. Cada fallo tiene indicador $(1+s x_i)(1+t y_j)/4$ con signos $s,t$. Sumando por cláusula y multiplicando por cuatro se obtiene
$$
4F=m+\sum_i a_i x_i+\sum_j b_j y_j+\sum_{ij}c_{ij}x_i y_j,
$$
donde $a_i,b_j$ suman los signos del lado indicado y $c_{ij}$ suma sus productos en la intersección. Como $F\ge 2$ para toda elección, se tiene
$$
m-8\ge\max\left\{\sum_i|a_i|,\sum_j|b_j|,\max_{x,y}|x^T c y|\right\}.
$$
Para los dos primeros términos se promedia sobre el lado opuesto y se minimiza. Para el tercero se promedian las dos opciones $(x,y),(-x,-y)$ y se cambia el signo de un lado si hace falta. En particular cualquier emparejamiento entre componentes aporta una cota inferior para $m-8$ igual a la suma de los $|c_{ij}|$ en sus aristas. Basta usar signos uniformes independientes por arista emparejada, fijando el producto de sus extremos para dar contribución positiva, y signos independientes en los vértices libres. Con ocho cláusulas la resistencia exige que todos los coeficientes salvo la constante se anulen y entonces es también suficiente. Este control de signos complementa la obstrucción de Hall, sin dar aún una familia grande de objetivos.
