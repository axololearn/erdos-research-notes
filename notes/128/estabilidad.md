# Estabilidad del caso de dos capas casi regular

29 de diciembre de 2026 UTC. Mejora de [doble](doble.md) con
$$
                 k=23.315,\qquad 4k=93.26 .
$$
Seguimos buscando el denominador 98 de los [antecedentes](frontera.md). La cota obtenida aquí es $n^2/93.26$ para masa $n/2$ y por tanto para $\lfloor n/2\rfloor$ vértices. Entretanto la mejora numérica es pequeña. El interés del argumento es que elimina la obstrucción del discriminante nulo mediante una tercera elección de mitad, aprovechando que un paseo entre vecinos de clases distintas no puede cerrar un pentágono.

## 1. El intervalo excepcional

Hacer la misma inducción con el nuevo k. Todo el argumento de doble, incluido el certificado en $23.31\le k\le23.32$, vale si $z\ge0$. El uso del valor antiguo de k para inferir este signo era el único obstáculo. Por tanto, de haber fallo, estamos en el caso
$$
 z=(q+d)^2/k-se<0.
$$
Recordemos $d=e/p$, $s=1-2p$, $q=1-p$, $0<p<1/2$, $y=D/c$ y $e=|E(H)|/c^2$. En adelante **todas** las masas están divididas por c y los costes por $c^2$, incluso los de las partes del grafo fuera de H. Una mitad tiene masa $q+y$, su objetivo es $T=(q+y)^2/k$ y por (1) debe fallar en H la cota $T+(e-py)_+$.

Como $4q<kps$,
$$
 .291<p<.295,\qquad .705<q<.709 .
$$
Basta evaluar la cuadrática convexa $4q-kps$ en los extremos y observar que su vértice queda entre ambos. Para $k_*=12+8\sqrt2$ se tiene $4q\ge k_*ps$. Por tanto
$$
 (q-d)^2<d(kps-4q)<.000162d
$$
usando $ps\le1/8$. Así $.694<d<.721$ por sustitución de los extremos y monotonía fuera de ese intervalo. Esto da
$$
 .403<a=2e<.426,\qquad 0<-z<.000006=:\epsilon .
$$
La última desigualdad usa $-kz=d(kps-4q)-(q-d)^2$. Todos los decimales de esta prueba se usan como racionales exactos.

## 2. Consecuencia de la desigualdad fallida

Escribir
$$
 \Delta=se-T-(e-py)_+ .
$$
La minimización de doble §2 da $\Delta\le-z<\epsilon$. En efecto, si el mínimo está en $d$, esto es inmediato. Los otros dos casos de aquella minimización ya darían una mitad. Para cada vértice w de H, denotar por h su grado en H y por S la suma de los grados de sus vecinos con las normalizaciones de doble §3. La media de $S-ah$ es la varianza $\sigma^2$ de h bajo la ley uniforme de los vértices de H.

Si $h\ge p$, quitar la proporción $p/h$ de sus vecinos como antes da
$$
 S-ah<\Delta h/p. \tag{7}
$$
Si $h<p$, quitar todos esos vecinos y dejar proporción $q/(1-h)$ en lo demás. Se obtiene
$$
 \begin{aligned}
 S-ah &< e-ah-(se-\Delta)(1-h)^2/q^2\\
 &\le (2ep/q)(p-h)+\max(\Delta,0)/q^2\\
 &\le .42(a-h)^2+\max(\Delta,0)/q^2 .
 \end{aligned} \tag{8}
$$
Para la segunda línea tomar la tangente en $h=p$ del término sin $\Delta$. Para la tercera, $2ep/q<.18$, $a-p>.108$ y $(a-h)^2\ge4(a-p)(p-h)$.

Al promediar, si $\Delta\le0$ se llegaría a $\sigma^2<.42\sigma^2$. Así $0<\Delta<\epsilon$ y
$$
 \sigma^2<\frac{\epsilon}{.58}\left(\frac{.426}{.291}+\frac1{.705^2}\right)<.000036. \tag{9}
$$
También
$$
 .693<y<.722,\qquad se-T-e+py<.000022.
$$
Para verlo, al pasar de d a y la función $(q+y)^2/k+(e-py)_+$ sube menos de $\epsilon$. A la derecha de d su derivada es mayor que .12 pues $2(.705+.694)/23.315>.12$, y a la izquierda es menor que $-.16$. Luego $|y-d|<\epsilon/.12$. El aumento al pasar de $\Delta$ a $se-T-e+py$ no excede $p\epsilon/.12$, que al sumarle $\epsilon$ deja menos de .000022.

