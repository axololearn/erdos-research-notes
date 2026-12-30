# El doble de radio basta y es óptimo en la desigualdad de Kendall

29 de diciembre de 2026 UTC. Refuerzo de [la cota por ternas](kendall.md). Los órdenes de los enteros de un intervalo son arbitrarios y las ternas se cuentan en ambos sentidos. Se usa la separación de [Montero Canete, §§2–3](https://github.com/mocca95/erdos-195-inversions/blob/ee68391795c063966c165ba618d3b8928da4c310/centre.tex) en subconjuntos, con el muestreo reproducido en [Kendall, §2](kendall.md#2-la-separación-cualitativa-que-se-usa).

## Resultado

Se puede sustituir $12N$ por $2N$ en (1) y (2) de [Kendall](kendall.md#1-enunciado) y en su corolario, ajustando la constante absoluta. En particular para un orden de $[0,2N]$ se puede elegir un árbol T que satisface simultáneamente en todos los niveles
$$
            D_j(N,T)\le C\sum_{i=j}^{j+2} A_i(2N)\qquad(j\ge0).              \tag{1}
$$
Para N impar de al menos tres ya no basta $2N-1$.

## Preferencias en parejas cortas

Como en la prueba anterior basta el nivel cero. Escribimos m en vez de N. Si no hubiera una constante para ese nivel, habría órdenes de $[0,2m]$ en que, poniendo $a=\sum_{i=0}^2A_i(2m)$, el mínimo de $D_0(m,T)$ fuera mayor que un múltiplo de a tendiente a infinito. El caso $a=0$ no da contraejemplos, pues todas las parejas de paridad opuesta en $[0,m]$ admiten reflexión en $[0,2m]$ y rige el argumento exacto de [Kendall, §2](kendall.md#2-la-separación-cualitativa-que-se-usa). Luego $m\to\infty$ y $a=o(m^2)$.

Fijamos $c=3/5$. En los dos primeros niveles del árbol se pueden escoger preferencias de modo que, fuera de un conjunto E de $o(m)$ etiquetas, toda comparación de esos niveles con distancia a lo sumo $cm$ sea correcta. Para justificarlo usamos la siguiente forma de la separación. Dentro de $[0,2m]$, si un conjunto de etiquetas pares y otro de impares tienen cada uno tamaño $\gg m$ y toda pareja entre ellos admite al menos una de las dos reflexiones dentro del intervalo, se pueden separar estos conjuntos por paridad tras $o(m)$ supresiones. En efecto, de fallar la separación, habría cuatro grupos iniciales y finales de tamaño $\gg m$ con ambas precedencias opuestas, exactamente como en §2 de la nota anterior. El mismo muestreo aplicado a los cuatro grupos usa una clase en el **intervalo completo**, sin restringir dónde cae la tercera etiqueta de la reflexión. La clase encuentra los cuatro grupos y en ella toda pareja entre los conjuntos obedece la misma regla, contradicción. Este argumento se aplica también en las coordenadas de cada paridad con las valoraciones uno y dos de los pasos originales.

Dividir $[0,2m]$ en cien celdas contiguas de longitud $m/50$, asignando las fronteras compartidas a una sola de ellas. Para cada unión de dos celdas de diámetro a lo sumo $16m/25$, y para cada celda sola, aplicar la separación a las dos paridades presentes. La hipótesis sobre las reflexiones se cumple porque para dos puntos a distancia d las dos reflexiones extremas distan $3d<2m$ y no pueden caer simultáneamente fuera. Repetir dentro de cada paridad, separando sus dos hijos módulo cuatro. Los tamaños son lineales y las reflexiones siguen en esa paridad. Se puede trabajar directamente con las coordenadas consecutivas de cada paridad, cuyo intervalo total tiene longitud m o $m-1$.

Suprimir la unión E de las excepciones de estas aplicaciones, en número acotado. La preferencia obtenida en cada unión coincide con la de cada una de sus celdas, porque en ellas sobreviven todas las clases módulo cuatro. Al comparar celdas vecinas se ve que las preferencias son comunes a todas. Para una pareja de distancia a lo sumo $cm$, sus celdas tienen en conjunto diámetro a lo sumo $(c+2/50)m=16m/25$, que era lo requerido. Aquí sólo se comparan parejas cortas. Un mero solape entre dos intervalos no autorizaría a comparar las parejas lejanas de su unión.

## Error en torno a una etiqueta

Para $u\in[0,2m]$ considerar los vecinos admisibles
$$
 I_u=[u-cm,u+cm]\cap[u/2,m+u/2].
$$
Éstos son exactamente los v con distancia a u de a lo sumo $cm$ y con $2v-u$ todavía dentro del intervalo de trabajo. Llamar pesada a u si en alguno de los dos niveles hay al menos $m/200$ etiquetas v de $I_u$ que forman con u una pareja incorrecta en ese nivel.

Si $u,v$ es una de tales parejas incorrectas y $u,v,2v-u$ no es terna, la pareja $v,2v-u$ también es incorrecta. Esta última tiene distancia a lo sumo $cm$, de modo que v o $2v-u$ está en E. Para cada u se pierden así a lo sumo $2|E|$ vecinos v. Por tanto cada etiqueta pesada está en $\gg m$ ternas, todas de pasos con valoración cero o uno, ya que para un extremo u cada centro v da una terna distinta. Hay $O(a/m)$ etiquetas pesadas.

Si $u,y\in[0,2m]$ y $|u-y|\le m$, la intersección $I_u\cap I_y$ tiene longitud al menos $m/10$. En efecto, poniendo $s=\min(u,y)$ y $r=\max(u,y)$, su extremo izquierdo es $\max(r-cm,r/2)$ y el derecho $\min(s+cm,m+s/2)$. Las cuatro diferencias posibles entre derecho e izquierdo son al menos $(2c-1)m$, $(c-1/2)m$, $(c-1/2)m$ y $m/2$, en algún orden, por $r-s\le m$ y $0\le s\le r\le2m$.

## Cierre

Sea $x<y$ en $[0,m]$ una pareja incorrecta de paridades opuestas, y $z=2y-x$. Si no hay terna, y,z es otra pareja incorrecta de la raíz, sin que haga falta una cota de distancia para estas dos comparaciones. Los puntos x,z representan ambos hijos de su paridad.

Supongamos que la de x,z es la paridad preferida, de modo que y precede realmente a ambos. Sea u el de x,z en el primero de sus dos hijos. En $I_u\cap I_y$ hay al menos $m/40-1$ etiquetas v del otro hijo, ya que $|u-y|=y-x\le m$. Por cada una, o bien v precede a u y aporta un error del segundo nivel a u, o bien u precede a v y entonces y precede a v y hay un error en la raíz para y. Si la paridad de y es la preferida, y sigue a ambos. Elegir u en el último hijo y tomar v en el primero. Si v sigue a u hay un error para u, y si precede a u hay un error para y. En los dos casos u o y es pesado puesto que $m/40-1>2m/200$ para m grande.

Así la pareja inicial determina una terna o utiliza en x,y,z una etiqueta pesada. Una terna de la primera clase recupera x e y. Una etiqueta pesada puede intervenir a lo sumo en $3(m+1)$ parejas. Esto da $O(a)$ errores en el nivel cero, la contradicción buscada. Al pasar a una clase módulo $q=2^j$ de representante $0\le r<q$ basta llegar a $r+2q\lfloor(N-r)/q\rfloor\le2N$, lo que demuestra (1) en todos los niveles a la vez.

## Necesidad del doble

Para N impar de al menos tres, elegir un orden binario en $[0,2N-1]$ con los impares primero, N como último impar y cero como primer par. Basta elegir las prioridades a lo largo del camino de N en su paridad y del de cero en la suya. Intercambiar las etiquetas consecutivas N y cero. La única pareja alterada no puede ser pareja consecutiva de ninguna progresión aritmética de tres términos dentro del intervalo, pues se necesitaría $-N$ o $2N$. Por ello no hay ternas. Sin embargo, en $[0,N]$ cero precede a N y uno precede a cero. Ninguna preferencia de paridades es compatible con ambas comparaciones.

## Frontera exacta para cada N

El [informe 18](../review-195-18.md#refinamiento-opcional-de-la-frontera) permite especificar el menor extremo entero $R\ge N$ para el intervalo de trabajo $[0,R]$. La misma frontera se aplica a [la mejora a dos valoraciones](dos-valoraciones.md#resultado). En cada caso la constante es absoluta y el orden de comparación T se escoge de nuevo para cada entrada.

* Si la parte impar de N es al menos tres, $R=2N$. En efecto, con $q=2^{\nu_2(N)}$ realizar el intercambio de cero y N dentro del nodo de múltiplos de q, primero el hijo de N y después el de cero. Las etiquetas están consecutivas en todo el orden y siguen sin ser consecutivas en ninguna progresión de tres. Queda $q\prec0\prec N$, incompatible con ambos sentidos del nodo.
* Si N es potencia de dos y $N\ge4$, $R=2N-1$. Para excluir $2N-2$ intercambiar uno y N, ahora con uno como último impar y N como primer par. Las reflexiones ausentes son $2-N$ y $2N-1$. Así no se crean ternas y la comparación de tres y N contradice la de uno y N en la raíz.
* Para $N=1,2$ basta $R=N$.

Para la suficiencia del segundo caso basta revisar cada nodo módulo $q=2^j$ en que haya comparaciones. Para representante $r>0$, el extremo de prueba en los índices originales
$$
                 r+2q\lfloor(N-r)/q\rfloor\le 2N-r
$$
ya está disponible. En el nodo cero el mayor índice propio es $m=N/q$, otra potencia de dos. Para $m\ge4$ aplicar la cota de raíz ya demostrada para los dos intervalos de índices $[0,m-1]$ y $[1,m]$, usando respectivamente $[0,2m-2]$ y $[1,2m-1]$. Si las prioridades inducidas en las paridades originales discrepan, cada comparación impar en $[1,m-1]$ es un error de alguna de ellas. Son $\gg m^2$ comparaciones, de modo que los recuentos de ternas en los dos intervalos de prueba ya controlan con una constante cualquier elección de prioridad. Si coinciden, la única pareja que queda sin comparar es $0,m$, del mismo lado del nodo. En ambos casos cada terna se ha contado a lo sumo dos veces. Para $m=2$ la única obstrucción a separar los pares del impar es la propia terna ordenada. Para $m=1$ siempre se satisface la comparación. Estos dos casos cubren asimismo los órdenes iniciales uno y dos. Al sumar las cotas de nodos distintos de un mismo nivel se conservan los mismos factores, por disjunción de etiquetas.
