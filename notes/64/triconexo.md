# La pérdida de logaritmo iterado persiste en cúbicos 3-conexos

**Atribución corregida el 30 de diciembre.** [Wang, §2](wang.md) ya usa ventanas de longitudes separadas para una cota inferior. El argumento de esta nota controla la cobertura cuando todas las piezas se integran en un solo cúbico 3-conexo.

29 de diciembre de 2026. Refuerzo de [escalas §5](escalas.md). Para cualquier entero fijo $g_1\ge3$ existen grafos simples cúbicos 3-conexos de cintura al menos $g_1$ y órdenes N no acotados tales que, para **cualquier** longitud común p, una familia de ciclos de longitud p disjuntos por aristas cubre a lo sumo
\[
                              O(N/\log^* N)
\]
aristas. En un cúbico, ciclos disjuntos por aristas son disjuntos por vértices. Para $g_1$ suficientemente grande esto da la cota opuesta a [la propuesta de cobertura](escalas.md), incluso si se impone la máxima conectividad por vértices posible en grado tres. Este ejemplo no necesita la prueba de Fangtang.

## 1. Piezas y sustitución

A partir de $g_1$ escoger un grafo cúbico $H_i$ de orden mínimo $m_i$ entre los de cintura al menos $g_i$, y tomar $g_{i+1}=17m_i$. Así $g_i\le m_i\le2^{2g_i+5}$ por la construcción de escalas §5. Cada $H_i$ es una jaula de su cintura efectiva, ya que un grafo cúbico menor de esa cintura violaría su minimalidad. Es por tanto 3-conexo por el resultado de Fu, Huang y Rodger para cúbicos, citado en [A note on the degree monotonicity of cages](https://yu.trubox.ca/wp-content/uploads/sites/2481/2019/03/Cage_monotonicity.pdf#page=2).

Reemplazar un vértice de un cúbico 3-conexo X por un cúbico 3-conexo Y menos un vértice. Unir las dos ternas de vecinos por un emparejamiento perfecto arbitrario. La operación conserva simplicidad, cubicidad y 3-conexión. Si después se pierden hasta dos vértices en el mismo lado, el otro queda conectado y al contraerlo se recupera el primer grafo menos los vértices perdidos, conectado. Si se pierde uno en cada lado, ambos lados siguen conectados y queda al menos un enlace entre ellos.

Usaremos también el grafo de Petersen P. Es cúbico 3-conexo y no hamiltoniano. Una comprobación breve de lo último usa sus dos pentágonos, exterior e interior estrellado, y los cinco radios. Un ciclo hamiltoniano tendría que usar dos o cuatro radios. Con dos, los extremos deben ser vecinos en ambos pentágonos, imposible. Con cuatro, fijado el radio ausente quedan forzadas en cada pentágono las dos aristas por su extremo de radio ausente y la arista entre los dos puntos restantes. Junto con los radios elegidos resultan dos pentágonos separados. Para la conectividad, al quitar dos vértices del mismo pentágono el otro permanece intacto y todos los supervivientes del primero tienen su radio. Al quitar uno de cada pentágono quedan dos caminos y al menos tres radios.

Sea $B_{i,0}$ la pieza obtenida de $H_i$ al quitar un vértice, con tres extremos para la conexión exterior. Escribir $w_i=m_i-1$. Para obtener $B_{i,h+1}$ usar P con un vértice distinguido y sustituir cada uno de los otros nueve vértices por una copia de $B_{i,h}$. Retirar entonces el vértice distinguido. La pieza resultante tiene $9^{h+1}w_i$ vértices y es de nuevo un cúbico 3-conexo menos un vértice. Cada copia, a cada profundidad, está unida al resto por exactamente tres aristas.

## 2. Capacidad frente a los ciclos largos

Un ciclo que usa vértices de una pieza y de su exterior atraviesa exactamente dos de sus tres aristas de frontera y recorre dentro de ella un solo camino. En una familia disjunta por aristas, a lo sumo un ciclo puede atravesarla así.

Un ciclo que atraviese $B_{i,h}$ utiliza como máximo $8^h w_i$ vértices de ella. Esto vale para h cero. Para el paso inductivo se proyecta su recorrido sobre P, cerrando a través del vértice distinguido. Cada hijo visitado se atraviesa una sola vez por la observación anterior. Resulta un ciclo simple, que usa a lo sumo ocho hijos pues P no es hamiltoniano. Un ciclo enteramente contenido en $B_{i,h}$ tiene longitud a lo sumo $2\cdot 8^h w_i$. También esto se ve por inducción. Si no está dentro de un hijo, pasa por a lo sumo nueve hijos, usando en cada uno a lo sumo $8^{h-1}w_i$ vértices.

En el otro extremo, todo ciclo que encuentra una pieza de nivel i tiene longitud al menos $g_i$. Basta observar una copia de $B_{i,0}$ que encuentra. Si queda en ella ya era ciclo de $H_i$. Si la atraviesa, el camino interno tiene longitud al menos $g_i-2$, pues cerraba por el vértice suprimido. Se añaden al menos las dos aristas de frontera.

## 3. Igualar las masas

Para k par al menos seis, tomar el prisma sobre un ciclo de $k/2$ vértices como grafo exterior, cúbico 3-conexo por el mismo argumento de los dos anillos y los radios. Reemplazar su vértice i por $B_{i,d_i}$, donde $d_i$ es el mínimo entero no negativo para el que $9^{d_i}w_i\ge m_k$. Cada nivel tiene entre $m_k$ y $9m_k$ vértices y por tanto $km_k\le N\le9km_k$. La cintura es al menos $g_1$.

Fijar p y una familia no vacía de ciclos disjuntos de esa longitud. Sea j el mayor índice con $g_j\le p$. Los niveles superiores a j no intervienen. En el nivel j se puede cargar el tamaño entero de la pieza. Si $i<j$, poner $\ell=j-i$ y $h=\ell$. Se cumplen
\[
      9^h w_i<17^\ell m_i<m_k,\qquad
      2\cdot8^h w_i<17^\ell m_i\le g_j\le p.
\]
Por tanto $h\le d_i$ y ningún ciclo de la familia cabe entero en una de las $9^{d_i-h}$ copias de $B_{i,h}$ que particionan este nivel. En cada copia sólo se pueden usar $8^h w_i$ vértices, por §2. La fracción cubierta del nivel i es así a lo sumo $(8/9)^h$.

En total se usan a lo sumo $9m_k\sum_{\ell\ge0}(8/9)^\ell=81m_k$ vértices, o el mismo número de aristas. Como $m_{i+1}\le 2^{34m_i+5}$ y $N\le9km_k$, dos iteraciones de logaritmo por nivel más un número constante bastan para bajar de N a uno. Por ello $\log^* N=O(k)$ y $m_k=O(N/\log^*N)$.

La elección de 17 y la cuenta con 81 proceden de [la revisión independiente](../review-64-triconexo.md).
