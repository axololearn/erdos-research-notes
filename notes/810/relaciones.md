# Relaciones de longitud acotada aun fuera de dos estrellas

30 de diciembre de 2026 UTC. [Comparación](frontera.md). En una matriz propia del 810, usar letras distintas para todas las filas, columnas y colores. A cada casilla ocupada de fila i, columna j y color c asociar la relación de grupo
$$
                             X_i Y_j=Z_c.
$$
Una prueba de coste l de que dos letras U y V son iguales consiste en una escritura de $UV^{-1}$ en el grupo libre como producto de l conjugados de palabras $X_iY_j Z_c^{-1}$ o sus inversas. El coste cuenta los factores, con multiplicidad, no las longitudes de los conjugadores. En particular cualquier asignación de elementos de un grupo a las letras que satisfaga las relaciones usadas obliga a la igualdad. Se usa la distancia por relaciones de [Gowers y Long, §6](https://arxiv.org/pdf/1904.08732#page=52).

## 1. Basta separar una sola lista

La [cota de error métrico](error-metrico.md) sigue dando una potencia inversa del logaritmo, quizá con otro exponente, aunque sólo se requiera separación uno en **una** lista de etiquetas a elegir, de filas, columnas o colores. Las otras dos pueden tener coincidencias arbitrarias. Aquí es esencial la hipótesis de matriz propia.

En efecto, si al menos $\delta n^2$ casillas cumplen las aproximaciones de error $1/b$, con $b>10$, eliminar los elementos de las otras dos listas con menos de $\delta n/4$ aciertos, junto con sus casillas, hasta estabilizar. Quedan al menos $\delta n^2/2$ aciertos. Tomar, en una de esas dos listas, una bola de radio $1/4$. Dos elementos distintos de ella no pueden aparecer con el mismo elemento de la otra lista no separada. En tal caso los dos símbolos en la lista separada serían distintos por la propiedad latina, pero despejándolos en las ecuaciones de producto su distancia sería a lo sumo $1/2+2/b<1$, por biinvariancia. Cada elemento tiene al menos $\delta n/4$ compañeros diferentes, así que cada bola contiene a lo sumo $4/\delta$ elementos activos de su lista.

En cada lista no separada colorear por el algoritmo voraz los índices activos con a lo sumo $\lceil4/\delta\rceil$ colores auxiliares para que las etiquetas de un mismo color auxiliar disten al menos $1/4$. Basta conservar un par de clases auxiliares con $\gg\delta^3 n^2$ aciertos. Multiplicar la métrica por cuatro y aplicar la cota anterior con precisión $b/4$. Se pueden tener menos de n elementos por parte, pues no se usó la igualdad de tamaños en la prueba. Resulta la afirmación.

## 2. Soportes que fuerzan igualdades

Fijar $0<\delta<1$ y una de las tres listas. Existe $B\le\exp(O(\delta^{-O(1)}))$ tal que en toda matriz de densidad al menos $\delta$ y n suficientemente grande hay dos letras **distintas de esa lista** con una prueba de igualdad de coste menor que B.

En efecto, dar al grupo libre la distancia entre p y q definida por el coste mínimo de escribir $pq^{-1}$ como producto de los conjugados indicados, permitiendo infinito si no existe expresión, dividido por B. Es una distancia biinvariante por concatenación, inversión y conjugación. Si no hay tal prueba, las letras de la lista elegida están separadas por uno. Las etiquetas de filas $X_i^{-1}$, columnas $Y_j$ y colores $Z_c$ cumplen todas las aproximaciones del apartado anterior con $b=B$. Tomar B suficientemente grande en la escala indicada contradice aquel apartado.

Se puede repetir con al menos $\gg_\delta n^2$ soportes de relaciones **disjuntos en casillas**, utilizando el umbral de densidad $\delta/2$ y borrando sólo las casillas usadas en cada prueba. Los pares de letras forzadas en esta repetición podrían coincidir.

## 3. Dos estrellas

Para una matriz de densidad $\delta$ hay $\gg_\delta n^2$ parejas de fila a y columna b para cada una de las cuales sucede lo siguiente. Existen $\gg_\delta n$ pares disjuntos de colores presentes todos ellos tanto en la fila a como en la columna b. Cada par admite una prueba de igualdad de coste acotado en función de $\delta$ que sólo utiliza casillas fuera de la fila a y de la columna b. Dentro de esa pareja de estrellas se pueden exigir también soportes disjuntos en casillas entre las pruebas.

En efecto, para cada a,b conservar todas las casillas cuyos colores aparecen en las dos estrellas. El total sobre a,b es $\sum_c m_c^3\ge\delta^3 n^4$, siendo $m_c$ la multiplicidad del color c. Esto usa que c aparece en exactamente $m_c$ filas y $m_c$ columnas diferentes. Por promedio, en $\gg_\delta n^2$ parejas se conservan al menos $\delta^3 n^2/2$ casillas. Borrar ahora las dos estrellas cuesta a lo sumo $2n$ por pareja. Aplicar §2 con la lista de colores y umbral $\delta^3/4$. Las dos letras distintas obtenidas deben aparecer en el soporte de la prueba, pues al abelianizar cada una tiene coeficiente no nulo en el lado izquierdo. Borrar las casillas de ambos colores y las demás de la prueba cuesta a lo sumo $2n+B$. Se puede continuar un número lineal de veces para cada pareja de estrellas.

La igualdad es en el grupo presentado por las relaciones, no en la lista de colores de la matriz. En particular no se ha producido todavía una colisión de esquina en un rectángulo.
