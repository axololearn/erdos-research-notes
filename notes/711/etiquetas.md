# Etiquetas polinómicas que distinguen filas de progresiones

29 de diciembre de 2026 UTC. Resultado estructural para [Erdős 711](fuentes.md). La desigualdad de proyección procede del método de multiplicidades de [Dvir, Kopparty, Saraf y Sudan, teorema 11](https://arxiv.org/pdf/0901.2529#page=11), que también emplean curvas en su trabajo. La reducción de dimensión por una aplicación lineal aleatoria aparece en [Green y Ruzsa, proposición 6.1](https://arxiv.org/pdf/1712.02108). Aquí se usa una versión entrópica con coste relativo a la entropía del coeficiente principal y una parametrización de las progresiones por el residuo del entero observado. No se presupone novedad de la desigualdad abstracta.

## 1. La proyección en un cuerpo finito

Sea p primo, $1\le d<p$ y sea
$$
               C(T)=A_0+A_1T+\cdots +A_d T^d
$$
un polinomio aleatorio con coeficientes en un espacio vectorial finito sobre $\mathbf F_p$, con ley conjunta arbitraria. Sea Z uniforme en $\mathbf F_p$ independiente de los coeficientes. Escribir $V=A_d$, que puede ser cero con probabilidad positiva. Usamos entropía de Shannon en unidades naturales. Entonces
$$
 H(C(Z)\mid Z)\ge (1-\lambda) H(V),\qquad
       \lambda=\frac{\log(1+d-d/p)}{\log p}.                            \tag{1}
$$
No hay término de error por la dimensión ambiente.

### Curvas con todos los coeficientes principales

Si $B\subseteq\mathbf F_p^k$ contiene los p valores de una curva como la anterior por cada coeficiente principal v no nulo, para $k\ge1$, entonces
$$
                        |B|\ge\left(\frac p{1+d-d/p}\right)^k.         \tag{2}
$$
Se permiten valores repetidos en una curva. Para verlo tomar $\ell$ múltiplo positivo de p, $r=\ell(1+d-d/p)$ y $a=\ell p-1$. Si
$$
         |B|\binom{r+k-1}k<\binom{a+k}k,
$$
por dimensión hay un polinomio no nulo P de grado $a'\le a$ con multiplicidad al menos r en cada punto de B. Esto significa que se anulan los coeficientes de grados menores que r en la expansión alrededor de cada punto. Necesariamente $a'\ge r\ge\ell$.

Para un multiíndice de peso $i<\ell$ tomar como derivada de Hasse el coeficiente correspondiente en $P(X+Y)$ respecto de Y. Su grado en X es a lo sumo $a'-i$ y su multiplicidad en cada punto de B al menos $r-i$, por el desarrollo de la traslación. Al componer con una curva de B se obtiene un polinomio en T de grado a lo sumo $d(a'-i)$, con multiplicidad al menos $r-i$ en cada uno de los p elementos del cuerpo. Como
$$
          p(r-i)-d(a-i)=(p-d)(\ell-i)+d>0,
