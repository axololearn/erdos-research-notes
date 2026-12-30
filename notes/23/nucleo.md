# Un conjunto grande que se envía al pentágono

29 de diciembre de 2026 UTC. [Problema 23 y antecedentes](frontera.md). Doy un criterio escrito independiente de certificados de banderas. Las masas de vértice son no negativas de suma uno, cada arista recibe la masa producto, $p$ es el doble de la masa de aristas y $\beta$ la mínima masa monocromática en dos colores. En el caso uniforme $\beta=D_2/N^2$.

## 1. Criterio

Sea G simple sin triángulos. Supongamos que, al prescindir de vértices de masa total a lo sumo $z=.0636$, queda un grafo que admite homomorfismo a $C_5$. Si $p\le.3197$, entonces $\beta\le 1/25$. Con la [cota superior de densidad de Balogh, Clemen y Lidický](frontera.md) se deduce el resultado para cualquier p bajo la misma hipótesis del conjunto.

Más generalmente sean $0\le z\le1$, $r=1-z$ y $L>0$ tales que
$$
 L\ge\max\{3r/5,r/2+2z,4z\},\quad
 p/2+zL\le1/5,\quad
 (r^2-L^2)/4+2zL\le1/5.                                      \tag{1}
$$
Basta quitar masa a lo sumo z. Para las constantes anunciadas sirve $L=.6312$ y los lados izquierdos de las últimas condiciones están acotados por $.19999432$ y $.19989652$. También sirven $p\le.25$, $z=.095$ y $L=.789$.

Se puede suponer la masa retirada exactamente z. Si hace falta se prescinde de más puntos y se divide un último punto en dos gemelos de iguales vecindades, pudiendo asignarles masas distintas. Todo corte de los gemelos da por elección independiente según sus proporciones un corte en el grafo original de coste no mayor, en esperanza.

## 2. Pérdida individual y concentración en una arista

Escribir $V_i$, $i\in\mathbb Z/5$, para las cinco fibras del homomorfismo. Sus aristas posibles son entre fibras consecutivas. La masa de sus aristas reales es A contando cada una una vez. El conjunto retirado es X, de masa z. Para $x\in X$, sea $n_i$ la masa de vecinos en $V_i$ y $q_i$ la de no vecinos allí. Poner
$$
 d=\sum_i n_i,\quad S_i=n_{i-1}+n_{i+1},\quad
 b=\sum_i\min(S_i,d-S_i)-d=d-\sum_i(2S_i-d)_+ .
$$
Estas cantidades dependen de x y $b\le d$. Como los vecinos de x son independientes,
$$
 A\le\sum_i q_i q_{i+1}+\sum_i q_i S_i.                             \tag{2}
$$
Escribir $u=r-d=\sum_i q_i$. El máximo del lado derecho de (2) para $q_i\ge0$ de suma u se alcanza en dos clases consecutivas, permitiendo una masa cero. En efecto si hay dos posiciones no adyacentes con masa positiva, al redistribuir su suma la función es afín y se puede anular una de las dos sin pérdida. El soporte final es una clique de $C_5$.

Si $v\ge u-v$ son esas masas en posiciones adyacentes i y j, entonces $S_i+S_j\le d$ porque los índices sumados son disjuntos. Además $S_i\le d-b/2$ por la fórmula con partes positivas. Por tanto
$$
 A\le v(u-v)+(u-v)d+(2v-u)(d-b/2)
 \le \frac{r^2-2db+b^2}4.
$$
La última holgura es $(v-(r-b)/2)^2$. Se tiene $A\le r^2/4$ por el mismo argumento de concentración sin término lineal, aplicado a las masas de las fibras. Con $D=\sqrt{r^2-4A}$, para cada x se obtiene
$$
 b\le D,\qquad D\ge3r/5\ \Longrightarrow\ d+b\le2D.              \tag{3}
$$
La primera desigualdad es trivial si $b\le0$ y si no se usa $D^2\ge b(2d-b)\ge b^2$. Para la segunda basta el caso $d>D$. Entonces $d-b\ge\sqrt{d^2-D^2}\ge2(d-D)$ pues $3d\le3r\le5D$.

## 3. Los cinco cortes y las aristas restantes

