# Un umbral integral a partir del déficit fraccionario

29 de diciembre de 2026. Problema 167. [Antecedentes](frontera.md). Notación de [diferencia](diferencia.md), en particular disjunción siempre por **aristas**.

**Proposición.** Si $\tau^*(G)>2\nu(G)-1/2$, entonces $\tau(G)\le 2\nu(G)$.

Usaremos la estructura interna de la prueba de [Haxell, Kostochka y Thomassé, en adelante HKT](https://kostochk.web.illinois.edu/docs/accepted/frac-ht.pdf). Cuando el déficit $x=2\nu-\tau^*$ es menor que medio, las contribuciones de las distintas piezas permiten mejorar el argumento que sólo invoca su teorema 1.

## 1. Entrada de HKT

Elegimos el patrón óptimo de HKT §§2–3 sobre todos los empaquetamientos de $\nu$ triángulos. Sus piezas disjuntas contienen dicho empaquetamiento. En particular una estructura de k bloques se forma a partir de un $K_4$ adjuntando sucesivos $K_4$ cada uno con exactamente **una arista de unión** ya presente en la estructura. Contiene k triángulos del empaquetamiento. Una pieza solitaria es un solo triángulo. Llamamos diamante a $K_4$ sin una arista. Su centro es la arista que comparten sus dos triángulos y los cuatro lados son las otras aristas. Una arista libre no está en ninguna pieza. El óptimo maximiza primero el total de bloques de todas las estructuras y luego, en orden, los números de piezas $K_5,K_5^-,W_5$ y diamantes.

El peso inicial será la cubierta fraccionaria de HKT, reglas R0–R6 y lemas 7–9. Cada pieza contribuye al déficit por lo menos con el doble de su cuota de triángulos menos su peso en esa cubierta, en el sentido de que **x domina la suma** de estas cantidades. Por el cálculo del [teorema 10](https://kostochk.web.illinois.edu/docs/accepted/frac-ht.pdf#page=11) cada $K_5,K_5^-,W_5$ aporta respectivamente $2/3,3/5,1/2$, luego no hay ninguna de ellas. Si hay d diamantes, l solitarios, y estructuras y $s=\sum_Q(k_Q-1)$ uniones, queda
\[
 \nu=y+s+d+l,\qquad 10x\ge s+2d+l,\qquad s+2d+l\le4.       \tag{1}
\]
Si $s+d+l\le2$ basta escoger el bloque inicial de cada estructura y aplicar [diferencia](diferencia.md). Supondremos $s+d+l\ge3$.

## 2. Sin solitarios

Vale para cualquier número de estructuras y diamantes si son las únicas piezas y atestiguan el máximo. Comprar la arista de unión y su opuesta en cada bloque posterior al inicial, y cualquier par de opuestas en cada bloque inicial. En cada diamante comprar el centro y, si está presente en G, la arista que falta en el diamante.

Un triángulo sin cubrir usa a lo sumo una arista de cada bloque, y a lo sumo un lado de cada diamante. Para lo segundo, dos lados incidentes obligan a usar el centro o la arista que falta. En cada diamante se puede elegir un triángulo que evite el lado usado. En cada bloque posterior al inicial se puede elegir una cara que evite a la vez la arista de unión y la del triángulo sin cubrir, porque en caso de aparecer esta última es adyacente a la unión. En el inicial basta evitar a lo sumo una. En el orden de construcción son disjuntas. Junto con el supuesto triángulo sin cubrir se obtendrían $\nu+1$, imposible. El precio total es a lo sumo $2\nu$.

## 3. Nuevos pesos cuando hay solitarios

Ahora $l\ge1$. Se tiene $s\le3$. Según HKT dos aristas son paralelas si se pasa de una a la otra por pasos entre opuestas dentro de un bloque. El grafo de esos pasos en una estructura es un bosque. Al añadir un bloque se añade una hoja a una componente y se crean otras dos componentes de dos vértices. En total hay a lo sumo $1+s$ pasos en cada componente.

De hecho, aquí no puede haber una componente de cuatro pasos. En ese caso las tres uniones serían de la misma estructura y todas en esa componente. Tras el segundo bloque sus tres aristas son pesadas por la regla de HKT §2, y cada nuevo bloque añade exactamente una pesada y cuatro ligeras en la estructura. La regla R2 da peso $3/2+8(3/10)=3.9$ en dos bloques y $1/2+4(3/10)=1.7$ por cada uno de los otros dos. El déficit sería ya al menos $8-7.3=0.7$.

Dos aristas paralelas distintas que son incidentes no pueden tener distancia uno ni dos. A distancia dos sus extremos darían dos bloques sobre la misma arista central compartiendo un tercer vértice, imposible. A distancia tres, escribir el camino como $uv,ab,cd,uw$. Los tres bloques consecutivos contienen las aristas $ua,ac,cu$ respectivamente, formando otro triángulo. En ellos se pueden elegir tres caras disjuntas y disjuntas del nuevo triángulo. En efecto el bloque central contiene ab y cd y permite una cara que evite ac. En los bloques extremos se evitan ab y ua, respectivamente cd y cu. Para extender a todo el resto de la estructura se puede comenzar por estos tres bloques. Justificación del reordenamiento en el párrafo siguiente. Así se ganaría un triángulo, imposible.

El grafo bipartito de incidencia entre **bloques y aristas** de cada estructura es un árbol. Cada incorporación usa un solo nodo arista preexistente, y agrega un nodo bloque y cinco nodos arista. Por tanto a partir de cualquier conjunto conexo de bloques en este árbol, incluyendo sus aristas, los demás bloques se pueden añadir de uno en uno compartiendo exactamente una arista. Elegir en cada nuevo bloque una cara que la evite. En particular los tres bloques del camino anterior, que son distintos, se extienden como se requería. Hemos probado que dos aristas incidentes distintas en una estructura nunca son paralelas.

Dar ahora peso $1/3$ a **todas** las aristas de estructuras. Mantener el peso de los diamantes, con centro y lados $(1,1/5)$ si el centro tiene una página con otras dos aristas libres, y $(4/5,1/4)$ en otro caso. Las libres pesan cero. Iniciar las aristas solitarias en $1/2$. Si un triángulo usa una sola de ellas exigirle lo que falte para completar uno. Tomar el máximo de $1/2$ y esas exigencias para cada arista. Es la regla R6 con los nuevos pesos.

Esto sigue siendo una cubierta. Para los triángulos con arista solitaria es inmediato. También para los que usan un centro, por la regla del diamante. En los restantes, dos lados del mismo diamante obligarían a usar su arista faltante. Si dicha arista está en una estructura, el diamante se añadiría como bloque a ella, mejorando el patrón. Si está libre, se crearía una estructura nueva. Si es un lado de otro diamante, éste se puede reducir al triángulo que evite ese lado, mejorando de nuevo el número de bloques. No quedan más posibilidades, ya que excluimos centros y solitarias. Tres aristas de estructuras suman uno. En cualquier otro caso basta evitar simultáneamente las aristas del triángulo en cada pieza para contradecir el máximo. Se puede hacer en cada diamante, y en estructuras por los lemas 5 y 6(a) de HKT, pues a lo sumo hay dos aristas en cada una y si son dos, incidentes, no son paralelas.

Cada estructura de k bloques pesa ahora $(5k+1)/3$, con ahorro $(k-1)/3$. Un diamante ahorra $1/5$. Falta controlar los solitarios.

## 4. Exigencias en un solitario

Una exigencia mayor que $1/2$ en una arista de un solitario U debe provenir de un triángulo sobre ella, con ápice w y dos radios que suman menos de medio. No pueden ser ambos libres, pues entonces U y los radios darían un diamante mejorando el patrón. Los pesos que quedan son, por (1), con a lo sumo un diamante cuando $s+d+l\ge3$,
\[
\begin{array}{c|c}
\text{otros dos pesos}&\text{exigencia}\\ \hline
0,1/3&2/3\\
0,1/5&4/5\\
0,1/4&3/4\\
1/5,1/5&3/5 .
\end{array}
\]
En las últimas tres filas sólo interviene el mismo diamante. Esas exigencias estaban ya presentes en la cubierta original. Por el límite $1.9$ del lema 9 de HKT, como mucho una arista de U puede tener exigencia $3/4$ o mayor.

**Sin diamante.** Siempre se tiene peso a lo sumo dos por solitario. Si $s\ge2$ queda descartado por el ahorro $s/3$. Para $s\le1$ afirmamos que el peso de U es a lo sumo $11/6$. En efecto, si sus tres aristas exigen $2/3$, escoger tres testigos de la primera fila. Cada uno marca un radio en una estructura y deja el otro libre.

Dos testigos con ápices distintos son disjuntos entre sí. Si sus radios marcados no son paralelos en la misma estructura, se pueden añadir ambos en lugar de U conservando las demás cuotas, por HKT 5 y 6(a). Por tanto los radios marcados de tales testigos son paralelos. Si los tres ápices son distintos, las tres marcas son distintas y están en una misma componente del bosque de pasos. Además, dos marcas no pueden ser opuestas en un bloque. En efecto ambas tocan a U y en ese bloque hay a lo sumo un vértice de U. Serían tres nodos independientes en un árbol de a lo sumo dos aristas, imposible.

Si los tres ápices son iguales, cada par de radios hacia U debe tener exactamente una marca, imposible en tres radios. Si dos ápices coinciden, pero el tercero es distinto, los dos primeros tienen los radios incidentes al ápice común. Si el radio compartido es libre, sus marcas son distintas e incidentes, pero ambas son paralelas a la tercera, excluido por §3. Si está marcado, los otros dos radios son libres. Entonces U y los tres radios se podrían incorporar como nuevo bloque a la estructura de la marca, contradicción. Esto prueba el límite $11/6$. Se obtiene $x\ge s/3+l/6\ge1/2$ porque $s+l\ge3$.

**Un diamante.** Por (1) y $s+d+l\ge3$ necesariamente $s+l=2$. Si $s=0$, el peso coincide con el de HKT. Cada solitario pesa a lo sumo $11/6$. Para comprobarlo, si hubiera una exigencia de $3/5$, los dos lados del diamante que la producen serían incidentes en un extremo del centro y la arista de U sería precisamente la faltante xy. No puede haber en las otras dos aristas de U una exigencia de $4/5$. En tal caso, escribiendo U como xyz, un ápice incidente a x o y por un lado del diamante y a z por una libre produciría la misma exigencia de $4/5$ sobre **ambas** xz e yz. La otra posibilidad, que z y el ápice sean extremos de un lado, exigiría que z fuese vértice del diamante, imposible por la disjunción de U y el diamante. Tampoco puede haber exigencia de $3/4$ junto a $3/5$ ya que el diamante tiene un único tipo de pesos. Por tanto si la fila $3/5$ determina el peso de alguna arista, los pesos restantes son como mucho $2/3$ y no pueden ser ambos $2/3$ por el límite $1.9$. Si no hay tal fila determinante, las posibilidades son $1/2,2/3,3/4,4/5$. Una entrada al menos $3/4$ obliga a que las otras dos sean $1/2$, por el mismo límite. Sin entrada así tampoco pueden ser tres de $2/3$. Se concluye $x\ge1/5+2/6>1/2$.

Si $s=1$, hay un solo solitario. Basta que pese como mucho dos. El argumento anterior sobre la fila $3/5$ y su incompatibilidad con valores altos sigue valiendo, pues usa el límite original de HKT únicamente para excluir dos entradas de al menos $3/4$, ya presentes en la cubierta original. La única posibilidad restante para superar dos es una arista de peso $3/4$ o $4/5$ y dos de peso $2/3$. Fijar testigos respectivos en las filas segunda o tercera para la primera y en la fila primera para las otras dos. Cualquiera de estos últimos con ápice distinto al del primero permitiría sustituir U por ambos testigos, evitando un lado en el diamante y una arista en una estructura. Con ápice común a los tres, cada par de radios debe tener uno libre y el otro de peso positivo, imposible. Sigue $x\ge1/5+1/3>1/2$.

Todos los casos de déficit menor que medio han producido la cubierta integral o contradicción. No se ha cubierto el caso límite $x=1/2$ por este argumento.
