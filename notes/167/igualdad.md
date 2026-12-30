# Conservación de la igualdad por tres aristas

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Usaremos las piezas, los conjuntos $S,E_i$ y los incrementos de [cuatro](cuatro.md). Sean $|S|\le3$ y las condiciones de contención de triángulos de esa nota. Se supone en las piezas la versión más general de la premisa local con igualdad, es decir, Tuza y en el caso de igualdad la conclusión de Fuentes en todas las restricciones $G_i[T]$.

**Teorema.** Se conserva la misma propiedad en G para todas las restricciones de S. En particular, si cada pieza la tiene para todos sus subgrafos por aristas, lo mismo ocurre en G y se puede iterar el pegado. Entre las piezas iniciales se permiten las de aristas con tres colores sin repetición en cada triángulo, sin concordancia en los colores compartidos.

Para la primera afirmación basta demostrar la propiedad en G, pues restringir S no introduce triángulos y conserva las hipótesis. Para la segunda, cualquier eliminación de aristas privadas también preserva las premisas y queda una instancia del primer caso. La desigualdad de Tuza se probó en [cuatro](cuatro.md). Queda el caso de igualdad $\tau(G)=2\nu(G)$.

## 1. Bloques y pérdida de una arista

Llamar exacto a un grafo con $\tau=2\nu$ y usar bloque para cada $K_4$ o $K_5$ de una familia como en la premisa. En un grafo exacto con esa familia, todo triángulo pertenece íntegramente a un bloque. Si contiene dos aristas del mismo bloque ya está contenido. En caso contrario, en cada bloque se elige el máximo empaquetamiento evitando la única arista del triángulo que pueda aparecer allí. Queda espacio para el triángulo completo, contradicción. Por tanto toda arista en algún triángulo puede incluirse en una cubierta mínima, tomando dentro de su bloque un corte equilibrado que la deje en una de las dos partes y comprando las aristas internas. El coste es dos o cuatro según el bloque.

**Regla de pérdida.** Sean J y L dos restricciones exactas de una pieza y supongamos que L contiene todas las aristas de J salvo una e, pudiendo añadir otras. Entonces e no está en ningún triángulo de J. Si lo estuviera, estaría en un $K_4$ de J por lo anterior. Al borrarla quedan en L dos triángulos que comparten una arista y que deberían por tanto pertenecer al mismo bloque de L. Esto obligaría a e a estar en L.

**Cierre por suma.** Cuando se cubren todos los triángulos por subgrafos que admiten la premisa local y la suma de sus números de empaquetamiento es $\nu(G)$, todos esos subgrafos son exactos. Además ninguna arista participa en triángulos de dos de los subgrafos. En efecto, o se ahorra por una desigualdad estricta o se elige esa arista en ambas cubiertas mínimas, lo cual sería imposible. Así las familias de bloques reunidas dan la conclusión global.

## 2. Reducciones numéricas

Poner $m=|S|$. Si $g=0$, aplicar cierre por suma a todas las piezas enteras. Si $2g>m$, comprar S y cubrir las piezas sin S da contradicción. Queda $g=1$, $2\le m\le3$. En la prueba se puede tomar $m=3$ añadiendo, si hace falta, una arista disjunta nueva compartida por todas las piezas. No modifica los triángulos ni en las restricciones ni globalmente. Se la retira al final.

Llamar activa a una arista e de S si $f_i(\{e\})=1$ en alguna pieza i. Se cumplen las reglas siguientes.

* Si e es inactiva, cada $G_i[\{e\}]$ es exacto. De lo contrario bastarían esas cubiertas y las otras dos aristas para ahorrar uno.
* Si e es activa en A, entonces $f_j(S-e)=0$ para $j\ne A$. Por el paso de [cuatro §3](cuatro.md), $\tau(G_A[S-e])\le2b_A+1$. Comprar e y cubrir cada pieza sin e fuerza igualdad en ese límite y exactitud de cada $G_j[S-e]$ para $j\ne A$. En particular $f_A(S-e)=1$, luego e no es activa en ninguna otra pieza. Además si hubiera dos aristas activas en piezas distintas se podrían reunir los dos incrementos. Se usará A para la pieza común a todas las activas si hay alguna.

