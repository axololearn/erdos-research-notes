# Cinco testigos o muchas coincidencias entre los soportes

29 de diciembre de 2026 UTC. Estabilidad condicional para el primer salto en [Erdős 600](https://erdosproblemaday.com/problem/600). Tomar un grafo G de orden n con un único triángulo por arista, grado máximo $\Delta$ y
$$
             g=1+F_3(n)-e(G).
$$
Aquí $F_i(n)$ permite de uno a $i-1$ triángulos por arista. Cada $N_G(x)$ induce un emparejamiento perfecto $M_x$. Escribir $W(x,u)=N_G(x)\cap N_G(u)$.

## Las coincidencias que se cuentan

Fijar un vértice y de grado $d\ge2$ y $U=N_G(y)$. Las parejas candidatas son las no aristas $xu$ de U con tres o cuatro testigos. Fijado el extremo x, marcar en $M_x$ las aristas que contienen algún punto de $W(x,u)\setminus\{y\}$. Llamaremos $S_x(u)$ a este conjunto de marcas. Tiene tamaño $|W(x,u)|-1$. En efecto si dos testigos fuesen adyacentes, su arista estaría en dos triángulos. Esto descarta también la arista de $M_x$ que contiene y. Nótese que $S_x(u)$ y $S_u(x)$ pertenecen a emparejamientos distintos.

Dos candidatas distintas $xu,xv$ que comparten x tienen una **coincidencia** si
$$
                       |S_x(u)\cap S_x(v)|\ge2 .
$$
En la colección de todas las candidatas elegir una familia máxima de coincidencias disjuntas, en el sentido de que ninguna candidata participa en dos de ellas. Escribir Q para el número de coincidencias de esa familia. Se permite repetir vértices de G entre ellas.

**Teorema.** En U hay como máximo
$$
       \frac14\sum_{x\in U}d_G(x) + 2Q + O\big(g(d+g)\big)                      \tag{1}
$$
parejas distintas con a lo sumo cuatro testigos. En particular, en una vecindad de grado máximo que tienda a infinito, si $g=o(\Delta)$, o bien al menos la mitad menos $o(1)$ de las parejas tienen cinco o más testigos, o una desviación de proporción positiva por debajo de la mitad fuerza $\Omega(\Delta^2)$ coincidencias disjuntas en las candidatas. La formulación cuantitativa (1) se aplica orden por orden. No se supone que las coincidencias sean escasas en todos los grafos.

## 1. Recortar las candidatas y suprimir las aristas interiores

Retirar de la lista las $2Q$ candidatas usadas en la familia de coincidencias. No hay coincidencias entre las restantes por maximalidad. Llamar J al grafo de parejas restantes sobre U. Para cada $x\in U$ y cada $a\in N_G(x)\setminus\{y\}$ se cumple
$$
           |\{u\in N_J(x):a\in W(x,u)\}|=O(g).                                \tag{2}
$$
En efecto, para tales u los residuos $W(x,u)\setminus\{y,a\}$ tienen uno o dos puntos. Por la [cota lineal del suelo](testigos.md#3-una-condición-de-grado-en-cada-vecindad) aplicada en $N_G(y)$ con $P=\{y,a\}$, su unión tiene tamaño $O(g)$. Son disjuntos dos a dos, pues un punto adicional repetido daría una segunda marca en común, distinta de la marca de a. Esto prueba (2).

Para una candidata $xu$ llamar huella al conjunto de aristas antiguas
$$
       \{xa,ua:a\in W(x,u)\setminus\{y\}\}.
$$
Cada una va desde U hacia afuera de $U\cup\{y\}$. Un testigo a distinto de y dentro de U tendría a x y a u como dos testigos de la arista entre a e y. Cada huella tiene cuatro o seis aristas. Por (2) cada arista está en $O(g)$ huellas de J. Recordar que todo triángulo antiguo es determinado por cualquiera de sus aristas.

Suprimir los $d/2$ triángulos antiguos por y, es decir sus $3d/2$ aristas, dejando U independiente. Toda arista antigua conservada sigue teniendo su testigo porque los triángulos son disjuntos en aristas. Ninguna huella ha perdido aristas. Si se borran además otros triángulos completos, se podrá insertar cualquier familia bipartita de candidatas con entre uno y dos testigos supervivientes, mientras no se use dos veces la misma arista de huella superviviente. En efecto, todas las inserciones están dentro de U, donde no queda ninguna arista antigua. Las únicas contribuciones a los triángulos nuevos serán entonces una arista insertada y dos antiguas de su huella. El límite de dos testigos se respeta también en las antiguas.

## 2. Las candidatas con tres testigos

De las que tienen tres testigos originales tomar sucesivamente una y descartar todas las que comparten alguna arista de huella con ella. Se descartan $O(g)$ por selección incluida la elegida. Entre las elegidas se puede conservar al menos la mitad formando un grafo bipartito por un corte aleatorio de U. Tras la supresión de los triángulos por y se pueden insertar todas las conservadas con sus dos testigos restantes. La ganancia máxima $g-1$ implica que se eligieron a lo sumo $2(g+3d/2)$. Así el número de candidatas de tres testigos en J es $O(g(d+g))$.

## 3. Cobrar cuatro inserciones contra un triángulo

Para las candidatas de cuatro testigos que quedan en J considerar cada marca $e\in M_x$ en cada $x\in U$ como un lugar donde se puede retirar el triángulo de viejo centro x y base e. No se usa la marca que contiene y. Cada uno de estos triángulos tiene sólo un vértice en U. En efecto si tuviese dos, la arista que los une estaría ya en el triángulo correspondiente por y.

Mientras haya un lugar $(x,e)$ que aparezca en al menos cuatro candidatas todavía disponibles, tomar cuatro de ellas como un grupo con centro x. Cada una usa e en $S_x(u)$. Borrar el triángulo de centro x y base e elimina **un solo** testigo adicional de cada candidata de ese grupo. Los otros dos son distintos entre candidatas del grupo por ausencia de coincidencias. Sus huellas supervivientes son por tanto disjuntas en aristas, pues todos los otros extremos u son distintos.

Al hacer cada elección, retirar de la lista todas las candidatas cuya huella toque, en alguna arista, cualquiera de los triángulos antiguos determinados por las aristas de las cuatro huellas elegidas. Esto incluye las cuatro elegidas y cuesta $O(g)$ candidatas gracias a (2), pues hay a lo sumo 24 aristas iniciales y cada triángulo sólo tiene tres aristas. En particular las huellas de grupos distintos quedan separadas incluso al completar las aristas de cada una hasta sus triángulos. El borrado que se decida para un grupo no elimina testigos requeridos por otro grupo.

Si se tomaron q grupos, hay una bipartición de U en que los cuatro pares de al menos $q/16$ grupos cruzan la partición simultáneamente. En efecto para cada grupo basta que sus cuatro extremos distintos de x queden en el color opuesto al de x al tomar dos colores independientes y equiprobables por vértice. Para esos grupos únicamente, retirar su triángulo y añadir sus cuatro pares tras la supresión inicial. La ganancia es al menos $q/16-3d/2$. Se deduce $q=O(d+g)$. El número de candidatas descartadas en este paso es $O(g(d+g))$.

En la lista final, cada lugar $(x,e)$ participa en a lo sumo tres candidatas. Hay a lo sumo $\sum_{x\in U}d_G(x)/2$ lugares y cada candidata figura en seis, tres por extremo. El tamaño final es por tanto a lo sumo $\sum_{x\in U}d_G(x)/4$.

Por la [cubierta de las parejas con uno o dos testigos](mitad.md#1-los-grafos-de-parejas-sobre-u), las no aristas correspondientes en U son $O(gd)$. Las $d/2$ aristas antiguas dentro de U tienen sólo un testigo y ninguna pareja carece de testigo. Sumando lo retirado, incluyendo las $2Q$ candidatas de la primera operación, queda (1).

El argumento no controla Q cuando muchos pares de ternas de marcas tienen dos marcas comunes. La [cota incondicional para cuatro testigos](mitad.md) sigue siendo aplicable en ese caso.
