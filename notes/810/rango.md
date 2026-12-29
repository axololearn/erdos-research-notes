# Cuántas filas admiten pruebas polinómicas sobre etiquetas binarias

29 de diciembre de 2026 UTC. Resultado para la [versión rectangular de Erdős 810](anchas.md). La cota de rango de conjuntos de engaño y las matrices circulantes de rango bajo son resultados anteriores. Véanse [Friesen y Theis, (2), teorema 3.1 y lemas 3.2–3.4](https://arxiv.org/pdf/1305.2468#page=3). Aquí usamos esas matrices para producir una partición de todas las entradas presentes y para delimitar el efecto del grado en cualquier coloración, sin suponer que las permutaciones de colores sean lineales.

## 1. Resultado

Sean m filas, n columnas y a lo sumo n colores en una coloración propia con todos los rectángulos llenos multicolores. Asignar a cada columna una etiqueta de r bits, arbitraria y sin exigir inyectividad. Considerar para cada fila una prueba de presencia mediante un polinomio sobre $\mathbb F_2$ de grado a lo sumo t en esos bits. La prueba puede dejar pasar cualquier subconjunto de las entradas verdaderas pero debe valer cero en toda entrada ausente. Entonces el número de entradas aceptadas es a lo sumo
$$
             n\left(\sum_{j=0}^{\min(t,r)}\binom rj\right)^2.            \tag{1}
$$
También se aplica a pruebas aleatorias sin falsos positivos, en esperanza. Para cada entero $t\ge1$ fijo el orden de crecimiento $r^{2t}$ del cociente entre la cota y n es óptimo incluso exigiendo las tres condiciones siguientes.

* Las columnas son las $n=2^r$ palabras binarias.
* Cada fila tiene densidad $2^{-t}$ y la prueba es exacta.
* En cada fila la columna asignada a un color activo se obtiene sumando siempre el mismo vector al color.

En particular para todo t fijo y n suficientemente grande se pueden usar $m=\Omega_t((\log n)^{2t})$ filas a densidad acotada inferiormente por una constante positiva según t. Para potencias de dos se obtiene la densidad indicada en la lista. En grado uno, para una sucesión de dimensiones r se alcanzan $2(r^2-r+1)$ filas a densidad un medio.

## 2. Cota superior

Para cada realización de las pruebas sea B la matriz de aceptación. Su rango sobre $\mathbb F_2$ es a lo sumo la cantidad de monomios en (1) porque en los bits se pueden eliminar potencias repetidas. En las entradas aceptadas de un mismo color elegir las filas y columnas en el mismo orden que los pares correspondientes. Si hay s de estas entradas se obtiene una matriz cuadrada D con unos en la diagonal y $D_{ij}D_{ji}=0$ para $i\ne j$. Entonces
$$
          s=\operatorname{rk}(D\circ D^\top)\le(\operatorname{rk}D)^2
                                   \le(\operatorname{rk}B)^2 .
$$
Aquí $\circ$ denota producto entrada por entrada. La desigualdad conocida se ve descomponiendo las dos matrices en sumas de matrices de rango uno y distribuyendo ese producto. Sumar en los colores prueba (1). La deducción para pruebas aleatorias sólo usa que cada realización, salvo un evento nulo, tiene ceros en todas las ausencias, pues hay finitas celdas.

Como consecuencia, si $m=n=2^r$ y se quiere certificar una fracción positiva de todas las celdas, se necesita $t\ge(\alpha-o(1))r$, donde $0<\alpha<1/2$ y $-\alpha\log_2\alpha-(1-\alpha)\log_2(1-\alpha)=1/2$. Para $t<r/2$ se aplica a (1) la cota usual de entropía para la suma de coeficientes binomiales, obtenida al incluir sus términos con pesos $(t/r)^j(1-t/r)^{r-j}$, cada uno al menos el peso del término j igual a t. El caso $t=0$ se lee directamente en (1).

## 3. Construcción

Elegir $s=2^h+1$, $h\ge1$, con $ts\le r$. Sea $l=s^2-s+1$. Los lemas citados de Friesen y Theis dan sobre $\mathbb F_2$ una matriz F de orden l y rango a lo sumo s tal que
$$
                    F_{ii}=1,\qquad F_{ij}F_{ji}=0\quad(i\ne j).
$$
Explicitamos el caso binario para cubrir el extremo de índices advertido por el [dictamen 39](../review-810-39.md#borde-de-la-referencia). Definir la sucesión bilateral por $f(0)=1$, $f(1)=\cdots=f(s-1)=0$, $f(u+s)=f(u)+f(u+1)$. El operador T de traslación satisface $T^s=1+T$ en ese espacio y
$$
        T^l=T(T^s)^{s-1}=T(1+T^{s-1})=1 .
$$
Por inducción inmediata hay ceros en $f(js+i)$ para $0\le j\le s-2$, $1\le i\le s-1-j$. Si $0<k<l$ y $k=js+i$ con $0\le i<s$, ese intervalo cubre a k o a $l-k$. En efecto para $i=0$ usar $l-k=(s-1-j)s+1$. Para $i>s-1-j$ se tiene $j\le s-2$, $i\ge2$, y $l-k=(s-2-j)s+(s+1-i)$, cuyo último residuo pertenece a $[1,j+1]$. Basta hacer $F_{ab}=f(a-b)$. Las filas a partir de la de índice s en numeración desde cero son combinaciones de las s primeras por la recurrencia.

Factorizando F, hay vectores $a_i,v_i$ de s bits, $1\le i\le l$, con $a_i\cdot v_j=F_{ij}$. En particular los $a_i$ son no nulos y los $v_i$ son todos distintos, porque columnas iguales contradirían la condición de productos.

Partir los primeros $ts$ bits de cada palabra en t bloques de s bits. Para $I=(i_1,\ldots,i_t)\in\{1,\ldots,l\}^t$ definir
$$
     A_I(z)=(a_{i_1}\cdot z_1,\ldots,a_{i_t}\cdot z_t),\qquad
     w_I=(v_{i_1},\ldots,v_{i_t},0,\ldots,0)\in\mathbb F_2^r.
$$
Las filas son los pares $(I,b)$ con $b\in\mathbb F_2^t$. De cada color c poner una entrada por cada I en la fila $(I,A_I(c))$ y la columna $c+w_I$. Por la traslación no se repite un color en una fila, y por la distinción de los $w_I$ tampoco en columna. Para cada I e y hay una única entrada de esa columna entre las filas correspondientes a I. En concreto la fila $(I,b)$ tiene y si y sólo si
$$
                           A_I(y)=b+\mathbf1 .
$$
Es una prueba de grado a lo sumo t al multiplicar las t ecuaciones indicadoras afines. Las condiciones usan bloques distintos y formas no nulas, por lo que la densidad en esa fila es $2^{-t}$.

Para dos entradas de c con índices I y J, la columna de J está presente en la fila de I si y sólo si $A_I(w_J)=\mathbf1$. Para la cruzada opuesta se requiere $A_J(w_I)=\mathbf1$. Si los índices difieren, en alguna coordenada se piden dos entradas opuestas de F iguales a uno, imposible. Esto prueba la condición de rectángulos. Se obtienen $2^t l^t$ filas y $nl^t$ entradas.

A t fijo y r suficientemente grande tomar el mayor s admisible de la forma indicada, que es de orden $r/t$. Se obtiene el orden de crecimiento afirmado. Para $n$ que no es potencia de dos se pueden tomar las primeras $2^{\lfloor\log_2 n\rfloor}$ columnas como un sistema completo de esa potencia de dos y añadir columnas vacías para la afirmación de densidad positiva. Para $t=1$ y $r=s$ se consigue la cuenta explícita.

El [programa de comprobación](../../experiments/810/binary_rows.py) genera la matriz de Friesen y Theis a partir de su recurrencia y reconstruye todas las entradas y cruzadas en cinco ejemplos. No se exige la hipótesis de polinomios de grado bajo en el enunciado completo de Erdős. El resultado anterior sólo identifica una obstrucción en ese régimen y produce ejemplos rectangulares.

