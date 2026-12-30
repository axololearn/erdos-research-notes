# Dos vías con un emparejamiento de desfases ajustados

30 de diciembre de 2026 UTC. [Antecedentes](frontera-bloques.md). Estudiamos una de las obstrucciones del último párrafo de [vías](vias.md). No se supone periodicidad ni relación de conjugación entre permutaciones.

## 1. Resultado

Para una permutación $\pi$ de $[n]$ tomar los caminos $a_1\ldots a_n$ y $b_1\ldots b_n$ y los n peldaños $a_i b_{\pi(i)}$. Si estos grafos evitan los ciclos simples de longitud potencia de dos en una sucesión $n\to\infty$, entonces
$$
                  \frac1n\sum_i |\pi(i)-i|\longrightarrow\infty .
$$
De hecho no puede haber una subsucesión con las distribuciones empíricas de $\pi(i)-i$ **tensas**, es decir, en la que para cada $\epsilon>0$ exista D fijo con a lo sumo $\epsilon n$ índices de desfase absoluto mayor que D. Esto implica lo anterior por Markov. El resultado también se aplica a caminos que sean subgrafos de un grafo más grande.

## 2. Una inversión frecuente

Una inversión $i<j$, $\pi(i)>\pi(j)$, tiene exceso
$$
                     e=(j-i)+(\pi(i)-\pi(j))-2 .
$$
Es positivo por la prohibición de cuadrados. Su efecto entre dos cierres lejanos es ahorrar e unidades. En vez de seguir en las dos vías desde la izquierda hasta la derecha, cruzar por los dos peldaños e intercambiar las vías. Se quitan dos segmentos de longitudes $j-i,\pi(i)-\pi(j)$ y se agregan dos aristas. El resultado son dos caminos disjuntos y el intercambio de salidas no afecta a la concatenación con otros cambios.

Si se repite con densidad positiva una inversión de **tipo fijo**, esto es, con $j-i,\pi(i)-i,\pi(j)-j$ fijos, entonces
$$
                              4\mid e.                              \tag{1}
$$
Supongamos lo contrario. Poner $g=\gcd(e,2)$, de modo que $e/g$ es impar. Hay un entero h positivo fijo con
$$
                            2^{1+th}\equiv 2\pmod e
$$
para todo t entero no negativo, por el orden multiplicativo de dos módulo la parte impar de e (tomar h uno si esta parte es uno). Retener linealmente muchas apariciones separadas para que, en ambas vías, los pares de contactos de cada una queden estrictamente antes de los de la siguiente. Retener además sólo un residuo de i módulo e. Esto es posible con densidad $\beta>0$ ya que los desfases y tamaños son fijos.

Usar la observación de [vías §3](vias.md) sobre conjuntos densos de enteros. Fijar $B>1000(e+1)2^h/\beta$. En un intervalo de longitud Bm con m arbitrariamente grande, cada celda de longitud m contiene al menos $\beta m/4$ inicios de las apariciones retenidas. Elegir $p=2^{1+th}$ entre $Bm/2^h$ y Bm (inclusive). Tomar una aparición de inicio i en la celda cero y otra de inicio u en la de índice $j=\lfloor p/(2m)\rfloor+2$. Cerrar las vías con los primeros peldaños de ambas. Como tienen idéntico desfase, resulta longitud
$$
                     2(u-i)+2\equiv2\equiv p\pmod e.
$$
Es mayor que p y a lo sumo $p+6m+2$. Hay al menos $(j-1)\beta m/4$ inversiones intermedias utilizables, más de $6m+2$. Ahorrar e en tantas como se requieran da el ciclo prohibido. Queda probada (1).

## 3. Una permutación estacionaria

Suponer ahora una sucesión con desfases tensos. Elegir una posición uniforme I en cada $[n]$. Registrar para todo $j\in\mathbb Z$ el desfase directo e inverso en $I+j$, poniendo cero fuera de rango. Ambas marginales son tensas en cada posición porque las distribuciones de los dos valores absolutos coinciden al recorrer $[n]$. Por extracción diagonal las probabilidades de cada patrón exacto finito convergen en una subsucesión. La tensión en cualquier ventana finita, por suma de colas marginales, garantiza masa total uno y compatibilidad al restringir. Tomar el proceso límite bilateral por extensión de Kolmogórov. Es estacionario, pues trasladar I en una cantidad fija altera la ley en variación total a lo sumo en esa cantidad absoluta sobre n.

