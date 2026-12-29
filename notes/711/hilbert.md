# El rango de las formas homogéneas en las direcciones

29 de diciembre de 2026 UTC. Variante sobre los racionales del crecimiento de [bolas](bolas.md) para [Erdős 711](fuentes.md), por interpolación polinómica como en el método de Kakeya. No se requiere ningún primo auxiliar. La separación de cifras de §3 permite alfabetos más grandes que la longitud de una progresión. La dificultad restante es encontrar bastantes direcciones de alto rango para familias arbitrarias de pasos.

## 1. Criterio de rango

Sean $M,L\ge1$ enteros. Tomar M filas de L enteros $b_q+tq$, $0\le t<L$, con pasos q distintos y no nulos, e inicios enteros libres. Denotar la unión por U. Fijar enteros $h\ge1$, $0\le k<L$. Sean $v_q$ vectores racionales tales que toda relación
$$
       \sum_{i=1}^a t_i q_i=0,\quad
       |t_i|<L,\quad t_i\in\mathbb Z,\quad a\le 2h                    \tag{1}
$$
implica $\sum t_i v_{q_i}=0$. Pueden repetirse filas. Poner $w_q=(q,v_q)$ y definir R como el rango del mapa de evaluación en $\{w_q\}$ de las formas homogéneas de grado k con coeficientes racionales. Es también la dimensión de las restricciones de polinomios de grado a lo sumo k a los vectores $v_q/q$, pues se puede homogeneizar y luego dividir cada evaluación por $q^k$.

**Teorema.** Vale
$$
                     |U|\ge (L-k) R^{1-1/h}.                           \tag{2}
$$
Más precisamente, si los vectores $v_q/q$ están en un espacio afín de dimensión d, vale
$$
            |U|\ge \left(L-k+\frac{k}{d+1}\right) R^{1-1/h}.           \tag{3}
$$

Para la prueba de (2), elegir R filas cuyas evaluaciones en grado k sean independientes. Retirar todas las demás. En las filas retenidas las evaluaciones continúan siendo independientes en todo grado $j\ge k$, multiplicando las formas por la potencia $j-k$ de la primera variable. Además las evaluaciones en cualquier subconjunto S de estas filas son independientes en esos grados.

Como en [bolas, §2](bolas.md#2-recorte-y-expansión), elegir una subfamilia no vacía A de las R filas que minimice la razón $\rho$ de tamaño de la unión a número de filas. Las filas de A se unen si comparten algún entero. Sean $B_i$ las bolas de filas de radio i alrededor de una fila fija de A, y W la operación de tomar la unión de las posiciones de las filas. Para todo $i\ge0$,
$$
                |W(B_i)|\le \rho |B_{i+1}|,\qquad \rho\le |U|/R.        \tag{4}
$$
En efecto, ninguna posición de $W(B_i)$ pertenece a las filas de $A\setminus B_{i+1}$ y estas últimas cubren al menos $\rho |A\setminus B_{i+1}|$ posiciones.

En $W(B_i)$ para $i<h$ hay una función vectorial g con la regla
$$
                 g(b_q+tq)=c_q+t w_q\qquad(q\in B_i)
$$
para ciertos vectores $c_q$. Fijar cero en una posición de la fila origen y etiquetar una posición cualquiera sumando los incrementos $t' w_{q'}$ al avanzar $t'q'$ en una fila. Para llegar a una posición son suficientes $i+1$ avances con $|t'|<L$. Dos recorridos de ese tipo a la misma posición dan una relación de (1). Dentro de la última fila se puede variar el destino manteniendo fijo el resto del recorrido, de modo que se cumple la regla.

Para cada $k\le j<L$ escoger $|B_i|$ formas de grado j con evaluaciones independientes en las direcciones de $B_i$. Compuestas con g, todas las formas elegidas en todos los grados son linealmente independientes como funciones sobre $W(B_i)$. Si hubiese una dependencia, en el grado más alto j que interviene, la combinación de evaluaciones en las direcciones sería no nula en alguna fila. Es exactamente el coeficiente de $t^j$ al restringir la dependencia a esa fila. El polinomio resultante de grado j no puede anularse en sus L índices distintos.

Así $|W(B_i)|\ge (L-k)|B_i|$. Por (4), partiendo de una fila, después de h pasos hay al menos $((L-k)/\rho)^h$ filas, que no pueden ser más de R. Esto da (2).

## 2. Una base de monomios

