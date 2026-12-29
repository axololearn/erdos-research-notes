# Cuándo se anula la predicción para tres bloques

La [propuesta previa de Aleznox](https://erdosproblemaday.com/submission/ztd629) ya obtiene la no negatividad para k par desde 16. Se incluye esta deducción alternativa para precisar el soporte y completar el contraste con órdenes menores. No se reclama la cota de signo como nueva.

29 de diciembre de 2026 UTC. Notación de [tres bloques](triples.md). Sea p primo impar y $k=p-1$. Llamar distancia reducida a $\min(d,k-d)$ para una distancia de Johnson d. Llamar prohibido a un par de bloques con colores prescritos si tiene distancia reducida cero y colores distintos, o distancia reducida uno y colores iguales.

**Proposición.** La expresión (1) de tres bloques es siempre un entero no negativo. Para $k\ge10$ vale cero si y sólo si hay un par prohibido. Esto vale sin presuponer la existencia de una coloración. Si existiera, para cualquier primer bloque fijado A, toda tabla admisible no prohibida de tres bloques con primer color el de A se realizaría.

La [integridad](congruencia.md) se estableció por separado. Estudiaremos el signo tras multiplicar la expresión por $p^2/M$. Con $d=D_v/M$, el resultado es
$$
  1+L_{ab}h(s)+L_{ac}h(t)+L_{bc}h(u)+\mu d,\qquad
  \mu=L_{ab}L_{ac}-L_{bc}.
$$
La última constante vale $k(k-1),1-k,2$ según se usen uno, dos o tres colores.

## 1. El cubo y la cota por agrupamiento

La forma de Cayley se escribe usando las cuatro parejas de esquinas opuestas. Sean $R_i$ los productos de las dos variables de cada pareja, y U y V los productos de las cuatro variables de paridad par e impar, respectivamente. Por expansión del discriminante,
$$
             \Delta=\sum_i R_i^2-2\sum_{i<j}R_iR_j+4U+4V .
$$
Por tanto podemos permutar los tres bloques y complementar cualquiera de ellos. No cambia M ni d, las distancias se conservan o pasan a sus complementarias y $h(k-s)=h(s)$.

Si una de las distancias reducidas es j, se cumple
$$
                  |d|\le\frac{2^j}{\binom kj}.                    \tag{1}
$$
Suponer que la distancia entre A y B es j. Para verlo, fijar A y partir los $2k$ puntos en $k/2$ grupos de cuatro, cada uno con dos puntos de A. Elegir B,C uniformemente entre las M realizaciones de la tabla v para A fijo. En un grupo, usar peso cero salvo si B y C tienen ambos dos puntos en él. En este último caso usar el coeficiente de $\Delta$ de la tabla local dividido por el número de realizaciones locales con las dos posiciones de A fijadas. Estos cocientes tienen módulo a lo sumo uno. Para un cuadrado $R_i^2$ el módulo es uno, para un producto $R_iR_j$ con $i\ne j$ es $2/4$ y para U o V es $4/4$.

La media del producto de los pesos es d. Se comprueba sumando sobre tablas locales compatibles y cancelando los números de realizaciones con los denominadores. Es la regla de producto de coeficientes. Para que el producto no se anule, en cada grupo las cantidades de puntos de $A\setminus B$ y $B\setminus A$ han de coincidir. Bajo la distribución elegida esos dos conjuntos son subconjuntos independientes uniformes de tamaño j de las dos mitades, por simetría dentro de ambas. Una vez dada la primera selección, la segunda admite a lo sumo dos elecciones por grupo con un punto seleccionado, y a lo sumo una por cada grupo restante. Esto da (1).

## 2. Parejas prohibidas

Suponer primero $u=0$. La restricción diagonal en la prueba de tres bloques da $d=h(s)=h(t)$. Entonces la expresión normalizada es
$$
               (1+L_{bc})(1+L_{ab}h(s)),
$$
pues si $b\ne c$ el término lineal también se anula por $(1+L_{ab})(1+L_{ac})=0$. El producto para $b=c$ se comprueba directamente. Esto da exactamente el criterio de pares en ese caso.

Si $u=1$,
$$
                 d=-\frac{h(s)+h(t)}{k-1}.                        \tag{2}
$$
Para verificarlo escribir $X_i$ con diagonal $x_i,y_i$ y entradas $a_i,b_i$ en 10 y 01. Se usa una a y una b. La parte de $\Delta^{k/2}$ correspondiente es
$$
 \frac{k}{2}(x_0y_1-x_1y_0)^{k-2}
 \left[4x_1y_1 a_0b_0+4x_0y_0 a_1b_1
       -2(x_0y_1+x_1y_0)(a_0b_1+a_1b_0)\right].
$$
Si se usa $a_0b_0$, se tiene $s=t=j$ y el cociente es
$2k(-1)^{j-1}\binom{k-2}{j-1}/(j(k-j)\binom kj^2)$.
Si se usa $a_0b_1$, se tiene $s=j+1,t=j$ y el cociente es
$-k(-1)^j(\binom{k-2}j-\binom{k-2}{j-1})/(k\binom{k-1}j)^2$.
En ambos casos resulta (2), con la convención de binomial cero fuera del rango. Los otros dos casos se obtienen por complemento de A. Si $b=c$, entonces $1+L_{bc}h(u)=0$ y $\mu=(k-1)L_{ab}=(k-1)L_{ac}$, así que hay anulación.

## 3. Positividad fuera de las prohibiciones para $k\ge52$

Suponer que no hay parejas prohibidas y que las distancias reducidas son positivas. Cada sumando $Lh$ es al menos $-6/((k-1)(k-2))$, porque con el mismo color toda distancia impar de signo desfavorable tiene distancia reducida al menos tres, y con colores distintos basta considerar distancias pares de distancia reducida al menos dos.

Si la mayor distancia reducida j es al menos tres, la razón entre valores consecutivos de $2^j/\binom kj$ es $2(j+1)/(k-j)$, creciente. El máximo para $3\le j\le k/2$ se alcanza en un extremo, y
$$
 \frac{2^{k/2}}{\binom k{k/2}}\le (k+1)2^{-k/2}
                   \le\frac{48}{k(k-1)(k-2)}.
$$
La última desigualdad vale en 52 y se mantiene al aumentar k en dos, pues el producto de cuatro factores consecutivos desde $k-2$ crece por un factor menor que dos. Por (1) y $|\mu|\le k(k-1)$ el valor normalizado es al menos
$$
                     1-\frac{18}{(k-1)(k-2)}-\frac{48}{k-2}>0 .
$$
Si hay distancia reducida uno con colores distintos y todas las reducidas son uno o dos, $|\mu|\le k-1$ y (1) para uno da $|\mu d|\le2(k-1)/k$, insuficiente por sí sola. En cambio (2) da $|\mu d|\le2/k$, como se necesita.

Queda que las tres distancias reducidas sean dos. Complementar para que $s=t=2$. Entonces $u\le4$ y por tanto $u=2$. En la tabla, las celdas 100, 010, 001 tienen la misma cuenta r, y las 011, 101, 110 tienen cuenta $2-r$. Las otras dos se obtienen de las sumas de cara. Al complementar los tres conjuntos se puede suponer $r=0$ o 1.

* Para $r=0$ o su complemento se usa dos veces U o V, y el resto del monomio viene del cuadrado $R_i^2$ de la pareja 000,111. Resulta
$|d|=16\binom{k/2}2\,8(k-2)!(k-4)!/(k!)^2=16/(k(k-1)^2(k-3))$.
* Para $r=1$ las parejas tienen exponentes $(k-3,1,1,1)$ en las variables de cada extremo. Los términos sin U ni V se acotan por el coeficiente en $(\sum R_i)^k$. Los términos restantes usan uno de cada uno y luego sólo el cuadrado de la pareja mayor. Así
$$
 |d|\le\frac{k(k-1)(k-2)+16(k/2)(k/2-1)}{(k(k-1)(k-2))^2}.
$$

En ambos casos $k(k-1)|d|<1/2$ para $k\ge52$, lo que acaba el argumento.

## 4. Órdenes menores

La [comprobación entera](../../experiments/835/positive.py) usa el desarrollo de Cayley de [triples.py](../../experiments/835/triples.py). Para recorrer todas las tablas se observa que las cuatro diferencias entre una esquina par y su opuesta impar son iguales. En efecto, las tres condiciones de igualdad de caras opuestas suman dos de las diferencias y restan las otras dos en las tres biparticiones posibles. Llamar h a esa diferencia común. Los cuatro mínimos de las parejas suman $k-2|h|$. Basta recorrer todas las composiciones débiles de esta suma y $-k/2\le h\le k/2$. Se contrastan por multiplicaciones enteras los cinco posibles patrones de igualdad entre los tres colores, incluso si los coeficientes del polinomio se anulan.

Ejecutar desde la raíz con Python sin optimización, mediante la orden indicada en el archivo. Para todos los primos impares menores que 53 se comprobó integridad y signo. Para los que tienen $k\ge10$ también se verificó la equivalencia de los ceros con las prohibiciones. Por ejemplo, en $k=16$ se recorrieron 4 401 tablas, con 966 ceros entre las 22 005 combinaciones de tablas y patrones de igualdad. En $k=46$ hubo 221 376 tablas y 2 946 ceros. El criterio de ceros no se extiende a todo k menor. En $k=4$ la elección $v_{001}=v_{010}=v_{100}=v_{111}=2$ y las otras cuentas cero da anulación para dos colores iguales y el tercero distinto, aunque las tres distancias valen dos.

Esto no construye ningún conjunto de bloques. Siguen sin tratarse las restricciones conjuntas de varias tablas con más puntos fijados.