Casi seguramente los dos procesos codifican una permutación $\sigma:\mathbb Z\to\mathbb Z$ y su inversa por suma del desfase a la posición. Cada fallo de inversión con desfases concretos sería un patrón finito de probabilidad límite cero, y hay sólo una cantidad numerable de ellos. Igualmente no puede haber un ciclo de longitud prohibida en la escalera infinita, pues sólo usa un patrón finito y los bordes de $[n]$ no intervienen con probabilidad límite positiva. Por §2 toda inversión de $\sigma$ satisface (1) casi seguramente, y lo mismo para su inversa.

## 4. Alternancia

No hay terna decreciente. En efecto, las sumas de las dos separaciones para sus inversiones consecutivas son ambas dos módulo cuatro, mientras que su suma, que corresponde a los extremos, tendría que ser también dos módulo cuatro.

Llamar U a una posición que inicia alguna inversión, L a una que termina alguna y S a las demás. U y L son disjuntas. Los valores en U son estrictamente crecientes, lo mismo en L. Para la inversa, las imágenes de L son sus U y las imágenes de U son sus L.

Sean $i,i+1$ dos U consecutivas. Su separación de imágenes es uno módulo cuatro. En efecto tienen una misma posición posterior con imagen menor que ambas, y se sustraen las dos condiciones (1). La separación de imágenes no es uno por la prohibición de cuadrados, luego es al menos cinco. Todas las posiciones entre esas imágenes son U de la inversa. Ninguna puede ser imagen de otra U por monotonía, ni de una S por tener que respetar todas las comparaciones. Se obtienen al menos tres pares U consecutivos de la inversa, internos al hueco. Estos pares no pueden provenir de dos huecos diferentes.

Por estacionariedad, si A es la probabilidad de que 0 y 1 sean U y B la probabilidad correspondiente a la inversa, se tiene $3A\le B$. En detalle, desde el inicio de cada pareja enviar una unidad a los inicios de las tres primeras parejas del hueco correspondiente. El envío conmuta con trasladar a la vez origen e imagen. La esperanza del total enviado por cero coincide con la del recibido al sumar en todos los desplazamientos por estacionariedad, y un receptor recibe a lo sumo uno. Aplicando el mismo argumento a la inversa, $3B\le A$. Así no hay dos U consecutivas en ninguna dirección casi seguramente.

Entre dos S sólo puede haber posiciones del intervalo de valores que ellas delimitan. Las S respetan el orden y todas las inversiones de las posiciones interiores ocurren en el propio intervalo. Tomar dos S consecutivas en el conjunto de las S, si existen. Si no hay nada en medio se produce un cuadrado. Si hay r posiciones interiores, la última no puede ser U, y en el intervalo de imagen la última tampoco puede ser U de la inversa. Como no hay dos U sucesivas, cada intervalo tiene a lo sumo $\lfloor r/2\rfloor$ posiciones U en su dirección. Sus dos cuentas suman r, de modo que r es par y ambas listas alternan empezando en U. La primera pareja se intercambia entonces por monotonía de ambas sublistas, dando un cuadrado. Así hay a lo sumo una S, luego no hay ninguna casi seguramente por estacionariedad.

La densidad en probabilidad de U en cada dirección es a lo sumo medio. Las dos probabilidades suman uno por enviar ahora una unidad de cada L a su imagen. Por tanto ambas son medio. Dos L consecutivas tienen probabilidad cero, pues dos U consecutivas son imposibles y el número esperado de U entre dos vecinos es uno. Resulta alternancia estricta en ambas direcciones.

## 5. Dos traslaciones

Tras reindexar las dos vías por traslaciones enteras, las U son los pares y las L son los impares, con $\sigma(i)=i$ para i impar y $\sigma(i)=i+D$ para i par. En efecto cada progresión de paso dos se aplica sobre otra por una biyección creciente, luego por traslación. D es par y positivo porque las U inician inversiones. Si $D=2$ aparece un cuadrado. Para $D\ge4$ el circuito
$$
   a_0\longrightarrow a_{-6}\; b_{D-6}\longrightarrow b_{D-3}\;
   a_{D-3}\longrightarrow a_{D-1}\; b_{D-1}\longrightarrow b_D\; a_0
$$
usa las cuatro flechas para tramos de longitudes 6,3,2,1 y cuatro cambios de vía de longitud uno cada uno. Es simple porque los dos tramos de cada vía son disjuntos. Se obtiene un ciclo de dieciséis, contradicción final.
