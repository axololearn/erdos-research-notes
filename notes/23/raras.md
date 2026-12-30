# Clasificación con excepciones en el codegrado

30 de diciembre de 2026 UTC. [Antecedentes](frontera-sdp.md). Sea G finito simple sin triángulos con masas positivas w de suma uno. Escribir $[x,y]=N(x)\cap N(y)$ y $d_x=w(N(x))$. Sea
$$
 a=2/17,\qquad 0<\delta\le1/100,\qquad c=a+\delta .
$$
Llamamos **malos** a los pares ordenados de vértices distintos no adyacentes con $w([x,y])\le c$. Denotar por D la suma de $w_xw_y$ sobre estos pares. Definir
$$
 m=2^{24},\qquad \eta=\delta/(2m).
$$

**Teorema.** Supongamos $D\le 2^{-26}\delta^2=\eta\delta/2$. O hay un vértice de masa mayor que $0.87$, o se puede retirar masa a lo sumo $\delta$ y, en lo que queda, añadir aristas de modo que se obtenga una ampliación completa de un vértice, una arista, el pentágono, la escalera de Möbius de ocho vértices o Clebsch. Cada fila retenida recibe aristas nuevas hacia una masa total a lo sumo $\eta$ en la escala original. El grafo completado, normalizado de nuevo, tiene codegrado mayor que $2/17$ en toda no arista.

En particular todo contraejemplo ponderado al 23 cumple
$$
                    D>2^{-26}\delta^2.                                 \tag{1}
$$
La disyuntiva del vértice pesado se puede omitir si se cuentan en D también los pares diagonales de grado a lo sumo c.

## 1. Comprimir filas

Sea $B_x$ el conjunto de parejas malas de x. Retirar los vértices con $w(B_x)>\eta$. Sale masa $s\le\delta/2$. En el resto se tiene $d_x>c$, salvo si $w_x\ge1-c-\eta>0.87$, pues de otro modo son malas todas las no aristas desde x. Si se incluye la diagonal la excepción es imposible.

Usar todavía vecindades y masas del grafo original. Para dos vértices retenidos x e y, si $w(N(y)\setminus N(x))\le c$, entonces $w(N(x)\setminus N(y))\le\eta$. En efecto, cada z de esta última diferencia es distinto de y, pues de ser adyacentes x e y la primera diferencia pesaría $d_y>c$. Por ausencia de triángulos $[y,z]\subset N(y)\setminus N(x)$, luego $z\in B_y$. Intercambiar los papeles una vez más. O bien ambas diferencias pesan más que c o bien ambas pesan a lo sumo $\eta$.

El segundo caso es una equivalencia por $2\eta<c$. Sus clases son independientes. Unir dos clases cuando hay al menos una arista entre ellas. Todo par no adyacente x,y de clases unidas es malo, pues sus vecinos comunes están en las dos diferencias de sus filas respecto a los extremos de una arista testigo y pesan a lo sumo $2\eta$. En particular x pierde **en la unión** de sus clases adyacentes a lo sumo $\eta$.

## 2. Representantes

Elegir sucesivamente vértices retenidos de clases distintas, sin pares malos entre ellos, mientras sea posible. Afirmo que se termina antes de m elecciones. Dada la afirmación, se descartan las clases no representadas, cuya masa conjunta no supera $m\eta=\delta/2$ por maximalidad. La pérdida total de masa es a lo sumo $\delta$.

Las clases representadas están unidas si y sólo si los representantes son adyacentes por §1 y la exclusión de pares malos. Así el cociente es un grafo sin triángulos, aun si hay clases muy pequeñas. Rellenar todas las aristas entre clases unidas. Dos clases distintas sin unir tienen representantes con peso de vecinos comunes mayor que c antes de los borrados. Los conservados pesan más que $c-\delta=a$. También dos puntos de la misma clase conservan grado común mayor que a al completar, pues el representante tenía grado mayor que c antes de los borrados. Tras normalizar sólo aumenta la cota. Aplicar [la clasificación exacta](diecisiete.md) al grafo completado.

## 3. Dimensión VC a lo sumo cinco

Supongamos que se alcanzan m representantes. Usar como columnas todos los vértices retenidos fuera de la unión de sus $B_x$. Han quedado fuera, contando también las filas retiradas en §1, a lo sumo $\delta$ de masa. Las filas de los representantes difieren por parejas en una masa de columnas mayor que $2c-\delta>4/17$.

