# Cuando el empaquetamiento de cliques de cuatro pierde a lo sumo dos

29 de diciembre de 2026 UTC. Problema 167. [Comparación](frontera.md). Todas las disjunciones entre triángulos o cliques son por **aristas**. Sea G un grafo simple finito, $\nu$ el máximo número de triángulos disjuntos, $\kappa$ el máximo número de copias disjuntas de $K_4$ y $\tau$ el mínimo número de aristas que cortan todos los triángulos.

**Teorema.** Si $t=\nu-\kappa\le2$, se tiene $\tau\le2\nu$.

En particular, por la [estabilidad fraccionaria de Haxell, Kostochka y Thomassé, teorema 1](https://kostochk.web.illinois.edu/docs/accepted/frac-ht.pdf#page=2), basta que $\tau^*>2\nu-3/10$, donde $\tau^*$ permite pesos fraccionarios no negativos en la cubierta, con suma al menos uno en cada triángulo. En efecto ese resultado da simultáneamente las copias de cuatro y los triángulos restantes de un empaquetamiento máximo, por lo que $\kappa\ge\nu-\lfloor10(2\nu-\tau^*)\rfloor$. El argumento del teorema es íntegramente combinatorio. No se afirma que toda cubierta fraccionaria se redondee conservando ese margen.

## 1. Parejas opuestas y terceras aristas

Fijar una familia máxima de $\kappa$ cliques disjuntas de cuatro vértices, llamadas bloques. Dos bloques comparten a lo sumo un vértice. Una arista sin bloque es ordinaria. Un triángulo que no esté dentro de un bloque se llama exterior. Usa a lo sumo una arista de cada bloque, pues con dos estaría entero en él. Su soporte es el conjunto de bloques que utiliza. Indicar el soporte de T por $S(T)$ y su cardinal por $p(T)$.

Hay un presupuesto inicial de dos aristas por bloque. Se puede escoger cualquier arista y su opuesta dentro del bloque. Esto cubre los cuatro triángulos internos. Quedan $2t$ aristas adicionales disponibles.

Llamar compatibles a dos triángulos exteriores cuando son disjuntos y en cada bloque común usan aristas adyacentes. En cada bloque se puede conservar un triángulo interno que evite las aristas de un triángulo exterior dado, o de dos compatibles. Basta omitir el vértice común cuando hay dos aristas que evitar. Así, si hay un triángulo exterior entonces $t\ge1$, y si hay dos compatibles entonces $t\ge2$.

**Regla de tres.** Para tres exteriores compatibles por parejas, se pueden conservar los $\kappa$ triángulos internos simultáneamente a menos que en algún bloque usen las tres aristas de un triángulo. En efecto, tres aristas diferentes adyacentes por parejas son una estrella o un triángulo. En el caso de la estrella se conserva la cara opuesta. Por tanto para $t\le2$ no hay tres exteriores compatibles por parejas sin ese bloqueo en algún bloque común a los tres.

Si no hay soportes no vacíos, al borrar las aristas de los bloques queda un grafo sin $K_4$ por maximalidad, con número de empaquetamiento t. Si $t\le1$ y hay algún triángulo, todos se cortan por parejas, luego comparten una arista. En efecto tres triángulos que se cortasen por tres aristas distintas darían una clique de cuatro. Si $t=2$, elegir dos triángulos disjuntos. Todo triángulo corta al menos a uno. Los que cortan al primero sin cortar al segundo se cortan entre sí, por lo que basta una arista para ellos. Lo mismo intercambiando los papeles. Para tocar a ambos se necesita que los dos triángulos iniciales compartan un vértice, y basta comprar las dos aristas del primero incidentes en ese vértice. Esto da las cuatro aristas requeridas además de las dos por bloque.

## 2. Las dos filas de un bloque

Elegir un triángulo exterior T de soporte no vacío. Pagar con el presupuesto inicial su arista y la opuesta en cada bloque de su soporte. Comprar además sus $3-p(T)$ aristas ordinarias. Quedan sin cubrir, entre los exteriores, sólo los compatibles con T. Llamaremos residuales a todos los compatibles con T, aun si luego alguna otra elección los cubre. Si $t=1$ no queda trabajo. Suponer $t=2$.

Sea B un bloque del soporte, con vértices a,b,c,d donde T usa ab. Los residuales que usan B pasan por ac, ad, bc o bd. Las dos primeras posibilidades constituyen la fila de a y las otras dos la de b.

**Lema.** Todos los residuales de una fila se cubren con una sola arista.

Si sólo aparece una de sus dos posibilidades, se compra esa arista. Si aparecen ambas, considerar acy y adz, con y,z fuera de B. Afirmamos que $y=z$. De lo contrario los dos triángulos son disjuntos. Fuera de B, un bloque que usan ambos tendría que contener una arista de $\{ay,cy\}$ y otra de $\{az,dz\}$. Sólo cabe ay y az, pues no puede contener dos vértices de B. Son adyacentes. Si T usa también ese bloque, su arista allí es incidente en a, por la misma razón y por contener ab en B. Entonces las tres aristas serían una estrella, ya que los dos triángulos son compatibles con T. En el propio B, ab,ac,ad también son estrella. La regla de tres da contradicción. Por tanto y y z coinciden para cualquier elección de las dos páginas. Se compra ay para toda la fila. El argumento de la otra fila es idéntico.

## 3. Soportes suficientemente diferentes

Si hay dos exteriores compatibles T y U con soportes no vacíos y
\[
                  |S(T)\mathbin{\triangle} S(U)|\ge2,
\]
se termina la prueba. Empezar por T como en §2. Para U comprar sus aristas ordinarias y emplear el presupuesto de cada bloque de $S(U)\setminus S(T)$ en su arista y la opuesta. En cada bloque común cubrir las dos filas de residuales de T, pagando hasta dos aristas por el lema. El total adicional a los dos por bloque es a lo sumo
\[
    (3-p(T))+(3-p(U))+2|S(T)\cap S(U)|\le4.
\]
Todo triángulo exterior pendiente sería compatible con ambos y no usaría ningún bloque común. La regla de tres lo excluye.

En adelante suponer que todos los pares compatibles de soporte no vacío tienen diferencia simétrica de tamaño a lo sumo uno. Elegir T con $p=p(T)$ máximo y positivo. Tras las compras iniciales de §2 quedan $1+p$ aristas extra. Todo residual de soporte no vacío usa el mismo soporte que T o uno obtenido quitando un bloque.

## 4. Un residual ordinario

Si hay un residual O de soporte vacío, todo otro residual lo toca en alguna arista ordinaria, pues de lo contrario O y ese residual serían compatibles entre sí y con T y el bloqueo triple sería imposible. Si $p\ge2$ basta comprar las tres aristas de O.

Si $p=1$, todos los residuales no ordinarios usan el bloque B de T. Si dos de las aristas de O cubren todos los residuales se termina. De otro modo, para cada arista de O hay otro residual que la usa. Como las aristas de O son ordinarias, O tiene a lo sumo un vértice en B. Elegir una arista ab de O con ninguno de sus extremos en B. El residual abx distinto de O que la usa no puede tocar B y por tanto es ordinario. Escribir $O=abc$. Todo residual distinto de O que no usa ab tiene que tocar a la vez O y abx, por lo dicho al comienzo de este apartado aplicado a cada uno. Debe por tanto usar cx, ya que la otra posibilidad exigiría dos aristas disjuntas dentro de un triángulo, o daría O o abx. Comprar ab y cx.

## 5. Todos los residuales usan bloques

Para $p=1$ bastan las dos filas del único bloque. Para $p=3$ los tres bloques de T se cortan dos a dos en los respectivos vértices del triángulo. Cada residual usa al menos dos de esos bloques. Para dos de ellos B,C, todo residual que use ambos pasa por su vértice común v, pues sus aristas en B y C son adyacentes. Pertenece por tanto a la fila de v en B. Así con una arista por cada una de las tres parejas basta.

Queda $p=2$. Sean B y C los dos bloques de T. Si todo residual usa B o si todo residual usa C bastan dos filas. De otro modo existen residuales que usan sólo B y residuales que usan sólo C. Los que usan ambos cuestan una arista, por la fila del vértice común como antes. Quedan dos aristas disponibles para los de soporte unitario.

Cada residual de soporte unitario da una pareja de aristas ordinarias. Formar las dos familias de parejas según el bloque usado. Toda pareja de una familia se corta con toda pareja de la otra, pues de otro modo los dos residuales serían compatibles y tendrían soportes de diferencia simétrica dos, ya tratado en §3.

* Si en una familia todas las parejas se cortan entre sí, son un triángulo de parejas o una estrella. En el primer caso las parejas de la otra familia también están contenidas en los tres elementos y basta elegir dos. Para una sola pareja se eligen sus dos elementos. Para una estrella con al menos dos parejas distintas elegir el centro y, si hace falta, un elemento de la única pareja posible de la otra familia que no pasa por ese centro.
* Si cada familia tiene dos parejas disjuntas, las dos de una fijan un conjunto de cuatro elementos. Toda pareja de la otra usa uno de cada pareja inicial. A su vez las dos parejas disjuntas de esta última ocupan los mismos cuatro elementos, excluyendo cualquier elemento externo de la primera. Si falta una de las seis parejas, elegir sus dos elementos complementarios cubre ambas familias.
* La posibilidad de las seis parejas no se da. Los cuatro elementos son aristas ordinarias de G. Como cada dos aparecen en un triángulo, son incidentes dos a dos y forman una estrella. Los cuatro extremos exteriores están unidos por las seis aristas de cierre, cada una en B o en C. Esto obliga a que los cuatro extremos estén en un único bloque, B o C, pues estos bloques tienen sólo un vértice común y ningún par cruzado puede estar dentro de uno de ellos. Es imposible ya que ambas familias son no vacías y los bloques no comparten aristas.

Así se obtiene la cubierta con las dos aristas restantes. Todos los casos dan el teorema.
