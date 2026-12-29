# Añadir una copa larga por la izquierda

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Usamos puntos en posición general, con abscisas distintas, y se permite que haya puntos dentro de los polígonos que se cuentan. El tamaño de una cadena se mide en vértices salvo cuando se indiquen aristas.

Sea $m\ge2$. Sea $P=(p_1,\ldots,p_m)$ una copa y sea E un conjunto no vacío a su derecha. Suponer que cada punto de E prolonga P como copa. No se imponen otras restricciones sobre el orden interno de E.

Para cada pareja $e=(q,r)$ de E con $q<r$ en el orden por abscisa, escribir

* $O_e$ para el máximo número de **aristas** de una copa de E que empieza por e,
* $W_e$ para lo mismo con arcos,
* $a_e$ para la cantidad de puntos de P por encima de la recta qr.

El conjunto que define $a_e$ es un prefijo de P. En efecto, para $i<j$ los primeros dos signos en la cuaterna $p_i,p_j,q,r$ son positivos por la prolongación. Si el tercero es negativo, el cuarto también lo es por la regla de los cuatro signos.

**Teorema 1.** Si E no tiene $m+2$ puntos en posición convexa, la unión tampoco los tiene si y sólo si para toda pareja e
$$
                         W_e\le a_e\le m-O_e.                       \tag{1}
$$

Para la necesidad, se puede anteponer el prefijo de longitud $a_e$ a una copa que empieza por e. Si $a_e>0$, la unión de pendientes se verifica en el último punto del prefijo porque q prolonga P, y en q porque el último punto del prefijo está sobre la recta qr, en el sentido de estrictamente por encima. Así $a_e+1+O_e\le m+1$. Por el otro lado, tomar el sufijo de $m-a_e$ puntos, si es no vacío, y un arco de $W_e+1$ puntos que comienza por e. Los puntos del sufijo forman la cadena inferior al prolongarla hasta el último punto del arco. La cadena superior empieza en el primer punto del sufijo y continúa por el arco, pues ese primer punto está debajo de la recta qr. Se obtienen $m-a_e+W_e+1$ puntos convexos. Si el sufijo es vacío basta considerar el arco solo. Esto da (1).

Para la suficiencia, cualquier polígono mixto tiene como extremos por abscisa un primer $p_i$ de P y un último z de E. Los demás puntos elegidos de P están debajo de $p_i z$ por la hipótesis de prolongación, así que pertenecen a la cadena inferior. Si el último de P es $p_j$, sean U y V las porciones de la cadena inferior y superior que pertenecen a E, incluyendo z en ambas. Poner $u=|U|-1$ y $v=|V|-1$.

Si U empieza por una arista e, la unión de pendientes en su primer punto exige $j\le a_e\le m-u$. Si $U=(z)$ también $j\le m-u$. Si V empieza por f, se necesita $i>a_f\ge v$, y también vale $i>v$ si $V=(z)$. En consecuencia el tamaño total es a lo sumo
$$
                   j-i+1+u+v+1\le m+1.
$$
Esto cubre cadenas de longitud uno y cualquier entrelazado de abscisas de U y V.

## 1. Criterio geométrico en sentido inverso

En un conjunto cualquiera E sin $m+2$ puntos en posición convexa, ¿cuándo se puede adjuntar tal copa? Definir $h_e(x)$ como la ordenada de la recta de e y $x_0$ como la menor abscisa de E.

**Corolario.** Basta que exista $x_*<x_0$ tal que
$$
            h_e(x_*)>h_f(x_*)\qquad\text{si }O_e+W_f>m .        \tag{2}
$$
En particular basta que la pendiente de e sea estrictamente menor que la de f en todas esas comparaciones.

La construcción con una sola recta requiere que la altura elegida para $p_i$ esté estrictamente por encima de $h_f$ cuando $W_f\ge i$, y por debajo de $h_e$ cuando $O_e\ge m+1-i$. Para $x_*$ fijo en (2) los intervalos abiertos admisibles son no vacíos, incluso con extremos infinitos. Sus dos extremos son no crecientes con i. Se pueden escoger alturas estrictamente decrecientes dentro de ellos. En efecto se puede empezar por el último intervalo y retroceder, eligiendo cada vez un valor mayor que el anterior y evitando las finitísimas alturas de las rectas de E. Denotar las alturas por $y_i$.

Elegir $x_i=x_*+\epsilon t_i$, con $t_1=0$ y $t_{i+1}-t_i=i(y_i-y_{i+1})$. Entonces las pendientes sucesivas son $-1/(i\epsilon)$, estrictamente crecientes. Para $\epsilon>0$ suficientemente pequeño se mantienen todas las desigualdades de altura, las abscisas preceden a E y las pendientes desde el último punto hacia E están acotadas, luego cada punto de E prolonga la copa. Las ternas de dos puntos de P y uno de E tienen signo positivo, y las de uno de P y dos de E son no colineales porque se evitaron las alturas de las rectas. Por construcción se cumple (1). La versión de pendientes sigue al tomar $x_*$ suficientemente negativo.

Este corolario prueba una condición suficiente, sin exigir que toda copa admisible se pueda concentrar junto a una misma recta vertical.

## 2. Restricción para puntos arbitrarios

En cualquier conjunto sin $(m+2)$-gono, fijar cualquier m-copa y reunir **todos** los puntos que la prolongan por la derecha en E. Si hay al menos dos, se cumple por (1)
$$
                         O_e+W_e\le m                                  \tag{3}
$$
para cada arista de E. En particular ninguna copa ni arco de E tiene más de m vértices. Además toda recta de una pareja separa el primero y el último de la copa fijada. Por simetría se obtiene lo mismo para arcos y para prolongaciones por la izquierda.

Si se encontrara E con $2^m-m+1$ puntos en posición general sin $(m+2)$-gono que satisficiera (2), el corolario daría un contraejemplo al 107. No se ha encontrado. La reducción trabaja con un conjunto arbitrario de prolongaciones y no requiere una tabla de signos predefinida. No cubre el caso general de 33 puntos, donde podrían no existir tantas prolongaciones de una misma copa. Todo este argumento es en papel.
