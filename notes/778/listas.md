# Restricción simultánea a una lista de cliques azules

29 de diciembre de 2026 UTC. Corolario candidato del [argumento de densidad uno](densidad.md).

En la notación de ese argumento con $\delta$ fijo, se fija antes de jugar una lista $\mathcal L$ de al menos $n^{-\delta/8}\binom nk$ conjuntos distintos de k vértices. Al mismo tiempo que excluye toda clique roja de $k+1$ vértices, Bob puede garantizar en la lista al menos

$$
 (1-o(1))|\mathcal L|2^{-\binom k2}
$$

cliques azules que, dos a dos, comparten a lo sumo dos vértices.

En efecto, sustituir en (3) el universo de cliques por la lista en todos los términos, incluidos los negativos. Sea $A=|\mathcal L|2^{-\binom k2}$. La cota de coste de todas las segundas cliques se aplica con la primera ya fijada, así que las dos penalizaciones son $o(A)$ inicialmente. Las cotas (5) se mantienen sin cambio. La primera pérdida $\lambda R_0$, la pérdida $O(n^2)$ por turnos combinados y el presupuesto (8) son todos $o(A)$, incluso si $A=n^{-\delta/8}A_k$. Usar $A/2$ como umbral en lugar de $A_k/2$ y repetir la prueba da $P\ge(1-o(1))A$ al final. Si la última arista azul se declaró eliminada para el cálculo, seguimos omitiendo las cliques que la usan. De las cliques azules restantes en la lista, retirar una de cada pareja con al menos dos aristas comunes. La resta central de (3) ya ha pagado esas retiradas, y compartir al menos tres vértices obligaría a compartir tres aristas.

**Aristas excluidas.** La lista puede incluir sólo cliques que eviten un conjunto arbitrario de $o(n^2/\log n)$ aristas. Si el número de ellas es $\rho n^2/\log n$ con $\rho\to0$ positivo, retirar provisionalmente los vértices de grado excluido superior a $\sqrt\rho n/\log n$. Se retiran $O(\sqrt\rho n)$ vértices. Al seleccionar uno a uno los k vértices de un conjunto permitido quedan en cada paso al menos $n(1-O(\sqrt\rho+k/n))$ opciones. Al dividir por $k!$ se obtiene una fracción $n^{-o(1)}$ de todos los conjuntos. Si no hay exclusiones la afirmación es inmediata.

La escala es óptima para garantizar la existencia de una clique azul permitida en cualquier patrón de exclusiones. Prohibir las aristas internas a $k-1$ partes de tamaños tan iguales como sea posible cuesta $\Theta(n^2/\log n)$ aristas y elimina todos los conjuntos permitidos.
