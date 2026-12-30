# Pérdida por cambio de sentido en un árbol orientado

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se obtiene un criterio numérico adicional para [parejas](parejas.md). Es una modificación de la demostración de [Riordan y Scott, §§2 y 3](https://arxiv.org/pdf/2609.15893#page=5), con su notación de saltos. El nuevo término depende de la orientación del árbol.

## 1. Lema para cualquier digrafo finito

Sea D un digrafo simple sin lazos, con ambos sentidos permitidos, m vértices y grado medio de salida g. Definir
\[
                   e=\frac1{2m}\sum_x |d^+(x)-d^-(x)|.
\]
En un árbol orientado Q con h vértices, elegir una raíz y un signo + o − para ella. A cada otro vértice asignarle el signo de la arista que lo une al padre, visto **desde el vértice mismo**. El signo + indica salida y el − entrada. Contar en u las aristas de padre a hijo cuyo signo visto desde el padre es distinto del signo del padre. Así se cobran dos aristas en el mismo sentido a lo largo de un camino descendente una vez por cada transición de este tipo. Las aristas salientes de la raíz se comparan con el signo inicial elegido.

**Lema.** Si
\[
                     g>h-2+ue,                                   \tag{1}
\]
D contiene Q. Se puede minimizar u sobre las elecciones de raíz y signo. Si $e=0$ o $u=0$ se recuperan resultados anteriores.

En un orden uniforme de los m vértices, con primero x, se cuenta un salto por cada vecino del signo indicado para la raíz tal que el prefijo anterior al vecino ya contiene Q con raíz en x. Denotar por J la esperanza de esta cuenta. Demostraremos
\[
                     J\ge g-(h-1)-ue .                            \tag{2}
\]
Después juntaremos las cuentas para dos piezas de Q separadas por una arista.

Para un punto solo el número esperado es g. Al unir dos árboles por la raíz común, conservando el signo inicial, sus esperanzas se suman con pérdida a lo sumo g. Es el paso de unión de Riordan y Scott. En detalle, comparar los saltos de uno con los del otro tras invertir la cola de la permutación. La intersección pierde a lo sumo el número de vecinos del signo fijado. Mover el sufijo más corto que junto a x permite el segundo árbol al principio de la cola, invirtiendo ese sufijo. Tomar sufijo vacío si basta x y toda la cola si no hay copia. Es una biyección, con inversa que lleva el prefijo testigo mínimo invertido al final. Cada salto común tenía un testigo del primer árbol antes del salto y otro del segundo después, por lo que sigue siendo salto para la unión. En esta operación los costes u se suman.

Sólo resta añadir una raíz de un hijo, pasando de F a Q. Condicionado en x, sean A los vecinos que sirven para el nuevo arco y B los del sentido que prescribe el signo inicial. Una posición y de A aporta un testigo si en el prefijo hasta y sin x aparece F con raíz y. Por intercambio de x con y, la esperanza sin condicionar del número de testigos es la esperanza de saltos de F, con el signo indicado por el arco visto desde el hijo.

En la cola de la permutación usar la familia creciente de conjuntos que junto con x admiten Q con raíz x. Cada testigo de A produce un prefijo inclusivo de la familia. Los saltos de Q son exactamente las posiciones de B con prefijo estricto de la familia. Para tamaños iguales de A y B, la diferencia esperada de esas dos cuentas es a lo sumo uno por el [lema 10 de Riordan y Scott](https://arxiv.org/pdf/2609.15893#page=6). Para tamaños distintos basta recortar el conjunto mayor, con pérdida adicional a lo sumo $(|A|-|B|)_+$. Esta pérdida es cero cuando coinciden los signos. En el otro caso su media en x es e, porque los grados totales de entrada y salida son iguales. Así se obtiene (2).

Para deducir (1) sin hipótesis sobre la raíz, cortar una arista incidente en la raíz y enraizar cada pieza en el extremo del corte con el signo del arco cortado visto desde ese extremo. Si los costes de las dos piezas son $u_1,u_2$, basta $u_1+u_2\le u$. Se logra cortando una arista que sale de la raíz en el sentido prescrito. Si no existe, cambiar primero el signo de la raíz, lo que sólo disminuye u. Aquí «sale de la raíz» significa que une la raíz a un hijo, incluso para signo de entrada. Comparar los saltos de la pieza raíz con los vecinos del signo prescrito que permiten la otra pieza en el sufijo desde el propio vecino, sin usar la raíz. La esperanza de esa segunda cuenta es el número esperado de saltos de la otra pieza, por rotación de la permutación. Cada vecino en ambas listas permite reunir las dos piezas sin solapamiento. La intersección tiene esperanza al menos
\[
              2g-(h-2)-(u_1+u_2)e-g>0 .
\]
Esto termina la deducción. Para h uno basta que D no sea vacío.

## 2. Un criterio adicional para el prefijo

En [parejas §1](parejas.md), calcular g y e directamente en el digrafo D. Para el árbol P con n filas A, enraizar en cualquier vértice de A. Cada centro de B tiene al menos un hijo de A. Elegir uno por centro y contraer la arista hacia ese hijo. En el árbol sobre n etiquetas dirigir cada arista desde la etiqueta del vértice de A de la arista original hacia la del centro de B. El vértice que representa un centro lleva también la fila de su hijo elegido.

Toda fila no elegida es fuente. La raíz tiene signo +. Cada hijo elegido recibe la arista desde el padre de su centro y, por tanto, tiene signo −. Las aristas de hijos no elegidos hacia dicho centro no se cobran, pues el centro también las recibe. Las que se cobran son exactamente las aristas salientes de cada elegido hacia los demás centros adyacentes a él. Por ello
\[
             u=\sum_{x\text{ elegido}} (d_P(x)-1).
\]
Si $g>n-2+ue$, colocar ese árbol orientado en D. Usar la fila de cada etiqueta para su punto de A y la columna emparejada para su centro, si lo tiene. Las aristas contraídas se garantizan por el emparejamiento y las otras por los arcos. Este criterio se puede aplicar independientemente del número c de [parejas §2](parejas.md).

También se pueden retirar previamente las ramas de centros de grado dos que están fuera del árbol L de parejas §2, cuando hay centros grandes. En ese caso aplicar la condición de grado medio sólo al árbol L y calcular u allí. Para completar después los pasos dirigidos basta mantener $n\le d$ en P. No hay etiquetas adicionales reservadas, pues todos los centros de L se han emparejado con hijos. Este último paso conserva su validez porque en L los centros tienen su grado de P.

## 3. Criterio para todos los árboles por cualquier emparejamiento

Sea $k\ge4$, $q=\lfloor k/2\rfloor$. En un huésped arbitrario G elegir **cualquier** emparejamiento no vacío de m aristas con extremos $x_i,y_i$, todos los $x_i$ de grado al menos k en G. No se exige nada a los demás vértices. Definir
\[
  r_i=\#\{j:x_i y_j\in E(G)\},\quad s_i=\#\{j:x_j y_i\in E(G)\},\quad
  t=\frac{\sum_i |r_i-s_i|}{2m}.
\]
Entonces caben todos los árboles de k vértices si
\[
                 \frac{\sum_i r_i}{m}>q-1+(q-2)t.              \tag{3}
\]
En particular para $t=0$ se permite que las parejas tengan grados distintos entre sí. El cálculo sólo ve las aristas entre los dos lados del emparejamiento.

En efecto, elegir A clase menor del árbol, de tamaño $a\le q$. Si $a=1$ basta una estrella. Quitar sólo las hojas de la otra clase, guardando en ella los b centros no hoja. El árbol P restante tiene $a+b-1$ aristas y $1\le b\le a-1$ por sumar sus grados en los centros. Aplicar la contracción del §2 en todas las etiquetas del emparejamiento. Las filas son los $x_i$, las columnas son los $y_i$ y se usa el arco $i\to j$ si $i\ne j$ y $x_i y_j$ es arista. Ahora $g=(\sum r_i)/m-1$ y $e=t$. La cuenta del §2 da
\[
         u\le\sum_{x\in A}(d_P(x)-1)=b-1\le q-2.
\]
La condición (3) implica (1) para el árbol de a etiquetas. Se colocan así todos los puntos de A en vértices de grado al menos k. Al tener padre en esa clase, las hojas pospuestas se restituyen en cualquier orden.

Para el 580 este criterio se puede probar en distintas sublistas, incluso con altos como columnas, siempre que sean disjuntas las dos partes. No se afirma que toda instancia produzca un emparejamiento como en (3). Por ejemplo, k altos que forman un grafo completo, cada uno con un único vecino particular adicional de grado uno, no lo requieren. En ese ejemplo usar todos esos vecinos particulares como columnas da media uno.

## 4. Usar el tamaño de cada rama

Se puede refinar el recorte de §1. Para $2\le h\le m$, a cada transición cobrada en u, sobre una arista de padre a hijo v, asignar el peso
\[
                   L_v=1-\frac{h_v}{m-1},
\]
donde $h_v$ cuenta a v y todos sus descendientes. Sea w la suma de esos pesos. En (1) y (2) basta usar w en lugar de u.

En el paso de añadir una raíz con un solo hijo v se comprueba una familia creciente en la cola de $m-1$ posiciones. Fijado x, denotar por $A_i,B_i$ las probabilidades de pertenencia del prefijo hasta i incluido y del prefijo estrictamente anterior a i, respectivamente. La probabilidad $B_i$ es a lo sumo $L_v$, pues debe haber al menos $h_v$ posiciones antes de i. En la cola, $B_i\le A_j$ para cualesquiera i y j por el [intercambio de Riordan y Scott, afirmación 11](https://arxiv.org/pdf/2609.15893#page=6). En efecto, intercambiarlos hace que el prefijo estricto en uno de los órdenes quede contenido en el inclusivo del otro. Además $\sum_i(A_i-B_i)\le1$ porque a lo sumo un elemento provoca la primera entrada en la familia.

Poner $t=\max_i B_i$. Para cualesquiera conjuntos J y K de vecinos,
\[
 \sum_{i\in J} A_i-\sum_{j\in K} B_j
 \le t(|J|-|K|)+\sum_i(A_i-t)+\sum_i(t-B_i)
 \le 1+L_v(|J|-|K|)_+ .
\]
Se obtiene la transferencia de §1 con pérdida adicional media a lo sumo $eL_v$ para las transiciones de sentido. Los subárboles descendentes no varían al separar ramas de una raíz. En el corte final tampoco cambian los tamaños de los subárboles que tienen a su raíz en un hijo no cortado o entre los descendientes de ese hijo. En la pieza separada, el signo de la nueva raíz coincide con el que tenía. Si debiera cambiarse el de la raíz original por faltar una arista de su signo, se cancelan todas sus transiciones y no se añade ninguna. Así se preserva el argumento ponderado.

En particular para el camino dirigido de h vértices, enraizado al comienzo con signo de salida, basta
\[
                    g>h-2+e(h-2)\left(1-\frac{h-1}{2(m-1)}\right).
\]
Aquí se suman los pesos de los subárboles de tamaños $1,\ldots,h-2$.
