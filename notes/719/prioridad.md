# Posiciones exentas con conflictos por parejas

30 diciembre 2026 UTC. [Antecedentes](frontera2.md). Para k igual a cuatro o cinco se puede medir una obstrucción que sólo depende de filas con uno o dos propietarios en un empaquetamiento. Las demás filas pueden ser arbitrariamente numerosas. Se intenta dejar sin pagar en total una cara por miembro del empaquetamiento, permitiendo cantidades distintas en cada miembro.

## 1. Enunciado

Sea M un empaquetamiento máximo de m miembros de una familia de k-conjuntos llamados filas, sin repetir ninguna cara de tamaño $k-1$. Llamar bases a las km caras de M. Cada fila exterior a M tiene tantos propietarios en M como bases contiene, al menos una. Proteger la única base de cada fila con un propietario. Entre las bases no protegidas B formar un grafo Q uniendo dos si alguna fila las tiene como **únicas** bases. Sean d(f) el grado en Q y
$$
 g(d,p)=\int_0^1(1-pu)^d\,du
       =\frac{1-(1-p)^{d+1}}{p(d+1)}\qquad(0<p\le1).
$$
Poner
$$
 W_4(d)=\frac5{18}\sum_{j\ge0}\frac{g(d,1/(3\cdot6^j))}{36^j},
 \qquad W_5(d)=\tfrac14 g(d,1/4).
$$

**Proposición.** Se cumple la desigualdad de cubiertas
$$
         \tau\le km-\left\lceil\sum_{f\in B}W_k(d(f))\right\rceil.           \tag{1}
$$
Así para cubrir con $(k-1)m$ caras y deducir el [719](frontera.md) basta que la suma supere $m-1$. Se admiten como condiciones suficientes más sencillas, con $a=km-|B|$ y $e=|E(Q)|$,
$$
                  2a+\tfrac{28}{43}e\le m\quad(k=4),\qquad
                  4a+e\le 4m\quad(k=5).                              \tag{2}
$$

La reducción es la siguiente. Marcar algunas caras de todo el universo de manera que en **cada** fila haya a lo sumo dos marcas. Dentro del inducido de Q en las bases marcadas, dejar exento un conjunto independiente. Comprar todas las demás bases incluidas las protegidas. Cada fila conserva un pago, pues si tiene al menos tres bases no pueden haberse eximido todas.

Numerar las bases por prioridades uniformes independientes en $[0,1]$ y dejar exentas las de menor prioridad que todos sus vecinos marcados, entre las que pertenecen a B y fueron marcadas. Cada vecino de f se obtiene sustituyendo un punto de f. Sus d(f) vecinos usan puntos nuevos **distintos**, pues con el mismo punto exterior la fila unión sería la misma y tendría al menos tres bases. Si tras fijar los datos de la marca de f las marcas de esos vecinos son independientes de probabilidad p, la probabilidad condicional de dejar f exenta dado que está marcada es $g(d(f),p)$ por integración en su prioridad.

## 2. Cuando k vale cuatro

En seis símbolos $\infty,0,1,2,3,4$ tomar las diez ternas de Frankl y Füredi
$$
             \{\infty,i,i+1\},\quad \{i,i+1,i+3\}\qquad(i\bmod 5).
$$
Cada pareja aparece en dos ternas. De cuatro símbolos distintos siempre salen dos ternas, pues de las diez se quitan las cinco por cada símbolo omitido y se reponen dos por la pareja.

Dar a cada punto una palabra infinita de símbolos uniformes independientes. Casi seguramente son distintas. Para marcar tres puntos, mirar la primera columna en que sus símbolos no son todos iguales y exigir que formen una de las diez ternas. En una fila de cuatro puntos, si en su primera columna no constante aparecen cuatro símbolos hay dos marcas. Si aparecen tres, toda marca requiere quitar uno de los dos puntos del símbolo repetido. Con dos símbolos, toda marca exige dejar una terna monocroma en esa columna para que decida una posterior, así que hay a lo sumo una marca.

