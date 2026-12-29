# La igualdad de orden 2d−1 en las coloraciones B perfectas

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 810](https://erdosproblemaday.com/problem/810). Se considera el parámetro de [Gyárfás, Sárközy y Wagner, *Perfect proper edge colorings of regular bipartite graphs with rainbow C4-s*, Discrete Mathematics 349 (2026), 115005](https://doi.org/10.1016/j.disc.2026.115005). Según el [resumen con las fórmulas](https://eurekamag.com/research/102/778/102778796.php), sus cotas generales son $2d-1$ para d par y $2d+1$ para d impar, con condiciones necesarias de diseño para la igualdad, y obtienen valores y cotas más fuertes para ciertos grados pequeños. Esta nota estudia la primera igualdad. Las búsquedas por título, autores, parámetro y caso par no localizaron una resolución general de ella. No se afirma prioridad absoluta.

Sea $f(d)$ el menor m tal que existe un grafo bipartito d-regular con m vértices en cada lado, provisto de una coloración propia con d colores en la que todo ciclo de longitud cuatro tiene colores distintos. Cada color es entonces un emparejamiento perfecto.

**Teorema.** Para todo $d\ge3$ se tiene $f(d)\ge2d$. Para d par esto mejora en una unidad la cota general citada. La restricción $d\ge3$ es necesaria, pues el ciclo de seis con colores alternados da $m=3$ cuando $d=2$. El teorema no da superlinealidad ni trata todas las coloraciones del problema de Erdős.

## 1. Qué matrices exigiría la igualdad

Escribir $P_1,\ldots,P_d$ para las matrices de permutación de los colores y $A=\sum_i P_i$ para la matriz bipartita de adyacencia. Usar I para la identidad y J para la matriz de unos, ambas de orden m. Cada $P_i^\top A$ tiene unos en la diagonal y, fuera de ella, las posiciones $(u,v)$ y $(v,u)$ no pueden ser ambas uno. De lo contrario las aristas del color i y las dos cruzadas forman un ciclo prohibido. Por tanto
$$
                          md\le m+\binom m2,\qquad m\ge2d-1 .
$$

Supongamos $m=2d-1$. Para todos los colores,
$$
               P_i^\top A+A^\top P_i=I+J,\qquad
               2 A^\top A=d(I+J).                                        \tag{1}
$$
La primera identidad usa que todos los pares alcanzan la cota y la segunda se obtiene sumando. Poner $H=2A-J$. Las sumas de fila y columna de A son d, de modo que
$$
             P_i^\top H+H^\top P_i=2I,\qquad H^\top H=(m+1)I-J.             \tag{2}
$$

Permutando las filas suponer $P_1=I$ y escribir $Q=P_2$. No tiene puntos fijos por disyunción de colores. Sea $S=H-I$. Por (2),
$$
 S^\top=-S,\qquad S^2=J-mI,\qquad Q^{-1}S-SQ=2I-Q-Q^{-1}.                  \tag{3}
$$
Si Q tuviera autovalor $-1$, al multiplicar la última identidad a izquierda y derecha por un autovector real transpuesto y por el mismo autovector se obtendría $0=4\|v\|^2$. En particular todos los ciclos de Q tienen longitud impar.

## 2. La parte antisimétrica que intercambia autovalores

Definir
$$
                C=(Q-I)(Q+I)^{-1},\qquad R=S-C .
$$
Es lícito por la exclusión de $-1$. Como $Q^\top=Q^{-1}$, se tiene $C^\top=-C$ y también $R^\top=-R$. Un cálculo da
$$
 Q^{-1}C-CQ=(Q^{-1}-Q)(Q-I)(Q+I)^{-1}=2I-Q-Q^{-1}.
$$
Restándolo de (3) se obtiene
$$
                           Q^{-1}R=RQ.                                   \tag{4}
$$
Trabajar sobre los complejos. Si $E_\lambda$ es el espacio propio de Q para $\lambda$, entonces $R E_\lambda\subseteq E_{\lambda^{-1}}$. En $E_\lambda$ la matriz C es el escalar $c_\lambda=(\lambda-1)/(\lambda+1)$, y $c_{\lambda^{-1}}=-c_\lambda$. Luego $CR+RC=0$, pues Q es diagonalizable.

Para $\lambda\ne1$ todo vector de $E_\lambda$ tiene suma de entradas cero. De (3) y $S^2=C^2+R^2$ obtenemos
$$
                  R^2|_{E_\lambda}=-(m+c_\lambda^2)I.                     \tag{5}
$$
Este escalar no se anula. En efecto, su anulación daría
$$
                   \lambda+\lambda^{-1}=\frac{2(1-m)}{1+m},
$$
racional estrictamente entre $-2$ y $-1$ porque $m>3$. Pero una raíz de la unidad más su inversa, si es racional, es entera. Para verlo, los polinomios $p_0=2$, $p_1=x$, $p_{j+1}=xp_j-p_{j-1}$ son mónicos para $j\ge1$ y toman allí el valor $\lambda^j+\lambda^{-j}$. Para j igual al orden de $\lambda$ se obtiene una raíz de $p_j-2$. Esto prueba la afirmación.

## 3. La contradicción de paridad

En $E_\lambda$ con $\lambda\ne1$ considerar la forma **bilineal** $v^\top Rw$, sin conjugación. Es alternante por la antisimetría de R. También es no degenerada. Si $0\ne w\in E_\lambda$, entonces $Rw\ne0$ por (5), y $Rw\in E_{\lambda^{-1}}$ por (4). Como Q es real y $\lambda$ tiene módulo uno, $v=\overline{Rw}$ pertenece a $E_\lambda$ y $v^\top Rw>0$. Por tanto $\dim E_\lambda$ es par, pues una matriz antisimétrica de orden impar tiene determinante cero.

Q es una permutación sin puntos fijos de un número impar m de elementos. Sus ciclos son impares de longitudes al menos tres. Alguna longitud se da un número impar de veces. Tomar la mayor longitud l que se da un número impar de veces y elegir una raíz de la unidad primitiva de orden l. La multiplicidad de esa raíz en Q es el número de ciclos de longitud múltiplo de l, ya que un ciclo de longitud b aporta una vez cada raíz de orden divisor de b. Los múltiplos mayores aportan cantidades pares, así que esta multiplicidad es impar. Contradicción.

La parte lineal sólo requería que las dos matrices de permutación fueran disjuntas y cumpliesen la primera ecuación de (2), junto con la ecuación de Gram para H. Así, en un diseño que proporcione esa ecuación ni siquiera se pueden elegir dos emparejamientos disjuntos que alcancen la cota de cruzadas.
