# Extensiones por ramas de un camino de diámetro

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). En la búsqueda de codificación por terminales se pueden unir varios abanicos entre los mismos extremos, cada uno con su lista propia de longitudes de tránsito. A diferencia de dos abanicos, ya con tres la unión puede carecer de una realización exterior plana evidente. Se examina aquí el caso de cualquier número de abanicos y una ampliación a árboles con pocas hojas.

## 1. Resultado

Marcar un subconjunto de vértices de un árbol T de n aristas. El registro es el conjunto de distancias positivas entre marcas. En el grafo que añade un ápice unido a las marcas, todas las longitudes de ciclos son esas distancias más dos y recíprocamente. Si varias ramas son caminos desde un centro, cada rama con el ápice y sus contactos da un abanico abierto entre centro y ápice. El registro toma todas las diferencias positivas dentro de cada rama y todas las sumas entre distintas ramas, junto con las distancias al centro si también se marca.

Considerar cualquier familia de árboles cuyo número de formas sin etiquetar para cada n sea $2^{o(n)}$ y cuyo número de vértices de grado distinto de dos sea $o(n)$ uniformemente. **La segunda condición basta** para la primera, por contracción de cadenas, lectura de un árbol ordenado por descensos y regresos, y reparto de las longitudes por estrellas y barras. También equivale a pedir $o(n)$ hojas por la fórmula de los grados.

* Hay a lo sumo $2^{n/2+o(n)}$ registros.
* Para cada $\epsilon>0$ hay $c>0$ tal que los registros de realizaciones donde la mayor distancia entre marcas d es a lo sumo $(1-\epsilon)n$ son a lo sumo $2^{(1/2-c)n}$ para n suficientemente grande.
* Ambas conclusiones se aplican a **todas** las arañas, árboles con a lo sumo un vértice de grado superior a dos, sin hipótesis sobre el número de ramas. Basta §6 para la reducción.

El exponente del primer punto se alcanza con caminos, eligiendo un extremo y cualquier subconjunto de las posiciones impares. La cota no controla factores subexponenciales ni los árboles generales con una proporción positiva de hojas.

## 2. Dos maneras de leer el registro

Fijar el árbol y una pareja de marcas a distancia máxima d. Hay a lo sumo $2^{o(n)}$ elecciones, salvo los registros vacíos, que se cuentan aparte. Se puede recortar T a los vértices a distancia a lo sumo d de ambas marcas, conservando el parámetro original n y sin aumentar el número de hojas, pues el recorte es un subárbol. Fijar el camino P entre ellas con posiciones de 0 a d, y poner $K=n-d$. Los vértices exteriores son a lo sumo K.

