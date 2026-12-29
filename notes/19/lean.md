# Qué se ha comprobado con Lean

La [demostración escrita](extension.md) se refiere a una precoloración en un espacio lineal finito. No hay aún una formalización de principio a fin del paso de las rectas al sistema de desigualdades ni de su consecuencia para EFL. Cada teorema se reproduce con la versión de Lean y Mathlib indicada en el proyecto.

## Una segunda prueba para el apartado 2

En la columna q conservar sólo las filas móviles emparejadas y el hueco inicial. Llamar V a este conjunto y P a la paleta admisible de la columna. En esta prueba auxiliar se usa P para la paleta íntegra y se denota por $A_i$ el conjunto de colores de P no ocupados por i fuera de q. Escribir $N(X)=\bigcup_{i\in X}A_i$. Al eliminar el hueco existe un emparejamiento, luego $|X|\le|N(X)|+1$ para todo $X\subseteq V$. Por el teorema de Hall y la imposibilidad de llenar V hay conjuntos con igualdad. Llamarlos deficientes.

Elegir S y W deficientes de cardinal mínimo y máximo respectivamente. Como
$$
 |N(X\cup Y)|+|N(X\cap Y)|\le |N(X)|+|N(Y)|,
$$
la intersección de dos deficientes es deficiente. Por ello todo deficiente contiene S, en particular $S\subseteq W$. Definir $T=P\setminus N(W)$ y $U=P\setminus N(S)$. Los rectángulos $S\times U$ y $W\times T$ están ocupados, $|W|-|S|=|U|-|T|=r$ y $|S|+|T|+r=|P|+1$. Los dos conjuntos S y T son no vacíos, para el segundo se usa $|V|\le |P|$.

Tomar $i\in S$ y $c\in T$. Para toda $X\subseteq V\setminus\{i\}$ vale $|N(X)|\ge|X|$. Si se da igualdad, $X\cap W$ tampoco es deficiente porque no contiene i. La desigualdad anterior hace deficiente a $X\cup W$, de modo que $X\subseteq W$ por maximalidad de W. Luego $c\notin N(X)$. Eliminar c de las listas deja por tanto la condición de Hall para todas las subfamilias de $V\setminus\{i\}$. Este argumento da el emparejamiento simultáneo usado en el intercambio incluso cuando en la columna inicial había más huecos.

El [módulo P19Hall](../../lean/Erdos/P19Hall.lean) demuestra esta versión con las listas, incluida la existencia del nuevo emparejamiento. El teorema principal de ese módulo es `rectangles`. Basta una columna con un solo hueco entre las filas consideradas. El argumento por caminos de la nota no se usa en Lean.

## Los otros pasos

* [P19Swap](../../lean/Erdos/P19Swap.lean) formaliza la cota del intercambio y sus condiciones de igualdad suponiendo la obstrucción a recolorear. Allí G es el conjunto de filas contado en los tres grupos de una columna. La función `showing` se prolonga arbitrariamente a las casillas vacías. La condición `blocked` se acredita con entradas auténticas. En igualdad, éstas ocupan todas las filas de la diferencia considerada, por la inyectividad de los testigos para colores distintos. El teorema `fixed` suma las contribuciones de las parejas fijas a partir de sus grados.
* [P19Counts](../../lean/Erdos/P19Counts.lean) prueba la aritmética de los apartados 3, 4 y 6. En particular `tight` demuestra que las dos desigualdades de (6) dejan sólo los dos casos extremos, también con el redondeo hacia abajo.
* [P19Equal](../../lean/Erdos/P19Equal.lean) prueba que, bajo los supuestos de acuerdo en cada grupo de más de la mitad y recubrimiento, los conjuntos de colores o de filas son idénticos, y formaliza las contradicciones con un color adicional.

Quedan en el texto las identificaciones de los datos geométricos con las hipótesis de los lemas, la realización de los cambios de color fuera de q, la doble cuenta que reparte los grupos entre columnas y la deducción del acuerdo local y los testigos de contradicción en los dos casos extremos. Los ensayos de precoloraciones finitas de la [revisión](../review-19-extension.md) son independientes de Lean.

## Parejas y ternas

[P19Triples](../../lean/Erdos/P19Triples.lean) verifica el paso de los presupuestos de emparejamientos y clases solas o dobles a los quince colores, el cálculo del caso con 31 ternas y las cotas numéricas de listas y estrellas. [P19Polynomial](../../lean/Erdos/P19Polynomial.lean) demuestra que el producto de determinantes de Vandermonde de un sistema de incidencias arbitrario es homogéneo. De un solo coeficiente no nulo con exponentes inferiores a los tamaños de las listas deduce una asignación en las listas, inyectiva en cada vértice. Las listas se codifican por enteros. Esta prueba formal usa el Nullstellensatz combinatorio de Mathlib. Las enumeraciones, la expansión por signos, los certificados de coeficientes y las reducciones de grafos siguen fuera de Lean.
