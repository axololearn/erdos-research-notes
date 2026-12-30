# Longitudes impares representadas por cuerdas en un ciclo hamiltoniano

30 de diciembre de 2026 UTC. Segunda vuelta. [Antecedentes](frontera.md). El problema 84 pide que el cociente del número total de espectros por $2^{n/2}$ tienda a infinito. Aquí se estudia si se puede ganar manteniendo una proporción positiva de los códigos por impares y dejando elegir la posición de un hueco par.

## 1. El resultado

Sea $n=2m+1$ y C un ciclo sobre los n vértices. Llamar Y a un subconjunto de $\{1,\ldots,m-1\}$. Diremos que un grafo sobre C **realiza Y directamente** si:

* sus longitudes impares menores que n son exactamente $2i+1$ con $i\in Y$,
* para cada uno de esos i hay una cuerda que, junto con un arco de C de longitud $2i$, da esa longitud impar.

C siempre está contenido en el grafo. Cada Y se puede realizar así, usando cuerdas desde un mismo punto a las posiciones $2i$ desde ese punto. En efecto, dos cuerdas sólo añaden diferencias pares más dos.

**Teorema.** Hay constantes absolutas $c,K>0$ tales que, para $1\le d<m$ y Y uniforme, se cumple
\[
 \Pr(\text{alguna realización directa de Y evita }2d+2)
                \le K\exp(-c(m-d)).                               \tag{1}
\]
El grafo puede depender de Y y de d.

En particular, fuera de $O(e^{-cs}2^{m-1})$ códigos Y, **todas** sus realizaciones directas tienen todas las longitudes pares de 4 a $n+1-2s$, para $s\ge1$ entero. Basta sumar en $r=m-d\ge s$. El número medio de posiciones que pueden quedar vacías está acotado. Si $M(Y)$ cuenta los espectros distintos de las realizaciones directas, la media de $M(Y)^\eta$ está acotada uniformemente en m para cierta $\eta>0$. En efecto, si el mayor r que admite hueco es R, o 0 cuando no hay ninguno, $M(Y)\le2^R$ y $\Pr(R\ge s)=O(e^{-cs})$. Elegir $\eta\log 2<c$.

Esto no acota la media de $M(Y)$ ni estudia los grafos en que algunas longitudes impares sólo surgen al usar varias cuerdas. Ni siquiera en la clase directa queda resuelta la divergencia.

## 2. Propiedades de una lista aleatoria a escala r

Tomar $r=m-d$ suficientemente grande. Usamos $o(r)$ en el sentido siguiente. Para cada tolerancia fija $\epsilon>0$ exigida después, la propiedad vale con error a lo sumo $\epsilon r$, salvo probabilidad $O_\epsilon(e^{-c_\epsilon r})$. Sólo se usarán un número finito de tolerancias absolutas en orden sucesivo. Análogamente para $o(r^2)$.

Poner $W=[-4r,4r]\cup[m-4r,m+4r]$ en los enteros y $Y^*=Y\cup\{m\}$. Para todo $\epsilon>0$ hay un entero L fijo con esta propiedad, salvo probabilidad exponencialmente pequeña en r.

* Para $L$ traslaciones distintas $s_1,\ldots,s_L$ en $W-W$ hay menos de $\epsilon r$ índices $j\in W$ con $j+s_u\in Y^*$ simultáneamente para todo u. Lo mismo vale con $-j$ en lugar de j, usando desplazamientos de $W+W$.

Para una lista de desplazamientos dada, si hubiera $\epsilon r$ aciertos, descartando hasta L debidos al valor m y eligiendo ávidamente, quedarían al menos $\lfloor\epsilon r/(2L^2)\rfloor$ aciertos con todas sus posiciones de prueba distintas. En cada paso chocan a lo sumo $L^2$ índices, incluido el elegido. Para t igual a ese piso la probabilidad es a lo sumo $\binom{|W|}{t}2^{-Lt}$. Es exponencialmente pequeña al fijar L suficientemente grande, aun multiplicando por el polinomio de opciones de traslaciones. En particular no existen dos conjuntos de índices de tamaño $\epsilon r$ en W con **todas** las cantidades $h-i-j$ en $Y^*\cap W$, para ninguna constante entera h. Bastan L índices distintos i del primero, pues $h-i$ pertenece entonces a $W+W$.

