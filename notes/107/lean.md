# Alcance de la comprobación formal del 107

29 de diciembre de 2026 UTC. [Balance](balance.md).

## Árboles de cortes

El módulo [Erdos.P107Cuts](../../lean/Erdos/P107Cuts.lean) comprueba una vía numérica alternativa para el caso concreto de [perfil](perfil.md). La proposición inductiva `Cut n a b r p` representa un árbol binario con n hojas. Los números a y b son longitudes de copa y arco garantizadas por el árbol. r y p son cotas disponibles para la suma de rangos y para el tamaño de cualquier polígono. La regla `flip` invierte la ordenada. En una unión `high` los dos certificados hijos garantizan a,b y c,d respectivamente. Se exige $a+d\le p$ y $d\le r$ para una cota de rangos $r+1$ en el padre. El hijo izquierdo recibe cota r y el derecho conserva $r+1$.

La traducción geométrica al árbol es en papel. Por §4 de la nota de perfil, la copa izquierda se prolonga un paso y el arco derecho admite anteponer un punto. Esto da las longitudes garantizadas $\max(a+1,c)$ y $\max(b,d+1)$ sin requerir que coincidan con las máximas reales. La unión de ambas cadenas es convexa. La disminución de r al pasar a la izquierda viene de prolongar copas que empiezan por cualquier arista. La cota $d\le r$ viene de que el arco de d+1 vértices empieza por una arista de rango de copa al menos uno. Todo nodo no trivial admite cota de rangos al menos dos, por lo que la hoja puede recibir siempre cota al menos uno.

* `count_bound` acota el tamaño de todo árbol por una recursión numérica finita en límites de cadena y rango. Considera ambas orientaciones y todos los valores de la longitud garantizada por el primer hijo.
* `five` deduce $n\le27$ de cualquier certificado con r igual a cinco y p igual a seis. La evaluación usa el núcleo de Lean.
* `sharp` construye un árbol con 27 hojas y cadenas garantizadas de cinco de cada tipo. Su realización geométrica se justifica separadamente por §3.

Comprobé `lake build Erdos.P107Cuts` y las dependencias con `#print axioms`. Los dos primeros teoremas usan sólo `propext`, `Classical.choice` y `Quot.sound`. El tercero no depende de axiomas.

## Límites

La fórmula cerrada para m general y el criterio geométrico de prolongación no están formalizados. Tampoco se han formalizado los argumentos de dos polígonos, celdas, cuentas por cortes, triángulo ponderado o pares de soporte. El verificador RUP y los ensayos de coordenadas son controles externos. Ningún módulo establece aquí la conjetura general de Erdős y Szekeres.

La equivalencia proyectiva de una oreja, la exclusión SAT con una y dos orejas y el resultado para el patrón de una sola recta que evita el lado están fuera de Lean. Las dos trazas RUP se han comprobado con un lector externo.
