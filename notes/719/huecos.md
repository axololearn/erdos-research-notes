# Cambiar caras ausentes conservando la familia de símplices

30 de diciembre de 2026 UTC. [Fuentes](frontera3.md). Se trabaja directamente con la función de Erdős y Sauer
$$
             B(G)=|G|-r\nu(G)
$$
en un r-grafo sobre un conjunto fijo de n vértices, $r\ge3$. Se llama fila a cada símplice de $r+1$ puntos, y $\nu$ al máximo número de filas disjuntas en caras de r puntos. Escoger G con B máximo y entre esos grafos con $\nu$ mínimo. Si vale la conjetura, se trata exactamente de cualquier grafo libre extremal. Si falla para esos parámetros, se trata de candidatos con $\nu>0$. Las propiedades siguientes son necesarias en los dos casos, incluida la propagación de §§3–4 para ternas.

## 1. Condiciones de reposición

Sean $m=\nu(G)$ y A cualquier empaquetamiento de j filas. Eliminar sus $(r+1)j$ caras. Si al agregar un conjunto S de caras el grafo resultante H no tiene ninguna fila nueva respecto del grafo tras eliminar, entonces
$$
                       |S|\le j-1 \qquad(j>0).                    \tag{1}
$$
Aquí y en adelante sólo se cuentan como agregadas caras que faltaban inmediatamente antes de la operación. En efecto $\nu(H)\le m-j$ por unión con A. Se tendría $B(H)\ge B(G)-j+|S|$, debiendo ser la desigualdad $B(H)<B(G)$ estricta por el criterio secundario.

En particular, para $j=1$ antes de reponer queda exactamente $B(G)-1$ y cualquier cara entonces ausente, al reponerla, da un empaquetamiento de m filas. Se usa que al añadir una sola cara el número de empaquetamiento sube a lo sumo en uno.

Hay una versión para enlaces. Fijar R de talla $r-1$, escribir $L=\{x:Rx\in G\}$ y formar en **todo** el exterior de R el grafo K de parejas xy para las que $(R-u)xy\in G$ para todo $u\in R$. Para cada emparejamiento M no vacío en $K[L]$ se tiene
$$
               \alpha(K-M)+|M|<|L|.                             \tag{2}
$$
Borrar todas las caras Rx y todas las caras $(R-u)xy$ para $xy\in M$, a coste $|L|+(r-1)|M|$. Reponer Rx en un independiente máximo de $K-M$. No se crea fila que use R, y todo empaquetamiento restante admite las filas Rxy de M como extensión. La misma cuenta de (1) da (2). Limitar el independiente a L devuelve el obstáculo habitual de König débil. Si se admite que use vértices fuera de L sigue dando una reducción para la función B.

## 2. Un único completador

Para cada cara ausente f, llamar completador a un punto x que al agregar f da la fila fx. Las otras r caras de fx se llaman ayudas de esa completación. El número $c(f)$ de completadores es positivo por maximalidad de B. Si es uno, llamar f singular.

Cada ayuda e de una singular f está inactiva, es decir, no interviene en fila alguna. De lo contrario al borrar las caras de una fila que contiene e no se podría completar f, contra (1). Por tanto cambiar e por f conserva exactamente las filas y los dos óptimos. Esta operación se puede repetir sin perder las condiciones, aunque sí se han de recalcular los completadores.

Si dos singulares f,g usan una misma ayuda e, borrar e y agregar ambas tiene que crear alguna fila por maximalidad de B. Sólo puede usar **ambas**, luego $|f\cap g|=r-1$ y todas las demás caras de $f\cup g$ están presentes. Esas otras caras son de hecho inactivas. Al cambiar sólo e por f, g tiene entonces un único completador y usa dichas caras como ayudas. Además si $f=e-x+y$, $g=e-z+w$, se tiene $y\ne w$ pues el conjunto ey no podía tener dos ausencias. Así $x=z$. Cada ayuda con alguna singular a su cargo tiene un único punto x como completador de todas ellas.

## 3. Dos grafos de cintura al menos cinco para r igual a tres

*Para a y x distintos* poner una arista bc en el grafo $D_{a,x}$ si abc es singular con completador x. Una cuña de aristas bc,cd obliga tanto a abd como a bcd a estar presentes e inactivas por la ayuda común acx. Esto impide el triángulo. Un cuadrado obligaría a que sus cuatro ternas estuvieran presentes e inactivas, también imposible.

*Para y y z distintos* poner una arista ab en $P_{yz}$ si aby y abz son singulares con el mismo completador x. Se permite que x cambie al pasar de una arista a otra. Los puntos a,b siempre son exteriores a y,z. La ayuda común abx obliga a que ayz y byz estén presentes e inactivas.

**Propagación.** Si ab y ac son aristas de $P_{yz}$, entonces abc está presente e inactiva. De bcy y bcz una está presente e inactiva y la otra tiene al menos dos completadores.

En efecto, sean x,w los completadores de las dos parejas respectivamente. No puede ser $x=c$ ni $w=b$ por las ausencias acy, aby. Las dos caras bcy y bcz no pueden estar presentes simultáneamente, pues con byz y cyz formarían fila con caras inactivas. Supongamos ausente bcz. Cambiar simultáneamente abx por abz y acw por acz. Ninguna de las dos nuevas ternas crea fila por sí sola y tampoco hay una que use ambas, pues falta bcz. Las ausencias aby y acy son ahora singulares con completador z. Cada una perdió su antigua completación, ganó la de z y no hay más posibilidades por la posición de las dos adiciones. Esto vale también si $x=w$. Comparten la ayuda ayz. Por §2 las caras abc y bcy están presentes e inactivas incluso en el grafo inicial, porque las filas no cambiaron.