También usaremos que una lista de $\Omega(r)$ condiciones, cada una sobre un número constante de bits distintos y satisfecha con probabilidad constante positiva, tiene $\Omega(r)$ aciertos con la misma salvedad si las condiciones tienen dependencia de grado acotado por solapamiento de bits. Basta extraer ávidamente una sublista lineal disjunta y aplicar la cola binomial.

## 3. Rectángulos de cuerdas

Escoger una sola cuerda por cada $i\in Y$ y llamarla por su índice. Su arco es siempre el de longitud $2i$. Dos arcos son disjuntos si no comparten aristas. Pueden compartir extremos. Dos arcos se cruzan propiamente si, en alguna orientación, sus extremos son $a<b<a'<b'<a+n$, con arcos $[a,a']$ y $[b,b']$. En lo que sigue, los dos tamaños de arcos comparados suman menos que n.

### 3.1. Prohibición de un rectángulo cruzado

No hay dos familias de $\epsilon r$ índices distintos cada una que en coordenadas comunes de un tramo de C tengan
\[
             a_i<b_j<a'_i<b'_j\qquad\text{para todo i y j},        \tag{2}
\]
con $a'_i-a_i=2i,\ b'_j-b_j=2j$. En esta afirmación los índices i son menores que r, los j están en W y todos los j distan a lo sumo r de 0 o de m. Es otra vez una afirmación fuera de una excepción de probabilidad exponencialmente pequeña, **simultánea para todas las elecciones de las cuerdas**.

En efecto, si dos extremos derechos de la primera familia son distintos, se puede modificar el arco de cada j entre esos dos extremos. Ir por una cuerda, el tramo entre los dos extremos izquierdos y la otra cuerda. El desvío es exterior al arco de j salvo sus dos extremos y cambia la longitud en
\[
              2+|a_i-a_k|-|a'_i-a'_k|.                            \tag{3}
\]
Si las izquierdas coinciden se usa tramo de longitud cero. El cambio es par y la nueva longitud impar pertenece al espectro, usando la cuerda de j para cerrar.

Si hay suficientemente muchos extremos derechos distintos, tomar uno por extremo y ordenar por los derechos crecientes. Por el teorema de la subsucesión monótona se obtiene una lista tan larga como se quiera, de longitud constante, con izquierdas no decrecientes o estrictamente decrecientes.

* Con izquierdas no decrecientes y primer índice i fijo, el cambio (3) es $2+2i-2k$ y da L cambios distintos.
* Con izquierdas decrecientes el cambio es $2+(a_i+a'_i)-(a_k+a'_k)$ para i antes de k. Si hay al menos $L+1$ sumas distintas usar la primera y las otras L. En caso contrario tomar $2L$ índices con la misma suma. Usar las parejas consecutivas disjuntas en orden. Los tramos sustituidos son disjuntos y los nuevos también lo son por el orden inverso de las izquierdas. Usando desde una hasta L parejas se obtienen los cambios $2,4,\ldots,2L$.

En ambos casos las mitades de los cambios producen L traslaciones fijas de todos los j a $Y^*\cap W$. Para comprobar el rango en (3), los arcos de la primera familia contienen un punto común, así que cada distancia entre extremos del mismo lado es menor que $2r$. Esto contradice §2. En consecuencia el número de derechos distintos está acotado por una constante dependiente de $\epsilon$.

Para aplicar el mismo razonamiento a los izquierdos $b_j$ de la segunda familia, invertir el sentido del tramo e intercambiar las familias. Si j es grande, hay que controlar el rango de (3) de otra forma. Los $b_j$ están todos dentro de un arco de la primera familia, de longitud menor que $2r$. Si todos los j distan a lo sumo r del **mismo** extremo, los $b'_j=b_j+2j$ distan entre sí menos de $4r$. Esto basta para que los índices i tras los cambios sigan en W. Se puede imponer esa alternativa desde el comienzo quedándose con la mitad de los j y usando la tolerancia correspondiente en §2. Las longitudes variables también aquí son distintas. Así quedan acotados los dos números de extremos interiores distintos.

