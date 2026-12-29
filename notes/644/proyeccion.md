# Proyección simultánea de vértices poco frecuentes

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 644](https://erdosproblemaday.com/problem/644). La [cota para un núcleo casi completo](https://erdosproblems.ai/wiki/research/erdos_644/almost_cores) de Plasma permite ignorar puntos de baja frecuencia en la construcción de siete filas con el patrón de Fano. Aquí extraemos **una sola subfamilia** y en ella se pueden eliminar de una vez todos esos puntos. El núcleo puede ser arbitrariamente grande. Se conserva la condición local y se controlan a la vez las transversales tras cada borrado de a lo sumo un múltiplo fijo del rango. En el argumento interviene el [teorema de supresión mediante momentos](https://erdosproblems.ai/wiki/research/erdos_644/incidence_moment_rounding) de Plasma.

## Comparación con el trabajo anterior

El [trabajo de Fernando Moreno Ruiz sobre puntos de grado bajo](https://erdosproblemaday.com/submission/3t79vm) ya utiliza los resultados de Plasma para siete filas y da una cota con $\lceil (35k)^{1/3}\log(kD)\rceil+1$ en un criterio que controla los puntos fuera de una fila y un conjunto auxiliar. La cuestión que tratamos es escoger una misma subfamilia con trazas disjuntas que funcione para **todos** los conjuntos T del enunciado, con $r\ge5$. Para $r=7$ el exponente del logaritmo en nuestra pérdida es $2/3$. Son conclusiones distintas. La comparación no atribuye a esta nota la idea de suprimir puntos de baja frecuencia.

## Enunciado

Sea H una familia finita de conjuntos no vacíos de tamaño a lo sumo k. Supóngase que toda subfamilia de a lo sumo r miembros admite una transversal de a lo sumo dos puntos, propiedad $P_r$, con $r\ge5$. Escribir $b=\lfloor(r-1)/2\rfloor$, $B=\binom{2b}{b}$. Para un conjunto T, sea $H_T$ la familia de las filas disjuntas de T. Usar $\tau(\varnothing)=0$ para la familia sin filas. Sea $Z$ un conjunto de puntos, cada uno en a lo sumo D filas de H, con $D\ge1$. Fijar un real $a\ge0$.

Existe una subfamilia I de H cuyas trazas en Z son disjuntas dos a dos y ninguna de cuyas filas está contenida en Z. La familia de proyecciones
$$
                     J=\{E\setminus Z:E\in I\}
$$
tiene $P_r$ y, simultáneamente para todo T disjunto de Z de tamaño a lo sumo $ak$, se cumple
$$
 \tau(H_T)-O_{r,a}\big(k^{1/b}(\log(2kD))^{1-1/b}\big)
        \ \le\ \tau(J_T)=\tau(I_T).                              \tag{1}
$$
En particular, si $\log D=o(k)$, la pérdida es $o(k)$. Para $r=7$ se obtiene $O_a(k^{1/3}(\log(2kD))^{2/3})$. La extracción sólo conserva una selección de las filas. No contradice la [necesidad de suelos exponenciales para conservar todas las filas de ciertos ejemplos](https://erdosproblems.ai/wiki/research/erdos_644/indispensable_local_cores).

## 1. Escoger un independiente que toque muchas listas

En un grafo simple finito poner números $0\le q_v<1$ con $\sum_{w\sim v}q_w\le1/2$ para cada vértice v. Dada una colección $\mathcal S$ de subconjuntos de sus vértices, hay un conjunto independiente que toca todos ellos si
$$
          \sum_{S\in\mathcal S}\prod_{v\in S}(1-q_v/2)<1.        \tag{2}
$$

Asignar a cada conjunto independiente masa proporcional a $\prod_{v\in I}q_v/(1-q_v)$. La normalización es positiva por el vacío. Condicionar a evitar cualquier conjunto U deja la misma ley en el grafo obtenido al eliminar U. Para un vértice restante v, dado el estado de todos los otros vértices, su probabilidad de entrar es cero si hay un vecino presente y en otro caso es $q_v$. Así la probabilidad marginal es a lo sumo $q_v$ para todos los vértices. Por la unión de los sucesos de los vecinos, con probabilidad al menos $1/2$ no hay vecino presente, de modo que la marginal es por lo menos $q_v/2$. Comprobar sucesivamente las ausencias en S da la cota del producto de (2). Basta sumar.

Para grado máximo a lo sumo $\Delta\ge1$, usar $q_v=1/(2\Delta)$. Si hay a lo sumo N listas, $N\ge1$, basta que sus tamaños superen $4\Delta\log N$.

## 2. Versión finita

Poner $n=|\bigcup H|$, $\Delta=kD$, $N=(n+1)^{\lfloor(a+2)k\rfloor}$ y
$$
 M=2kD+\lceil 4kD\log N\rceil+1.
$$
En esta sección se obtiene en (1) la pérdida explícita
$$
       Bk/z^{b-1}+(1+\log M)z                                   \tag{3}
$$
para cada $z>0$. Más adelante se controla n sin suponer nada sobre el suelo original.

Las filas totalmente contenidas en Z son a lo sumo $2kD$. En efecto, una subfamilia disjunta maximal de ellas tiene a lo sumo dos filas y su unión las corta todas. En las demás filas hacer un grafo de conflictos, uniendo dos si se intersecan en Z. Tiene grado a lo sumo $kD$. Para cada $S\subseteq\bigcup H$ de tamaño a lo sumo $(a+2)k$ con $|H_S|\ge M$, imponer la lista de las filas no descartadas que evitan S. El número de listas es a lo sumo N por codificación con posiciones vacías. El tamaño de cada una supera $4\Delta\log N$. Por la sección 1 se puede elegir I sin conflictos que toca cada lista.

Una transversal de I se pasa a J sustituyendo cada punto de Z usado por cualquier punto de la proyección de su única fila, si existe. Esto funciona en cualquier subfamilia y también tras borrar T disjunto de Z, incluido el caso de trazas repetidas en J. A la inversa, cortar proyecciones corta las filas originales. Resultan $P_r$ y la igualdad de (1).

Sea C una transversal mínima de $J_T$ sobre su soporte, disjunta de Z. Una subfamilia disjunta maximal da $|C|\le2k$ por $P_r$. Entonces $|H_{T\cup C}|<M$, pues en caso contrario I habría tocado la lista correspondiente. Los puntos de T que no estén en el suelo se omiten. Para cubrir $H_T$ basta añadir a C una transversal de las menos de M filas restantes.

Por el teorema de momentos citado, en cualquier familia de rango k con $P_{2b+1}$ se pueden elegir a lo sumo $Bk/z^{b-1}$ puntos de modo que las filas restantes tengan una transversal fraccionaria de peso total a lo sumo z. Si quedan m filas y $m>0$, algún punto corta al menos $m/z$ de ellas, por suma ponderada de incidencias. Suprimirlas preserva la cota fraccionaria. Repitiendo, el coste entero es a lo sumo $z(1+\log m)$, pues se puede cargar el coste de cada paso por igual a las filas retiradas y sumar la serie armónica en orden inverso de retirada. Esto justifica (3).

## 3. Quitar la dependencia del tamaño del suelo

Construir primero una subfamilia F por un árbol de profundidad $\lfloor(a+2)k\rfloor$. En cada nodo con camino S de puntos anteriores, si hay una fila disjunta de S, guardar una y ramificar por sus puntos. En la profundidad máxima también se guarda una fila si existe, sin ramificar. Para cualquier R de tamaño a lo sumo esa profundidad, si hay una fila de H disjunta de R también la hay de F. En efecto, mientras la fila guardada toque R, seguir por un punto de R en ella. Nunca se repite punto. Siempre hay una fila disponible porque se está evitando un subconjunto de R.

Para $|T|\le ak$, una transversal mínima de $F_T$ tiene tamaño a lo sumo $2k$. Si su unión con T dejara alguna fila de H sin cortar, también dejaría una de F, imposible. Así $\tau(F_T)=\tau(H_T)$ para todos estos T. El suelo de F tiene tamaño a lo sumo $k\sum_{j=0}^{\lfloor(a+2)k\rfloor}k^j$, incluso cuando $k=1$. En la sección 2 aplicada a F resulta $\log N=O_a(k^2\log(2k))$ y $\log M=O_a(\log(2kD))$. Usar en (3) el valor $z=(k/(1+\log M))^{1/b}$. Esto prueba (1).

## 4. Consecuencias y límite

Si toda fila tiene al menos l puntos en Z, la proyección tiene rango a lo sumo $k-l$. Si $l=k$, I está vacía y el término de error de (1) basta. En los demás casos queda
$$
          \tau(H)\le f(k-l,r)+O_{r,a}\big(k^{1/b}(\log(2kD))^{1-1/b}\big).
$$
Completar filas cortas por puntos privados conserva la transversal y la propiedad local. En particular, para cualquier sucesión que alcance el límite superior normalizado de f y para $\log D=o(k)$, existe una fila con sólo $o(k)$ puntos en Z. Si una fracción positiva uniforme de cada fila estuviese en Z, se perdería esa misma fracción del límite superior, que es positivo por las familias completas. Si el rango proyectado queda acotado, la contradicción se sigue directamente de $\tau\le 2(k-l)$.

Para aplicar (1) sucesivamente no basta con que los puntos recién expuestos tengan frecuencias subexponenciales. El número de aplicaciones puede crecer y la suma de las pérdidas ya no ser $o(k)$. No se ha obtenido una cota lineal para la cantidad de puntos restantes ni el límite sin restricciones.


[Dictamen independiente con demostración del lema de momentos](../review-644-proyeccion.md). El [alcance de Lean](lean.md) detalla las hipótesis de la extracción formal.
