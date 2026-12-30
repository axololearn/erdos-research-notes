# Un núcleo de tres cuartas partes

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). El recorte se puede hacer en todo el intervalo $0\le r\le k/4$.

**Teorema.** Sea G un grafo de $2k$ vértices con un conjunto R de $k-r$ vértices de grado total al menos k. Si
\[
            4r\le k,\qquad 4\delta(G[R])\ge3k-r,
\]
entonces G contiene todos los árboles de k vértices, sin imponer grados a los demás $k+r$ puntos. En particular basta $4h_{r+1}\ge3k+3r$ con la notación de [recorte](recorte.md).

La selección combina dos observaciones surgidas durante la revisión. En [perfil](../review-580-perfil.md) se cuentan cadenas ascendentes desde marcas profundas y en [recorte](../review-580-recorte.md) se controla el grado cuando las marcas se acercan. Ambos enfoques daban por separado $5r\le k$. Aquí distinguimos por profundidad las parejas a distancia exactamente cuatro.

## 1. Selección dirigida

Se conservan las definiciones de [recorte](recorte.md) y el §1 sin modificación. En particular, si T tiene $\ell\ge r$ hojas ya está demostrado el teorema. Sea pues $\ell<r$ y sea $d=r-\ell$. Enraizar en una hoja. En cada ramificación w escribir $e_w$ para su número de hijos menos uno. La suma de estos excesos es $\ell-2$. Son elegibles los vértices de grado dos que no son vecinos de hoja.

De los elegibles restantes elegir uno de máxima profundidad x, marcarlo y retirar de la lista x y todos los elegibles restantes que cumplan alguna de estas condiciones

* distan de x a lo sumo tres,
* distan exactamente cuatro de x y tienen su misma profundidad.

Repetir hasta agotar la lista. Si hay M marcas, llamar U a la unión de cada marca con sus tres primeros antecesores, omitiendo los inexistentes. Entonces $|U|\le4M$. Denotar por I la suma de $e_w$ sobre las ramificaciones de U y por J la suma de los demás excesos.

Sea v elegible fuera de U y sea x la marca que lo retiró. Como v no estaba más profundo que x, su último ancestro común w tiene dos ramas distintas hacia x y v. Las distancias hacia v y x satisfacen respectivamente
\[
                 1\le d(w,v)\le d(w,x)\le2 .
\]
En particular w y su hijo hacia x están en U. Si el padre de v está en U, tiene un hijo en U. Esto es inmediato si es w. En otro caso ese padre, a distancia uno de w, no puede ser una marca porque distaría de x a lo sumo tres. Al pertenecer a U sin ser marca tiene un hijo en U. En consecuencia, hay a lo sumo I elegibles fuera de U con padre en U, por contar los hijos fuera de U de cada ramificación que tiene un hijo en U.

Si el padre y de v está fuera de U, es un hijo de w. A lo sumo I puntos y sirven así de padre. El número de sus hijos es a lo sumo $I+J$, por el exceso de las ramificaciones exteriores. Finalmente hay a lo sumo J ramificaciones fuera de U. Sumando además hojas y vecinos de hojas se obtiene
\[
                 k\le 4M+I+(I+J)+J+2\ell=4M+4\ell-4 .
\]
Por tanto hay al menos d marcas. Retener cualesquiera d.

## 2. Colocación y móvil de grado bajo

Los vecinos de las marcas son fijos de N como en recorte, todos distintos e independientes, porque las distancias son al menos cuatro. Cada paso para situar otra estrella se justifica por
\[
     4(k-r-2j)-(k+r-j)=3k-5r-7j\ge21,\qquad 0\le j\le r-3 .
\]
Quedan por tanto los mismos $m=k-3r+2\ell$ móviles que en [recorte §4](recorte.md).

Cada móvil tiene a lo sumo un hijo fijo. En efecto, si dos hijos suyos son fijos, las marcas vecinas respectivas están dos niveles por debajo de él, a distancia mutua cuatro e igual profundidad. En la elección de un subconjunto mínimo imposible de aristas pendientes, tomar ahora un móvil de profundidad máxima entre los móviles incidentes. No tiene hijos móviles en ese subconjunto, por maximalidad. Tiene a lo sumo un hijo fijo y a lo sumo un padre, luego grado uno o dos en el subconjunto. El resto de [recorte §4](recorte.md) se aplica literalmente con $4D+\ell-2<m$, lo que concluye.

El cambio en la selección evita pedir que un móvil con dos fijos tenga grado total dos. Basta controlar a los hijos, sin descontar por separado las ramificaciones que ya cubren las cadenas ascendentes.