Por tanto hay sublistas de tamaños lineales con $a'_i$ constante y $b_j$ constante. Poner $p=a'_i-b_j$. Usando ambas cuerdas y el tramo de longitud p con el que va de $b'_j$ hasta $a_i$ por fuera, se obtiene un ciclo impar de longitud
\[
                        n+2-2i-2j+2p.
\]
Su índice $m+1-i-j+p$ pertenece a W pues $0<p<2i$. Esto contradice la última prohibición de §2 con una tolerancia menor. Se usaron dos tolerancias sucesivas y constantes, no una elección dependiente de r.

### 3.2. Pocas parejas entre dos grupos de arcos cortos

Entre dos listas de índices de 1 a $r/3$, la cantidad de parejas de arcos disjuntos o cruzados propiamente es $o(r^2)$. Basta probarlo para listas disjuntas de índices. Si se solapan, repartir aleatoriamente los índices comunes entre ambas, conservando en esperanza al menos un cuarto de las parejas de índices distintos.

Si hay $\gamma r^2$ parejas de uno de los tipos, cortar C por una arista de modo que queden simultáneamente sin cortar ambos arcos de al menos $\gamma r^2/3$ parejas. En efecto su unión mide a lo sumo $4r/3$ y $n>2r$. Separar las dos orientaciones posibles del orden en la línea. De quedar una cantidad cuadrática de parejas, se puede extraer un rectángulo de tamaños lineales con todas las comparaciones requeridas. Para verlo, cada desigualdad entre un extremo de cada lista es del tipo $x<y$ o $x\le y$. Ordenar las dos listas de esos extremos, desempatando para que el orden estricto de los rangos represente la desigualdad pedida. Descartar las parejas cuyas posiciones disten menos de $\rho r$ en alguno de estos órdenes. Son $O(\rho r^2)$, por lo que aún quedan cuadráticamente muchas al fijar $\rho$ pequeño respecto de $\gamma$. Tomar un corte aleatorio independiente de los rangos para cada desigualdad. Cada pareja restante tiene probabilidad acotada inferiormente de quedar separada correctamente en todas. Una elección conserva cuadráticamente muchas parejas. Los dos conjuntos de índices que cumplen su lado de todos los cortes forman el rectángulo buscado.

El cruce quedó excluido en §3.1. En el caso disjunto sustituir ambos arcos por las cuerdas en C. El índice impar resultante es $m+1-i-j\in W$, lo que excluye también este rectángulo por §2.

## 4. Las parejas necesarias para evitar una longitud

Tomar
\[
                     r/100\le i\le r/90,\qquad j=d+i .
\]
Con la salvedad de probabilidad de §2 hay al menos $\gamma r$ índices i tales que
\[
                  i,j\in Y,\qquad r+1-2i\notin Y.                  \tag{4}
\]
Aquí $\gamma>0$ es una constante absoluta. Basta descartar el posible i con $j=r+1-2i$. Cada bit aparece en a lo sumo tres pruebas.

En una realización que evita $2d+2$, para cada una de estas parejas los arcos tienen que cruzarse propiamente. Si son disjuntos se obtiene $m+1-i-j=r+1-2i$ como antes. Si son anidados, los dos tramos de diferencia entre ellos y las dos cuerdas dan longitud $2(j-i)+2$, incluso con un extremo común. Los arcos suman menos que n, por lo que la clasificación es exhaustiva.

### 4.1. Caso $d\ge r/8$

Las longitudes de los arcos de índice j y de sus complementarios superan ambas $r/5$. Por tanto si un extremo del j está estrictamente dentro de un arco i, ya hay un cruce propio. Entre las parejas de (4) fijar una orientación de C en la que al menos la mitad tengan el comienzo del j interior al i.

Una cantidad lineal de estos arcos de índice i tienen sus comienzos en un intervalo de longitud $r/8$. En efecto, si ningún intervalo así contuviera $t=\lfloor\gamma r/10\rfloor$ comienzos, tomar t consecutivos en el orden circular. Salvo menos de t comienzos a cada lado, todos los demás darían arcos disjuntos de los escogidos, ya que miden menos de $r/8$. Esto contradice §3.2 para tolerancia pequeña fija. Retener por subdivisión una cantidad lineal de comienzos en un tramo de longitud $r/1000$.