Para las marcas del camino usar [los contenedores de diferencias](escalera.md#3-contenedores-para-diferencias). Hay $2^{o(n)}$ elecciones de dos conjuntos U y F, con U soporte permitido en el camino y F distancias ya obligadas en el registro. En efecto se permiten las ausencias de todo el registro, no sólo las ausencias de diferencias, porque ninguna marca en el camino puede producir una distancia ausente. Con $u=|U|$ se tiene
$$
  |\{(i,j)\in U^2:i<j,\ j-i\notin F\}|=o(n^2),\qquad |F|\ge u-o(n).
$$
La segunda cota resulta de suprimir los puntos con demasiados fallos y restar el primero restante. El registro se lee tanto por los $u+K$ bits de marcas posibles, rellenando si hace falta, como por sus $d-|F|$ bits libres. Al promediar se obtiene la primera cota.

Para la segunda suponer por contradicción que, con $K\ge\epsilon n$, hay $2^{n/2-o(n)}$ registros en una sucesión. Elegir una realización por registro y fijar árbol, extremos, U y F conservando ese tamaño. Las dos cuentas tienen que ser ajustadas:
$$
                  |F|=u+o(n),\qquad d=2u+K+o(n).                 \tag{1}
$$
Sólo se han perdido $o(n)$ vértices exteriores en el recorte. Se puede pasar a subsucesiones en cada dicotomía de tamaños.

### Consecuencias del ajuste

**Pares.** Tomar dos listas disjuntas de sitios de entrada, cada una con coordenadas enteras inyectivas, tales que cualquier pareja cruzada produce como distancia la suma de sus coordenadas. Entonces sólo $o(n^2)$ parejas dan distancias fuera de F. De otro modo habría $\Omega(n)$ distancias fuera de F con $\Omega(n)$ parejas cada una. Las parejas para la misma distancia son disjuntas. Con bits independientes y justos de entrada, la probabilidad de que falte alguna de esas distancias es a lo sumo $n(3/4)^{\Omega(n)}$. Si se incluyen todas, se pierde una cantidad lineal de bits en la salida. Ambas cuentas contradicen el número de registros por la inyectividad de las dos lecturas. Sirven también sublistas y coordenadas negativas. Los extremos obligatorios se pueden tratar como bits de entrada libres para esta cota superior.

**Dos fuentes.** No puede haber $\Omega(n)$ distancias distintas fuera de F, cada una obligada por cualquiera de dos sitios de entrada y los extremos ya marcados, si las parejas de sitios son disjuntas entre sí y evitan los extremos. En efecto con entradas justas, cada pareja se activa con probabilidad $3/4$. Con salidas justas cada una de esas distancias aparece con probabilidad $1/2$. Al separar por una proporción $5/8$ de apariciones se pierde una constante en el exponente por una u otra cuenta. Es [el argumento previo de sesgo](sesgo.md).

## 3. Las proyecciones exteriores

Un vértice exterior v se proyecta en x del camino y está a altura h positiva sobre él. Sus dos proyecciones desplazadas son
$$
             s(v)=x-h,\qquad t(v)=x+h.
$$
Ambas pertenecen a $[0,d]$ por el recorte. Respecto a un vértice de posición i en el camino la distancia es $t(v)-i$ si $i\le x$ e $i-s(v)$ si $i\ge x$. Para dos exteriores con $x(v)<x(w)$ es $t(w)-s(v)$.

Sea H la máxima altura. Distinguimos dos posibilidades.

1. Si $H=\Omega(n)$ hay un camino vertical de esa longitud, sobre un solo centro x, con todas las alturas intermedias. Tanto s como t son inyectivas allí y recorren intervalos. Por las diferencias de sus marcas se sigue $u=\Omega(n)$. En efecto si $|F|=o(n)$, entre el primer tercio y el último del camino vertical habría $\Omega(n^2)$ parejas de distancias fuera de F, contradiciendo el criterio de pares.
2. Si $H=o(n)$, la unión de las proyecciones s o la de las t tiene tamaño lineal. En caso contrario dividir P en tramos consecutivos de longitud $H+1$. En cada tramo guardar para las marcas exteriores proyectadas en él sus dos conjuntos de proyecciones desplazadas, sin emparejamiento. Cada entero puede corresponder como s a lo sumo a dos tramos, e igual como t. Por la hipótesis de tamaño sublineal basta un total de $o(n)$ bits, incluso guardando por separado el soporte de estos datos. Entre tramos distintos se recuperan todas las distancias por resta, incluyendo las marcas de P como puntos de altura cero. Dentro de un mismo tramo toda distancia es a lo sumo $3H+1$ y basta una sola lista de $O(H+1)$ bits para su unión. Junto con los u bits de P esto da $u+o(n)$ en vez de $u+K$ y contradice el ajuste.

En el segundo caso, para un conjunto de centros cualquiera, la unión de sus s y la de sus t tienen tamaños comparables dentro de un factor constante. Los intervalos por centro son $[x-h_x,x-1]$ y $[x+1,x+h_x]$ con $h_x$ la altura máxima. Si la unión de los primeros se parte en componentes consecutivas de tamaños b, todos los segundos asociados a una misma componente caben entre su primer punto y su último más $b+1$, es decir a lo sumo $2b+1$ enteros. La reflexión da la recíproca. Por tanto ambos tamaños son lineales para el conjunto completo. Se pueden elegir dos grupos de centros separados y ordenados, ambos con las dos uniones lineales. Basta partir por una mediana de los valores distintos s y retirar los centros a distancia a lo sumo $2H+2$ de la mediana, que contribuyen $O(H+1)$ valores. Elegir en el primer grupo representantes de los s y en el segundo de los t. De nuevo $u=\Omega(n)$ por el criterio de pares. Por último, toda unión s o t sobre cualquier grupo de centros consiste en $o(n)$ intervalos, pues sólo hay $o(n)$ vértices de ramificación.

## 4. Rigidez de las entradas del diámetro

Como en [dos §3.2](dos.md), U difiere en $o(n)$ posiciones de una progresión aritmética de paso entero acotado q y longitud $u+o(n)$, y F en $o(n)$ de los primeros u múltiplos positivos de q. Para recordarlo, el [lema de eliminación aritmética](https://arxiv.org/abs/0804.4847) sobre las dos copias de U y las diferencias firmadas fuera de F y su negativo (excluyendo el cero) permite quitar $o(n)$ elementos de U y añadir $o(n)$ a F para que todas las diferencias positivas queden incluidas. Se puede usar módulo $5n$ y restringir las diferencias ausentes a $[-d,d]$. Sólo para esta deducción se modifica F.

Tras trasladar el mínimo a cero y dividir por el máximo común divisor de las diferencias se obtiene una lista W de máximo b. Sus diferencias firmadas tienen tamaño a lo sumo $2|W|+o(n)$. Reducir módulo b, con imagen R. Los conjuntos W y $W-b$ están ambos en las diferencias y su unión ya tiene $2|W|-1$ elementos, cuya proyección es R. Luego $|R-R|\le |R|+o(n)$. Para cualquier diferencia, dos traslaciones de R en $R-R$ se cortan en más de la mitad del tamaño de R. Por tanto cada diferencia se puede usar desde más de la mitad de los elementos de R. Dos diferencias pueden usarse desde un mismo origen y su resta está en $R-R$. Éste es todo el grupo por normalización, así que $b=|W|+o(n)$. El paso q está acotado porque $u=\Omega(n)$ y $d\le n$. Esto prueba la forma de U y de F por las diferencias con el mínimo.

De hecho $q=1$. Separar los centros a izquierda o derecha del punto medio de la progresión. En el caso de camino vertical tomar su centro. En el caso de altura pequeña tomar una de las dos mitades con unión de tamaño lineal, tanto para s como para t. Si se está a izquierda, hay $\Omega(n)$ valores s distintos que junto a la mitad derecha de U dan las diferencias $i-s$. Si se está a derecha usar los t con la mitad izquierda. En las dos situaciones los valores escogidos forman una unión de $o(n)$ intervalos. Para $q\ge2$ una proporción positiva de ellos tiene residuo diferente del de U en su progresión y genera $\Omega(n^2)$ pares con distancias no múltiplos de q. Los $o(n)$ valores excepcionales de F absorben sólo $o(n^2)$ pares por inyectividad, contradicción.

## 5. Los dos sitios para una misma distancia

Escribir $[l,r]$ para el intervalo obtenido, con $r-l=u+o(n)$, y usar como objetivo del argumento una familia de $\Omega(n)$ valores s distintos dentro de ese intervalo, procedentes de vértices exteriores con $x\le d/2$. Se permite reflejar P antes de comenzar.

Si hay camino vertical largo, reflejar para que su centro esté en esa mitad. Entonces se puede usar **casi todo** el intervalo de s del camino vertical dentro de $[l,r]$. Para justificarlo, si $x\ge(l+r)/2$, las distancias $t-i$ del extremo superior del camino vertical y sus puntos cercanos a las primeras posiciones de U obligan a $x+H\le r+o(n)$. De lo contrario en ambos lados se tomarían subintervalos lineales con todas esas distancias mayores que $u+\Omega(n)$, violando el criterio de pares. En particular $x\le r-\Omega(n)$. Si $x<(l+r)/2$ ya se tiene esto. Usando ahora $i-s$ para las últimas posiciones i de U se deduce $x-H\ge l-o(n)$ por el mismo argumento.

Si $H=o(n)$ reflejar P para que sobre los centros $x\le d/2$ haya una unión de s lineal, posible por la comparabilidad de §3. Para cada $\alpha>0$ fijo, los centros $x<l-\alpha n$ sólo pueden aportar $o(n)$ valores s o la resta respecto a las últimas posiciones de U contradice el criterio de pares. Los centros $x>r+\alpha n$ sólo pueden aportar $o(n)$ valores t por resta respecto a las primeras posiciones de U, y por comparabilidad también $o(n)$ valores s. Los centros a distancia $\alpha n$ de los extremos aportan a lo sumo $4\alpha n+O(H+1)$ valores. Elegir $\alpha$ suficientemente pequeña conserva una unión lineal de s estrictamente interiores.

Así se obtienen $\Omega(n)$ valores s distintos en U con un testigo exterior v de $x\le d/2$, omitiendo 0 y d. Cada distancia $d-s$ está obligada tanto por la marca en s como por la marca en v, pues d ya está marcado. Todas son mayores o iguales a $d/2=u+K/2+o(n)$ por (1), luego salvo $o(n)$ están fuera de F. Las parejas son disjuntas. Esto contradice el criterio de dos fuentes y termina el segundo punto.

## 6. Cualquier número de ramas desde un centro

En una araña con n aristas conservar las ramas de longitud mayor que $\sqrt n$ y quitar las demás. Las quitadas se describen para este propósito por la unión de las profundidades marcadas y el conjunto de distancias positivas entre sus marcas, ambos con $O(\sqrt n)$ bits. Con ello se conocen todas sus interacciones con la parte conservada por las sumas, incluido el centro de ser marca. No basta aplicar directamente el primer punto a la parte conservada, pues para recuperar esas interacciones también se necesitan las profundidades marcadas en ella.

En su lugar, en cada longitud desde 1 hasta $\lfloor\sqrt n\rfloor$ guardar si aparece en cero ramas quitadas, en una o en más. Para cada longitud que aparece elegir una rama testigo, y para cada distancia entre dos marcas de las ramas quitadas elegir una o dos ramas testigo. Conservar todas las elegidas, con **todas** sus marcas, y descartar las demás. Al mantener representantes de todas las profundidades y distancias se mantiene exactamente el registro completo, incluyendo las distancias del centro en caso de estar marcado. Las etiquetas de cero, una o varias ramas no son necesarias para esta selección. Hay sólo $O(\sqrt n)$ ramas en total y el número de aristas no aumenta. Completar a n aristas alargando una rama sin añadir marcas, o incorporando una nueva rama sin marcas. Se preserva la distancia máxima entre marcas. Así se reduce al caso ya demostrado.
