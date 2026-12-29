# Una fracción pequeña de borrados permite multiplicar todos los grados

29 de diciembre de 2026 UTC. Separación entre operaciones en [Erdős 600](https://erdosproblemaday.com/problem/600). Se aplicará directamente la construcción de [una esfera](esfera.md), sin repetir sus pasos aleatorios. La base y las fibras se mantienen en las nuevas operaciones. Todos los logaritmos son naturales.

## Resultado

Existen grafos G sobre una sucesión de n vértices, con parámetros D y z tales que
$$
 \log z=\Theta(\sqrt{\log n\log\log n}),\qquad D\ge n z^{-O(1)},
$$
y que cumplen simultáneamente lo siguiente.

* Sus grados son $(1+o(1))D$ uniformemente, cada arista tiene exactamente un testigo y todas las parejas distintas no adyacentes tienen al menos $z/8$ testigos. Un testigo es un vecino común.
* Toda supresión de b posiciones seguida de la eliminación de aristas sin testigos y la duplicación completa de otras b posiciones pierde al menos $Db/10$ aristas, en el sentido de la [operación de resistencia](resistencia.md#1-resultado).
* Hay una modificación sobre las mismas posiciones que borra a lo sumo una fracción $(1+o(1))z^{-1/3}$ de las aristas incidentes en **cada** vértice y multiplica todos los grados por al menos $z^{2/3-o(1)}$. El resultado sigue teniendo **exactamente un testigo por arista**. Basta cambiar las conexiones entre fibras que ya estaban conectadas.

Para precisar la eficiencia, sea M el número de aristas de G. En las modificaciones que sólo usan parejas de fibras ya conectadas, con presupuesto de hasta B aristas originales retiradas y resultado de a lo sumo dos testigos por arista, la máxima ganancia en aristas cumple
$$
           Bz^{1-o(1)}\ \le\ \text{ganancia máxima}\ \le\ O(Bz)
           \qquad (144z^5\le B\le M).                                     \tag{1}
$$
La cota inferior se alcanza como desigualdad con un único testigo por arista. Esta versión para todo presupuesto no exige reparto uniforme de la ganancia.

Así existen grafos de densidad $n^{-o(1)}$ que no admiten siquiera una nueva arista sin muchos borrados al permitir dos testigos y para los que tampoco sirven las duplicaciones completas tras suprimir posiciones. Sin embargo, una fracción tendente a cero de borrados basta para multiplicar su tamaño por un factor no acotado sin permitir un segundo testigo. En particular estos grafos no son óptimos para el máximo inicial de Erdős.

## 1. La partición heredada

De [la construcción esférica](esfera.md#resto-de-las-verificaciones) y de la [ampliación regular](regular.md#4-aplicación-a-la-resistencia-simultánea) tomar los grafos G con su base H anterior a la ampliación. Allí $h^{1/8}\le z\le2h^{1/8}$, $\log(n/D)=O(\log h)$ y $\log h=\Theta(\sqrt{\log n\log\log n})$. Esto da las escalas indicadas y las dos primeras propiedades del resultado. Recordamos la información de la construcción que se necesita.

Cada vértice de H ocupa en G una fibra independiente de
$$
               A=12z^3
$$
posiciones. Entre las fibras de cada arista de H hay un grafo bipartito regular de grado
$$
               E=4z^2.
$$
No hay otras aristas. En H cada arista pertenece a un único triángulo. Llamaremos bloque a las tres fibras de un triángulo de H con las aristas que las unen. Los bloques cubren las aristas de G sin repetirlas y cada uno tiene exactamente $3AE=144z^5$ aristas. Las posiciones se pueden repetir entre bloques. Cualquier triángulo de un grafo que sólo use parejas de fibras correspondientes a aristas de H tiene que proyectarse a un triángulo de H. En particular todo testigo de una arista debe estar en la tercera fibra de su bloque, incluso después de las modificaciones que respetan las parejas de fibras.

## 2. Otra elección dentro de un bloque

Se puede sustituir un bloque por un grafo sobre las mismas tres fibras, de grado
$$
                  E'\ge A\exp(-O(\sqrt{\log A}))
$$
entre cada par de fibras y con exactamente un testigo por arista. Esta es la construcción habitual con un conjunto sin progresiones aritméticas de tres términos, [descrita para otro módulo en la nota de saturación](saturacion.md#paso-1-un-núcleo-denso-y-testigos-para-sus-parejas-entre-partes). Señalamos el detalle del orden par A.

Tomar $l=\lfloor\sqrt{\log A}\rfloor$ y $b=\lfloor(A/8)^{1/l}/2\rfloor$. Para z grande se tiene $b\ge2$ y
$$
               (2b)^l\le A/8,\qquad
               b^l\ge A/(8\cdot4^l).
$$
Usar los enteros de l cifras en base $2b$, cada cifra en $[0,b-1]$. Elegir para S la clase más numerosa de igual suma de cuadrados de las cifras. Hay a lo sumo $1+lb^2$ clases y $\log b=O(\sqrt{\log A})$, lo que da la cota anterior para $E'=|S|$. La ecuación $s+t=2u$ entre miembros de S módulo A no da vuelta porque todos están en $[0,A/8)$. Tampoco hay acarreos por la elección de la base. Los vectores de cifras de s y t tendrían un punto medio de la misma norma euclídea, luego $s=t=u$.

Identificar cada fibra con $\mathbb Z/A\mathbb Z$ y poner las aristas de los triángulos
$$
                         i,\quad i+s,\quad i+2s
           \qquad (i\in\mathbb Z/A\mathbb Z,\ s\in S).
$$
La arista de la primera a la tercera parte determina s porque el doblado es inyectivo sobre S, aun siendo A par. Las otras dos clases de aristas también determinan i y s. Un triángulo cualquiera exige la ecuación anterior y por tanto es uno de los prescritos. Esto verifica la unicidad y la regularidad. La sustitución simultánea de cualesquiera bloques es válida por la propiedad de proyección. En particular
$$
                           E'/E\ge z^{1-o(1)}.                               \tag{2}
$$

## 3. Eficiencia con presupuesto dado

Sustituir $\lfloor B/(3AE)\rfloor$ bloques con la elección anterior. Se borran a lo sumo B aristas originales, aunque algunas aparezcan también en la nueva versión del bloque. La ganancia es exactamente
$$
  3A(E'-E)\lfloor B/(3AE)\rfloor\ge\tfrac12 B(E'/E-1).
$$
Esto da el extremo inferior de (1).

En sentido contrario, considerar cualquier grafo final que respete la proyección y el límite de dos testigos por arista. Para cada arista nueva, al menos $z/8-2$ de sus testigos originales deben haber dejado de serlo. Por cada uno se ha retirado al menos una arista antigua del camino de dos pasos correspondiente. Cada arista retirada estaba en un solo bloque, con sus extremos en dos fibras. Puede afectar a lo sumo E parejas nuevas que parten de su primer extremo y van a la tercera fibra por el segundo extremo, y a lo sumo E al invertir los papeles. El tercer punto debe haber sido un vecino original del extremo intermedio dentro de la tercera fibra. Esto limita el número de adiciones por
$$
                          \frac{2EB}{z/8-2}=O(Bz).
$$
Se obtiene el extremo superior, incluso sin exigir que las aristas finales tengan algún testigo.

## 4. Ganancia uniforme

Poner $p=z^{-1/3}$. Seleccionar cada bloque independientemente con probabilidad p. Cada posición sobre el vértice v de H pertenece a $d_H(v)/2$ bloques y $d_H(v)=(1+o(1))D/E$. El número esperado de seleccionados en cada v es
$$
                      (1+o(1))pD/(2E)=n^{1-o(1)}.
$$
La desigualdad de Chernoff con error relativo $1/\log n$ permite sumar las probabilidades de fallo sobre todas las fibras. Fijar una selección en que en cada una la fracción de bloques seleccionados sea $(1+o(1))p$ uniformemente. Al sustituirlos, la fracción de aristas antiguas borradas en cualquier posición no puede superar esa fracción de bloques porque cada bloque aportaba exactamente $2E$ aristas incidentes. El grado de cada posición se multiplica por
$$
                  1+(1+o(1))p(E'/E-1)\ge z^{2/3-o(1)}
$$
por (2), como se pedía. El argumento admite otras potencias fijas $p=z^{-\lambda}$ con $0<\lambda<1$, cambiando el exponente de la ganancia a $1-\lambda$.

La cota superior de (1) usa que no se añaden aristas entre fibras de una no arista de H ni dentro de una fibra. El resultado no da una cota de esa eficiencia para modificaciones sin restricción de proyección.
