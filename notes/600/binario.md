# Levantamientos invariantes con dos posiciones

29 de diciembre de 2026 UTC. Para un grafo simple finito G en que cada arista pertenece a uno o dos triángulos, considerar grafos sobre $V(G)\times\mathbf F_2$ en que cada arista pertenece a exactamente un triángulo. Se exige que toda arista se proyecte a una de G. En esta nota se exige además invariancia al cambiar simultáneamente los dos índices de 0 a 1 y viceversa.

Sea Q el grafo de los triángulos de G, adyacentes cuando comparten una arista. Su grado máximo es tres. En una componente C de Q con f vértices y e aristas hay $m=3f-e$ aristas distintas de G, pues se descuenta una coincidencia por cada adyacencia. Las aristas de G se reparten entre componentes. Un triángulo arriba se proyecta a un triángulo de G, y las aristas de éste sólo aparecen en su propia componente. Podemos hacer todas las elecciones por separado aun cuando las componentes compartan vértices de G.

## Caracterización exacta

En cada componente C elegir un conjunto A de triángulos que se desea que tengan alguna copia arriba. Es realizable si y sólo si

* el subgrafo inducido por A tiene grado máximo uno, y
* si C es cúbica y su complemento de A dentro de C es independiente, entonces $4\mid f$.

Toda realización tiene exactamente $6|A|$ aristas sobre C.

En efecto, para cada arista xy de G tomamos un conjunto de signos $L_{xy}\subseteq\mathbf F_2$. Unimos $(x,i)$ con $(y,j)$ si $i+j\in L_{xy}$. La invariancia equivale a esta descripción. Un triángulo abajo da dos copias arriba por cada terna de signos que suma cero. Si dos lados tienen los dos signos y el tercero alguno, una arista del tercero tiene al menos dos testigos, lo que queda prohibido. Así un triángulo activo tiene dos copias, con un signo usado en cada lado. En un lado común a dos activos los signos usados han de ser distintos. La cobertura obliga a que cada lado con dos signos sea compartido por dos activos y que cada lado de un signo tenga exactamente un activo. Esto da la condición de grado y la cuenta.

Para la recíproca, asignamos longitud de lista igual al número de activos incidentes. En cada lado de longitud uno queda una variable de signo. Imponemos las ecuaciones siguientes en $\mathbf F_2$.

1. En cada activo aislado, los tres signos suman cero.
2. En cada pareja de activos adyacentes, los cuatro signos exteriores suman uno. Cada miembro usa en el lado compartido la suma de sus dos signos exteriores. La ecuación garantiza que se usan los dos signos, una vez cada uno.
3. En cada inactivo con los tres lados presentes, sus signos suman uno. Los tres son únicos porque cada lado sólo tiene un triángulo más posible.

Estas condiciones son necesarias y suficientes. Cada variable figura en una o dos filas, una de ellas de tipo 1 o 2. Trazamos una arista entre las dos filas de cada variable repetida y una semiarista para cada variable que sólo aparece una vez. En cada componente con semiarista se puede resolver cualquier segundo miembro. En un árbol abarcador con raíz en la fila de esa semiarista, fijar en cero las variables fuera del árbol salvo la semiarista elegida. Subir desde las hojas, resolviendo cada ecuación mediante la variable de la arista hacia el padre. En la raíz se usa la semiarista. Sin semiaristas, la misma eliminación deja una sola condición, que la suma de los segundos miembros sea cero.

Una componente de filas sin semiaristas incluye, al deshacer las parejas, todos los vecinos en Q de sus triángulos, que además tienen grado tres. Esto obliga a que sea toda C, cúbica y con inactivos independientes. A la inversa, en tal caso todas las variables aparecen dos veces. Si b es el número de inactivos y h el de parejas activas, entonces $3|A|=3b+2h$, por lo que $3\mid h$ y $f/2=b+h/3$. El segundo miembro total es $b+h\equiv f/2\bmod 2$, como se quería.

## Componentes cúbicas

Para cualquier C cúbica se pueden colocar al menos $9m/5$ aristas arriba, manteniendo la invariancia. Aquí $m=3f/2$. En un corte máximo cada vértice tiene a lo sumo un vecino en su mismo lado, pues cambiarlo de lado no aumenta el corte. Tomamos el lado mayor como A. Si la paridad obstruye, podemos eliminar un activo. En efecto, cada activo tiene al menos dos vecinos inactivos, que dejan de formar junto con él un conjunto independiente. Si el lado mayor tenía más de $f/2$ vértices o si $f\ge20$, quedan al menos $9f/20$ activos, como basta.

Queda el caso de lados iguales, inactivos independientes y $f<20$. El conteo de las aristas cruzadas fuerza que ambos lados sean independientes. Mostramos que C tiene un ciclo de cuatro. Tomemos el subgrafo de G formado por las aristas de C y sus extremos. Cada arista tiene exactamente dos vecinos comunes. En la vecindad de cada vértice el grafo inducido es 2-regular y cada uno de sus ciclos da un ciclo de la misma longitud en C. Son pares por bipartición. Sin ciclo de cuatro, el grado mínimo sería al menos seis. La suma de grados es $3f$, de modo que habría menos de diez vértices. Pero dos adyacentes tienen al menos $6+6-2=10$ vértices en la unión de sus vecindades.

En un ciclo de cuatro de C, dos vértices opuestos tienen exactamente dos vecinos comunes. Para ver el tope, los triángulos correspondientes que no son adyacentes tienen a lo sumo un vértice en común. Todo triángulo vecino de ambos tiene dos lados que se cortan en ese vértice. Sólo hay dos lados por ese vértice en el primero y cada uno admite un único vecino más. Intercambiemos los dos pares opuestos del ciclo entre las dos partes. Cada pareja intercambiada tiene vecinos exteriores distintos. Así el nuevo A sigue induciendo grado máximo uno y el nuevo complemento tiene aristas, por lo que no hay obstrucción. Su tamaño es $f/2$.

## Alcance

En la rueda formada por un centro sobre un ciclo de cuatro, Q es precisamente ese ciclo. Un conjunto A admisible tiene a lo sumo dos vértices, de modo que la razón de aristas se queda en $12/8$. En [ruedas](ruedas.md) relajamos la invariancia en algunas piezas. Las variables de signo de este argumento siguen sirviendo para impedir triángulos añadidos por el ensamblaje.
