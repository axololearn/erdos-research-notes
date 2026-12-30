# Un bloque de distancias ausentes y el coste de registrar los rayos

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Reemplaza la cuenta de contenedores de [rayos](rayos.md) por una estimación de conjuntos independientes con la desigualdad de Hölder.

## 1. Resultado

Para árboles de n aristas con todas las marcas salvo a lo sumo e en una clase de paridad, el número de registros de distancias positivas es a lo sumo
$$
            2^{n/2+O(n^{2/3}\log(n+2)+e\log(2+n/e))},              \tag{1}
$$
con el segundo sumando del error igual a cero si $e=0$. Basta suponer $e\le n+1$. Las longitudes de ciclos al añadir un ápice unido a las marcas son esas distancias más dos.

La estimación vale también si se puede elegir la descomposición de §2 de forma que, entre las marcas proyectadas a cada camino conservado, las ordinarias tengan una paridad común **por camino**. Las excepciones siguen siendo a lo sumo e en total. La elección de paridad puede diferir entre caminos. Se aplica esta condición a las marcas originales, no sólo a los sitios de proyección.

## 2. Reducir el coste en las uniones

Usar [rayos §§2–3](rayos.md) con $H=\lceil n^{2/3}\rceil$ fijo. Conservar el diámetro P y los rayos de longitud superior a H. El número de caminos es $O(n^{1/3})$. La descripción del árbol conservado y las paridades cuesta $O(n^{1/3}\log(n+2))$ bits. Por cada vértice x de esta parte, sea $g_x$ la máxima distancia en el árbol de un punto que proyecte en él. Es como máximo H, y $\sum_x g_x$ no supera el número de aristas omitidas, porque cada una se adscribe a un solo x.

Llamar especial a x si $g_x>\lceil n^{1/3}\rceil$. El número de éstos es a lo sumo $n^{2/3}$. Guardar para ellos x, $g_x$ y todas las alturas de marcas ordinarias con esa proyección. En cada uno las alturas tienen paridad prescrita, por lo que el coste es a lo sumo
$$
            \sum_{x\ \mathrm{especial}}g_x/2+O(n^{2/3}\log(n+2)).
$$
En las marcas ordinarias de las demás posiciones usar las dos listas s y t de rayos. El coste adicional de distinguir intervalos de centros, como en §3 de esa nota, es sólo $O(n^{2/3})$, pues hay $O(n^{1/3})$ intervalos y el desplazamiento es a lo sumo $\lceil n^{1/3}\rceil$. Las proyecciones de las excepcionales, incluyendo las que caen en especiales, se pueden guardar por intervalo y orientación con $O(e\log(2+n/e))$ bits. En efecto aun con desplazamiento H hay $O(n)$ sitios posibles entre todos los intervalos y las dos orientaciones, y se eligen a lo sumo $2e$ de ellos.

Sólo se necesitan las listas para distancias mayores que $2H$. Las que quedan por debajo o en ese límite se guardan con $O(n^{2/3})$ bits. En lo demás se aplica exactamente la reconstrucción por orientaciones de la nota previa.

## 3. Elegir varias ausencias

Poner $k=\lceil n^{1/3}\rceil$ y separar los pares de $(2H,d]$ en bloques de H enteros pares consecutivos, salvo el último que puede ser menor. Hay $O(n^{1/3})$ bloques. Tomar el primero donde falten al menos k distancias pares en el registro **real**. De no haberlo, guardar todos los bits impares hasta d y la lista de pares ausentes tras $2H$, que contiene $O(n^{2/3})$ valores. Esto cuesta $d/2+O(n^{2/3}\log(n+2))$ bits.

En otro caso, especificar k ausencias $h_1<\cdots<h_k$ de ese bloque, con $h=h_k$. Hasta h los bits impares y todos los datos sobre pares cuestan a lo sumo $h/2+O(n^{2/3}\log(n+2))$. En efecto en cada bloque anterior hay menos de k ausencias y el bloque actual completo sólo tiene H posiciones. Se cumple $h-h_1\le2H$.

