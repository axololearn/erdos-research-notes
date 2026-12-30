# Un factor de pentágonos y una regla de cuatro pasos

30 de diciembre de 2026 UTC. [Antecedentes](frontera-giros.md). La conclusión de la sección sobre truncación pentagonal de [Hexagon 2612.01080, p. 21](https://hexagonmath.org/pdf/2612.01080v1#page=21) se obtiene sin la hipótesis sobre las caras.

**Teorema.** Sea G un grafo cúbico finito simple no vacío con un 2-factor cuyas componentes son todas pentágonos. Entonces G contiene un ciclo simple de longitud potencia de dos, de al menos cuatro aristas. En particular sirve cualquier truncación pentagonal de un grafo 5-regular simple, con orden cíclico arbitrario en cada vértice.

## 1. El grafo de las conexiones

Las aristas fuera del factor forman un emparejamiento perfecto. Una arista del emparejamiento dentro de un pentágono daría una cuerda y un ciclo de longitud cuatro, así que suponemos que todas conectan pentágonos distintos. Contraer cada pentágono a un vértice para obtener Q con cinco incidencias ordenadas cíclicamente. Para un ciclo simple de m vértices de Q, admitiendo provisionalmente dos aristas paralelas como ciclo de dos vértices, llamar corto a un giro que usa posiciones adyacentes en el orden cíclico y largo al otro tipo. Sean b los giros largos. Se obtienen en G ciclos de todas las longitudes
$$
                  2m+b+3i+j,\qquad
            0\le i\le m-b,\quad 0\le j\le b .                      \tag{1}
$$
En efecto cada giro corto da caminos de una o cuatro aristas dentro de su pentágono y cada largo de dos o tres. Contando la arista de conexión, se aportan respectivamente 2 o 5 y 3 o 4. Se puede elegir independientemente, por visitarse una sola vez cada pentágono del ciclo, y se conserva la simplicidad incluso para dos aristas paralelas.

Si $b\ge2$ se obtiene todo el intervalo entero de $2m+b$ a $5m-b$, por solapamiento o adyacencia de los intervalos al variar i. Si además $3b\le m+2$, dicho intervalo contiene una potencia. En efecto con primer entero I y último U se cumple $U\ge 2I-2$. La menor potencia de dos no inferior a I es a lo sumo $2(I-1)$ cuando $I\ge2$.

Para $m=2$ las tres posibilidades $b=0,1,2$ dan respectivamente 4, 8, 8. Para $m=4$ se obtiene 8 si $b=0$ y 16 para $1\le b\le4$. En este último cálculo, para $b=1$ tomar $i=2,j=1$ y para los otros tres usar el intervalo. En ausencia de potencias, Q es por tanto simple y no tiene ciclos de cuatro aristas.

## 2. Prolongar un camino

Tomar un camino simple de longitud máxima en Q entre los que cumplen la regla siguiente. En la lista de vértices $v_0,\ldots,v_t$ el giro en $v_j$, $1\le j<t$, es largo exactamente si $4\mid j$. Hay caminos de al menos una arista. Al prolongar desde $v_t$ por la regla, hay exactamente dos salidas posibles, pues de las otras cuatro incidencias dos son cortas y dos largas. Como Q es simple llevan a dos vecinos distintos y ninguno es $v_{t-1}$.

Por maximalidad cada salida vuelve a algún $v_s$ con $s\le t-2$. Cierra un ciclo de longitud $m=t-s+1\ge3$. Todos sus giros salvo el de $v_s$ obedecen la regla en $m-1$ posiciones consecutivas, incluyendo la que se acaba de elegir. Luego
$$
             \left\lfloor\frac{m-1}4\right\rfloor
                     \le b\le
             \left\lceil\frac{m-1}4\right\rceil+1.                  \tag{2}
$$
Si $m\ge10$, se tiene $b\ge2$ y $3b\le3(m+6)/4\le m+2$. Sirve el intervalo de §1. Para $m=9$ se tiene $2\le b\le3$ y sirve igualmente. Para $m=6,7,8$ la cota da $1\le b\le3$. Las longitudes siguientes se realizan por (1).

| m | b=1 | b=2 | b=3 |
|---:|---:|---:|---:|
| 6 | 16 | 16 | 16 |
| 7 | 16 | 16 | 32 |
| 8 | 32 | 32 | 32 |

Con $b=1$ los valores de $(i,j)$ son $(1,0),(0,1),(5,0)$, respectivamente. Con $b=2$ o 3 basta el intervalo.

Sólo podrían quedar cierres de longitud **tres o cinco**. Las dos salidas deben entonces volver a $v_{t-2}$ y $v_{t-4}$ en algún orden. Pero $v_t,v_{t-2},v_{t-3},v_{t-4}$ forman, en este orden, un ciclo de cuatro aristas de Q. Esto contradice §1 y prueba el teorema.

## 3. Consecuencia para la simetría

Por [Hexagon 2612.01080, corolario 9.5](https://hexagonmath.org/pdf/2612.01080v1#page=21), todo grafo cúbico transitivo en vértices, sin triángulos, de cintura cinco y sin ciclos de 4 u 8 aristas tiene sus pentágonos como 2-factor. Así el teorema excluye todos los contraejemplos cúbicos transitivos de cintura cinco. Esta consecuencia usa el corolario externo. No cubre los factores de ciclos de longitudes arbitrarias.
