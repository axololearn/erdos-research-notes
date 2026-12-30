# Obstrucción al bosque para toda elección de la base

30 diciembre UTC. [Antecedentes de la tercera vía](frontera.md), [construcción preliminar](bosque.md). La [ruta existencial](https://erdosproblems.ai/wiki/research/erdos_963/continuation_routes) afirma que en todo conjunto P de positivos se puede elegir un conjunto disociado D de cardinal máximo de modo que el grafo sobre sus subsumas admita un bosque con una arista de cada distancia en P.

**Proposición.** Existen conjuntos P de enteros positivos para los que D es único y tal bosque no existe. De hecho la razón entre el número de ciertos colores y el rango gráfico de todas sus aristas puede ser arbitrariamente grande. El problema 963 original sigue abierto.

Las variables se manejan con signo y al formar P se toman sus valores absolutos. Esta normalización no afecta ni a la disociación ni al grafo de diferencias, pues las subsumas se trasladan al cambiar el signo de una variable. Usaremos letras en negrita para vectores constantes.

## 1. Bloques originales

Usar los r bloques de [bosque §5](bosque.md), para r suficientemente grande, $L=\lceil\log_2(r^2+1)\rceil$, **sin** la pareja extra de parámetros h. Sea $D_0$ su reunión. Cada bloque consta de $F_i,H_i,x_i$, usando $c_i=10w_i$, $x_i=15w_i$ y $H_i=\sum F_i-c_i$. Escribir $C_0=\sum c_i$. Recordamos las propiedades necesarias.

* Los bloques son independientes sobre los racionales entre sí. Su reunión es disociada. Cada bloque tiene $O(L^4)$ elementos. En él $c_i+s_ix_i$, con $s_i=0,\pm1$, se representa únicamente mediante todos los $F_i$ con signo positivo, $H_i$ negativo y el coeficiente $s_i$ en $x_i$.
* Tras menos de $4L$ borrados de $F_i$ se representa ternariamente sobre lo restante de $F_i$ cualquier $2k x_i$ con $|k|\le r^2$. Se cumple $3c_i=2x_i$.

Sea $\Delta=(\Delta_1,\ldots,\Delta_N)$ la lista con una entrada $-f$ por cada $f\in F_i$, una entrada $H_i$ por cada i y dos entradas $\pm x_i$ por cada i. Se trata de cambios que afectan a un solo bloque. Con una entrada adecuada, $C_0+\sum s_i x_i+\Delta_j$ se puede representar omitiendo un término concreto del soporte original.

## 2. Matriz de control

Escoger m impar entre $N+1$ y $N+2$. Usar coordenadas $a_1,a_2,a_3$, $z_0,\ldots,z_{m-1}$ (índices cíclicos) y $u_1,\ldots,u_N$. Denotar por R la matriz con las siguientes filas, escritas como formas en un vector $\beta$ de esas coordenadas.

1. $2a+b$ para todas las parejas ordenadas de a y b distintas entre las tres primeras coordenadas.
2. $2a+z_i$ para las tres a y todos los i.
3. $2a_1+2z_i+z_{i+1}$ para todos los i.
4. $2a+u_j+z_j$ y $2a+2u_j+z_j$ para las tres a y $1\le j\le N$.
5. $2a_1+z_0+z_1$ y $2a_1+2\sum_{i=1}^{m-1} z_i+2\sum_{j=1}^N u_j+z_0$.

Se verifican los siguientes hechos.

**Integridad.** Si $R\beta$ es entero, $\beta$ es entero. Por diferencia de las dos filas de 4 se obtienen los u. La primera de 5 y las de 2 dan $z_1$, y de ahí $2a$ para cada a. Ahora 2 da todos los z y 1 da cada b.

**Núcleo ternario.** Si $R\beta$ es entero con valores en $[-1,1]$, entonces $\beta=0$. Si el máximo módulo M entre las a es positivo, tomando a de módulo M, el módulo de $2a+b$ es al menos M. Por tanto $M=1$ y las otras dos deben ser opuestas a a. Su propia pareja viola la cota. Quedan los z de módulo a lo sumo uno por 2. Un z no nulo obligaría por 3 a alternancia de signos alrededor de un ciclo impar. Luego todos se anulan, y 4 anula los u.

**Centro.** Si $R\beta$ es entero con valores entre cero y dos, entonces $\beta=0$ o $\beta$ es un vector unitario positivo. En efecto las a son cero o sólo una de ellas vale uno y las otras dos cero. Para verlo, una negativa $-k$ obligaría a que las otras dos fuesen al menos $2k$, imposible, y entre no negativas la afirmación es inmediata. Las filas 2 con un a nulo fuerzan z no negativas, de modo que 3 las acota por uno. Si alguna a vale uno, 2 fuerza todos los z nulos.

Tomando en 4 un a nulo y usando $z_j\le1$, tenemos $0\le u_j\le1$. Si alguna a vale uno se anulan todos los u por 4. Si todas son cero, la última fila de 5 permite como máximo una coordenada no nula. Además, en cada columna de R hay a lo sumo doce unos, por inspección. En particular las columnas z tienen a lo sumo $3+1+6+2$.

**Suma tres.** Sea b el vector con las tres a iguales a uno y todo lo demás cero. Las entradas de $Rb$ son tres en 1 y dos en las demás filas. Para cualquier índice de tipo z o u se cumple $2\le R(b+e_i)\le4$ porque cada columna tiene entradas entre cero y dos y en las filas de 1 dichas columnas valen cero. Para cada fila fuera de 1 existe una columna z con entrada uno. En las filas de 1 existe una columna a con entrada uno.

## 3. Parámetros adicionales

Añadir a $D_0$ una variable real $A_l$ por fila de R. Imponer
$$
         R^{\mathsf T}A=\widetilde\Delta,
$$
donde $\widetilde\Delta$ tiene las entradas de $\Delta$ en las coordenadas u y cero en las otras. La matriz tiene rango de columnas completo por §2. Se elige una solución genérica, de modo que para todo vector entero q con $q^{\mathsf T} A$ en el espacio racional de $D_0$ se tenga $q=R\beta$. En efecto se parte de una solución particular con entradas en ese espacio y se añade una base racional del núcleo de la traspuesta con parámetros linealmente independientes entre sí y de dicho espacio. Se usa que el anulador del núcleo es la imagen de R.

Entonces $D=D_0\cup\{A_l\}_l$ es disociado. Una relación ternaria implicaría en A un vector $q=R\beta$ ternario, forzosamente nulo, y queda la disociación de $D_0$.

Añadir a D los colores
$$
    g_s=\mathbf 1^{\mathsf T}A+C_0+\sum_{i=1}^r s_i x_i,
                      \qquad s\in\{-1,0,1\}^r .
$$
Las etiquetas son distintas por las coordenadas $w_i$ y ninguna es nula ni el negativo de otra, pues $\mathbf 1$ no está en la imagen de R por el núcleo ternario. En una representación de $g_s$ con coeficientes ternarios t en A se tiene $\mathbf 1-t=R\beta$, por lo que $\beta$ es cero o un vector unitario positivo. Se usan con coeficiente no nulo todos salvo a lo sumo doce parámetros A. En particular ningún color coincide en valor absoluto con un elemento de D.

En general, para representar una combinación con suma de signos h y suma de índices k, usar en A los coeficientes $h\mathbf 1-R\beta$ cuando sean ternarios. Falta representar sobre $D_0$
$$
                    h C_0 + \sum_i k_i x_i + \beta^{\mathsf T}\widetilde\Delta.        \tag{1}
$$

Para $h=1$ y un solo color, (1) difiere de la representación original en a lo sumo un bloque. Para cada elección de $\beta$, todos los extremos de aristas de estos colores quedan fijados salvo por el orden de los dos extremos, las r variables x, a lo sumo doce variables A y un bloque de tamaño $O(L^4)$. Hay $O(rL^4)$ opciones para $\beta$. El total de vértices no aislados es por tanto a lo sumo
$$
                      O(rL^4)2^{r+O(L^4)}<3^r
$$
para r grande. Así no hay bosque arcoíris respecto de D.

## 4. Intercambios con dos o más borrados fuera de x

En toda elección de $|D|$ elementos que no sea D se incorporan $n=t+e>0$ colores $g_s$, donde t cuenta las x suprimidas y e cuenta los restantes borrados en D. Queremos una dependencia. Como en [bosque §5](bosque.md), si $n\ge r^2$ hay una dependencia entre los colores solos. Si $e\ge4L$, registrar la cardinalidad, las sumas de índices exactas de los bloques con al menos $4L$ borrados en sus F y las paridades en las x suprimidas. Se gastan a lo sumo $(e/(4L)+1)L+t\le e/2+t<n$ bits. La diferencia de dos subsumas iguales en esos datos se representa sobre el resto de D por la reserva en los bloques no dañados, usando $h=0,\beta=0$ en (1). Los multiplicadores de las x tienen módulo a lo sumo n y paridad par si falta la variable. Con una x disponible se puede reducir un multiplicador impar en una unidad hacia cero.

Si $2\le e<4L$, basta tomar cualesquiera $t+2$ colores y considerar la proyección de s en las t coordenadas suprimidas módulo dos, añadiendo una primera coordenada constante uno. Hay dependencia binaria no vacía, de cardinal par. Dar signos de suma cero. Se usa de nuevo el razonamiento de reserva, pues todos los bloques están disponibles.

## 5. Intercambios restantes

Considerar de nuevo las proyecciones binarias en las t coordenadas suprimidas, esta vez sin añadir el uno. Cualquier dependencia binaria no vacía de cardinal par permite terminar como antes.

**Un borrado exterior.** Si $e=1$, las $t+1$ proyecciones tienen una dependencia no vacía. Si su tamaño es uno, el color correspondiente no usa las x suprimidas. Si el borrado exterior es un elemento de F o una H, usar en (1) $h=1$ y el vector unitario u correspondiente al cambio de §1, omitiendo ese término. Si se borró un parámetro A, elegir como $\beta$ un vector unitario a o z que tenga en la fila borrada un uno según §2. Así se evita la variable A y el último término de (1) es cero.

Si el tamaño es impar y al menos tres, dar signos de suma tres. Usar $\beta=b$. Si se borró una variable A en una fila de 1, ya se omite. Si es en cualquier otra fila, pasar a $b+e_i$ con una columna z que tenga allí un uno. El último término de (1) sigue siendo cero. Entonces en cada bloque hay que representar $(2+k_i)x_i$, de coeficiente par si falta x. Su módulo es a lo sumo $r+3$. Sirve la reserva, incluso tras un borrado en F.

**Sólo x suprimidas.** Si $e=0$, hay t colores y $t\ge1$. Si las t proyecciones son dependientes se toma una dependencia no vacía. El tamaño uno se atiende sin cambio y el tamaño impar mayor con $\beta=b$, igual que antes. En caso contrario son una base de $\mathbf F_2^t$. Existe un vector unitario que en esa base usa un número impar de vectores. En efecto las combinaciones de un número par forman un subespacio propio. Tomar esos colores y llamar i a la coordenada unitaria obtenida.

Si se trata de un solo color, $s_i=\pm1$ y las demás posiciones suprimidas son cero. Usar para $\beta$ la columna unitaria de tipo u correspondiente a $\Delta_j=-s_i x_i$. El último término de (1) cancela exactamente la variable ausente. Si son tres o más colores, dar signos de suma tres. Usar $\beta=b+e_{u_j}$ para $\Delta_j=x_i$. Por §2 la representación en A continúa siendo ternaria. Por (1) los multiplicadores quedan pares en todas las x que faltan, incluida i. Sus módulos son a lo sumo $r+3$, por lo que sirve la reserva.

Cada procedimiento ha producido una relación no vacía. Queda probada la unicidad de D en su cardinal, y por tanto también que éste es máximo, pues un subconjunto mayor tendría al menos dos subconjuntos distintos de ese cardinal. Como en [bosque §4](bosque.md), la especialización racional y el paso a enteros se hacen conservando todas las relaciones ternarias y todas las desigualdades estrictas de las listas finitas.

## 6. Qué hipótesis adicional queda disponible

Una posible objeción a la aplicabilidad del bosque sería la unicidad misma. En un fallo del problema de Erdős de dimensión mínima d y con $|P|=2^d$, al quitar cualquier elemento quedan al menos $2^{d-1}$ elementos. Para $d\ge2$, por la afirmación inductiva su dimensión es por lo menos d. Así ningún elemento puede pertenecer a todas las bases máximas.

Una idea **incompleta** para atacar también esa condición es duplicar cada fila de R y añadir un elemento p que sume todos los términos de $D_0$ con signo positivo y todos los A con signos opuestos entre las dos copias de cada fila. Los parámetros se escogerían genéricamente como antes. En una representación de p los dos coeficientes en las copias forzarían la entrada correspondiente de $R\beta$ a ser cero, al exigir pertenencia simultánea a $[0,2]$ y $[-2,0]$. Los coeficientes de $D_0$ se fijan por máximo. Así p permite reemplazar cualquier término de D, y al borrar p de una familia disociada de talla $|D|+1$ anterior sólo quedaría D, imposible. Para las bases obtenidas por un solo reemplazo, una representación de un color usando p forzaría las entradas de $R\beta$ a la intersección de $[-1,1]$ y $[1,3]$, es decir al valor constante uno, imposible. Los límites de extremos continuarían con a lo sumo un factor constante adicional.

Faltaría descartar las bases de talla $|D|$ que contengan a la vez p y algún color nuevo. Al retirar p de ellas quedaría una familia de talla $|D|-1$ con colores, caso no cubierto por §§4–5. En particular para dos borrados de parámetros A y un solo color hay que evitar **ambas** posiciones simultáneamente. Una sola columna de R no garantiza dos unos prescritos. Por ello el ejemplo demostrado sólo excluye la formulación universal del bosque y no esta variante restringida.
