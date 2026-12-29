# Cortes no triviales en grados seis y siete

29 de diciembre de 2026 UTC, 22:20–22:40. Se estudia la versión del [catálogo](https://erdosproblemaday.com/problem/149). Una coloración fuerte asigna colores distintos a aristas que se cortan o cuyos extremos quedan unidos por una arista. Una separación es una partición en lados A y B. Su corte son las aristas entre lados. Se llama no trivial si ambos lados tienen al menos dos vértices.

**Proposición.** Sean $(d,k)=(6,45)$ o $(7,61)$. Si existe algún grafo simple finito de grado máximo a lo sumo d que no admite una coloración fuerte con k colores, todo ejemplo con el menor número de vértices tiene al menos $d+1$ aristas en cada corte no trivial.

El recurso de contraer un lado y permutar colores está en [Strong chromatic index of graphs with Ore-degree at most nine, Claim 3.3](https://arxiv.org/pdf/2611.25381#page=6) para cortes de tamaño tres en aquel contexto. Aquí se trabaja sólo con grafos simples, la contracción no se usa con aristas paralelas y para los cortes con repeticiones en ambos lados se eligen las parejas de colores una a una. La proposición es una restricción necesaria, no demuestra la inexistencia del grafo.

## 1. Reducción de los grados del corte

El grado mínimo del ejemplo es al menos cuatro. De lo contrario, se borra un vértice de grado a lo sumo tres, se colorea el resto y se reinsertan sus aristas una por una. Las antiguas no adquieren conflictos mutuos, y cada arista reinsertada ve a lo sumo $d(3+d-2)$ colores, estrictamente menos que k.

Suponer que existe una separación no trivial de corte mínimo de tamaño $t\le d$. El ejemplo es conexo por minimalidad, así que $t>0$. Para cada x en A y cada y en B sean $p_x$ y $q_y$ sus grados en el corte. Si un lado tiene al menos tres vértices, cada vértice de ese lado tiene grado en el corte a lo sumo tres. Si tuviera cuatro o más, trasladándolo de lado seguiría habiendo una separación no trivial y el tamaño del corte disminuiría porque $d\le7$.

Si un lado, digamos B, tiene dos vértices, éstos son adyacentes por el grado mínimo y $t\le7$. Denotarlos por $y_1,y_2$ y suponer $q_1\ge q_2$. Entonces $q_2=3$, $3\le q_1\le4$. En A añadir un nuevo vértice z adyacente a todos los extremos del corte en A. Aplicar minimalidad. Conservar el color de xz para la arista $xy_1$ si existe, y si no para $xy_2$. Estos colores son distintos entre sí y no aparecen en ninguna arista interna de A que toque a un extremo del corte, pues z está unido a todos esos extremos. Tampoco hay conflicto a través de un vecino de x por ser éste el mismo en ambas versiones. Sólo faltan aristas $xy_2$ con $p_x=2$ y la interna de B.

Para cada arista pendiente $xy_2$ hay a lo sumo $d(d-2)$ prohibiciones por aristas de A que toquen a x o a sus vecinos interiores, contando hasta d por cada vecino interior. A través de los otros dos vecinos de $y_2$ en A hay a lo sumo $2(d-1)$ más. Aun evitando los colores de las demás aristas del corte hay opción, pues $d(d-2)+2(d-1)+t-1<k$. Por último la interna de B tiene a lo sumo $t(d-1)+t\le d^2$ prohibiciones. Esto resuelve el caso de dos vértices.

## 2. El emparejamiento de colores

En adelante todos los grados positivos del corte están entre uno y tres. Empezar con coloraciones fuertes de los dos lados por separado, cada una con su propia copia de la paleta. Para cada arista $xy$ del corte sean $A_x,B_y$ los colores interiores incidentes en x e y respectivamente. Entonces $|A_x|\le d-p_x$ y $|B_y|\le d-q_y$.

Al identificar los colores de los dos lados, evitar las parejas de colores de los rectángulos
$$                              A_x\times B_y\quad (xy\text{ del corte}).                 \tag{1}$$
Son precisamente las parejas que generarían conflicto entre dos aristas interiores de lados distintos. Para cada arista del corte elegiremos una pareja que evite (1), con las t primeras coordenadas distintas y también las t segundas, y que evite en cada lado los colores de las aristas interiores con las que esa arista del corte entra en conflicto. Después la pareja será el único color de esa arista.

Toda elección así se completa a una biyección. En efecto, un fallo de Hall entre los colores aún sin pareja obliga a dos conjuntos de colores de tamaños a,b positivos con $a+b\ge k-t+1$, cuyo producto entero está cubierto por (1). Ambos tamaños son a lo sumo $D=d(d-1)$ y por $(D-a)(D-b)\ge0$,
$$
 ab\ge D(k-d+1-D)=D(k-d^2+1)>d(d-1)^2.
$$
Pero el área total de los rectángulos no supera $d(d-1)^2$.

Si en A todos los grados del corte son a lo sumo uno, se puede colorear A con una estrella añadida como en §1. Para cada xy tomar el color de xz. Se evitan todos los $A_u$, así que para cualquier elección de segunda coordenada se evita (1). En B sólo hay que evitar las aristas interiores que toquen a y o a uno de sus vecinos en B, ya que ningún otro vecino de x pertenece a B. Hay a lo sumo $d(d-1)$ prohibiciones, dejando al menos t colores disponibles. Elegir colores distintos sucesivamente y completar como antes. La misma prueba vale con los lados intercambiados.

## 3. Elección de parejas en dos lados con repeticiones

Supongamos en ambos lados algún vértice con dos o más incidencias en el corte. Para una arista pendiente $e=xy$ poner $p=p_x$, $q=q_y$, intercambiando el papel de A y B si hace falta para tener $p\le q$. Tras emparejar h aristas, $h\le t-1$, las listas disponibles para e tienen tamaños al menos
$$
 a=k-d(d-p)-(q-1)(d-1)-h,\qquad
 b=k-d(d-q)-(p-1)(d-1)-h.                                        \tag{2}
$$
En A se excluyen las aristas por x y sus vecinos interiores, cobrando como en §1, y las que tocan a los otros vecinos de y en A. Se evitan asimismo las h primeras coordenadas utilizadas. En B se procede simétricamente.

Si no se pudiera elegir una pareja, todo el producto de ambas listas quedaría cubierto por los rectángulos de (1) que corresponden a aristas disjuntas de e. Los que corresponden a aristas incidentes con e ya no tocan ese producto. Hay a lo sumo $d-p-q+1$ restantes, con ambos lados a lo sumo $d-1$. Basta mostrar que no pueden cubrir un producto de tamaños a y b.

### Ambas incidencias al menos dos

Para $(p,q)$ igual a $(2,2),(2,3),(3,3)$ en ese orden y tomando $h=d-1$ se obtienen las siguientes filas de $(a,b)$.
$$
\begin{array}{c|ccc}
d=6 &(11,11)&(6,17)&(12,12)\\
d=7 &(14,14)&(8,21)&(15,15)
\end{array}
$$
En todos los casos $ab>(d-p-q+1)(d-1)^2$.

### Incidencias uno y dos

Para grado seis bastan tamaños 5 y 16. Para grado siete bastan 7 y 20. Para cubrir una fila entera del producto hacen falta al menos cuatro rectángulos que la toquen en ambos casos. Elegir un vértice u de A con $p_u\ge2$. Como $p_x=1$, no es x. De la primera lista se puede tomar una fila de color ausente en $A_u$, pues $|A_u|\le d-2<a$. Ningún rectángulo por u toca esa fila. Al excluir del corte las dos aristas por y y las de u, se pierden al menos tres aristas distintas y por tanto quedan a lo sumo tres para grado seis o cuatro para grado siete. En grado siete, si se pierden sólo tres, u es vecino de y y tiene grado de corte dos. En ese caso los colores de $A_u$ ya estaban prohibidos en la primera lista, por lo que en **cada** una de las siete filas se necesita la totalidad de los cuatro rectángulos que no son de u ni de y. Esto es imposible porque cada rectángulo toca a lo sumo seis filas.

### Incidencias uno y tres

En grado siete, incluso con $h=6$, $a\ge1$, $b\ge27$. Sólo hay cuatro rectángulos posibles y no alcanzan la segunda lista. En grado seis con $h\le4$ se tiene $a\ge1$, $b\ge23$ frente a tres rectángulos. Quedará ordenar las elecciones para respetar el requisito en h.

### Incidencias uno y uno

En grado siete las dos listas tienen al menos 13 miembros y cada fila requiere al menos tres rectángulos. Se necesitan al menos 39 incidencias en la primera lista, pero hay a lo sumo $6\cdot6=36$. En grado seis con $h\le4$ hay al menos 11 miembros en cada lista y se necesitan al menos 33 incidencias frente a un máximo de 25.

## 4. Orden y caso de estrellas

En grado seis se elige en último lugar una arista de tipo distinto de $(1,1)$ y $(1,3)$, si existe. Si no, al haber repeticiones a ambos lados, se necesitan dos estrellas de tres aristas, una centrada en cada lado. Ya consumen el corte entero. Para cada arista de estrella la lista en el lado de la hoja tiene tamaño al menos cinco y la del lado del centro al menos 27 antes de elegir parejas. Escoger primero, para cada terna de hojas, tres colores distintos en sus listas del lado respectivo. Para cada arista falta la coordenada del centro. En esa lista excluir los colores ya elegidos en ese lado y todos los colores en ese lado de los rectángulos de la estrella contraria. Se pierden a lo sumo cinco más quince, estrictamente menos que 27. Los rectángulos de la propia estrella ya no tocaban las listas elegibles. Se obtienen las parejas necesarias.

En grado siete todas las elecciones anteriores valen sin condiciones de orden. El emparejamiento de §2 completa la coloración y contradice la elección del ejemplo.

## 5. Lecturas y límites

La [revisión inicial](../review-149-cortes.md) comprobó las dos primeras secciones y [la segunda lectura](../review-149-rectangulos.md) el emparejamiento y las elecciones. En [P149Cut](../../lean/Erdos/P149Cut.lean) se prueban la cota de producto en un fallo de Hall y las desigualdades de los casos de (2) y del lado de dos puntos. El paso a los rectángulos, la selección de las parejas y los resultados sobre grafos no se formalizaron. Se buscaron «edge cut», «permutation», «edge connectivity», «critical graph», «strong edge colouring», «maximum degree 6» en las publicaciones sobre 149, incluidas las de [Lu y Feng](https://arxiv.org/abs/2612.00031) y [Liu, Wang y Shao](https://arxiv.org/abs/2612.33441). La referencia inicial sobre grado de Ore nueve usa otra hipótesis y otra cota. No se afirma prioridad.
