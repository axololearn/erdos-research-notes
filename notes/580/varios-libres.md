# Colocar juntos todos los vecinos que impedían el traslado

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se refuerza [dos libres](dos-libres.md) conservando todos los candidatos salvo, como mucho, uno.

**Teorema.** Sea G un grafo de orden k con $\delta(G)\ge9k/13$. Todo árbol de $k-\ell$ puntos con a lo sumo $\ell$ hojas se inserta en G. En particular, en el 580 basta que k altos induzcan este grado mínimo.

## 1. Una segunda plaza útil para casi todos

Usar [dos libres §1](dos-libres.md), incluida (1), válida bajo $3D\le k$. Una hoja a de un árbol imposible mínimo F ha quedado pendiente, con padre p y todas las demás imágenes ya fijadas. El árbol F tiene s hojas. El conjunto B de vecinos de p en G tiene $b\ge k-D$ elementos, todos ocupados. Fijar z libre y escribir W para los ocupantes que no ven a z. Sea P el conjunto de vecinos de z en las plazas libres Z y $m=|P|$. Como $|Z|\ge\ell+1$,
\[
 k-D\le 2|W|+s-2\le2(D-|Z|+m)+s-2,\qquad 2m\ge s+4 .
\]
Para $y\in B$ escribir $A_y$ para sus vecinos en $F-a$ que pertenecen a W y $r_y=|A_y|$. Como antes se tiene $r_y\ge1$ y
\[
           \sum_{y\in B}(r_y-1)\le L=2D+s-4-b\le s-4 .
\]

Para un y tal que $p\notin A_y$, considerar las plazas $z'\in P$ que ven a **todos** los vecinos en $F-a$ distintos de y de **cada** $w\in A_y$. Hay como máximo $r_y-1$ de tales plazas. En efecto, si hubiese $r_y$, mover y a z y los puntos de $A_y$ a esas plazas distintas. No hay aristas entre los puntos de $A_y$, por ser vecinos de un mismo punto en un árbol. Se conservan los contactos de y con los puntos que no se mueven por la definición de $A_y$. Las demás condiciones del traslado son precisamente las de P y las de las plazas elegidas. No se ha movido p, por lo que a se coloca donde estaba y.

Sumar las excepciones sobre y. Por $L<2m$ existe una misma plaza $z'\in P$ que figura entre esas plazas excepcionales para como mucho un y.

## 2. Incidencias

Sea $W'$ el conjunto de ocupantes que no ven a $z'$. Asignar cada y con $p\in A_y$ a p. Para cada otro y no excepcional, asignarlo a **uno** de sus vecinos $w\in A_y$ que tiene algún vecino en $W'$ distinto de y. Existe por la elección de $z'$. Se asignan al menos $b-1$ puntos de B.

Si a w se le asignan j puntos, tiene al menos $j-(d_{F-a}(w)-2)_+$ incidencias hacia $W'$, salvo la pérdida de a lo sumo dos en p. Es la cuenta de [dos libres §2](dos-libres.md), que usa únicamente la condición de tener otro vecino, sin exigir unicidad de la asignación posible. Al sumar, las incidencias de W hacia $W'$ son al menos $b-1-s$. Siguen siendo a lo sumo $D-1+L$ reservando una incidencia para cada punto de B, incluso el excepcional. Así
\[
                 2k+4\le5D+2s .
\]
Junto con $k\le4D-s-1$ de dos libres resulta $4k+6\le13D$, imposible si $D\le4k/13$.