## 4. La cuenta de las dos listas

Aplicar la regla de [rayos §5](rayos.md) a las marcas ordinarias sobre sitios no especiales. En el diámetro guardar la lista s en $[0,d-h]$ y la lista t en $[h_1,d]$. En un rayo de longitud L guardar la lista s en $[-H,L-h]$ y t en $[0,L]$. Una lista con el extremo superior menor que el inferior se toma vacía. Las demás marcas ya están registradas en §2. Al ampliar el intervalo de t del diámetro desde h hasta $h_1$ se pagan a lo sumo $H+1$ sitios extra. En cada camino usar sólo la paridad de posiciones que corresponde a sus marcas ordinarias.

Con los sitios s como parte A y los t como parte B, en copias disjuntas para cada camino y orientación, dibujar las aristas
$$
                         s\longleftrightarrow s+h_i
                       \qquad(1\le i\le k)
$$
en el mismo camino. Cada sitio de A tiene exactamente k vecinos, pues **todos** los $s+h_i$ están en el intervalo de t y en su clase de paridad. En los rayos el extremo inferior cumple $s+h_i\ge-H+h_i>0$, incluso si $L<h$. En B cada sitio tiene grado a lo sumo k. Las dos listas elegidas forman un conjunto independiente por [rayos §3](rayos.md), dado que cada $h_i>2H$ y está ausente.

El número de conjuntos independientes es a lo sumo
$$
                             2^{|B|+|A|/k}.
$$
En efecto elegir uniformemente un subconjunto Z de B. Las opciones de A son el producto sobre sus vértices v de $f_v=1+1_{\{N(v)\cap Z=\varnothing\}}$. Cada variable binaria de Z interviene en a lo sumo k factores, por lo que
$$
            \mathbb E\prod_v f_v\le\prod_v(\mathbb E f_v^k)^{1/k}.
$$
Basta integrar una variable cada vez aplicando Hölder a los factores que la contienen y completando con unos hasta k. Cada factor transformado es la raíz k-ésima de la media parcial de su potencia k, así que la iteración conserva la fórmula. La media de $f_v^k$ es $1+(2^k-1)2^{-k}<2$, como se necesitaba.

Se tiene $|A|=O(n)$ y
$$
           |B|\le(d-h)/2+\sum_{\rm rayos\ conservados} L/2+
                          O(n^{2/3}).
$$
Sumar los bits de §3, los costes de §2 y el error $|A|/k=O(n^{2/3})$ prueba (1), pues los medios costes de los sitios especiales se cobran a aristas omitidas. La cuenta de independientes sólo se utiliza como límite superior del número de parejas de listas. El argumento no necesita que todos los independientes den datos compatibles con un árbol.

## 5. Bloques de un grafo

Sea un grafo de N vértices en que cada bloque que contiene ciclos consiste en un árbol más un ápice con las marcas anteriores, con a lo sumo E excepciones sumadas sobre todos los bloques. Se permiten puentes y vértices aislados. Sus espectros están en una familia de tamaño a lo sumo
$$
          2^{N/2+O(N^{3/4}\log(N+2)+E\log(2+N/E))}.
$$
En efecto todo ciclo se encuentra en un solo bloque y la suma de los órdenes de los bloques menos uno por bloque es a lo sumo N. Los de orden a lo sumo $N^{3/4}$ aportan entre todos una lista de a lo sumo $N^{3/4}$ bits por unión. Hay $O(N^{1/4})$ bloques mayores, cuyos tamaños y cantidades de excepciones se especifican con $O(N^{1/4}\log(N+2))$ bits. Para los números de aristas de sus árboles se tiene $\sum n_i\le N$. Así $\sum n_i^{2/3}\le O(N^{3/4})$ por concavidad y $\sum_{e_i>0}e_i\log(2+n_i/e_i)\le E\log(2+N/E)$ por Jensen y monotonía. Aplicar (1) en los bloques grandes demuestra la afirmación.