$$
la composición es idénticamente nula. Su coeficiente de orden $d(a'-i)$ es la derivada de Hasse del mismo multiíndice de la parte homogénea superior de P, evaluada en v. Por eso esta parte homogénea tiene multiplicidad al menos $\ell$ en todos los v, incluido cero por su grado.

La suma de multiplicidades de un polinomio no nulo de grado total $a'$ en el espacio entero es a lo sumo $a'p^{k-1}$. Para recordarlo, si su grado en la última variable es h y el coeficiente de esa potencia tiene multiplicidad m en las primeras $k-1$ coordenadas fijadas, tomar la derivada de Hasse en esas coordenadas de peso m que deja no nulo dicho coeficiente. La restricción a la última variable tiene grado h, y en cada punto la multiplicidad original no supera m más la de esta restricción. La suma en esa fibra es a lo sumo $pm+h$. Inducir usando grado a lo sumo $a'-h$ del coeficiente principal y la cota univariante. Aplicar esto a la parte homogénea da $a'\ge p\ell$, contradicción. Invertir la desigualdad de dimensiones y hacer crecer $\ell$ demuestra (2).

### Un conjunto cualquiera de coeficientes

Para una familia finita no vacía de curvas cuyos coeficientes de grado d toman N valores, sea B la unión de todos sus valores. Si $N>1$, poner $k=\lceil\log_p N\rceil$. Una proyección lineal aleatoria del ambiente a $\mathbf F_p^k$ tiene número esperado de parejas ordenadas de coeficientes con la misma imagen igual a $N+N(N-1)p^{-k}<2N$. Cauchy da una elección con al menos $N/2$ coeficientes distintos en la proyección. La proyección de B sigue conteniendo las curvas respectivas.

Hacer traslaciones independientes uniformes del conjunto proyectado de coeficientes para cubrir $\mathbf F_p^k$. Bastan a lo sumo $1+2p^k(1+k\log p)/N$ traslaciones, por la cota de la unión para la probabilidad de dejar un punto sin cubrir. Para realizar la traslación w de los coeficientes se añade $T^d w$ a cada curva, así que B proyectado se reemplaza como máximo por p traslaciones por cada w. Por (2),
$$
               |B|\ge\frac{N^{1-\lambda}}
                           {3p(1+k\log p)(1+d-d/p)}.                  \tag{3}
$$
En efecto, $p^k/N\ge1$ y $(1+d-d/p)^k\le(1+d-d/p)N^\lambda$. Para $N=1$ basta $|B|\ge1$.

### Tipos y desplazamientos del parámetro

Suponer primero racional la ley de C. Para m múltiplo de los denominadores, formar palabras de m curvas donde cada curva aparece exactamente con su proporción. Las palabras de coeficientes principales alcanzan todas las que tienen la distribución de V, pues en las posiciones de cada v se pueden repartir los restantes coeficientes con las frecuencias prescritas. Por la cuenta multinomial hay $\exp(m H(V)+o(m))$ palabras distintas de coeficientes principales.

Tomar p bloques independientes de esas palabras, uno por $u\in\mathbf F_p$, y en el bloque u reemplazar T por $T+u$ en todas las coordenadas. Se obtiene una familia de curvas vectoriales en un espacio mayor con
$$
    \log N=pm H(V)+o(m).
$$
Para cada T fijo, en el bloque u la salida tiene la distribución empírica exacta de $C(T+u)$. Luego, por la cota multinomial en cada bloque y sumando los p posibles T,
$$
    \log|B|\le pm H(C(Z)\mid Z)+o(m).
$$
En estas igualdades p y la ley de partida permanecen fijos. El logaritmo del denominador de (3) es $o(m)$. Dividir por $pm$ y pasar al límite da (1). La continuidad de la entropía en el simplex finito elimina la racionalidad.

## 2. El parámetro compartido por todas las incidencias en una posición

Tomar M filas, cada una con L enteros $b_q+i q$ para $0\le i<L$, con pasos no nulos coprimos con p, donde $p\mid L$. Cada fila tiene su etiqueta polinómica $C_q(T)$ de grado a lo sumo d como en §1. Elegir una fila Q uniforme y un índice I uniforme independiente, y escribir
$$
     X=b_Q+I Q,\qquad Z=X\bmod p,\qquad Y=C_Q(Z),\qquad V=[T^d]C_Q.
$$
Distinguir las filas por sus índices si se repiten pasos. El residuo Z es uniforme **independiente de la fila** por la invertibilidad del paso, y a la vez se conoce al observar X. Por ello, usando (1),
$$
 \begin{aligned}
  H(Q\mid X,Y)
    &\le H(Q\mid Z,Y)
     =\log M-H(Y\mid Z)\\
    &\le \log M-H(V)+\lambda H(V).                                    \tag{4}
 \end{aligned}
$$
En particular si los coeficientes de grado d son distintos, el límite es $\lambda\log M$. Es válido con cualquier elección de coeficientes inferiores, aun hecha conociendo todos los inicios y pasos.

Sea U la unión entera de las filas. Para $x\in U$ poner
$$
    \mathcal L_x=\{C_q(x\bmod p):x\text{ pertenece a la fila }q\}.
$$
Si los coeficientes principales son distintos, entonces
$$
                 \sum_{x\in U}|\mathcal L_x|\ge L M^{1-\lambda}.       \tag{5}
$$
En efecto, $H(X,Y)=\log(ML)-H(Q\mid X,Y)$ porque Q y X recuperan el índice de la incidencia. El soporte de la pareja tiene tamaño la suma indicada. Si $|U|\le M$, el tamaño medio de las listas es al menos $L M^{-\lambda}$. Cuando p es una potencia positiva fija de n en escala logarítmica, $M\le n$ y d es fijo, esto es una proporción positiva de L. Para L arbitrario y $L\ge4$ elegir un primo $L/2<p\le L$ por Bertrand y conservar las primeras p entradas de cada fila, siempre que los pasos sean coprimos con p. Así (5) vale con p en lugar de L para las listas originales.

Se obtiene también un límite para el exceso de multiplicidad. Para una incidencia aleatoria, sea J el número de filas en su posición que producen su misma etiqueta. Dada la posición y la etiqueta la incidencia es uniforme entre esas J opciones, de modo que
$$
              \mathbb E\log J\le\lambda\log M,\qquad
              \Pr(J\ge K)\le\lambda\log M/\log K\quad(K>1).
$$
Si las etiquetas se dan en función del índice I en vez de la posición, hay que normalizar los coeficientes principales. Al sustituir $I=(Z-b_q)/q$ en el cuerpo, el coeficiente se divide por $q^d$. La distinción necesaria se exige **después** de esa división.

## 3. Consecuencia para reglas exactas

Supongamos que un único mapa $g:U\to\mathbf F_p^a$ es polinómico de grado menor o igual a d en cada fila en función del índice. El polinomio queda determinado por los primeros p índices, pues $d<p$. Sea N la cantidad de valores distintos de sus coeficientes principales normalizados. Entonces
$$
                          |U|\ge L N^{1-\lambda}.                      \tag{6}
$$
Basta retener una fila por cada valor y aplicar (5), pues la etiqueta asociada a una posición es única. Incluso se pueden tomar como componentes de g simultáneamente todos los mapas escalares con esa propiedad. Forman un espacio vectorial finito y basta tomar una base. Dos filas tienen la misma etiqueta principal normalizada para esa base si y sólo si la tienen para cada mapa permitido. Con $|U|\le M$ las clases resultantes son a lo sumo $(M/L)^{1/(1-\lambda)}$. Para p de orden $n^\eta$, $\eta>0$ fijo, $M\le n$ y d fijo, esto da $O_{\eta,d}(M/L)$ clases.

La formulación permite reglas modulares adaptadas al conjunto de posiciones. No asegura que existan mapas que separen muchas filas. La regla escalar $g(x)=x\bmod p$ en el caso lineal tiene pendiente normalizada uno para todos los pasos. Esta falta de una separación suficiente es la dificultad para emplear (6) como cota superior en el problema completo.
