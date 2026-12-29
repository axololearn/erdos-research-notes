# Restricciones sobre testigos en los grafos de ganancia pequeña

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 600](https://erdosproblemaday.com/problem/600). Fijar $r\ge2$, $t=r-1$ y un grafo G simple de n vértices con entre uno y t triángulos por arista. Denotar por $F_i(n)$ el máximo correspondiente a un límite de $i-1$ triángulos y poner
$$
           g=F_{r+1}(n)-e(G),\qquad g_*=1+g.
$$
Una subsucesión de diferencias acotadas en el problema original obligaría a que **todos** los óptimos de $F_r$ en ella cumplieran las restricciones siguientes con $g_*$ uniformemente acotado.

Escribir $N(x)$ para la vecindad de x en G y $W(x,u)=N(x)\cap N(u)$ para los testigos de la pareja. Se estudian las no aristas con pocos testigos, incluidos los conjuntos de testigos que se repiten entre muchas no aristas.

## 1. Un principio de modificación

Fijar x y un conjunto $D\subseteq N(x)$. Retirar las aristas desde x hacia D. Cada arista retirada pertenecía a lo sumo a t triángulos. En el grafo que quede se van a añadir aristas desde x a ciertos puntos u que no eran vecinos suyos. Al final se quitarán todas las aristas que sigan sin testigo. El coste conjunto de las dos fases de borrado no puede superar $(1+2t)|D|$, ya que cada arista antigua que perdió todos los testigos estaba en algún triángulo destruido y eliminar aristas sin testigo no destruye más triángulos.

Se pueden efectuar cualquiera de las dos operaciones siguientes por separado.

* Elegir un conjunto independiente de no vecinos u, distintos de x, cuyos residuos $W(x,u)\setminus D$ tengan tamaño entre uno y r y sean disjuntos dos a dos. Unir x a todos ellos. Las aristas nuevas tienen precisamente los testigos del residuo correspondiente. Una arista desde x a un antiguo vecino recibe a lo sumo un testigo nuevo, por disyunción. Una arista que no toca x sólo puede recibir al propio x. Se cumple por tanto el nuevo máximo r. Ningún triángulo creado se pierde al retirar aristas sin testigo.
* Elegir no vecinos u distintos de x con $W(x,u)\subseteq D$ y que induzcan entre uno y r vecinos cada uno en el conjunto elegido. Unirlos todos a x. Esta vez los únicos testigos de una arista nueva son los vecinos de u dentro del conjunto. Las demás aristas reciben a lo sumo un testigo nuevo.

En ambos casos el número de puntos elegidos no puede exceder $g+(1+2t)|D|$. Esto da simultáneamente restricciones para todas las elecciones de D.

## 2. Número de conjuntos de testigos diferentes

Fijar un conjunto U de no vecinos de x distintos de x con $G[U]$ de grado máximo a lo sumo t. Se puede tomar, por ejemplo, la parte de cualquier vecindad $N(y)$ que evita $\{x\}\cup N(x)$. Sea $P\subseteq N(x)$ un conjunto fijo de puntos que vamos a retirar y sea $Y\subseteq N(x)\setminus P$. Formar la familia de **conjuntos distintos**
$$
       \mathcal H=\{W(x,u)\setminus P:
             u\in U,\quad W(x,u)\setminus P\subseteq Y,\quad
             |W(x,u)\setminus P|=k\}.
$$
Con $k=(r+1)\ell+s,\ 0\le s\le r$, se cumple
$$
         |\mathcal H|\ll_{r,k}
         (g_*+|P|)^k+|Y|^\ell(g_*+|P|)^s.                                  \tag{1}
$$
Para $\ell=0$ la potencia cero se entiende como uno. En efecto tras borrar $D'\subseteq Y$, tomar residuos no vacíos, disjuntos y de tamaño a lo sumo r. A cada uno le corresponde un u distinto. Al menos la fracción $1/(t+1)$ de estos u se puede elegir independiente por grado máximo. La primera operación con $D=P\cup D'$ muestra que el número de esos residuos no supera
$$
          (t+1)\big(g+(1+2t)(|P|+|D'|)\big).
$$
Aplicar el [teorema de familias de pétalos](petalos.md) sobre Y con parámetro $g_*+|P|$ prueba (1). El argumento permanece válido si se reemplaza la cota del grado máximo en U por una cota del número cromático, ajustando la constante.

En particular, para $xy\in E(G)$, en la familia de $u\in N(y)\setminus(\{x\}\cup N(x))$ con $|W(x,u)|\le r+1$ sólo aparecen $O_r(g_*^r)$ conjuntos de testigos distintos. Basta usar $P=\{y\}$, pues todos contienen y y los residuos tienen tamaño a lo sumo r.

## 3. Una condición de grado en cada vecindad

De hecho el **suelo** de los residuos de tamaños entre uno y r en el apartado 2 tiene tamaño $O_r(g_*+|P|)$. Tomar $D_0=\varnothing$ y añadir a $D_i$ la unión de un emparejamiento maximal de los residuos todavía no vacíos de esos conjuntos al borrar $D_i$. Por la primera operación y la selección independiente, cada paso satisface
$$
      |D_{i+1}|\le |D_i|+r(t+1)\big(g+(1+2t)(|P|+|D_i|)\big).
$$
Cada conjunto todavía no agotado pierde al menos un punto en ese paso. Tras r pasos quedan contenidos todos los residuos iniciales en $D_r$. Esta observación da la cota en el suelo sin pasar por la demostración completa de (1).

**Proposición.** Para cada arista xy, al menos
$$
                    \frac{d(y)}{t+1}-O_r(g_*)                              \tag{2}
$$
vértices $u\in N(y)\setminus(\{x\}\cup N(x))$ satisfacen $|W(x,u)|\ge r+2$. Además las aristas de $G[N(y)]$ con ambos extremos en $N(y)\setminus(\{x\}\cup N(x))$ y ambos por debajo de ese umbral son $O_r(g_*)$.

Llamar A a los no vecinos en esa vecindad con a lo sumo $r+1$ testigos comunes con x. Sea D la unión de sus conjuntos $W(x,u)$. Por la observación precedente con $P=\{y\}$, $|D|=O_r(g_*)$. Los puntos no aislados de $G[A]$ inducen grados entre uno y t, pues $A\subseteq N(y)$. Por la segunda operación del apartado 1 son a lo sumo $g+(1+2t)|D|=O_r(g_*)$. Esto acota las aristas indicadas aun cuando los conjuntos de testigos tuvieran grandes multiplicidades.

Cada punto aislado de $G[A]$ tiene al menos un vecino en $N(y)\setminus A$, ya que toda arista a y necesita un testigo. Cada uno de estos últimos puntos recibe a lo sumo t de esas incidencias. Por tanto
$$
                   |A|\le t|N(y)\setminus A|+O_r(g_*).
$$
Basta retirar de $N(y)\setminus A$ el propio x y los hasta t vecinos comunes de x e y para obtener (2).

Para $r=2$ el grafo en la vecindad de y es un emparejamiento perfecto. Globalmente hay $O(d(y)g_*)$ pares ordenados de aristas distintas de ese emparejamiento para los que las parejas transversales con al menos cuatro testigos no contienen un emparejamiento perfecto entre los dos pares. En efecto aplicar la segunda afirmación a los dos extremos de un primer par fijado asegura que cada extremo tiene un compañero posible en el otro par salvo para $O(g_*)$ elecciones de ese otro par. Sumar sobre el primer par e intercambiar el orden da la misma cota global para los fallos en el sentido inverso. Cuando no hay fallos en ninguno de los sentidos hay un emparejamiento perfecto transversal por tratarse de dos partes de tamaño dos.
