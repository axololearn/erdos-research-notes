# Una pieza mínima y una arista en un grafo 3-conexo

30 de diciembre de 2026 UTC. [Antecedentes](frontera-bloques.md). Una potencia prohibida para ciclos es $2^k$, $k\ge2$. En las condiciones sobre caminos diremos **potencia** incluyendo también 2. Todos los grafos son simples, finitos y no vacíos. Defecto significa vértice de grado dos.

Considerar todos los grafos sin ciclos de longitud prohibida, de grado mínimo al menos dos y con **a lo sumo dos** defectos. Si falla la conjetura de Erdős–Gyárfás la clase no está vacía. Elegir en ella H de orden q mínimo y después de tamaño mínimo. Esta elección es más amplia que la de un contraejemplo. El objetivo suficiente que resulta, excluir estas piezas, podría ser estrictamente más fuerte que la conjetura.

## 1. El núcleo

H es conexo y tiene exactamente dos defectos s y t. En efecto, con uno solo podríamos borrarlo y quedarían a lo sumo dos, pues todos sus vecinos tenían grado al menos tres. Con ninguno bastaría borrar una arista, lo que también excluye cualquier arista entre dos vértices de grado al menos cuatro. Se tiene $q\ge5$, porque tres vértices darían tres defectos y con cuatro vértices harían falta al menos cinco aristas, forzando un cuadrado.

Usaremos esta observación. En un subgrafo de H de orden menor que q, con a lo sumo dos vértices de grado uno o dos, no hay ciclos. En efecto, se pueden retirar sucesivamente hojas y aislados. Al quitar una hoja a lo sumo su vecino entra en el recuento. Si había un ciclo subsiste una pieza menor.

No puede haber una arista st. Al borrar ambos se pierden como mucho dos incidencias en los restantes. El resultado, de orden al menos tres y grado mínimo al menos uno, tendría a lo sumo dos vértices de grado uno o dos, así que sería bosque. La suma de grados es al menos $3(q-2)-2>2(q-2)-2$, imposible. Los vecinos de cada defecto son cúbicos, pues si uno tuviera grado superior se podría borrar el defecto. En particular $K=H+st$ es simple, tiene grado mínimo al menos tres y tanto los extremos de st como todos sus vecinos son cúbicos.

**K es 3-conexo.** Si se separa al retirar hasta dos vértices, como los defectos supervivientes quedan juntos, hay una componente A sin defectos. Conservar en H todas las aristas incidentes a A y sus extremos, que son A y un conjunto exterior T de a lo sumo dos vértices. El subgrafo es propio en vértices. Por la observación es un bosque, pero $3|A|+|T|\le2(|A|+|T|-1)$ no tiene solución con $|A|>0$. De hecho H es 2-conexo. Si se separa al borrar un vértice, tomar A con a lo sumo un defecto y usar la misma observación con $|T|=1$. Ahora $3|A|-1+1\le2|A|$ sigue siendo imposible.

Queda la siguiente alternativa si falla la conjetura, sin exigir un vértice de corte del contraejemplo inicial.

* Hay un contraejemplo cúbico 3-conexo con q vértices, o
* hay un grafo 3-conexo K de orden q con una arista st que pertenece a todos sus ciclos de longitud prohibida, y hay al menos uno. En ambos casos se cumplen las condiciones de las secciones siguientes sobre H.

En efecto, si K evita todas las longitudes prohibidas y tiene algún vértice de grado mayor que tres, como las aristas entre tales vértices están excluidas, borrar un vecino cúbico deja grado mínimo dos y a lo sumo dos defectos, contradicción. Si K resulta cúbico y sin ciclos prohibidos se puede tomar **cualquier** arista como st, pues tras borrarla se obtiene el mismo orden y tamaño que H.

## 2. Caminos prescritos

**Sea s cualquiera de los dos defectos y elijamos un primer paso $sx$. Para todo $v\notin\{s,x\}$ hay un camino simple de longitud potencia de s a v con ese primer paso.** Si xv es arista basta el camino de longitud dos. Si no, borrar s y añadir xv. Entre los como mucho tres defectos de $H-s$ está x y queda reparado. Por minimalidad hay un ciclo de longitud prohibida y debe usar xv. Al quitar esa arista y anteponer sx resulta el camino prometido. En particular, en la primera alternativa, en el cúbico 3-conexo, dado un primer paso y cualquier destino distinto de los dos extremos del paso, podemos imponer que el camino evite una de las otras dos aristas del origen. Basta designarla como st.

