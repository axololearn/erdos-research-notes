# Productos de matrices unitarias con redondeo a escala fija

30 de diciembre de 2026 UTC. [Comparación con Gowers, Long y Green](frontera.md). Para dimensión fija se puede permitir un error de cualquier múltiplo fijo de la separación. Los ejemplos a redes de rotaciones quedan cubiertos, incluso con redondeos distintos del vecino más cercano.

## 1. Enunciado

Sean d entero positivo y $K\ge0$ fijos. En cualquier matriz propia del 810 con n filas, n columnas y a lo sumo n colores, etiquetar las filas, columnas y colores por $x_i,y_j,z_c\in U(d)$. Usar distancia D de Frobenius. Suponer que en **una** de las tres listas los índices distintos tienen etiquetas separadas por distancia al menos $s>0$, sin imponer restricciones a las otras dos listas. Entonces
$$
            |\{(i,j)\text{ ocupada de color c}:
                     D(x_i^{-1}y_j,z_c)\le Ks\}|=o_{d,K}(n^2),          \tag{1}
$$
uniformemente en s y en las elecciones. El uso de $x_i^{-1}$ en vez de $x_i$ no afecta las hipótesis por biinvariancia.

En particular en el [ejemplo 1.1 de Gowers y Long](https://arxiv.org/pdf/1904.08732#page=3), o en la [tabla de productos redondeados de Green](https://arxiv.org/pdf/1911.11866#page=1) en $SO(3)$, toda subtabla parcial cuyos rectángulos llenos sean multicolores tiene densidad tendente a cero. En el segundo caso se permite el empate arbitrario en el vecino más cercano. Por maximalidad de la red el error es a lo sumo s. Si la elección no es propia, la [reducción a coloración propia](mitad.md) sólo cuesta $o(n^2)$ casillas.

## 2. Engrosamiento

Suponer por contradicción $\delta n^2$ aciertos con $\delta>0$ fijo. Las constantes pueden depender de $d,K,\delta$. Usar sólo los aciertos y podar los índices de las dos listas no controladas de grado menor que $\delta n/4$ hasta estabilizar. Quedan al menos $\delta n^2/2$ aciertos. En cualquiera de las tres partes cada bola de radio $(2K+10)s$ contiene un número acotado de etiquetas activas, contando índices. Para la parte separada es el empaquetado usual en $\mathbb R^{2d^2}$. Para una de las otras dos fijar un compañero en la otra parte no controlada. Las etiquetas correspondientes de la parte separada caen en una bola de radio $(3K+10)s$ al despejarlas por la condición de acierto. Son distintas por la propiedad latina, así que hay un número acotado de ellas. Sumar sobre los n compañeros posibles y usar el umbral de grado.

Coloreando vorazmente cada lista y eligiendo una clase de cada una por promedio, se conservan $\gg n^2$ aciertos con etiquetas separadas por distancia mayor que $(2K+10)s$ en cada parte. Quitar las filas con menos de $c n$ aciertos, c constante suficientemente pequeña, para conservar $\gg n^2$. Escribir $\mu$ para la probabilidad de Haar en $U(d)$ y $\lambda=\mu(B(1,s))$, usando bolas abiertas. Por empaquetado euclidiano también $\mu(B(1,(K+2)s))=O(\lambda)$, al cubrir esa bola con una cantidad acotada de bolas de radio s centradas en el grupo.

Sustituir cada fila y cada columna por la bola de radio s en su etiqueta, y cada casilla activa por el producto de sus dos bolas. Sean X e Y las uniones de las bolas respectivas y E el conjunto engrosado de casillas. Tenemos
$$
 \mu(X),\mu(Y)\asymp n\lambda,\qquad
 (\mu\times\mu)(E)\gg n^2\lambda^2,
 \qquad x^{-1}y\in Z=\bigcup_c B(z_c,(K+2)s)\quad ((x,y)\in E).
$$
En particular $\mu(Z)=O(n\lambda)$ y dos casillas de E con productos idénticos provienen del mismo color. Cada fibra de E por $x\in X$ tiene medida al menos $cn\lambda$.

## 3. Conservar masa en dos traslados

Aplicar [Tao, teorema 5.4, de (ii) a (iv)](https://arxiv.org/pdf/math/0601431#page=17) a $X^{-1},Y$ y el abierto de parejas $(x^{-1},y)$ procedentes de E. Son conjuntos multiplicativos abiertos precompactos en un grupo compacto. Se obtiene un grupo aproximado abierto simétrico Q, con parámetro acotado y $\mu(Q)\asymp n\lambda$, y un a con $\mu(X^{-1}\cap aQ)\gg n\lambda$. Conservar las casillas de E en esas filas, que corresponden a $x\in Q a^{-1}$. Por las fibras de §2 y Fubini queda un conjunto de columnas y de medida $\gg n\lambda$ cuyas fibras retenidas tienen medida $\gg n\lambda$. Cada una cumple $\mu(aQy\cap Z)\gg n\lambda$. Una familia maximal disjunta de esos traslados $aQy$ tiene por ello tamaño acotado. Las columnas consideradas caen en los conjuntos $Q^2 b$ de sus representantes b por intersección, como en [productos §2](productos.md). Alguno retiene medida de parejas $\gg n^2\lambda^2$.

Pasar a $u=xa$, $v=yb^{-1}$. Tenemos
$$
                 E'\subset Q\times Q^2,\qquad
                (\mu\times\mu)(E')\gg\mu(Q)^2 .
$$
Se conserva la propiedad de que $u^{-1}v$ determina el color original, pues $x^{-1}y=a u^{-1}v b$. Las separaciones de los elementos de una misma orilla no cambian.

## 4. Potencias separadas en un conjunto pequeño

Para **cada M fijo** y n suficientemente grande hay g tal que
$$
             g^j\in Q^4,\qquad D(g^j,1)>2s
                           \quad(1\le j\le M).                       \tag{2}
$$
Se da el argumento de casi períodos de [Croot y Sisask](https://arxiv.org/pdf/1003.2978#page=10) para precisar la uniformidad. Poner $m=\mu(Q)$, $\mu(Q^2)\le Lm$, y tomar
$$
        f(x)=\int_Q \mathbf1_Q(t^{-1}x)\,d\mu(t)/m .
$$
La integral de f es m y su soporte de valores positivos está en $Q^2$, luego $\|f\|_2^2\ge m/L$. Para k muestras independientes uniformes en Q, la media F de las k funciones del integrando tiene $\mathbb E\|F-f\|_2^2\le m/k$ al integrar la varianza. En al menos la mitad de las k-tuplas se tiene $\|F-f\|_2\le\sqrt{2m/k}$.

Hay una tupla $\mathbf b\in (Q^2)^k$ para la cual el conjunto V de $t\in Q$ tales que $t^{-1}\mathbf b$ es una tupla buena en $Q^{\times k}$ tiene medida al menos $m/(2L^k)$. En efecto al integrar sobre b y t se obtiene al menos $m^{k+1}/2$ por invariancia. Para $t_1,t_2\in V$ poner $g=t_1^{-1}t_2$. Las medias de las dos tuplas se trasladan una a otra por g. Así
$$
          \|f(g^{-j}\cdot)-f\|_2\le2j\sqrt{2m/k}.
$$
Tomar $k>4LM^2$. Para $1\le j\le M$ la última cota es menor que $\sqrt{2m/L}$. Los conjuntos de valores positivos se cortan, así que $g^j\in Q^4$.

Para elegir los dos puntos, cubrir $U(d)$ por una cantidad fija según d y M de conjuntos de diámetro $<1/M$. Uno contiene medida $\gg_M n\lambda$ de V, mayor que la medida de cualquier bola de radio $3s$ para n grande. Da dos puntos a distancia mayor que $2s$ y menor que $1/M$. Para la matriz unitaria g cada ángulo propio principal $\theta$ cumple $2|\sin(\theta/2)|<1/M$, luego $|\theta|<\pi/(2M)$ por concavidad del seno. Para $1\le j\le M$ cada cuerda $2|\sin(j\theta/2)|$ es al menos la inicial. Sumando cuadrados se obtiene (2).

## 5. Cuatro casillas

Tomar bases $(u,v)\in Q^5\times Q^6$ y posiciones $0\le i,j<M$. Para cada posición las bases con $(g^i u,g^j v)\in E'$ tienen medida exactamente $(\mu\times\mu)(E')$, por inversión y (2). Como $\mu(Q^5),\mu(Q^6)=O(m)$ alguna base da una fracción positiva de posiciones en E', con cota independiente de M. Para M potencia de dos suficientemente grande se obtiene un cuadrado de lados paralelos a los ejes con paso positivo h. Basta leer los pares de dígitos binarios como letras y aplicar [Hales–Jewett de densidad](https://arxiv.org/abs/0910.3926). Primero se fija esa M por la cota de densidad, luego n grande permite (2).

En las dos orillas las coordenadas correspondientes a los extremos de un lado distan $D(g^h,1)>2s$. No provienen de la misma bola de una etiqueta. Las esquinas opuestas inferior izquierda y superior derecha tienen idéntico producto porque ambas coordenadas se trasladan a la izquierda por $g^h$. Queda un rectángulo lleno con un color repetido en la matriz original. Es la contradicción buscada.