No puede haber seis columnas $y_1,\ldots,y_6$ sobre las que las filas de los representantes realicen todos los subconjuntos. Si así fuera, elegir un representante z que ve todas y representantes $x_i$ que ven todas salvo la respectiva $y_i$. Las filas $z,x_1$ tienen vecinos comunes, por ejemplo $y_2$. No son adyacentes, por lo que $w([z,x_1])>c$ al haber elegido representantes sin pares malos. También $w(N(z)\setminus N(x_1))>c$ por ser de clases distintas. Por ello $d_z>2c$.

Como z ve a $y_1$, el conjunto $[z,x_1]$ es disjunto de $N(y_1)$. Luego $w(N(x_1)\setminus N(y_1))>c$ y por la dicotomía de §1 también $w(N(y_1)\setminus N(x_1))>c$. En particular son vértices distintos y $w([x_1,y_1])>c$ por la elección de columnas. Así $d_{y_1}>2c$. Los siete conjuntos
$$
                 N(z),\quad N(y_1),\quad [x_j,y_j]\ (2\le j\le6)
$$
son disjuntos dos a dos por las aristas $z y_i$ y $x_j y_i$ para $i\ne j$. Su peso excede $9c>1$, imposible.

Extraer 64 columnas independientes con ley proporcional al peso disponible. Cada pareja de representantes tiene probabilidad a lo sumo $(13/17)^{64}$ de dejar la misma traza. Por la [observación sobre trazas repetidas](../review-23-raras.md), basta restar a m el número de parejas coincidentes para minorar el número de trazas distintas. Por tanto la esperanza supera
$$
      m-\binom m2(13/17)^{64}>11000000 .
$$
En cambio, Sauer y Shelah dan en toda realización a lo sumo $\sum_{i=0}^5\binom{64}i=8303633$ trazas, incluso si se repiten columnas. Esto prueba la afirmación de §2.

## 4. Consecuencia para el corte

Sea $p=2\sum_{xy\in E}w_xw_y$. Para $p>.3197$ se usa el teorema de Balogh, Clemen y Lidický con transferencia por [ampliación racional](censo.md). Para $p\le.3197$ el vértice de masa superior a .87 permite aislarlo en un lado con coste menor que $.13^2/2$. En la segunda conclusión del teorema, el grafo completado con las masas originales tiene densidad ordenada a lo sumo $p+\eta$. Para el pentágono y Clebsch se puede dejar cada arista sin cortar con probabilidad $1/5$, con coste medio a lo sumo $(p+\eta)/10$. Para la escalera el [promedio de rotaciones](holgura.md) da a lo sumo $1/32+1/(4\cdot17^2)$ incluso tras normalizar, pues en el grafo completado el codegrado es mayor que $2/17$. Los demás casos tienen coste cero. Restaurar los vértices retirados con signos uniformes independientes añade en media a lo sumo $\delta/2$. En todos los casos de densidad a lo sumo .3197 se obtiene coste menor que $.038$. Esto prueba (1).

## 5. Escala de las excepciones

Si se mantiene el objetivo de retirar masa a lo sumo $\delta$ y rellenar hacia masa o($\delta$) por fila, el exponente dos es óptimo para la conclusión estructural. Tomar un bipartito completo con partes de masa $1/2$ cada una y quitar el rectángulo entre dos subconjuntos de masa $2\delta$, uno por parte. Basta representar cada subconjunto y cada complemento en su parte con un vértice de esa masa. Los pares malos son exactamente los del rectángulo borrado en ambos órdenes, pues dos puntos de la misma parte comparten vecinos de masa al menos $1/2-2\delta$. Así $D=8\delta^2$.

Tras las supresiones queda al menos $\delta$ de cada lado del rectángulo. Ninguna no arista superviviente entre esos lados puede alcanzar el codegrado requerido mediante adiciones de masa o($\delta$) por fila, pues no tenía vecinos comunes y la normalización sólo divide por una masa al menos $1-\delta$. Habría que reponer todo el rectángulo restante, imposible con ese presupuesto. El ejemplo ya es bipartito y no da una obstrucción a la afirmación de coste por sí sola.
