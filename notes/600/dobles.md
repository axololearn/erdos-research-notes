# Aprovechar dos vértices duplicados en el primer cociente

29 de diciembre de 2026 UTC. Refinamiento de [supresión](supresion.md) con una sugerencia de la [revisión de prioridad](../review-600-16.md). Conservamos la notación y la composición sobre n posiciones de [cociente](cociente.md) y la fracción $6/11$ para las piezas ordinarias de [prioridad](prioridad.md).

**Proposición.** Para $n\ge3000$ se cumple $F_3(n)\le (23/12)F_2(n)$. Esta cota pasa a $e(n,3)/e(n,2)$. No se deduce la convergencia a uno.

Tomar $k=\lceil169n/10000\rceil$ y $p=k/n$. Se tiene $0.0169\le p\le0.01725$, $k\ge51$. Primero elegir uniformemente k vértices de multiplicidad cero y después k de multiplicidad dos entre los restantes, también uniformemente. Las conclusiones siguientes son por pieza, sin exigir independencia entre piezas.

## Piezas ordinarias con pocas aristas de dos testigos

Poner $b=|V(H)|$, $m=m_H$, $x=e(H)/m$ para una componente auxiliar H de pieza ordinaria. Como $m=3b-e(H)$, la fracción x corresponde a las aristas con dos testigos. Si $x<9/20$, por conexión
$$
               (m-1)/2\le b<(29/60)m,
$$
así que $m<30$. Por integridad se pueden extraer al menos $\lceil2m/11\rceil$ triángulos con la propiedad de un testigo único. Esto da al menos $5m/9$ aristas salvo si m es 11 o 22. En efecto, si m no es múltiplo de once se obtiene al menos $3(2m+1)/11\ge5m/9$ para $m\le27$. Para m igual a 28 o 29 caben seis triángulos por la misma cota redondeada. Con $m=22$ las desigualdades de b no admiten entero. Con $m=11$ se tiene $b=5$ y H es un árbol de cuatro aristas con grado máximo tres. En un camino de cinco tomar las tres posiciones impares. En el otro árbol, una estrella de tres ramas con una de las aristas subdividida, tomar las tres hojas. El centro tiene sólo dos vecinos elegidos. Así en todos los casos se extraen al menos $5m/9$ aristas. Aun perdiendo todos los triángulos con alguna multiplicidad cero queda en esperanza la fracción al menos $(5/9)(1-3p)>12/23$.

## Las demás piezas ordinarias

Para $x\ge9/20$ hacer primero la supresión de las multiplicidades cero y la extracción de la nota anterior. La fracción esperada hasta aquí es al menos
$$
                        (6/11)(1-(51/20)p).
$$
Fijar las elecciones de esta extracción en función sólo de los ceros. Condicionalmente, cada triángulo extraído tiene probabilidad
$$
 \frac{k(k-1)}{h(h-1)}
 \left(3-2\frac{k-2}{h-2}\right)\ge 2.8 p^2,
 \qquad h=n-k,
$$
de tener al menos dos multiplicidades dobles. La fórmula se obtiene sumando los tres pares y restando dos veces la triple coincidencia. Para la cota usar $k\ge51$, $h\le n$ y $k/h<0.018$. En ese caso se colocan dos triángulos en lugar de uno. Basta emparejar las dos posiciones de una de las fibras duplicadas con las de otra y tomar para ambas parejas la misma posición de la tercera fibra. Las aristas usadas sólo se proyectan a aristas de los triángulos extraídos. Al estar cada arista extraída en un único triángulo, la proyección de cualquier triángulo observado determina ese mismo triángulo y se comprueba dentro de sus tres fibras. Queda así en esperanza la fracción al menos
$$
                (6/11)(1-(51/20)0.01725)(1+2.8(0.0169)^2)>12/23.
$$

## Las dos excepciones

Para $K_4$ sigue valiendo la cota $1/2+2p-13p^2>12/23$ de la primera composición, usando $6+6n/(n-1)<13$.

En el octaedro llamar D al número de multiplicidades dos y Z al de ceros en sus seis vértices. Si no hay ceros se obtienen al menos $2+\min(D,2)$ triángulos. El único punto nuevo es cuando hay dos o más dobles. Si hay dos en la misma parte se cuenta con una parte de cuatro posiciones y se asigna una de ellas a cada uno de los cuatro pares entre las otras dos partes. Si los dos están en partes distintas, basta usar tamaños 3,3,2. Con una posición de la tercera parte tomar las parejas $(1,1),(2,2)$ entre las otras y con la segunda tomar $(1,3),(3,2)$. Ambos emparejamientos son inducidos en su unión, luego no hay más triángulos.

Con un cero se conservan dos triángulos. Con dos ceros en partes distintas queda al menos uno. Por tanto la pérdida respecto de dos está acotada por $\binom Z2$ más el número de pares de ceros en una misma parte. Esto cubre incluso tres o más ceros y su esperanza es a lo sumo $18p^2$. La ganancia garantizada si no hay ceros satisface
$$
       {\bf1}_{Z=0}\min(D,2)\ge D-DZ-\binom D3 .
$$
Su esperanza es al menos $6p-30p^2 n/(n-1)-20p^3$, usando muestreo sin reemplazo. Así la fracción esperada de aristas, igual al número esperado de triángulos obtenidos dividido entre cuatro, es al menos
$$
           1/2+(3/2)p-12.01p^2-5p^3>12/23 .
$$
La expresión crece en todo el intervalo utilizado y excede $12/23$ en $p=0.0169$. Sumar las cotas y tomar una realización al menos tan buena como la media prueba la proposición. $\square$
