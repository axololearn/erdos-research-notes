# Un ápice sobre cualquier árbol con casi todas sus marcas de una paridad

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Extensión de la búsqueda con dos terminales al análisis de ramas sucesivas. La demostración no presupone pocas hojas ni la condición de [múltiplos de tres](tres.md).

## 1. Teorema

Fijar una función $e(n)=o(n)$. En un árbol con n aristas marcar cualquier conjunto de vértices que, salvo a lo sumo $e(n)$ marcas, pertenece a una sola de las dos clases de la bipartición. El número total de conjuntos de **distancias positivas entre las marcas**, sobre todos los árboles y todas esas elecciones, es a lo sumo
$$
                             2^{n/2+o(n)} .
$$
Si $e(n)\ge1$ se alcanza el exponente, usando un camino con el extremo cero y un subconjunto arbitrario de las posiciones impares marcadas. Añadir un ápice unido a las marcas da exactamente las distancias más dos como longitudes de ciclos en un grafo de $n+2$ vértices.

Aunque sólo haya una excepción, un registro puede contener ambas paridades. Tampoco se restringe el número de lugares donde el árbol se ramifica. No se prueba una cota de múltiplo constante de $2^{n/2}$.

## 2. Descomponer en caminos largos y ramas de altura pequeña

Elegir un diámetro P del árbol, con longitud d medida en aristas. Llamar a P camino inicial, numerado de 0 a d. En cada rama exterior elegir un camino desde su punto de unión a P hasta un vértice más alejado de ese punto dentro de la rama. Repetir en todas las ramas que quedan. A cada camino tras P llamarlo rayo y numerarlo desde 0 en su punto de unión al árbol ya procesado, hasta su extremo L. La posición cero de un rayo sigue perteneciendo al camino anterior donde está su base. Las longitudes de todos los caminos suman n. Cada rayo hijo tiene longitud a lo sumo la de su padre. En efecto, si arranca en x del padre, su longitud es a lo sumo $L-x$ por la elección de la ruta más larga a partir del origen del padre. Esto también vale sobre P y allí se tiene además la cota x.

Sea $b_H$ el número de rayos de longitud mayor que H. Elegir un entero
$$
                  \sqrt n\le H\le n^{3/4},\qquad H b_H=o(n).
$$
En efecto $\sum_{H\ge0} b_H\le n$, y la suma de $1/H$ en ese intervalo crece como una constante por $\log n$. Incluso se logra $O(n/\log n)$ para el producto. Conservar P y los rayos de longitud mayor que H. La unión es conexa y cada componente omitida se une en un sitio y tiene altura a lo sumo H sobre él por la regla de elección. Con $O((1+b_H)\log(n+2))=o(n)$ bits se guardan longitudes y puntos de unión de lo conservado, numerando los caminos en orden de construcción y dando para cada base el camino ya numerado y su coordenada. Guardar asimismo la bipartición elegida para las marcas ordinarias. A las restantes se las llama excepcionales.

## 3. Dos proyecciones de una marca

Una marca exterior a la parte conservada proyecta en el sitio donde su componente se une a ésta. Una marca en la parte conservada proyecta en sí misma. Sea x la posición del sitio en el camino al que pertenece y g la distancia de la marca a ese sitio, entre 0 y H. Registrar como posiciones posibles
$$
                       s=x-g,\qquad t=x+g.
$$
En cada camino, para las ordinarias, s y t tienen una misma paridad prescrita, porque el desplazamiento por el árbol alterna la bipartición. Por maximalidad de la ruta hasta el extremo se tiene $t\le L$ en cada rayo y $t\le d$ en P. En P también $s\ge0$. Por ahora sólo interesan las distancias mayores que $2H$.

* En un mismo camino, para dos marcas con centros ordenados estrictamente de izquierda a derecha se obtiene $t_{\rm der}-s_{\rm izq}$. A la inversa **cualquier** pareja de proyecciones de ese camino con $t-s>2H$ da realmente dicha distancia, pues sus centros son distintos y están en el orden indicado.
* En caminos distintos la ruta va por la parte conservada entre los centros. Desde un centro hacia la base de su camino se usa t. Hacia una base situada en la coordenada z del propio camino se usa $z-s$ si $x<z$ y $t-z$ si $x\ge z$, válidos también con g no nula. Si ninguno de los dos caminos contiene una base ancestral del otro se suman las dos t y la distancia entre sus bases. Si uno es descendiente del otro, usar t del descendiente más el tramo fijo hasta la primera unión z en el ancestro y la fórmula anterior allí. En el caso $x=z$, la distancia local es g y ambas fórmulas dan lo mismo. Dos marcas con idéntica proyección sobre la parte conservada nunca dan distancia mayor que $2H$.