Para (3), en cada grado menor que k se pueden añadir al mismo argumento tantas formas como el rango en $B_i$. En las coordenadas afines de dimensión d de las direcciones $v_q/q$, éste es el rango de las restricciones de polinomios del grado correspondiente o menor. Las coordenadas afines y sus inversas en ese espacio son restricciones de formas afines, de modo que no se cambia el rango.

Ordenar los monomios por grado total y luego lexicográficamente. Retener cada monomio cuya restricción sea independiente de las retenidas anteriormente. Si un monomio se descarta, también se descartan todos sus múltiplos monomiales, pues multiplicar por un monomio fijo respeta el orden. Los exponentes retenidos forman así un conjunto descendente. En grado a lo sumo k se han retenido $|B_i|$ por la independencia anterior.

Para $d>0$, la proporción de exponentes retenidos entre todos los de grado exactamente j no crece al aumentar j. En efecto, a un exponente uniforme entre los de grado j sumar una unidad en la coordenada l con probabilidad $(1+a_l)/(d+j)$ donde $a_l$ es su valor en esa coordenada. El resultado es uniforme en el grado siguiente, pues cada exponente de llegada recibe peso proporcional a la suma de sus coordenadas. Si es retenido también lo es el de partida. Por promedios ponderados, la proporción retenida entre todos los monomios de grado a lo sumo j tampoco crece. El rango a grado $j<k$ en $B_i$ es por tanto al menos
$$
           |B_i|\binom{d+j}{d}\bigg/\binom{d+k}{d}.
$$
Para $d=0$ esta misma cota vale trivialmente. Al sumar en $j<k$, se recuperan $k|B_i|/(d+1)$ dimensiones adicionales, lo que prueba (3) repitiendo el producto de los factores de crecimiento.

## 3. Alfabetos heterogéneos con cifras separadas

Suponer que cada paso tiene una expresión
$$
               q=g_0+g_1 u_1(q)+\cdots+g_s u_s(q)
$$
en generadores enteros, con $u_j(q)$ en un alfabeto de $m_j$ enteros distintos de valor absoluto a lo sumo $D_j$. Exigir que $g\cdot a=0$ sólo tenga la solución nula en la caja entera $|a_j|\le2h(L-1)D_j$, poniendo $D_0=1$. Así $v_q=(1,u_1(q),\ldots,u_s(q))$ satisface (1). Para las formas homogéneas en $w_q$ el rango R es exactamente el de los polinomios de grado a lo sumo k en las palabras $u(q)$, pues q es combinación lineal de las otras coordenadas y la primera de éstas es uno.

Aplicar la elección de monomios de §2 ahora al conjunto de las M palabras. Al acabar, tiene M exponentes retenidos por interpolación en la caja completa de alfabetos. Todos están en $\prod_j\{0,\ldots,m_j-1\}$, pues para cada coordenada el producto de las diferencias con sus $m_j$ valores posibles se anula en las palabras, y la potencia de grado $m_j$ se descarta. Para variables independientes $T_j$ uniformes en $\{0,\ldots,m_j-1\}$ se obtiene
$$
            R\ge M\Pr\left(\sum_j T_j\le k\right).                    \tag{5}
$$
En efecto, pertenecer al conjunto de exponentes retenidos y tener suma a lo sumo k son dos sucesos descendentes, de correlación no negativa. Para recordar esta última propiedad, dos funciones decrecientes de una variable tienen covarianza no negativa promediando el producto de diferencias sobre dos copias independientes. Para un producto de variables se condiciona en la última y se aplica la inducción a la covarianza condicional y la propiedad univariante a las dos esperanzas condicionales.

Si $|U|\le M$, tomando $h\ge\max(1,\log M)$ en la condición de separación, (2) y (5) exigen
$$
           (L-k)\Pr\left(\sum_j T_j\le k\right)\le e.                  \tag{6}
$$
Cuando s es positivo y fijo, tomar $k=\lfloor L/2\rfloor$ y pedir $T_j\le\lfloor k/s\rfloor$ da, para $L\ge 2$,
$$
                    \prod_{j=1}^s\max(1,m_j/L)\gg_s L.                \tag{7}
$$
Por ejemplo, si todos los alfabetos tienen tamaño a lo sumo $L^{1+1/s-\eta}$ con $\eta>0$ fijo, se excluye una obstrucción para L grande. No se exige que se usen todas las combinaciones de cifras ni que los inicios estén expresados en esos generadores. El grado k puede escogerse después de observar los tamaños de los alfabetos. El supuesto de separación, que depende del tamaño absoluto de las cifras, sigue siendo indispensable para esta prueba.