Escribir los arcos retenidos como $[a_i,a'_i]$ y el comienzo de su pareja como $b_i\in(a_i,a'_i)$. Si para al menos la mitad $b_i$ cae en la primera mitad del arco, ordenar esos índices por $a_i$. Tomar los arcos i del primer tercio y los arcos emparejados con los del último tercio. Cada comienzo de los primeros queda estrictamente antes de todos los $b_i$ elegidos, y éstos antes de los finales de todos los primeros, pues $1/1000+1/90<2/100$. Si predomina la segunda mitad, ordenar por $a'_i$, tomar los arcos i del último tercio y los emparejados con los del primero. Ahora todos los $b_i$ elegidos están después de todos los comienzos de los i porque $1/100>1/1000$. Los empates de orden no afectan a las desigualdades estrictas.

Se tiene (2) sobre un tramo común, pues cada arco emparejado mide más que $r/5$ y deja por fuera más de $r/5$. Sus índices distan de m menos que r. Esto contradice §3.1.

### 4.2. Caso $d<r/8$

Los dos índices de (4) son menores que $r/6$. Compararlos con los índices $h\in Y$ de $r/4\le h\le r/3$. Por §3.2 salvo $o(r^2)$ parejas, el arco de h contiene al arco menor. Por promedio y (4) hay **una** pareja cruzada i,j tal que, salvo $o(r)$ de esos h, el arco de h contiene los dos. Para ello se usa que cada índice menor participa a lo sumo en dos parejas i,j.

Orientar los dos arcos cruzados como $[a,a']$ de índice i y $[b,b']$ de índice j con $a<b<a'<b'$. Su unión es un tramo. En todo arco mayor que la contiene, reemplazar $[a,b']$ por la cuerda de i, la vuelta por $[b,a']$ y la cuerda de j. Cerrar con la cuerda de h. El tramo nuevo mide $2+a'-b$ en vez de $b'-a$, por lo que
\[
                    h-z\in Y,\qquad z=b-a+d-1 .
\]
Se tiene $1\le z<r/6$, de modo que el índice es positivo. Para cada entero z en ese rango, con la salvedad de §2 hay linealmente muchos h en la banda indicada con $h\in Y$ y $h-z\notin Y$. La constante es uniforme en z pues cada bit participa a lo sumo dos veces para z fijo, y hay menos de r valores para la unión de excepciones. Esto contradice el promedio anterior fijando la tolerancia suficientemente pequeña.

Los dos casos prueban (1), ampliando K para los valores pequeños de r.

## 5. Controles finitos

Para estudiar si **un** hueco es posible en realizaciones directas basta conservar una cuerda elegida por cada índice i de Y y suprimir las demás. Se mantienen todas las longitudes impares de Y y sigue faltando la longitud par estudiada. [directas.cpp](../../experiments/84/directas.cpp) recorre esas elecciones, fijando por rotación el comienzo de la primera cuerda a cero, y enumera los ciclos por caminos sin vértices repetidos que vuelven a su mínimo. No divide por reflexión. La lista final cuenta los códigos Y que admiten algún hueco en $2d+2$ para cada d creciente. La columna «extra» cuenta los Y que admiten algún hueco que no ofrece su abanico de §1.

|n|elecciones|realizan Y|códigos|extra|por d|
|---:|---:|---:|---:|---:|---|
|5|2|2|2|0|1|
|7|10|10|4|0|2, 2|
|9|112|106|8|2|4, 4, 4|
|11|1886|1598|16|5|7, 8, 7, 8|
|13|41372|32450|32|17|14, 15, 13, 15, 16|
|15|1118482|821058|64|42|28, 27, 31, 25, 29, 32|

La suma de elecciones, incluido el ciclo sin cuerdas, es $1+((n+1)^{m-1}-1)/n$. Ya en nueve vértices una elección flexible de cuerdas puede mejorar sobre el abanico como mecanismo para evitar una longitud par. Estas muestras no prueban el comportamiento asintótico. La reducción por borrado no permite contar todas las fibras $M(Y)$.

[Revisión de las estimaciones](../review-84-cuerdas.md) y [segunda lectura de las parejas](../review-84-pares.md). Ambas se refieren a §§1–4.