Volver al estado inicial y cambiar sólo abx por abz. Si bcz tuviese inicialmente como único completador a y, seguiría teniéndolo, pues acz falta. Pero aby es ahora singular con completador z, y la ayuda byz tendría asignados dos completadores diferentes. Esto prueba la propagación.

En particular no hay triángulos en $P_{yz}$, pues bc como tercera arista obligaría a dos ausencias. Tampoco hay cuadrados, pues las cuatro cuñas darían las cuatro ternas inactivas de una fila.

## 4. Incidencias

Escribir I para el número de ternas inactivas, U para el de singulares y $Z=\sum_{h:c(h)\ge2}c(h)$ para las completaciones restantes. Si $s_e$ cuenta las singulares que usan la ayuda e, poner
$$
            A=\sum_e\binom{s_e}2=\sum_{yz}|E(P_{yz})|.
$$
La suma sobre yz es sin orden. La igualdad viene del único completador común de §2. Entonces
$$
       9U^2\le I(3U+2A),\qquad 2A\le3Z,\qquad
       4A^2\le3I(2A+6Z).                                          \tag{3}
$$
La primera es Cauchy por $\sum s_e=3U$. Para la segunda, cada arista ab de $P_{yz}$ con completador x exige la ausencia de xyz. De estar presente, axyz sería fila con ayz inactiva pues axy y axz son ayudas. Además a y b son completadores de xyz. Fijados xyz y x, las parejas ab son disjuntas, pues dos con extremo común a darían un cuadrado en $D_{a,x}$. Hay tres elecciones de x en cada ausencia y se obtiene la segunda cota.

En todos los P hay a lo sumo $3I$ vértices con grado positivo, contando con repeticiones, por la inactividad de ayz. Cada cuña ab,ac se cobra en la ausencia bcz con el completador y de la prueba anterior, o a la inversa. Para cada completación cobrada hay tres elecciones de z y entonces a es único por ausencia de cuadrados en $P_{yz}$. Hay a lo sumo $3Z$ cuñas y Cauchy sobre los grados da la última cota.

Así $A\le(3I+\sqrt{9I^2+72IZ})/4$. También, para un punto x fijo hay $O(n^{5/2})$ singulares completadas por él, por el recuento de cuñas en los grafos $D_{a,x}$ sin cuadrados. Estas restricciones no descartan por sí mismas el caso en que todas las ausencias tienen muchos completadores. Tampoco se ha probado que existan ausencias singulares en un máximo con filas.

## 5. Pérdida de singularidad en todo rango

31 de diciembre UTC. Manteniendo los dos criterios de §1, escoger entre las opciones el **mínimo** número U de singulares. Se permite además fijar de antemano la familia de filas de alguno de los óptimos y exigir que se conserve. Para $r\ge3$ sea D el número de ausencias con exactamente dos completadores, e $I_+$ el número de caras usadas como ayuda por alguna singular. Entonces
$$
              U\ \le\ \frac{I_+}{r}+\frac{2D}{r-1}.                \tag{4}
$$
En particular, con este desempate y sin ausencias dobles, ningún par de singulares usa la misma ayuda.

Sean $S_f$ las r ayudas de una singular f, $s_e$ la cantidad de singulares que usan e y $t_e$ la de ausencias dobles que la usan en alguna de sus dos completaciones. Se tiene $\sum_e t_e=2rD$, pues dos completaciones de una cara no comparten ayudas.

Fijada $e\in S_f$, cambiar e por f. Se pierde f y se gana e como singular. En efecto no había filas que usaran e, y al reponerla sólo se completaría ef, entendiendo por ello la unión. Si $b\in S_f-\{e\}$ y otra singular g utiliza b, por §2 se conserva la antigua completación de g y gana una segunda en $f\cup g$. La antigua no usaba e porque las dos filas de completación ya tenían en común la cara b. La nueva no requiere e, que contiene al completador común exterior a $f\cup g$.

No se repite g entre los b por la misma razón de intersección. Fuera de e, las únicas singularidades nuevas proceden de ausencias dobles que perdieron una completación al retirar e, pues se pierde a lo sumo una y toda ausencia tenía algún completador. Por el mínimo de U,
$$
                t_e\ge\sum_{b\in S_f-\{e\}}(s_b-1).              \tag{5}
$$

Dividir por $s_e$ y sumar en $e\in S_f$. Para cada pareja $e,b$ la diferencia
$$
 \frac{s_b-1}{s_e}+\frac{s_e-1}{s_b}
       -\frac{s_b-1}{s_b}-\frac{s_e-1}{s_e}
                     =\frac{(s_b-s_e)^2}{s_bs_e}
$$
es no negativa. Se llega a
$$
         \sum_{e\in S_f}t_e/s_e\ge(r-1)\sum_{e\in S_f}(1-1/s_e).
$$
Al sumar sobre f queda $2rD\ge(r-1)(rU-I_+)$, como se pedía. Puede conservarse el término de cuadrados sumado sobre todas las parejas de cada f.
