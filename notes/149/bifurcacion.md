# Grados seis y siete sin triángulos ni $K_{2,3}$

29 de diciembre de 2026. El enunciado usa la versión del [catálogo](https://erdosproblemaday.com/problem/149). Aplicamos el [criterio de cambios](cambios.md). Véanse la [comparación bibliográfica](frontera.md) y el alcance de las comprobaciones formales al final de estas notas.

**Teorema.** Sea G un grafo simple finito sin triángulos en que cada dos vértices distintos tienen a lo sumo dos vecinos comunes. Si su grado máximo es a lo sumo seis, admite una coloración fuerte de aristas con 45 colores. Si su grado máximo es a lo sumo siete, admite una con 61 colores.

Una clique fuerte Q es un conjunto de aristas rojas que entran en conflicto dos a dos. El conflicto permite compartir extremo o tener una arista de cualquier color entre sus extremos. En particular las aristas rojas son una clique en $H=L(G)^2$.

## 1. Un extremo

Fijar un vértice v y considerar las aristas rojas que inciden en algún vecino de v pero no en v. Llamar $D_v$ al conjunto. Si el grado máximo está acotado por $d\ge6$, entonces
$$
                         |D_v|\le d.                         \tag{1}
$$
Si $|D_v|>6$, algún vecino tiene al menos $|D_v|-1$ aristas de $D_v$.

Llamar filas a los vecinos de v. Son independientes. Cada arista de $D_v$ tiene una fila i y un extremo exterior x. La firma de x son las filas a las que está unido en G. Tiene tamaño uno o dos por los vecinos comunes de x y v. Dos filas comparten como máximo un extremo exterior porque ya tienen a v. Una arista roja ix de firma doble se representa por una flecha de i a la otra fila. Sólo una flecha puede entrar en cualquier fila j. En efecto, si ix y ky dan dos, las filas i y k son distintas, x e y distintos, y ni i ve a y ni k a x por las firmas. Entonces x e y deben ser adyacentes y formarían un triángulo con j.

Sea $R_i$ el conjunto de extremos exteriores de las aristas rojas de la fila i.

### Una fila con al menos tres

Fijar i con $|R_i|\ge3$. Hay a lo sumo una arista de otra fila cuyo extremo exterior esté unido a i, por la condición de entrada. Si ky es una arista de otra fila con y no unido a i, entonces y debe ver a todo $x\in R_i$ no unido a k. Sólo uno como máximo de esos $|R_i|$ puntos está unido a k. Como y e i tienen a lo sumo dos vecinos comunes, se sigue que $|R_i|=3$, uno de sus miembros $x_k$ está unido a k, e y ve a los otros dos.

Sólo puede haber una arista ky de este último tipo. Para la misma fila k, dos extremos distintos darían a los dos miembros de $R_i$ distintos de $x_k$ tres vecinos comunes, contando i. Para filas distintas k y l se tiene $x_k\ne x_l$ por el tamaño de la firma. Un extremo común y vería a todo $R_i$. Si los extremos y,z son distintos, no son adyacentes porque tienen un vecino común en $R_i$. Tampoco k puede ver a z pues los dos ven a $x_k$, ni l a y porque ven a $x_l$. Falla el conflicto de ky con lz.

Por tanto para $|R_i|=3$ hay a lo sumo cinco aristas. Para $|R_i|\ge4$ hay a lo sumo $|R_i|+1\le d$.

### A lo sumo dos por fila

Si todas son flechas, basta el límite de una entrada por fila. Si hay firmas simples en filas distintas i y j, elegir una en cada una. Sus extremos exteriores son adyacentes. Una arista de otra fila que no apunte a i ni a j tendría que ver con su extremo exterior a los dos anteriores, imposible. Así hay a lo sumo cuatro aristas de esas filas y dos entradas.

Si sólo una fila i tiene firmas simples, aparte de sus dos posibles aristas y de la única entrada en i, quedan aristas cuyos extremos exteriores son todos vecinos del extremo de una firma simple en i. En particular forman un conjunto independiente de extremos exteriores. Para dos filas k y l origen de flechas restantes, cada pareja de flechas que salga de esas dos filas debe incluir una que apunte a la otra fila. Esto vale también si el extremo exterior es el mismo. Por tanto k apunta exclusivamente a l o l exclusivamente a k. Hay a lo sumo tres filas de origen, pues cada par exige una entrada y el número de entradas entre ellas no supera el número de filas. Con tres filas no puede salir otra flecha de ninguna de ellas, ya que cada una de las tres parejas exige que una de ellas apunte exclusivamente a la otra y una fila sólo puede hacer esto con una pareja. Con dos filas una sólo tiene una flecha y la otra a lo sumo dos. Así quedan a lo sumo tres en todos los casos. El total es a lo sumo seis. Esto prueba (1) y la precisión para más de seis.

## 2. Tamaño y caso extremo

Para toda arista roja uv,
$$
                     Q\setminus\{uv\}=D_u\cup D_v .
$$
En particular $|Q|\le13$ para grado seis. Para $d\ge7$ tenemos la cota mejorada $|Q|\le 2d$. Si $|Q|\ge 2d$, algún conjunto D tiene al menos d aristas. Hay entonces un vértice a con al menos $d-1\ge6$ incidencias rojas. Toda arista roja que no incida en a debe tocar un vecino de a. En otro caso cada uno de sus extremos cubriría como máximo dos vecinos de a y se necesitaría cubrir todos los de incidencias rojas. Por tanto $|Q|\le d+|D_a|\le 2d$.

En igualdad, son rojas todas las aristas por a y en $D_a$ hay una fila b con $d-1$ rojas. El resto es una arista ky cuya flecha entra en b por el primer caso de §1. Queda un cuadrado a,b,y,k de aristas rojas. Esta cota de tamaño se alcanza con un cuadrado y $d-2$ hojas nuevas en cada uno de dos vértices consecutivos.

## 3. Colores

Para grado seis, el conflicto tiene grado máximo 60 y las cliques tienen a lo sumo trece vértices. Usar [el criterio](cambios.md) con $q=22$ y $\tau=0$. El peso es a lo sumo $13\cdot3/20<2$.

Para grado siete, el conflicto tiene grado máximo 84. Las cuatro aristas de un cuadrado tienen grado de conflicto a lo sumo 83, pues la arista opuesta se cuenta desde dos vecinos distintos al acotar por $2d(d-1)$. Usar $q=30$ y $\tau=1/85$ en cada vértice. Los pesos cumplen $\tau\le w$ en los vértices de grado al menos 61, y suprimir los de grado inferior en el grafo crítico es admisible. Para hasta trece aristas la misma estimación anterior basta. Para catorce, el peso es a lo sumo
$$
                 \frac{84}{85}\left(10\frac3{20}+4\frac3{23}\right)<2.
$$
Resultan 61 colores. No se obtiene aquí la cota de paridad de 58 en grado siete.
