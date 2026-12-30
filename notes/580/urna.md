# Una urna por vecindario

29 de diciembre de 2026. Cambio de las 22:50 UTC del 580. [Fuentes](frontera.md). Trabajamos con un huésped de 2k puntos repartido en H y O, de tamaño k cada una. Todo punto de H tiene grado total al menos k.

## 1. Resultado

Para la lista de llegada H son filas posibles todos los puntos del huésped. Para la lista de llegada O sólo los puntos de H. Se escribe $N_Q(x)$ para los vecinos de x en la lista Q. Si $k\ge421$ bastan, para cada lista y sus filas correspondientes,
\[
    |N_Q(x)|\ge 9k/20,\qquad
    |N_Q(y)\setminus N_Q(x)|\ge k/5\quad (y\ne x).                 \tag{1}
\]
Entonces cabe todo árbol de k vértices. La cota hasta 1599 se comprueba por un cálculo entero y desde 1600 mediante una cota exponencial. Para árboles concretos y grados heterogéneos vale una versión con probabilidades individuales en §4. No se deduce (1) de la hipótesis del 580.

## 2. Prescribir las listas

Denotar $K=\lfloor k/2\rfloor$, $L=\lfloor K/2\rfloor$. Las clases de T son A, B de tamaños $a\le b$. Llamamos N al árbol de todas las no hojas. Si tiene un solo vértice, basta una estrella. Para $|N|\ge2$ se toma como raíz un vértice r de grado máximo D en N.

Pondremos en H la raíz, todas las no hojas de A y todas las de B con al menos una hoja original adyacente. Las demás no hojas irán a O. Se posponen todas las hojas originales. Así H se utiliza a lo sumo $a+1\le K+1$ veces, porque las no hojas de B con carga se inyectan en las hojas de A. En O se usan a lo sumo $a-1\le K$ lugares, por la suma de grados en B. No hay aristas entre puntos destinados a O.

Se necesita que la raíz, en H, pueda colocar de inmediato a todos sus hijos en las listas prescritas. Se describe el ajuste suponiendo únicamente que la raíz dispone de $d\ge 2k/5$ vecinos en cada lista.

* Si r está en A, los hijos destinados a O tienen grado original al menos dos y ninguna hoja adyacente. Cada una de sus ramas usa al menos tres puntos y caben en O. Si r está en B no hay hijos destinados a O.
* Si fueran a H más de d hijos, se cambian los necesarios a O, entre las ramas de r que son caminos de dos aristas, un hijo y una hoja. Añadir entonces la hoja al árbol que se va a colocar y destinarla a H. El uso total de H no varía. Hay suficientes caminos, porque cada rama de las D que sale por un hijo de N tiene al menos dos puntos y gastar uno más en cada rama que no sea camino deja al menos $3D-k+1$ caminos. Todos tenían su hijo en H. Son suficientes para cambiar $D-d$ cuando $D>d$, pues $2D+d>k$. La cuota de O desde la raíz queda en $D-d\le d$, dado que $D\le K$. Para esto último, si N tiene al menos tres puntos, sus hojas son a lo sumo tanto las hojas originales como el orden de N, y al menos D. Para dos puntos es inmediato.
* Si hubo cambios con r en A, se sigue usando en O como máximo el número de no hojas de B. Con r en B, antes de cambiar, el número de puntos de O es a lo sumo $b-(3D-k+1)$ por las hojas de B al final de los caminos puros y $a\ge D$. Después es a lo sumo $2k-a-2D-d-1\le K$.

Todas las hojas originales aún pospuestas tienen padre destinado a H. Los hijos de cada vértice constituyen dos lotes, uno por lista. Cada lote no perteneciente a la raíz tiene tamaño a lo sumo L. En efecto, los dos mayores grados de N suman como máximo el número de hojas de N más dos, por la suma de excesos positivos sobre dos, salvo el caso inmediato de dos puntos. En una no hoja no raíz de grado al menos dos en N el número de hijos es su grado menos uno, como máximo $\lfloor K/2\rfloor$. Un hijo cambiado tiene un solo hijo propio.

## 3. Comparación con una urna sin reposición

Se fija una posición cualquiera de H para la raíz. Cada lote asigna todos los hijos de un mismo padre destinados a una lista, tomando de uno en uno vecinos libres de esa lista uniformemente y sin repetir. Se puede decidir qué padre procesar y en qué orden, siempre que ya tenga posición y que todos los hijos de cada lote se pidan a la vez. Se empieza por la raíz y se comprueba al inicio de cada lote si hay suficientes posiciones para él. Si no, el procedimiento se detiene. Los dos lotes de la raíz siempre tienen sitio por §2.

