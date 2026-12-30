# Contraer un emparejamiento entre altos y ordinarios

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se pide grado exterior únicamente a los altos. En el caso sin bifurcaciones en los centros exteriores la prueba es elemental. Con más bifurcaciones se usa el teorema de árboles antidireccionales.

## 1. Un subconjunto equilibrado

En un bipartito con partes X e Y de igual tamaño positivo sea $d\ge1$ una cota inferior para todos los grados de X. Tomar R no vacío de tamaño mínimo con $R\subseteq X$ y $|N(R)|\le |R|$. Existe por tomar X. Se tiene igualdad, pues en un singleton hay al menos un vecino y en los demás casos, retirando un elemento, los vecinos restantes ya son al menos $|R|$. Todo subconjunto de R satisface Hall hacia $S=N(R)$, por lo que hay una biyección $\pi:R\to S$ con $x\pi(x)$ arista para todo x.

Formar el digrafo D en R con arco $x\to y$ si $x\ne y$ y $x\pi(y)$ es arista. Puede haber los dos sentidos. El grado de salida mínimo es al menos $d-1$. En particular $|R|\ge d$.

## 2. Un árbol de dos clases

Sea P un árbol bipartito con partes A y B, que queremos colocar respectivamente en X y en Y. Todos los puntos de B tienen grado al menos dos en P. Escribir $n=|A|$. Llamar centros grandes a los puntos de B con grado al menos tres.

Si no hay centros grandes basta $n\le d$. Se contrae cada camino de dos aristas con centro en B a una arista sobre A. Enraizar este árbol en cualquier vértice y ponerlo en D con todos los arcos alejándose de la raíz. Basta el grado de salida, pues en cada paso hay a lo sumo $n-2$ destinos distintos del padre ocupados. Al dar un paso $x\to y$ se usa la plaza $\pi(y)$ para el centro intercalado. Los centros son distintos por la inyectividad y cada arista se realiza por la definición de D y la de $\pi$.

En otro caso sea K el subárbol mínimo que contiene todos los centros grandes, posiblemente un singleton. Llamar c al número de vértices de B en K que tienen **todos** sus vecinos de P dentro de K.

**Criterio.** Basta
\[
                         n+c\le d.                                \tag{1}
\]

Tomar el subárbol L formado por K y todos los vecinos de K que pertenecen a A. Para cada punto de B en K no contado en c, elegir un vecino de A fuera de K. Son hojas distintas de L por aciclicidad. Contraer cada una sobre el centro que la eligió. El árbol resultante tiene $|A\cap L|+c$ puntos. Orientar sus aristas desde los vértices de A no contraídos hacia los centros. No hay aristas entre centros ni entre los puntos de A restantes, pues las contracciones sólo suprimieron hojas. Por el [resultado de Riordan y Scott, conjetura 3 demostrada en §2](https://arxiv.org/pdf/2609.15893#page=2), D lo contiene, ya que su grado medio de salida es estrictamente mayor que el número de vértices del árbol orientado menos dos. El caso de un punto es inmediato.

Usar las etiquetas de R para los puntos de A no contraídos. Para cada centro con etiqueta y usar $\pi(y)$ como imagen en S, y usar y para su hoja contraída si la hay. En los c casos restantes dejar la fila y sin usar y mantenerla reservada. Las aristas están garantizadas como antes. Ahora todo punto de B de P aún pendiente tiene grado dos, y cada rama pendiente sale de un punto de A colocado. Continuar mediante arcos dirigidos salientes como en el primer caso, evitando también las c reservas para que no se repita ningún centro. Por (1) siempre quedan destinos. Esto prueba el criterio.

## 3. Aplicación al 580

Mantener la hipótesis de $2k$ vértices con k altos H, además de mínimo interno $k-p$ en H con $1\le p\le k$. Sea d el mínimo hacia O desde H, sin exigir mínimo en el otro sentido. Dados T, $\ell$ y A, B con $a\le b$ como en [injerto](injerto.md), si $\ell\ge p-1$ se usa sólo el crecimiento en H. En caso contrario tomar el prefijo de injerto §§2–3 para $\min(p,b+1)$, usando la letra p en lugar de d. Si $p>b+1$ se toma directamente $S=B\cap N$ completo como en injerto §3, aun cuando $b-\ell\le0$. Si $p\le b+1$ se puede elegir cualquier orden conexo del prefijo. Sea P el árbol de ese prefijo y de todos sus vecinos. Al evaluar (1) las letras A y B del §2 se refieren a las clases de P. Si pasa el criterio, colocar P entre H y O y continuar exactamente por el crecimiento en H y la restitución de hojas de injerto §3.

En particular, si los grados internos de los altos son constantes, $k-p$, o difieren entre sí a lo sumo uno con ese mínimo, se tiene $d\ge p-1$. El prefijo cumple $n\le\min(p,b+1)-1-(b-a)$ por (4) de injerto. Basta pues $c\le b-a$, o $c\le b-a+1$ en el caso constante. En ambos casos sirven todos los árboles en que B tiene a lo sumo una ramificación, sin acotar la cantidad ni las cargas de las de A. Se admite también cualquier número de ramificaciones en B si cada punto de B en K tiene algún vecino exterior en P.

La hipótesis de grados regulares sólo por una parte no da (2) de injerto. Los ordinarios pueden tener grado tan pequeño como cero, aun si todos los altos tienen el mismo número de vecinos en ellos.
