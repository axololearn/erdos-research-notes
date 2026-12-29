# Revisión adversarial del censo de enlaces de orden 53

29 de diciembre de 2026. Contrasté [la prueba propuesta](151/cincuenta-tres.md) y [census.py](../experiments/151/census.py) con un [segundo comprobador](../experiments/151/check_alt.py). Sin objeción invalidante en las partes revisadas. El generador geng de nauty es una dependencia compartida. La exhaustividad de esa herramienta no se ha verificado en Lean.

## Cómo se hizo la segunda cuenta

Ejecutar desde la raíz con «python3 -B experiments/151/check_alt.py ruta/a/geng». Se requiere Python sin optimización. No importa otros módulos de la carpeta 151 ni usa los testigos del primer censo.

- Se generan todos los grafos sin triángulos del tamaño indicado. El programa comprueba el grado mínimo y la ausencia de triángulos por sí mismo. Para bipartición se identifican los vecinos de cada vértice, que deben tener igual color. Un conflicto entre dos vértices identificados impide la bipartición. En ausencia de conflicto, las clases en cada componente separan los dos lados, pues todos los caminos de longitud par tienen extremos identificados.
- Se busca una coloración inextensible por satisfacción de cláusulas. A cada partición de los vértices en dos colores le corresponde una cláusula en las variables de aristas. Al menos una arista con extremos del mismo color debe llevar ese color. Se conserva una cláusula por cada asignación en la que todo vértice tiene algún vecino de color contrario. Si falta un vecino así, invertir el vértice borra literales y no añade ninguno. Al haber grado positivo la iteración termina. Por eso las cláusulas retenidas implican todas las iniciales. Se exploran ambas orientaciones y se rompe sólo la simetría global. Cada testigo hallado se comprueba aparte mediante el cierre de implicaciones sobre colores de vértices.
- Para una terna independiente T, el coste máximo de J que la incluye es \(3+\alpha(L-N[T])\). Se obtiene por recursión de inclusión y exclusión de un vértice. El presupuesto de T para sus pesos es por tanto \(4-\alpha(L-N[T])\). Se enumeran todas las selecciones de posiciones elegibles que subirían de uno a dos y se comprueba su consumo en cada terna. Para una posición que no está en ninguna terna no se impone cota superior artificial.

| Orden | No bipartitos admisibles | Tras presupuestos | Inextensibles |
|---|---:|---:|---:|
| 4–7 | 10 | 10 sin filtro | 0 |
| 8 | 37 | 32 | 7 |
| 9 | 277 | 146 | 39 |
| 10 | 2470 | 324 | 140 |
| 11 | 29599 | 341 | 170 |

De los 356 finales, 345 tienen exceso negativo y tres quedan excluidos por pesos. Permanecen dos de exceso uno, Wagner, el mixto de orden ocho y cuatro cúbicos de orden diez. Se verificaron también máximos de grados, capacidades, restricciones por posición y costes de cuadrados. La paridad de \(E_v-e_v\) es esencial para identificar los grados locales cuando \(e_v\ge0\).

## Componente de Wagner

Un vecino exterior adicional de un segundo centro sobre un cuadrado en W completa una estrella con una esquina de ese cuadrado. En su enlace habría dos vértices con tres vecinos comunes, imposible en W. Así se separan los segundos centros. Los índices a distancia tres o cuatro de los terceros vecinos \(y_i\) cubrirían una pareja antipodal, que ya tiene tres vecinos comunes. Las distancias uno y dos se descartan por la lista del enlace intermedio y la definición del tercer vecino. Las parejas llamadas diagonales de W son las aristas antipodales del octógono, no las diagonales ausentes de los ciclos de cuatro.

Para comprobar el cierre reconstruí aristas a partir de los ocho enlaces circulares prescritos de los \(x_i\), añadiendo sólo las conexiones \(y_{i-1}y_{i+1}\) forzadas por los enlaces de los \(a_i\). El resultado tiene 21 vértices de grado ocho. Sus 21 enlaces son W y cada uno de sus cuadrados tiene dos centros. La coloración de cinco clases escrita es propia y la correspondiente coloración de aristas por el pentágono no contiene ningún triángulo monocromático. El programa comprueba el grafo forzado y esas propiedades. La deducción de las listas de los enlaces a partir de dos centros es una revisión escrita.

Este dictamen no comprueba los teoremas externos de Ramsey, Seymour o Palomar ni se extiende a grafos con cliques de cuatro vértices.