Para saber qué fórmula usar, partir las posiciones de cada camino en intervalos consecutivos en todos los sitios z con bases de hijos conservados, separando cada uno como singleton. Hay $O(1+b_H)$ intervalos en total. Guardar las listas de s y t por intervalo. Esto cuesta a lo sumo $O(H(1+b_H))=o(n)$ bits **adicionales** respecto de las listas por camino. En efecto, una proyección desplazada al otro lado de una separación sigue a distancia a lo sumo H de ella. Se puede guardar explícitamente en cada intervalo todo valor posible a distancia a lo sumo H de su frontera, incluidas las posiciones fuera del intervalo donde se puede proyectar. Los valores interiores restantes ya son inequívocos. No se necesita recuperar qué s y t pertenecen a la misma marca.

Para las excepcionales, las dos listas completas por camino cuestan $o(n)$ bits, pues ocupan a lo sumo $2e(n)$ sitios en una colección de $O(n)$ posibilidades incluso distinguiendo caminos y orientaciones. Por la cuenta anterior se puede guardar también en qué intervalos aparecen. Las siguientes secciones reducen el número de bits para las ordinarias.

## 4. La primera distancia par no obligada

Sea D el registro real. Considerar un hipergrafo de tres clases de vértices. Las primeras dos son las posiciones posibles de s y de t para ordinarias, con una copia diferente en cada camino y sin separar todavía por intervalos. La tercera son las distancias pares de $(2H,d]$. Poner una terna si las dos posiciones pertenecen al mismo camino y $t-s$ coincide con la distancia. Incluir todas las posiciones en los intervalos de §3, permitiendo $s\ge-H$ en los rayos. Las dos listas usadas y las distancias ausentes de D forman un conjunto independiente por §3.

Hay $O(n)$ vértices y cada pareja está en a lo sumo una terna. El argumento de [contenedores](escalera.md#3-contenedores-para-diferencias) da $2^{o(n)}$ posibilidades de soportes simultáneos, con $O(n^{7/4})$ ternas internas en cada una. Fijarlos. Llamar F a las distancias pares que no están en el soporte de ausencias. Todas pertenecen a D. Para una distancia par h fuera de F contar sus parejas de posiciones admitidas $t-s=h$ dentro de los soportes. Sólo $O(n^{7/8})$ valores h tienen más de $n^{7/8}$ parejas.

Elegir el primer par h de $(2H,d]$ no en F con a lo sumo $n^{7/8}$ parejas. Si no existe basta dar todas las distancias impares, los bits de las distancias hasta $2H$ y los $O(n^{7/8})$ bits pares excepcionales, al coste $d/2+o(n)$. Si existe, hasta h inclusive se pagan análogamente a lo sumo $h/2+o(n)$ bits. En adelante sólo hay que determinar distancias mayores que h.

## 5. Pago por camino

Sobre P basta guardar las s de ordinarias menores o iguales que $d-h$ y las t mayores o iguales que h. Sobre cada rayo de longitud L basta guardar **todas** las t y sólo las s menores o iguales que $L-h$. En efecto, en una distancia mayor que h dentro de un camino esto se sigue de la fórmula y las cotas de §3. Entre caminos, el tramo alcanzable desde la unión z hacia cualquier descendiente tiene longitud a lo sumo $L-z$ por la elección del rayo. Por tanto una distancia que usa $z-s$ no supera $L-s$ en total. En el diámetro se tiene también el límite z para el tramo descendente. Así en P una distancia que usa $t-z$ no supera t. Las marcas excepcionales del otro lado también respetan las cotas de longitud, pues se eligieron máximos sobre **todos** los vértices del árbol.

Contar las posiciones posibles dentro de los soportes del contenedor.

* Sobre P, trasladar las t en $-h$. Ambas listas quedan en $[0,d-h]$ y tienen la misma paridad, pues h es par. Las coincidencias se pagan dos veces, pero cada una da una pareja de §4 para h. Salvo esas parejas, el coste es a lo sumo $(d-h)/2+1$ bits.
* En un rayo, dejar las t y trasladar las s en $+h$. Están en $[0,L]$ por $s\ge-H$ y $h>2H$. Ambas listas tienen la misma paridad. Salvo coincidencias análogas el coste es a lo sumo $L/2+1$ bits.

En total hay a lo sumo $n^{7/8}$ coincidencias, pues la elección de h ya sumaba todas las ternas de todos los caminos. Los extremos de redondeo, lecturas por intervalo y datos de excepcionales son todos sublineales. Los bits pagados hasta h, más los de P y los de los rayos, suman a lo sumo
$$
      h/2+(d-h)/2+\sum_{\text{rayos conservados}}L/2+o(n)
                      \le n/2+o(n).
$$
Por §3 cada distancia mayor que h se puede detectar y ninguna combinación de las listas crea una distancia falsa por encima de h. Esto prueba la cuenta sin necesidad de saber qué datos de las listas pueden realizarse por un mismo árbol.

En particular, si una proporción fija de las aristas se omite en §2, se obtiene una pérdida fija en el exponente. La prueba tampoco exige que la parte no ramificada esté concentrada en un solo camino. No ofrece la misma cota si hay una cantidad lineal de marcas en **cada** clase de paridad y no se pueden comprimir sus proyecciones.