Más generalmente, entre dos vértices a distancia al menos tres en H existe un camino de longitud potencia. Identificarlos preserva todos los demás grados y el vértice resultante tiene grado al menos cuatro. El ciclo prohibido en el cociente debe pasar por el punto de unión y emplear ambos vértices al levantarlo. Para distancia dos basta el camino mínimo. Para distancia uno, si están en un triángulo se usa el otro camino de longitud dos. Si no se contrae la arista como en [Ducoffe y Dumitru, lema 2.1](https://arxiv.org/pdf/2609.28594#page=2). El nuevo vértice tiene grado al menos tres porque los defectos no son vecinos, y levantar el ciclo obliga a un camino entre los extremos de longitud potencia, evitando su arista.

## 3. Al borrar ambos defectos

Sea $D=H-\{s,t\}$. Si no hay vecino común, tiene exactamente cuatro defectos, los vecinos de s y t. Si hay un vecino común z, es único por ausencia de cuadrados y es cúbico. Retirar también z, que queda como hoja. Su vecino restante w es distinto de los otros dos vecinos de s y t. En efecto, si coincidiera con uno sería cúbico y quedaría de grado uno tras eliminar s, t y z. Sólo el otro podría quedar de grado dos. La observación del §1 obligaría a un bosque de orden $m=q-3\ge2$ con $3m-3\le2m-2$, imposible. Este caso de triángulo se precisó tras la lectura independiente. El grafo resultante tiene grado mínimo dos y a lo sumo tres defectos, luego exactamente tres por minimalidad. En adelante D denota el grafo tras esta eventual poda.

D no es bipartito. Dos defectos del mismo color se podrían unir por una arista, que sólo introduciría ciclos impares y dejaría a lo sumo dos defectos. Tampoco es disconexo porque cada componente necesitaría tres defectos. En particular H contiene un ciclo impar que evita simultáneamente s y t, condición que en la primera alternativa vale para los extremos de **cada** arista del cúbico.

Cualesquiera dos defectos distintos x e y de D admiten las longitudes siguientes.

1. Una potencia menos uno. Si son adyacentes se usa la propia arista, y si no se añade esa arista y se aplica minimalidad.
2. Una potencia si no son adyacentes. Basta la distancia dos o el argumento de identificación. Si son adyacentes, contraerlos puede dejar un defecto, por lo que en el caso de cuatro defectos no se afirma la segunda longitud.
3. Si D tiene tres defectos también se obtiene una potencia menos dos, uniendo x e y por un nuevo camino de dos aristas. El orden sigue siendo menor que q y quedan dos defectos.

En particular, si no hay vecino común, para cada elección $x\in N_H(s),y\in N_H(t)$ aparece un camino simple de s a t de longitud una más que una potencia, con primer y último paso prescritos. Si xy no es arista aparece también una longitud dos más que una potencia. Los exponentes pueden variar. Con vecino común la pareja de los otros dos vecinos sí da también una potencia exacta para s y t.

## 4. Perfiles de cortes de tres aristas

Sea $A,B$ una partición en K con al menos dos vértices a cada lado y exactamente tres aristas entre ambos. Tienen tres extremos distintos en cada lado. En efecto si un lado sólo toca uno o dos extremos y queda otro vértice en el lado, sería un separador, y si el lado tiene dos vértices necesita al menos cuatro aristas salientes por grado. Así ambos lados tienen al menos tres vértices.

Considerar un lado A que no contenga **los dos** extremos de st. Su inducido en K es un subgrafo de H con un máximo de tres defectos y grado mínimo dos. Hay exactamente tres defectos, uno en cada extremo del corte, y el inducido es conexo, por minimalidad de q. Escribamos $S_A(x,y)$ para las longitudes de los caminos simples entre dos de esos defectos. Para cada $i\in\{0,1,2\}$ es no vacío
$$
                L_A(i)=\{k\ge1:2^k-i\in S_A(x,y)\}.
$$
Para $i=1,2$ es el argumento del §3, pues hay sitio para un vértice más. Para $i=0$, si son adyacentes y no hay triángulo, al contraerlos quedan el nuevo defecto y el tercero, de modo que el argumento de contracción también funciona.

Si A tiene más de tres vértices, **al borrar cualquiera de sus tres defectos aún hay un ciclo impar**. Quedan $m=|A|-1>2$ vértices y suma de grados al menos $3m-4>2m-2$. Por tanto hay algún ciclo. Al podar hojas y aislados queda un grafo no vacío de grado mínimo dos con a lo sumo cuatro defectos, pues inmediatamente tras la supresión sólo cuentan los otros dos defectos y los dos vecinos del retirado. Se aplica la adición monocromática del §3.

Supongamos ahora que st es una de las tres aristas entre A y B. Las otras dos emparejan x con u e y con v. Usar esos extremos para las listas de A y las análogas de B. Entonces
$$
                 L_A(i)\cap L_B(2-i)=\varnothing\qquad(i=0,1,2).
$$
En efecto dos caminos interiores con el mismo exponente se cerrarían a través de las dos aristas de H en un ciclo de longitud $2^{k+1}$. En la alternativa del contraejemplo cúbico, esta prohibición y las tres exigencias de no vaciedad valen para las tres parejas de aristas de cada corte no trivial, escogiendo como st la tercera en cada caso.

## 5. Alcance formal y límite

[El módulo de Lean](../../lean/Erdos/P64Port.lean) demuestra el primer paso prescrito de §2 desde las hipótesis locales y la minimalidad para el vértice borrado. Véase [alcance](lean.md). El resultado sobre cortes no da por sí solo una cota uniforme en el número de exponentes que pueden usar los dos lados. No se deduce que K carezca de esos cortes, ni que cualquier pieza admita un cierre sin potencias.