## 3. Los grados en G y el subgrafo bipartito

Para $w\in C$ poner $b_w=y-\deg_G(w)/c\ge0$ y $R_w=c^{-1}\sum_{i\in N_H(w)}b_i$. En (7) la parte complementaria de G, formada con J y la proporción $p/h$ de los vecinos de w, tiene coste exacto
$$
                 (p/h)(yh-S-R_w).
$$
Esto usa la independencia de la vecindad en H y que de C no salen aristas a A. Por tanto en $h\ge p$ vale
$$
 S-ah+R_w < (se-T-e+py)h/p .
$$
Promediar con (8) implica
$$
 \mathbb E[1_{h\ge p}R_w]
 < .000022\cdot .426/.291+\epsilon/.705^2 <.000045. \tag{10}
$$
El término de varianza restante es no positivo.

Quitar de H los vértices con $h<.35$, cuya masa m es menor que $.000036/.053^2<.013$ por (9). Los supervivientes tienen grado interno mayor que .337 en nuestras unidades. Inducen un bipartito. De otro modo un ciclo impar mínimo de longitud $g\ge7$ sería inducido y cada vértice tendría a lo sumo dos vecinos en él. Para tres vecinos de un vértice exterior, cada separación sucesiva sería al menos dos y alguna impar de longitud a lo sumo $g-4$, produciendo un ciclo impar menor. Pero $g\cdot .337>2$ contradice la suma de los grados.

Sean X e Y los dos lados, de masas $x_0,y_0$. La diferencia de las sumas de los grados normalizados de H en los dos lados, con factor adicional $1/c$, vale en módulo a lo sumo $.35m$, pues sólo intervienen aristas a los retirados. Por Cauchy se obtiene
$$
 a|x_0-y_0|\le\sigma+.35m,\qquad
 \min(x_0,y_0)\ge(1-m-(\sigma+.35m)/a)/2>.480 .
$$
Además todos los pares del mismo lado tienen vecino común entre los supervivientes. Sus grados internos superan .337 y el lado opuesto tiene masa menor que .520.

Por doble recuento en (10), la masa de supervivientes con $b_i>.01$ es a lo sumo $.000045/(.337\cdot .01)<.014$. Por (9) la masa con $h>.442$ es menor que $.000036/.016^2<.141$. Juntas no alcanzan .337, luego existe una arista entre dos supervivientes que evitan ambas excepciones.

## 4. Una tercera mitad

Para los extremos v de dicha arista escribir $J_v=N_G(v)\cap J$ y $A_v=N_G(J_v)\cap A$, usando en este último caso la unión de las vecindades. Los dos $A_v$ son disjuntos. En caso contrario se formaría un paseo cerrado de longitud cinco y por tanto un triángulo o un pentágono. Elegir el extremo v con $|A_v|/c\le y/2$, llamando X a su lado.

La masa de $J_v$ es al menos $y-.442-.01>.241$. No hay aristas entre $J_v$ e Y, pues todo vértice de Y está a distancia uno o tres de v dentro de H. En efecto, usar el otro extremo de la arista y el vecino común para dos vértices de Y. Una arista de Y a $J_v$ cerraría un paseo impar de longitud tres o cinco.

Tomar A e Y completos y añadir una fracción de $J_v$ de masa $q-y_0<.229$. Es positiva porque $y_0<.520$. Las únicas aristas interiores van de la fracción añadida a $A_v$. El coste es a lo sumo
$$
       .229\cdot.722/2 < ( .705+.693 )^2/23.315 <T .
$$
Esto contradice el fallo y concluye la inducción.

El [cotejo numérico](../../experiments/128/intervalos.py) reproduce los márgenes con fracciones exactas. Las potencias de diez en los decimales son denominadores enteros. Véanse también la [segunda lectura](../review-128-doble.md) y el [alcance de Lean](lean.md).

## 5. Pesos

Como en los antecedentes, el resultado incluye pesos no negativos de vértices de masa total uno, con cada arista ponderada por el producto de sus extremos. Para pesos racionales ampliar cada vértice en una clase independiente de tamaño proporcional. Un triángulo o pentágono en la ampliación daría un paseo cerrado impar de longitud a lo sumo cinco en la plantilla. Tomar la media de los valores de la solución fraccionaria en cada clase no vacía conserva el coste normalizado y la masa. Para pesos arbitrarios aproximar en el simplejo por pesos racionales y extraer una subsucesión convergente de soluciones en el cubo compacto de la plantilla, poniendo cero en clases vacías antes de pasar al límite. Esta transferencia es estándar.
