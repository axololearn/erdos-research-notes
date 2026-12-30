# Alcance de la formalización del 195 en Lean 4

29 de diciembre de 2026 UTC. El [problema completo](https://erdosproblemaday.com/problem/195) no se ha formalizado como teorema demostrado. Los resultados verificados son obstrucciones o construcciones parciales. Una [Listing](../../lean/Erdos/P195Listing.lean) lleva una aplicación de los naturales a los enteros y su inversa. La propiedad `hasAP` usa cuatro tiempos estrictamente crecientes y cualquier paso entero no nulo. El lema `ap_iff` la identifica con las comparaciones de los valores de una progresión.

## Resultados

* [Prefijo mixto](mixto.md) y [lectura independiente](../review-195-lean.md). En [P195Short](../../lean/Erdos/P195Short.lean) el teorema `short_prefix` obtiene dos exigencias contradictorias en un nodo para todo soporte acotado que contenga de −136 a 135, con cualquier orientación comparable de las parejas distintas. `Listing.short_break` descarta las dos restricciones binarias opuestas en las etiquetas restantes de una enumeración sin cuaternas después de tal prefijo. `Listing.cover` garantiza que esa cobertura acaba ocurriendo. No se impone que una enumeración arbitraria deba respetar tales restricciones.
* [Dos centros](dos-centros.md) y [lectura independiente](../review-195-centros.md). En [P195Threshold](../../lean/Erdos/P195Threshold.lean), `two_centers_iff` demuestra el umbral finito exacto de 40. En [P195Centers](../../lean/Erdos/P195Centers.lean) basta el patrón 20, 2, 20 en una enumeración, por `Listing.central`, pues se pueden emplear posiciones exteriores.
* [Varios centros](varios-centros.md). Para tres intervalos consecutivos de tamaños n,m,n que aparecen en orden inverso al espacial, se permite cualquier orden interno. [P195Triple](../../lean/Erdos/P195Triple.lean) establece `triple_equal`, la construcción finita para $n=m\ge1$, y `nineteen_force`, la obstrucción con centro de 19 y márgenes. [P195Margins](../../lean/Erdos/P195Margins.lean) transporta las dos obstrucciones a centros de longitud variable, con `triple_small`, `triple_large`, `Listing.small_middle` y `Listing.large_middle`. El módulo [P195Disjoint](../../lean/Erdos/P195Disjoint.lean) fuerza una inversión en cada fase admisible mediante `Listing.phase`, y en cada una de d clases diferentes para $m=19d$, $n\ge28d$, por `Listing.disjoint`. El recuento cuadrático a partir de esas inversiones se desarrolla por escrito.

* [Doble exacto](reloj.md). [P195Clock](../../lean/Erdos/P195Clock.lean) verifica el retorno a la franja. [P195Double](../../lean/Erdos/P195Double.lean) demuestra `turn_back` en una progresión finita y `Listing.eventual_pair_turn` para todos los N suficientemente grandes en cualquier progresión de una enumeración sin cuaternas. La [prueba de densidad positiva](dobles.md) es escrita.

* [Pesos para tres anclas](tres-anclas.md). [P195Weights](../../lean/Erdos/P195Weights.lean) verifica las identidades de transporte con parámetro racional, sus ceros y las reglas de propagación de vecinos.
* [Caminos desde dos anclas](dos-anclas.md). [P195Paths](../../lean/Erdos/P195Paths.lean) verifica las fórmulas para los destinos de los dos tipos de paso sin restricciones de borde, su contigüidad y las sumas de desviaciones en tres y nueve residuos. [P195Single](../../lean/Erdos/P195Single.lean) comprueba que una sola ancla no fuerza inversión alguna en órdenes finitos. Las pruebas de densidad son escritas. La compacidad, la estimación de las excepciones en los caminos y el paso por Fourier quedan fuera de esta formalización.

* [Plantilla de trece](ciclos.md), [siete](anidados.md) y [nueve](pasado.md). [P195Cyclic](../../lean/Erdos/P195Cyclic.lean) verifica las dos primeras tablas, la suficiencia abstracta de las tres condiciones junto con la ausencia de ternas en el prefijo y la obligación de ordenar las parejas futuras. [P195Nested](../../lean/Erdos/P195Nested.lean) verifica la espera mínima cuando se imponen las anclas y la recurrencia concreta de siete. [P195Nine](../../lean/Erdos/P195Nine.lean) comprueba la tabla con dos excepciones permitidas y los límites inferiores simultáneos para los tiempos de todos los puntos forzados en el ejemplo de nueve mediante `all_wait`. Las prolongaciones auxiliares sobre todos los enteros, el análisis de las excepciones y las conclusiones topológicas generales son pruebas escritas.

## Reproducción

Desde la raíz de investigación, con el entorno local instalado, se comprobó lo siguiente.

~~~sh
cd lean
lake build Erdos.P195Short Erdos.P195Threshold Erdos.P195Disjoint Erdos.P195Double
lake build Erdos.P195Weights Erdos.P195Paths Erdos.P195Single Erdos.P195Nine
~~~

En una sesión con esos módulos importados, `#print axioms` para los resultados principales da sólo `propext`, `Classical.choice` y `Quot.sound` o un subconjunto de éstos. El testigo finito y las posiciones relativas de las seis partes se comprueban con `decide +kernel`. La búsqueda con Z3 no interviene en la validación por el núcleo. El código fuente incluye todas las deducciones finitas. Para reproducir los módulos generados desde la raíz sin solucionador se puede usar

~~~sh
python3 -B experiments/195/centros_lean.py | cmp - lean/Erdos/P195Forty.lean
python3 -B experiments/195/centros_lean.py varios | cmp - lean/Erdos/P195Nineteen.lean
~~~

El generador usa los dos archivos de texto `centros.chain` y `varios.chain`, así como `centros.py` y `alas.py` de la misma carpeta. No requiere la red. Las revisiones de la argumentación por otros agentes de IA son distintas de la comprobación de Lean y de una lectura humana.

## Ampliación del 30 de diciembre

[P195Tables](../../lean/Erdos/P195Tables.lean) verifica por el núcleo las filas y excepciones para las clases interiores de [demora](demora.md) y [proyecciones](proyecciones.md), en los teoremas delay y projections. También comprueba en cone cuáles son los dos únicos tipos de parejas de distintos dígitos del prefijo interior que pueden emitir desde las tres clases relevantes. Los tres teoremas carecen de axiomas. Su interpretación para etiquetas concretas, la codificación de palabras y los órdenes auxiliares están argumentados por escrito.

[P195Projection](../../lean/Erdos/P195Projection.lean) verifica projected, la obligación de la etiqueta $2y-x$ a partir de las comparaciones de la plantilla, y waiting, la cota de cardinal por encima de un conjunto F dado de etiquetas situadas antes del cero. Se aportan los testigos de cada etiqueta nueva y la disjunción. El enunciado usa una función inyectiva de tiempos en los naturales que evita las progresiones sobre todos los enteros. No se necesita sobreyectividad. La prueba para un orden auxiliar general, que puede tener otros puntos con pasado infinito, sigue siendo la escrita.

Compilados ambos con `lake build Erdos.P195Tables Erdos.P195Projection`. La consulta `#print axioms` de waiting dio sólo propext, Classical.choice y Quot.sound. [Revisión de correspondencia](../review-195-proyecciones.md).

En [P195Relay](../../lean/Erdos/P195Relay.lean), forcing y relay verifican el paso determinista de [relevo, §2](relevo.md). Cuatro posiciones de dobles invertidos de paso h positivo fuerzan la llegada de $e-2h$ al corte o el par de inversiones simultáneas con centro en una de las tres primeras posiciones. Se usa la misma inyección de tiempos sin cuaternas que en P195Projection. El teorema no invoca Hales–Jewett ni da las densidades, cuyo argumento es escrito. Compilado con `lake build Erdos.P195Relay` y comprobados los tres axiomas usuales para relay.

[P195Mirror](../../lean/Erdos/P195Mirror.lean) comprueba la reflexión hacia la otra semirrecta en [espejo §§4–5](espejo.md). alternating da la alternativa determinista de orden a partir de la inversión, second y recover verifican las dos formas y la recuperación de ambos parámetros. ratio y strict_three_halves dan los cocientes estrictos 1.08 y 1.5 bajo las restricciones respectivas sobre h y k. No se formalizan el uso del certificado de 301 etiquetas ni el recuento. Compilado con `lake build Erdos.P195Mirror` y comprobado que los axiomas son un subconjunto de los tres usuales.

[P195Overlap](../../lean/Erdos/P195Overlap.lean) verifica los signos de los dos cruces en [compresión §2](compresion.md) con los errores dados. Para [solapes §2](solapes.md) comprueba la cota estricta de la diferencia truncada, crecimiento estricto y recuperación de p y q con la diferencia fijada. En §§4–5 cubre las dos conversiones de una terna en inversión simultánea a partir de las comparaciones indicadas, la recuperación de u y v, el intercambio de residuos impares y el error temporal. Se permiten tiempos arbitrarios fuera de las cuatro etiquetas de cada exclusión. El lema triangular de Fourier, las sumas de multiplicidades y las conclusiones asintóticas permanecen en la argumentación escrita. Compilado con `lake build Erdos.P195Overlap` y comprobados los tres axiomas usuales para los diez teoremas.

[P195Period](../../lean/Erdos/P195Period.lean) verifica los tres cambios de representante cíclico con la relación aritmética, signos y cota del cuarto término en [período §4](periodo.md). También el cambio de paridades al levantar dos veces el ciclo impar y el cambio de escala por residuos de §5 con signo de los índices no nulos y conservación de la ventana. Compilado con `lake build Erdos.P195Period`, los cuatro teoremas tienen un subconjunto de los tres axiomas usuales. No se formalizan la aplicación de separación cualitativa al ciclo, la construcción binaria ni la estimación asintótica.

## Productos de comparadores y ventana

30 de diciembre de 2026 UTC. [P195Phase](../../lean/Erdos/P195Phase.lean), compilado con lake build Erdos.P195Phase. Las consultas de axiomas de project y returns dan lista vacía, y la de shell da propext, Classical.choice y Quot.sound.

* project preserva caminos de la misma longitud al repetir o descartar comparadores en un producto con primer bit común. returns transporta dos retornos desde un vértice alcanzable a partir de la tupla universal, a cualquier conjunto no vacío cerrado hacia delante de otro producto. Es el primer mecanismo de [automático §2](automatico.md).
* shell prueba la cuaterna de [ventana §1](ventana.md) una vez dadas la preferencia de paridad para parejas con reflexión izquierda dentro del centro y la imposibilidad de continuar una terna decreciente de paso dos. La inyectividad es la de los tiempos y las comparaciones entre las tres partes corresponden a los dos cortes del enunciado.

La separación de paridades, el muestreo, las propiedades asintóticas de cadenas de Markov, el bombeo, el argumento de períodos y el teorema de Montero siguen en papel.