Fijados los tres códigos de una cara f marcada, su primera columna no constante, digamos la $j+1$, da tres símbolos distintos. Cualquier pareja de f se separa exactamente en esa columna. Un vecino de Q está marcado si el punto nuevo comparte el prefijo de j símbolos, y en la columna siguiente toma uno de los dos que completan la pareja común. La probabilidad es $1/(3\cdot6^j)$ independientemente entre vecinos. El evento de que f esté marcada y decida esa columna tiene probabilidad $36^{-j}\cdot60/216$. Esto da $W_4$.

## 3. Cuando k vale cinco

Orientar independientemente cada pareja de puntos con probabilidad un medio por sentido. Usar la marca de Gunderson y Semeraro sobre las cuaternas. En cada orden cíclico de sus cuatro puntos exigir un número impar de arcos orientados a favor del recorrido. Este criterio es invariante al invertir todos los arcos que cruzan un corte, pues cada recorrido usa una cantidad par de tales arcos.

Fijar un punto x de la cuaterna y cambiar el corte con un lado formado por quienes apuntan a x, de modo que x quede como fuente en la cuaterna. Ahora se requiere exactamente que los otros tres formen un ciclo dirigido. En efecto en cada orden de los otros tres se necesita que en los dos arcos sucesivos concuerden los dos sentidos de recorrido, ya que al entrar y salir de x hay una coincidencia. Tres cuaternas marcadas en cinco puntos tendrían un x común. Un único cambio de corte lo hace fuente en las tres y deja tres triángulos dirigidos en cuatro puntos. Esto es imposible porque el vértice común a esos tres triángulos tendría que ver cada pareja de los demás con sentidos distintos.

Fijadas las orientaciones en una terna, al añadir un punto la probabilidad de marca es $1/4$. Tomar x de la terna como fuente mediante el cambio anterior. Tras fijar incluso la orientación nueva incidente en x, el corte ya está fijado en la cuaterna. Los dos arcos restantes son justos e independientes y sólo una de sus cuatro opciones completa el ciclo exigido. Por tanto cualquier cuaterna se marca con probabilidad $1/4$ y, fijados sus seis arcos, sus vecinos en Q tienen marcas independientes de probabilidad $1/4$. Esto da $W_5$ y concluye (1) por linealidad.

## 4. Simplificaciones y coste por concentración

Las cotas $g(d,p)\ge1-dp/2$ dan
$$
 W_4(d)\ge 2/7-2d/43,\qquad
 W_5(d)\ge 1/4-d/32.
$$
Para la primera se suma la progresión de razón $1/216$ en el coeficiente de d. Sustituir y usar $\sum d=2e$ da (2).

Se puede quitar de B cualquier conjunto de bases, comprándolas directamente. Con ello se usa en (1) el grado en el nuevo inducido, en (2) el nuevo número de protegidas y sus aristas restantes. También se puede separar B en una lista ordenada de bloques y asignar todas las prioridades de un bloque antes que cualquiera de los bloques posteriores. Con h vecinos de f en bloques anteriores y d vecinos en el propio, la cantidad $g(d,p)$ en las dos fórmulas se reemplaza por
$$
                         (1-p)^h g(d,p).
$$
No hay coste por los vecinos posteriores. Esto permite comparar la compra de bases de alto grado con la opción de colocarlas al final de la lista.

La [segunda lectura](../review-719-seis.md) señala una corrección por concentración. A los dos minorantes se pueden añadir, respectivamente, $(8/777)(d-1)_+$ y $(1/192)(d-1)_+$. En efecto la segunda diferencia en d de $g(d,p)$ es la integral de $(pu)^2(1-pu)^d$, siempre no negativa. En d igual a cero da $p^2/3$. Ponderándola según las dos fórmulas se obtienen los incrementos indicados, que se pagan al pasar de d igual a uno a d igual a dos y como mínimo en cada paso posterior.
