# Listas locales para las parejas y el caso de cinco ternas por punto

29 de diciembre de 2026 UTC. Cuarto enfoque del 19. Usamos el [polinomio de coloración](https://doi.org/10.1007/s10623-021-00859-7) y el [teorema de las semiaristas](https://www.sfu.ca/~mohar/Reprints/1999/BM99_JGT32_Juvan_5EdgeChoosable.pdf#page=7). Para la comparación con los casos anteriores de EFL véase [la frontera](frontera.md).

**Proposición.** Sea G un grafo simple de hasta quince vértices de grados pares a lo sumo cuatro. Para cada arista uv dar una lista de al menos
$$
                      1+(d(u)+d(v))/2
$$
colores. Existe una coloración propia de sus aristas por esas listas. La prueba incluye un cálculo finito.

**Consecuencia para 15.** Todo espacio lineal finito sobre quince puntos cuyas rectas son parejas y ternas, con al menos cinco ternas por punto, admite quince colores. Más aún, se puede elegir cualquier coloración propia de las ternas con esa paleta y mantenerla al agregar las parejas.

En efecto, se pueden colorear las ternas por [la proposición 1](ternas.md). Los grados de las parejas son pares a lo sumo cuatro por hipótesis y las listas al excluir los colores de las ternas por cada extremo satisfacen la proposición. Se suprime así la condición de 2-factor de [la proposición 2](ternas.md). El argumento de extensión sirve en otros órdenes y con rectas más largas, si se parte de una coloración propia de las rectas de longitud al menos tres con n colores y las parejas tienen grados pares a lo sumo cuatro con a lo sumo quince puntos incidentes por componente. En efecto un punto de grado d en las parejas pertenece a lo sumo a $(n-1-d)/2$ de las otras rectas.

## 1. Reducir el grafo

Trabajar por inducción, primero en vértices y después en aristas. Eliminar los aislados. Si un componente es un ciclo, todas las listas tienen tamaño al menos tres y basta un orden arbitrario. Descomponer el resto en aristas entre puntos de grado cuatro y caminos entre tales puntos con interiores de grado dos. Los dos extremos de un camino podrían coincidir.

Si hay al menos dos puntos interiores y los extremos difieren, reemplazar el camino por otro con un solo interior. Las dos aristas nuevas reciben las listas de la primera y última antiguas. El resultado es simple y más pequeño. Tras colorearlo copiar los colores en la primera y última aristas y completar en cualquier orden las restantes con listas de tamaño tres. Para extremos iguales, quitar el camino hasta dejar grado dos en el extremo. Sus demás listas siguen siendo suficientes pues bajan los grados. Colorear el resto por inducción y luego las dos aristas por ese extremo con cuatro opciones cada una y como máximo tres impedimentos. Completar como antes.

Quedan a vértices de grado cuatro y b de grado dos. Sea H el grafo inducido por los primeros y D el multigrafo sobre ellos que pone una arista por cada camino con un punto intermedio. Si D tiene un ciclo, incluso dos aristas paralelas, quitar de G sus caminos, que forman un ciclo par. Los grados siguen pares y las listas siguen bastando. Por inducción colorear el resto. En cada arista del ciclo quedan al menos dos colores porque el punto de grado dos ha quedado aislado y el otro extremo conserva grado dos. Un ciclo par es 2-elegible. Si las listas reducidas a dos son idénticas se alternan y en otro caso empezar por un color que falte en la lista del último vecino y seguir en orden.

Queda el caso D bosque simple. Si H tiene 2-factor aplicar [el argumento de semiaristas](ternas.md) que sólo usa listas de tamaños cinco y cuatro. Esto siempre ocurre para $b\le1$. En efecto $H+D$ es un multigrafo 4-regular sin lazos y se descompone en dos 2-factores, uno de los cuales evita la única arista que pudiera haber en D. Para ver la descomposición, orientar mediante recorridos de Euler, separar cada vértice en una copia de entrada y otra de salida y descomponer el grafo bipartito 2-regular resultante en dos emparejamientos perfectos.

## 2. Familias pendientes

Se tiene $2\le b\le\min(15-a,a-1)$ y $e(H)=2a-b\ge a+1$. Por simplicidad $4\le a\le13$. Para cada a generamos mediante [geng de nauty](https://pallini.di.uniroma1.it/) todos los grafos simples H, incluso no conexos, con grado máximo cuatro y con la banda de tamaños indicada. Se requiere $d_D(i)=4-d_H(i)$. Las posiciones positivas de esta sucesión deben ser al menos $b+1$ y ninguna puede superar b. No se filtra por isomorfismos en D una vez fijado H.

En [pairs.cpp](../../experiments/19/pairs.cpp), factor intenta cubrir cada vértice de H con dos aristas. El conjunto R aún tiene demanda y en su intersección con done sólo falta una arista por vértice. Se escoge un vértice, se satisfacen todas sus demandas con vecinos distintos aún activos y se elimina del proceso junto con los que lleguen a dos incidencias. Sólo un éxito permite omitir H.

En el resto, complete llena el grado pendiente de cada vértice de D con vértices posteriores, en orden creciente y con grado pendiente positivo. El filtro okforest quita repetidamente puntos de grado cero o uno. Si no se vacía ya se formó un ciclo y se abandona la rama. Al llegar al final se reconstruye G subdividiendo una vez las aristas de D y conservando todas las de H.

## 3. Certificado de listas

Dar una variable $x_e$ a cada arista y tomar el producto de determinantes de Vandermonde en las variables incidentes a cada vértice, en el orden local en que aparecen en el programa. Dar etiquetas enteras distintas a los colores. Sobre los racionales el polinomio es distinto de cero en una elección de colores si y sólo si ésta es propia. En cada determinante se elige una permutación de los rangos $0,\ldots,d(v)-1$, con su signo. El exponente de cada arista es la suma de sus dos rangos y el coeficiente de un monomio la suma de los productos de signos sobre todas las elecciones con esos exponentes.

Basta encontrar un coeficiente no nulo con exponentes a lo sumo cuatro en H y tres en las aristas subdivididas. En efecto el polinomio es homogéneo y por el Nullstellensatz combinatorio no puede anularse en el producto de las listas. También se deduce por interpolación en cada variable sobre subconjuntos de sus listas de tamaño exponente más uno. La suma de las evaluaciones ponderadas por los inversos de los denominadores de Lagrange extrae ese coeficiente, pues cualquier otro monomio tiene alguna coordenada de menor grado.

El primer modo de collect elige una familia de permutaciones con esas cotas. El segundo modo fija las sumas obtenidas y recorre todas las permutaciones compatibles sumando con signo. Las opciones en cada vértice ocupan a lo sumo 24 bits. Después de escoger una permutación se restringe el dominio de cada vecino restante por su rango en la arista compartida. Se usa una cota superior en el primer modo e igualdad en el segundo. Como G es simple hay una sola restricción nueva por vecino. Se restauran los dominios al volver de una rama completa. La suma se hace en enteros sin signo de 64 bits. El único certificado aceptado es un residuo no nulo, lo que implica que el entero no es cero.

Los límites de 20 000 nodos por recorrido y 40 intentos afectan sólo a la búsqueda. El programa rechaza todo coeficiente de una búsqueda truncada. Si una instancia carece de certificado termina con error y la reproducción completa falla. El orden seudoaleatorio del primer modo no afecta a la comprobación del coeficiente.

## 4. Reproducir

Ejecutar desde la raíz con un compilador C++20 y [nauty 2.8.9](https://pallini.di.uniroma1.it/nauty2_8_9.tar.gz), cuyo archivo fuente usado tiene SHA-256 c97ab42bf48796a86a598bce3e9269047ca2b32c14fc23e07208a244fe52c4ee.

```sh
sh experiments/19/pairs.sh work/nauty2_8_9/geng
```

La [tabla de salida](../../experiments/19/pairs.txt) contiene en cada fila a, el número generado de H, los que pasan las condiciones sobre los grados, los que además no tienen 2-factor, los pares H,D certificados y los que lo fueron al primer intento. Se leen 3 580 925 grafos H. Quedan 143 417 antes de construir D y se comprueba un monomio por cada una de las 933 219 instancias restantes. Se confía en la generación de grafos de nauty. Es un cálculo exhaustivo externo a Lean.
