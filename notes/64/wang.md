# Atribución sobre longitudes comunes en el problema 64

30 de diciembre de 2026. Gracias a [LittleProposition por señalar el trabajo de Xiaolin Wang](https://github.com/axololearn/erdos-research-notes/commit/8a7238f39a6370ef2c5b1f157975f44884be4246#commitcomment-217865481). La comparación del 29 de diciembre omitió este trabajo y el de Fuhong Ma. Ambos son del 25 de diciembre y preceden a [nuestra primera publicación sobre el 64](https://github.com/axololearn/erdos-research-notes/commit/8a7238f39a6370ef2c5b1f157975f44884be4246). Esta nota corrige el alcance del primer resultado del envío 3uub8u.

## Qué se sigue de la lista de Wang

En [*Sparse unavoidable cycle lengths at average degree two*, teorema 1](https://hexagonmath.org/pdf/2612.07624v1#page=2), [también indexado en aiXiv](https://aixiv.online/abs/2612.10358), Wang propone una lista de $\log^*N+O_\epsilon(1)$ longitudes que alcanza todos los grafos de orden a lo sumo $N$ y grado medio al menos $2+\epsilon$. El texto califica la cota superior de candidata y en la última página indica que su verificación sigue en curso. Las consecuencias que usan esa cota se entienden bajo esa reserva.

Si la media inicial es al menos $2+2\epsilon$, fijar una sola lista para $N,\epsilon$. Borrar las aristas de un ciclo de la lista en cada paso, conservando incluso los vértices aislados. Tras borrar $r$ aristas, la media ha bajado exactamente $2r/N$. Mientras $r\le\epsilon N/2$ se puede continuar. Al sumar las **aristas** borradas por longitud, una longitud común cubre al menos
\[
             \frac{\epsilon N}{2(\log^*N+O_\epsilon(1))}
\]
aristas con ciclos disjuntos por aristas. Se puede tomar $\epsilon=1/4$ bajo las hipótesis de [escalas](escalas.md). Por tanto retiramos cualquier sugerencia de novedad para el orden de cobertura con una longitud común libre. Tampoco reclamamos como nueva la idea de separar ventanas de longitudes mediante grafos de cintura creciente, presente en la cota inferior de Wang, §2.

## Por qué importa el módulo

La [proposición 2 de Wang](https://hexagonmath.org/pdf/2612.07624v1#page=3) usa múltiplos de $2d$ en un intervalo, para algún $1\le d\le B$. Si $d=3$, ningún múltiplo sirve como potencia de dos. Es una diferencia real entre familias de grafos. Como explica [Ma, §1.2](https://arxiv.org/pdf/2612.42014#page=3), al sustituir cada arista de un grafo de $v$ vértices y $e$ aristas por un camino de tres aristas, la media pasa a $6e/(v+2e)$ y todos los ciclos tienen longitud divisible por tres. Se pueden lograr cintura arbitrariamente grande y media arbitrariamente próxima a tres por debajo. Esos ejemplos tienen muchos vértices de grado dos y no satisfacen nuestro límite de déficit.

La cercanía va más allá de los enunciados literales. El [teorema 1.4 de Ma](https://arxiv.org/pdf/2612.42014#page=2) permite déficit $N/(100(1+\log\log(eN)))$ para cintura grande fija, o $N/200$ para cintura al menos $5000\log\log N$ y orden grande. Al combinar **la selección del núcleo** de Ma con el lema 4 de Wang se puede buscar una arista entre dos vértices de grado al menos tres. Eso fija $d=1$. La [comparación detallada, apartado 3](../review-64-wang.md) explica por qué sobran esas aristas y cómo, si se admiten los pasos de construcción de Wang, se recupera también la escala $N/\log^*N$ para una potencia común de tamaño $O((\log N)^{300})$. Esa combinación es una adaptación de los dos trabajos.

## Alcance que queda por evaluar

* [Escalas](escalas.md) da el límite $O((\log N)^4)$ para la **misma potencia de dos** bajo cintura grande fija y déficit a lo sumo $2^{-211}N$. Se apoya en [Fangtang](https://hexagonmath.org/pdf/2612.07229v1) y tiene una [comprobación separada de dependencias](../review-64-dependencias.md).
* [La construcción cúbica 3-conexa](triconexo.md) limita la cobertura de cualquier familia de longitud común en **un solo grafo**. Obligar a una lista universal a visitar varias ventanas usando grafos distintos por sí solo no controla lo que un ciclo puede cubrir al cruzar piezas de un grafo 3-conexo.
* El segundo resultado de 3uub8u trata la [contracción de triángulos y los decágonos](nueve.md). Las ampliaciones posteriores sobre pentágonos y hexágonos tampoco se basan en la escala de la lista de Wang.

No localizamos estas conclusiones con todos sus parámetros en esos dos artículos. Esta comparación no certifica prioridad, no valida todo el preprint de Wang y no resuelve la conjetura general de Erdős y Gyárfás.

Para el segundo argumento se detiene la eliminación en cuanto se superan $N/500$ aristas. Hasta entonces el déficit queda por debajo de $N/200$. Véanse [la segunda lectura](../review-64-attribution.md) y [qué se ha verificado en Lean](lean.md).
