# Posición de una transversal impar de un bloque

29 de diciembre de 2026. Notación de [enlaces, §3](enlaces.md). Sea $B=G[H\cup\{c\}]$ de orden $h+1$. Sólo $c$ tiene grado dos, los demás tienen grado al menos tres. Supongamos que $B-v$ es bipartito. Vamos a restringir la posición de v.

## 1. La estrella

No puede ser $v=c$, pues H contiene un ciclo impar. Tampoco puede ser uno de los dos vecinos de c. Si estos vecinos no son adyacentes, se probó en enlaces que al borrar uno ya queda un ciclo impar en H. Si son adyacentes, [iis:2612.00612](https://isitsolved.com/journal/2612.00612/a-lean-formalization-of-iis-2611-00577-and-three-disjoint) da un ciclo impar al borrar ambos.

Fijemos una bicoloración de $D=B-v$ y llamemos P a los vecinos de v en el color de c, Q a los demás. Sean $p,q$ las cantidades de vértices de grado tres en B entre los de P y Q respectivamente. Entonces
\[
                           p\ge1,\qquad q\ge2. \tag{1}
\]

Ambos colores figuran entre los vecinos de v, o podríamos reponerlo y bicolorear B. Si se añade a D una estrella con centro en un vértice y hojas en vecinos de v del color del centro, distintos de éste, no aparecen ciclos prohibidos. En efecto las aristas son nuevas. Un ciclo que usa una de ellas y ninguna otra es impar. Si usa dos, entra y sale del centro por esas aristas. Reemplazar el centro por v da un ciclo simple de la misma longitud en B.

Poner la estrella de centro c y hojas P. Se cubre el defecto de c y todos los defectos de P. Los únicos defectos restantes son los q de Q. Si $q\le1$, el resultado contradice la exclusión de un solo defecto de [enlaces, §1](enlaces.md), porque D tiene orden h. Ahora tomar en D original la estrella de centro cualquier miembro de Q y hojas los demás de Q. Como $|Q|\ge2$, cubre todos los defectos de Q. Quedan c y los p de P. Esto da (1).

## 2. Transversal cúbica

Si v tiene grado tres en B, todos sus vecinos son cúbicos y $P=\{z\}$, $|Q|=2$. Dar a v el color de c muestra que
\[
                             J=B-vz
\]
es bipartito, donde se retira sólo la arista. Sus tres defectos $c,v,z$ tienen el mismo color. En particular, todo ciclo impar de B pasa también por z. En sentido inverso, si borrar una sola arista bicolorea B, sus extremos son transversales, no pueden ser c ni vecinos de c, y en la bicoloración de B sin la arista deben compartir color. Aplicando (1) en cualquiera de los extremos se deduce que ese color es el de c y ambos extremos son cúbicos. En efecto, si tienen el otro color, para cada extremo los vecinos en el otro color que c se reducen al extremo opuesto y $q\le1$. Si tienen el color de c, $p\ge1$ obliga a que el extremo opuesto sea cúbico.

En J todo vecino de un defecto es de grado tres. Si uno tuviera grado superior, eliminar el defecto adyacente dejaría un bipartito de orden h con los otros dos defectos y a lo sumo uno nuevo. Esto viola [enlaces, §1](enlaces.md). En particular, al borrar cualquier defecto de J quedan exactamente cuatro defectos y por el §2 de enlaces son posibles los tres emparejamientos por dos caminos disjuntos.

## 3. Longitudes a través del tercer defecto

Para cada orden $a,b,d$ de los tres defectos de J, existe un camino simple de a a b, de longitud $2^k$ con $k\ge2$, que contiene a d como vértice interior. En efecto, añadir ab y suprimir d reemplazando sus dos aristas por una arista entre sus vecinos. Estos vecinos son distintos, del otro color y no adyacentes. El nuevo grafo, de orden h y grado mínimo al menos tres, tiene por minimalidad un ciclo de longitud prohibida. No puede evitar las dos aristas nuevas porque J evita esas longitudes. Tampoco puede usar sólo una porque ambas son monocromáticas en la bicoloración de J. Al deshacer la supresión de d y retirar ab obtenemos el camino indicado.

Además, en cada sentido de a a b y por cada vecino $u$ de a que no sea también vecino de b, hay un camino simple de longitud prohibida que empieza con $au$. En $J-a$ quedan cuatro defectos, entre ellos u y b de colores diferentes. Añadir ub preserva la bipartición y deja sólo dos defectos. El §1 de enlaces fuerza un ciclo prohibido, necesariamente por la arista añadida. Retirarla y anteponer $au$ da el camino. No se asegura simultáneamente el paso por d.

Estas condiciones todavía permiten lógicamente una transversal impar. En particular no se ha eliminado el caso de un bloque que se vuelva bipartito al borrar una arista.

## 4. Cobertura por aristas y ausencia de vecinos comunes

Se puede eliminar la excepción de vecino común y especificar **cualquier arista de J**, no sólo el primer paso.

Para dos defectos distintos a y b, sea $K=J+ab$. Sus ciclos nuevos son impares. En particular no hay longitudes prohibidas y el tercer defecto d es el único vértice de grado dos. Si una arista f de J no está en un triángulo de K, contraerla en K no pierde vecinos por duplicidad. El vértice contraído tiene grado al menos tres porque no había dos vértices de grado dos. El resultado tiene orden h y a lo sumo un defecto de grado dos. Aplicar [enlaces, §1](enlaces.md). Al deshacer la contracción, el ciclo de longitud prohibida debe usar f y aumentar su longitud en uno, pues de no ser así el mismo ciclo estaría en K. Por paridad este ciclo elevado usa ab. Al retirarla queda un camino simple de a a b de longitud prohibida por f en J.

Supongamos que a y b tienen un vecino común u. El único triángulo posible de K es abu, pues J es bipartito y dos vecinos comunes darían un cuadrado. En J el vértice u tiene grado al menos tres y se puede elegir como f una tercera arista incidente con u. El camino obtenido por f debe usar exactamente una de au y bu, ya que u es interior y no tiene más que esos dos vecinos además de la tercera arista, por §2. Si usa au, retirar el primer paso y cerrar mediante bu da en J un ciclo simple de la misma longitud prohibida. El caso de bu es simétrico. Es imposible.

Por lo tanto los tres defectos tienen vecindades disjuntas y, para cada par, **cada arista de J pertenece a un camino simple de longitud potencia de dos entre los dos defectos elegidos**. En particular, c y sus dos vecinos en el bloque original no pertenecen al triángulo de una posible arista transversal. El argumento de la contracción procede de [Ducoffe y Dumitru, lema 2.1](https://arxiv.org/pdf/2609.28594#page=2). La aplicación a las tres elecciones de arista transversal utiliza el umbral de un solo defecto.