Vigilemos una fila x para una lista Q. Escribimos $d_x=|N_Q(x)|$, $c=1$ para llegada a H y $c=0$ para llegada a O. La raíz cuenta como una posición inicial de la lista si $c=1$. Para un entero $t_x$ suponer que
\[
                 |N_Q(y)\setminus N_Q(x)|\ge t_x
\]
para todos los demás posibles padres y de lotes anteriores. Antes del lote de x en esa lista, ninguna extracción aleatoria hacia Q ha usado x como fila. Si se han hecho i extracciones aleatorias hacia Q y j de las $i+c$ posiciones ocupadas quedan fuera de $N_Q(x)$, entonces en el siguiente paso, hecho por y, quedan al menos $t_x-j$ posiciones posibles fuera y a lo sumo $d_x-i-c+j$ dentro. Esto vale condicionalmente a toda la historia, incluidas las extracciones en la otra lista.

Comparar con una urna inicial de $t_x$ fichas marcadas y $d_x-c$ sin marcar. El número j domina, hasta el lote vigilado, el de marcas de la urna tras i extracciones sin reposición. Al inicio j vale cero o uno. Si es estrictamente mayor que la cuenta de la urna, en una extracción no puede quedar por debajo. En caso de empate la probabilidad real de ganar una marca es al menos
\[
                 \frac{t_x-j}{t_x+d_x-c-i},
\]
la probabilidad de la urna. Se acopla con una variable uniforme común al decidir si se gana marca, y se elige después uniformemente un punto de la categoría obtenida. Si llega el lote de x o se detiene el proceso se completa la urna sola. Se pide $d_x+t_x\ge K+c$, garantizando que haya fichas suficientes. El acoplamiento se hace por separado para cada fila, siempre con la misma ley del procedimiento real.

Si el primer fallo es el lote de x de tamaño $\lambda\le L$, han ocurrido $i\le K-\lambda$ extracciones aleatorias en Q y el número de lugares ocupados de $N_Q(x)$ supera $d_x-\lambda$. Por la comparación, al completar $K-\lambda$ extracciones de la urna, las fichas sin marcar extraídas más c superan también $d_x-\lambda$. Equivalentemente, se han extraído menos de $K+c-d_x$ marcas. Esto sigue valiendo al considerar sólo las primeras $K-L$ extracciones. Es válido aunque el instante y el tamaño del lote dependan de la historia, pues la implicación final sólo involucra una longitud fija de la urna completa.

## 4. Criterio fila a fila

Para cada fila y lista, se asigna riesgo cero si $d_x\ge K+c$. De otro modo exigimos $d_x\ge c$ y $t_x+d_x\ge K+c$, y se asigna el riesgo
\[
 p_{x,Q}=\sum_{j<K+c-d_x}
    \frac{\binom{t_x}j\binom{d_x-c}{K-L-j}}
         {\binom{t_x+d_x-c}{K-L}},                                 \tag{2}
\]
con j entero no negativo y coeficientes imposibles nulos. Si la suma de estos riesgos es menor que uno, alguna inserción tiene éxito. Las hojas pospuestas se añaden por grado total. Basta que la imagen fija de la raíz tenga ambos grados al menos $2k/5$ en §2 y que se cumplan las condiciones para las demás filas en los lotes posibles. Se puede dejar a cero el riesgo de una fila que no se usará para lotes no iniciales. Como las filas de H tienen grado total al menos k, a lo sumo una de sus dos listas puede dar riesgo positivo. Las filas de O tienen una sola lista, de forma que se suman a lo sumo $2k$ riesgos no nulos.

La expresión (2) aumenta al disminuir $t_x$ y al disminuir $d_x-c$ dentro del dominio. Para la primera afirmación, añadir una ficha marcada y usar una permutación uniforme común sobre las antiguas deja igual la cuenta de marcas o la aumenta. Para la segunda, añadir una ficha sin marcar puede reducir la cuenta de marcas a lo sumo en uno, y al mismo tiempo el umbral estricto se reduce en uno.

## 5. Cálculo para (1)

Tomar $d=\lceil9k/20\rceil$, $t=\lceil k/5\rceil$. Basta multiplicar por $2k$ la probabilidad de obtener a lo sumo $K-d$ marcas en $K-L$ extracciones de una urna con t marcas y $d-1$ sin marcar. En [urna.py](../../experiments/580/urna.py), ejecutar

~~~sh
python3 experiments/580/urna.py 45 20 1599
~~~

Para $421\le k\le1599$ el máximo del producto es menor que $0.950$ y se alcanza en 440. En 420 el producto alcanza al menos uno. Este fracaso del test numérico no implica que falle la inclusión.

Si $k\ge1600$, la fracción inicial de marcas es al menos $4/13$. Con $n=K-L\ge(k-1)/4$ se tiene $(K-d)/n\le k/(5(k-1))\le201/1000$. La diferencia es al menos $21/200$. Por [Hoeffding, §§2 y 6](https://www.cs.rpi.edu/academics/courses/spring06/random/hoefding.pdf) para muestreo sin reemplazo, la cota del producto es
\[
         2k\exp(-2n(21/200)^2)\le 2k\exp(-11k/2000)<1.
\]
La última función decrece en este intervalo y para 1600 basta $e^{8.8}>2.7^8\cdot1.8>3200$.

El método no cubre los grupos grandes de filas con vecindarios iguales o muy próximos. La hipótesis de diferencias uniformes de (1) se usó sólo para acotar la suma de riesgos, no en la elección del árbol.