Considerar los cinco cortes del pentágono cuyas clases minoritarias son $V_{i-1}\cup V_{i+1}$, de dos posiciones cada una, con independencia de su masa. Cada par consecutivo queda monocromático una vez. Para cada corte poner a cada $x\in X$ en el lado de menor conflicto con las cinco fibras. Cargando por entero la masa B de aristas internas de X, la suma de los costes y la identidad $p/2=A+\int_X d+B$ dan
$$
 5\beta\le A+\int_X(d+b)+5B=p/2+\int_X b+4B.                   \tag{4}
$$

Para una arista $xy$ en X, las vecindades en las fibras son disjuntas, luego $b_x+b_y\le d_x+d_y\le r$. Usaremos la siguiente observación. Si $g_x\le W$ en X y $g_x+g_y\le2W-\lambda z$ en cada arista de X con $\lambda\ge0$, entonces
$$
 \int_X g+\lambda B\le zW.                                     \tag{5}
$$
En efecto, al sumar $(W-g_x)+(W-g_y)$ con la masa producto de cada arista, se obtiene al menos $\lambda z B$ y a lo sumo $z\int_X(W-g)$, pues todo grado interno es a lo sumo z. Si $z=0$ es inmediato.

* Si $D\le L$, aplicar (5) a $g=b$, $W=L$, $\lambda=4$, pues $r\le2L-4z$. Por (4) se paga a lo sumo $p/2+zL\le1/5$ por los cinco cortes.
* Si $D>L$, aplicar (5) a $g=d+b$, $W=2D$, $\lambda=5$, usando (3) y $g_x+g_y\le2r\le4D-5z$. Los cinco costes se acotan por $A+2zD=(r^2-D^2)/4+2zD$. Esta expresión decrece desde $D=L$ porque $L\ge4z$. Se concluye por (1).

## 4. Raíces de cinco vértices

Si un pentágono $v_0,\ldots,v_4$ cumple
$$
\sum_i \operatorname{masa}(N(v_{i-1})\cap N(v_{i+1}))\ge 1-z,
$$
sirve la unión de las cinco intersecciones. Los vecinos en el pentágono de cada punto son independientes y por tanto a lo sumo dos. Las cinco intersecciones son disjuntas y las correspondientes a etiquetas iguales o de distancia dos comparten un vecino de referencia, por lo que no hay aristas de esos tipos. Así queda un criterio en términos de cuántos puntos pueden reemplazar a un vértice del pentágono sin tocar los otros cuatro.

## 5. Distinción de hipótesis

Hay ejemplos conexos de número cromático arbitrariamente grande en la banda intermedia, sin que baste quitar el 1% de los puntos para enviarlos a $C_5$. Es una ilustración de alcance, sin pretensión de dificultad de los ejemplos.

Aplicar al pentágono dos o más veces la construcción de Mycielski. Conservar el grafo inicial, añadir un gemelo de cada vértice unido a todos los vecinos originales de éste, sin aristas entre gemelos, y un nuevo punto unido exactamente a los gemelos. Esto preserva conexión y ausencia de triángulos. El número cromático aumenta en uno. En efecto una coloración de los originales se prolonga duplicando los colores en los gemelos y usando un color nuevo en el último punto. Recíprocamente, de cualquier coloración del grafo construido se obtiene otra de los originales evitando el color del último punto. Basta cambiar cada original de ese color al de su gemelo, pues los originales que cambian no son adyacentes.

En unidades de $1/10000$ asignar las masas $3500,600,3400,600,1270$ a los cinco puntos originales en orden, 101 a cada uno de los seis añadidos en el primer paso, y repartir las 24 unidades restantes en proporciones racionales positivas entre todos los añadidos posteriores. Queda masa $.937$ en el pentágono. La masa de aristas interna en los primeros once vértices es
$$
 (11387000+2\cdot101\cdot9370+5\cdot101^2)/10^8,
$$
y el resto aporta a lo sumo $.0024$. Así $.2486<p<.3197$. Ampliar con un denominador común da grafos usuales, y si se desea se amplían otra vez por cinco para el formato del catálogo. Eliminar un 1% de los vértices deja algún representante en cada una de las once primeras fibras y por tanto un subgrafo de cromático cuatro. Como $C_5$ es tricoloreable, no cabe allí un homomorfismo. La condición de esta nota sí se cumple.