Bastará probar que todos los triángulos que tocan aristas activas están en A cuando hay activas. En efecto, se aplica el cierre por suma a A entera y a $G_j[S-e]$ con $j\ne A$ y una activa e fija.

## 3. Dos o tres activas

Si en una pieza $j\ne A$ un triángulo usa una activa f pero no otra e, aplicar la regla de pérdida con $J=G_j[S-e]$ y $L=G_j[S-f]$. Es imposible. Por tanto debería usar todas las activas. Los triángulos de S ya pertenecen a A. Sólo falta la posibilidad de dos activas ab, ac y una arista privada bc de la pieza j.

Sea r la inactiva. El grafo $G_A[\{r\}]$ es exacto. En A existen dos triángulos abx y acy, cada uno usando sólo la activa indicada de S. Si $x=y$, el triángulo bcx mezcla aristas privadas de dos piezas. Por tanto $x\ne y$, con x e y distintos de a,b,c ya que bc no está en A. Los dos triángulos son disjuntos por aristas.

En cada bloque de $G_A[\{r\}]$ evitar las aristas privadas ax,bx,ay,cy de estos triángulos que allí se encuentren. Hay como mucho una de cada triángulo porque ab y ac faltan. Si hay dos tienen que ser adyacentes, pues una pareja disjunta incluiría entre sus cuatro extremos ambos extremos de una de las aristas ausentes ab, ac o bc. Se pueden evitar simultáneamente por [cuatro §2](cuatro.md). Reuniendo los máximos de los bloques y los dos triángulos se consigue en A un incremento de dos, imposible.

## 4. Exactamente una activa

Sea e la activa y sean f,r inactivas. En cada pieza los grafos restringidos a f y a r son exactos. La regla de pérdida excluye todo triángulo que use sólo f o sólo r de S. Por ello los grafos sin S son también exactos y tienen las mismas familias de bloques que esas restricciones. Todo triángulo que use sólo e produciría incremento sobre su pieza sin S, por [cuatro §2](cuatro.md), luego está en A.

Por $f_A(\{f,r\})=1$ hay un triángulo que usa f y r con tercera arista privada de A. Quedaría por excluir un triángulo que use e y f y una arista privada de otra pieza, intercambiando f y r si hace falta. Escribir $e=ab,\ f=bc$, con ac privada fuera de A. Se tiene $r=bd$ o $r=cd$ para un cuarto vértice d, pues r toca f y no es ac.

Tomar en A un triángulo abx de arista única e en S, así $x\ne c$. El triángulo de f,r tiene tercera arista z en A.

* Para $r=bd$ se tiene $z=cd$. Aquí $x\ne d$ pues bd es de S. Ninguna de ax,bx puede estar en un mismo bloque de A sin S con cd, por faltar ac y bc respectivamente.
* Para $r=cd$ se tiene $z=bd$. Aquí $x\ne d$ pues de lo contrario acd mezclaría aristas privadas de dos piezas. Si un bloque contiene ax y bd debería contener ab, imposible. Si contiene bx y bd son adyacentes.

En ambos casos se pueden evitar ax,bx,z simultáneamente en los bloques de A sin S, ya que un bloque nunca contiene ax y bx juntas. Se añaden abx y el triángulo de f,r al empaquetamiento resultante. Se obtiene otra vez incremento dos.

## 5. Ninguna activa

La regla de pérdida para dos restricciones unitarias distintas vuelve a excluir todos los triángulos que usen una única arista de S. Si todas las intersecciones no vacías de triángulos con S tienen un miembro en común, comprarlo y cubrir los grafos sin S da contradicción. Si no hay intersección no vacía, tampoco hay incremento. Sólo queda que cada par de aristas de S sea la intersección de algún triángulo con S.

Estas tres aristas son entonces una estrella. No pueden formar un triángulo porque cada par determina un único triángulo. Los tres extremos exteriores dan un triángulo de aristas privadas, todas en la misma pieza, que así contiene los tres triángulos mencionados. Por tanto esa pieza tiene incremento uno sobre S pues todo el incremento global se consigue en ella. El cierre por suma de la pieza entera con las demás sin S termina la prueba.
