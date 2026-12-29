# Comprobación del límite binario con descuentos

29 de diciembre de 2026. Preparación para los pentágonos. Se reconstruye el argumento de [Álvaro Martínez, II](https://erdosproblemaday.com/submission/4hyu57) **solamente sobre árboles**, con una tabla de descuentos ligeramente modificada por encima de 42. La estrategia de criba y el límite propuesto se le atribuyen a él. La lectura de graphs600 detectó una objeción al paso de seis contactos de II. El apartado 2 lo sustituye por una poda de cinco contactos de ese revisor y una cota distinta de la cola. Nada de lo siguiente verifica sus componentes de la parte I ni su afirmación final de II.

## 1. Lema requerido

Tomar un par de ramas con contactos como en [bandas §2](bandas.md), con grado máximo tres y caminos de árbol desde y. Ahora los dos brazos de un contacto pueden tener largos arbitrarios de suma $d-1$. Se admiten también extremos en y, para lo cual una de las dos ramas consta simplemente del hueco ocupado por ese extremo de contacto. En ese caso no hay más contactos en ese par de ramas. Se supone que **todos** los ciclos en árbol y contactos tienen longitudes admisibles de al menos 17. Sea $t=68/125$. El peso de un contacto es
\[
       (1+t)t^{(d-2-Q(d)/5)/2}.
\]
Usar la tabla
\[
\begin{array}{c|c}
17\le d\le21 &21-d\\
33\le d\le42 & 11,10,9,8,7,6,4,2,1,0\\
65\le d\le79 &90-d\\
80\le d\le85 &113-d\\
129\le d &\lfloor(8d-76)/15\rfloor .
\end{array}
\]
La suma de pesos es **menor que .152**.

Para la verificación usar [contactos.py](../../experiments/64/contactos.py), con Python 3 y aserciones activadas. La función fee redondea el peso de un contacto o de una cantidad indicada hacia arriba en unidades de $10^{-9}$ por comparación de décimas potencias. El caso de un único contacto satisface el enunciado directamente.

## 2. Cola de longitudes

Siguen siendo válidos los lemas de pares, ternas y prefijos de bandas §§2–3, que usan sólo los códigos de ambos brazos y las longitudes totales. En one_length se busca el índice L de §3 sólo entre los cinco siguientes. Si no existe se pone $h+6$, que es un umbral igualmente válido por la misma prueba. Si este umbral excede $d-9$ ya no hay tres celdas, pues todo índice posible es a lo sumo $d-9$.

**Objeción a II.** Si se fijan j bits adicionales por lado y se eligen seis contactos cuyas palabras forman un hexágono, cada pareja unida en un mismo subárbol comparte **al menos** j bits extra de ese lado. No se puede deducir el máximo de $j-1$ usado en la cota de la longitud. No usamos el control por hexágonos, ni siquiera para los cálculos finitos de §3.

En su lugar, sólo en $65\le d\le85$ y $k=d-h=42$, fijar cinco bits más a cada lado. Poner $j=\lfloor(d+5)/8\rfloor$. Hacer un multigrafo bipartito sobre las dos listas de 32 palabras con una arista por contacto. Un código corto se rellena de ceros y tiene una palabra exclusiva en ese lado por ausencia de prefijos comparables. Cada par de palabras da a lo sumo $U(h+10)$ aristas. Las que usan una misma palabra de j bits en un lado cuestan a lo sumo $U(h+j)$.

Borrar sucesivamente los vértices cuyo grado actual sea a lo sumo $2U(h+10)+U(h+j)$. Si quedara un vértice se podría construir un camino simple de cinco aristas en lo restante. En cada paso evitar como destino los a lo sumo dos vértices ya usados en el otro lado, y evitar en el vértice actual la misma palabra de j bits de la arista de entrada. El grado mínimo supera la suma de ambas prohibiciones. En cada vértice interno la pareja de contactos comparte entre 5 y $j-1$ bits extra. Estos cuatro enlaces se realizan en subárboles disjuntos por las palabras de cinco bits, y los dos brazos terminales vuelven a y sin encontrarlos, pues sus palabras también son diferentes en cada lado. El camino de contactos se cierra así en un ciclo simple. Si los dos prefijos originales medían l y r, hay dos empalmes de cada lado. La longitud está entre
\[
              5d-4(l+r)-8(j-1)=d+168-8(j-1)
              \quad\text{y}\quad d+168-40.
\]
Todo el intervalo queda estrictamente entre $512/3$ y 256. No es posible tal ciclo, por lo que la poda vacía el multigrafo y da $U(h)\le64(2U(h+10)+U(h+j))$.

Las cinco bandas de 65 a 1365 aportan en milmillonésimas como máximo 6696692, 1773857, 300, 170 y 341 respectivamente. Para d en las siguientes bandas, desde 2049, usar el límite $2^{3d/8+3}$ de [bandas §3](bandas.md). Como $Q(d)\le8d/15$, el peso es a lo sumo $3t^{67d/150}$. El producto está acotado por $24(.989)^d$ al comparar potencias 600. Sumando desde 2049 y añadiendo lo anterior se obtiene menos de .0095.

## 3. Dos bandas iniciales

Para $17,\ldots,21$ y $33,\ldots,42$ se comprueba el objetivo conjunto .1415 según II. Las reglas de [bandas §4](bandas.md) siguen en pie con los siguientes cambios.

* Ya no se impone que los solapamientos i,j no excedan el piso de la mitad del largo. Se exige sólo que su suma sea menor que ambas longitudes, por los dos códigos distintos de cada lado antes de sus bits finales. La función link comprueba todas las posibilidades dando las longitudes de ciclo por pares y, cuando procede, por ternas.
* La cota de un conjunto de longitudes se obtiene acotando primero los subconjuntos que omiten una de ellas. Como techo inicial usar el mínimo de separar una de las longitudes y sumar las cotas de ambos grupos. Para cada longitud p pivote es válido también el máximo entre las cotas de subconjuntos propios y la de cliques que acompañan a ese pivote. Para una sola longitud usar como techo one_length; basta mantenerlo para capacidades de hasta dos contactos. El mínimo de cotas se toma sin bajar del máximo de los subconjuntos propios. Para el cálculo de 33 a 42 se pueden trasladar los prefijos de largos l,r a $1,l+r-1$ al rehacer la recursión, pues las restricciones usadas son las sumas de solapamientos, con los órdenes y empates dentro de cada lado. En efecto los cambios $i\mapsto i-l+1,j\mapsto j+l-1$ preservan todas esas cantidades y las cotas individuales siguen al ser la suma estrictamente menor que ambas longitudes.
* Por construcción las cotas son monótonas bajo inclusión y el aumento al añadir una longitud es a lo sumo la cota de esa longitud sola. Por ello basta explorar cliques maximales. En la llamada de cliques se llevan los tipos disponibles compatibles con los elegidos y los ya retirados igualmente compatibles. De estos dos conjuntos tomar un tipo pivote. Sólo hay que probar candidatos disponibles que no sean vecinos suyos, incluido él mismo si está disponible. De otro modo faltaría ese pivote compatible con toda la clique, contradiciendo maximalidad, o bien se habría recorrido ya al incluirlo antes. Se retira cada candidato una vez probado y se intersectan ambas listas con sus vecinos al descender. Una partición sucesiva de disponibles en conjuntos independientes da como incremento a lo sumo la suma de sus mayores cotas individuales. Se toman en orden decreciente de esas cotas. Si se agota el presupuesto de exploración en las bandas superiores se devuelve el techo previo.

Si hay un contacto en la segunda banda se fija uno de longitud máxima p de ella como pivote exterior para acotar los cinco tamaños inferiores. Para el resto basta la suma de las cotas de los segmentos iniciales hasta p de los dos grupos de cinco mayores. En milmillonésimas los pivotes exteriores dan
\[
 119867038,\ 116631792,\ 102416400,\ 96148512,\ 82338304,\
 65047431,\ 62028593,\ 52564768,\ 47813201,\ 47813201.
\]
La cota para cada suma conjunta se verifica al final del programa.

Si sólo intervienen las longitudes 17 a 21, suponer que alcanzan el objetivo. Se descartan iterativamente firmas de pares y ternas locales. Una firma de par identifica longitudes y los dos solapamientos, hasta intercambiar lados y contactos. Una firma de terna fija longitud de pivote y dos tipos vistos desde él, hasta intercambio de lados y de los otros dos tipos. Usar en cada vuelta sólo firmas que sobrevivieron a las previas. En link, para cada alternativa de solapamientos del nuevo par deben seguir siendo posibles también las ternas vistas desde los tres pivotes. Esto sólo se exige si los dos tipos son distintos.

Fijado el pivote, explorar cliques maximales con coste al menos el objetivo. Si se alcanza antes de completar una clique se retienen todos los tipos elegidos y disponibles y todas sus parejas compatibles, relajación segura. Los tipos y parejas compatibles que no sobrevivieron a ninguna posibilidad se excluyen en la siguiente vuelta. La exclusión vale desde cualquier pivote, por lo que se hace la unión de las pérdidas. Los tipos presentes en una configuración real que alcanzase el objetivo sobrevivirían siempre, extendiendo su conjunto a una clique maximal compatible y usando monotonía. Se obtienen sucesivamente 154, 133, 124, 105, 71, 9 y 0 firmas de pares. Un solo contacto no alcanza el objetivo, lo cual concluye la criba. Sumada la cola se obtiene incluso menos de .151.

## 4. Reproducción y límites

Ejecuté directamente la sección desde el primer import hasta el último assert de las dos bandas en [II](https://erdosproblemaday.com/submission/4hyu57), sin ejecutar su fase posterior small, ajena al lema. Reproduje los números indicados. Con la implementación local, el límite de exploración regresa el techo a los 90000 nodos no triviales. Los dos segmentos de la segunda banda, en el mismo orden que en II e incluyendo el vacío, dieron en ambas ejecuciones
\[
 (0,12991698,12991698,16726208,20588816,28494834),\qquad
 (0,19249804,27861836,33100928,47773568,64065408).
\]
Ambas completaron las últimas desigualdades. En la fase corregida se comprobó que las cotas one_length que intervienen en estas dos bandas son iguales a las originales aun eliminando por completo el paso del hexágono. La tabla de la cola de II usa otros descuentos y las cifras del apartado 2 corresponden a la implementación local. No se verifican aquí los argumentos ajenos sobre el significado de su tabla en piezas arbitrarias.
