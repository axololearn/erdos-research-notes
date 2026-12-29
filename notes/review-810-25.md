# Revisión 25 de Erdős 810

29 de diciembre de 2026 UTC. Examen de [ocho](810/ocho.md), sin objeciones a la construcción ni a la cota dentro del modelo indicado. Añado al final dos deducciones sobre la igualdad.

## Certificado y antecedente

Las filas de la tabla con índices 1, 2 y 4 son las tres coordenadas de los ocho vectores dados. Sumando las correspondientes filas bit a bit se obtienen exactamente las otras cuatro. Para cada h, las posiciones indexadas por c y $c+h$ son opuestas. Las columnas de un color se recuperan por inversión de la primera coordenada y luego del bit. Si dos aristas del mismo color están en bloques de filas distintos, las únicas dos cruzadas posibles llevan el mismo color d, y la compatibilidad de sus signos exigiría precisamente el valor cero excluido en la tabla. Si comparten bloque de filas, una cruzada tampoco existe por la biyección del color en ese bloque. La cota inferior por [perfectas](810/perfectas.md) aplica en d igual a ocho.

Ejecuté el [programa](../experiments/810/order16.py). Comprueba las 14400 selecciones y obtiene 672 ciclos, 128 aristas y las ocho permutaciones normalizadas. Otra forma de contar los ciclos es que si las dos filas vienen de bloques distintos, para cada columna de bloques común el bit de coincidencia cambia al desplazarla por la diferencia de las dos filas de bloques. Por (1) coinciden cuatro de las ocho, así que hay $112\binom42=672$ rectángulos llenos. Las ocho parejas restantes no comparten columna.

En la [página editorial](https://www.sciencedirect.com/science/article/pii/S0012365X26000294) no conseguí leer el texto íntegro. El [resumen con fórmulas](https://eurekamag.com/research/102/778/102778796.php) da exactamente los valores o intervalos de tres a siete y las cotas generales que se citan. Las búsquedas adicionales por el título, valor en ocho y octoniones no me proporcionaron un antecedente del valor en ocho. Esto no certifica prioridad.

La obstrucción a d mayor que ocho en la familia de involuciones resiste. Cada par de bloques intercambiados por la permutación relativa lleva cuatro signos cuya suma binaria debe ser uno. Esto equivale a que el producto relativo sea antisimétrico. En la normalización por la primera matriz quedan $d-1$ antisimétricas invertibles que anticonmutan. En los productos de longitud impar queda siempre una matriz sin usar para la conjugación. En los pares de longitud positiva se puede usar un factor incluido. Así los productos de subconjuntos de $d-2$ matrices son ortogonales en Frobenius y la cuenta $2^{d-2}\le d^2$ excluye todo par superior a ocho.

## Deducción para la igualdad general de orden 2d

En esta sección **no se asume que haya bloques ni signos**. Sea A la matriz binaria de adyacencia de una coloración perfecta con m igual a $2d$. Sean $P_i$ las matrices de sus colores, con columnas indexadas por el segundo lado del grafo. Poner $S=2A-J$. Para cada color,
$$
 P_i^\top A+A^\top P_i=J+I-M_i,
$$
donde $M_i$ es un emparejamiento perfecto en el conjunto de columnas. En efecto fuera de la diagonal la suma es cero o uno por la condición de cruzadas y cada fila suma $2d$, con dos ya en la diagonal. Se deduce
$$
 P_i^\top S+S^\top P_i=2(I-M_i),\qquad
 S^\top S=2\sum_j(I-M_j).
$$
La última igualdad usa $\sum P_i=A$ y la regularidad. Si d es par, al sumar la primera identidad de adyacencia se ve que $\sum M_i=d(J+I)-2A^\top A$ tiene entradas pares. Cada arista del grafo de huecos aparece por tanto en al menos dos colores distintos.

Fijado i, considerar la antisimétrica $D_i=P_i^\top S-(I-M_i)$. El núcleo de S es la intersección de los espacios fijos de todos los $M_j$, porque $2(I-M_j)=(I-M_j)^\top(I-M_j)$. En particular $\ker S\subseteq\ker D_i$. Recíprocamente, si $D_i v=0$,
$$
      \sum_j\|(I-M_j)v\|^2=\|Sv\|^2=\|(I-M_i)v\|^2.
$$
Así $M_j v=v$ para todo $j\ne i$. Cuando d es par, cada arista de $M_i$ ocurre en alguno de esos otros emparejamientos. Luego $M_i v=v$ también y $\ker D_i=\ker S$. El rango de una matriz antisimétrica real es par y m es par. Por tanto **el número de componentes del grafo de huecos es par**, pues $\ker S$ consiste en los vectores constantes en cada componente.

En esta argumentación también se ve que cada $P_i$ lleva $\ker S$ a $\ker S^\top$, usando la identidad simétrica y la igualdad de dimensiones. Por consiguiente transporta las componentes a las análogas de filas. Cada fila tiene exactamente la mitad de unos en cualquier componente de columnas porque S anula su indicador. Esto obliga a que todas las componentes de ambos lados tengan el mismo tamaño b, pues cada par de componentes opuestas tiene alguna arista, y su color las identifica. Cada bloque recibe $b/2$ colores enteros y la restricción es una coloración perfecta interna.

## Condiciones sin la hipótesis de involuciones en el modelo de dos signos

Volver a las matrices monomiales de [ocho, §2](810/ocho.md), incluso si las permutaciones relativas son arbitrarias. Escribir $H=\sum U_i$, de entradas $\pm1$. Para todo i,
$$
        U_i H^\top+H U_i^\top=2I,\qquad HH^\top=dI .
$$
En efecto en cualquier par de filas de bloques se exige que el producto de los cuatro signos de las dos posiciones del color i y las dos cruzadas sea negativo. Las cruzadas pueden llevar colores distintos. Esto da la primera ecuación y sumando se obtiene la segunda.

Normalizar por multiplicación a la derecha por $U_b^\top$. Para $W=U_c U_b^\top$ con $c\ne b$ y $S=HU_b^\top-I$ se tiene $S^\top=-S$, $S^2=-(d-1)I$. Además
$$
        W^{-1}S-SW=2I-W-W^{-1}.
$$
Se ha usado que W es ortogonal. Como en [perfectas](810/perfectas.md), W no tiene autovalor $-1$. En particular un ciclo de longitud l del soporte tiene producto de signos $(-1)^{l+1}$, pues sus valores propios son las l raíces de ese producto.

Poner $R=S-(W-I)(W+I)^{-1}$, antisimétrica con $W^{-1}R=RW$. Entre dos ciclos distintos toda entrada de R vale $\pm1$, porque el término racional es diagonal por ciclos. Para longitudes l y m y $g=\gcd(l,m)$, elevar la relación de entrelazamiento al mínimo común múltiplo obliga a
$$
                    ((-1)^{l+1})^{m/g}=((-1)^{m+1})^{l/g}.
$$
Por tanto todas las longitudes de W tienen la misma valoración binaria.

Si $d>4$ y $\lambda$ es un autovalor de W, el cálculo de perfectas da ahora en su espacio propio
$$
                 R^2=-\left(d-1+\left(\frac{\lambda-1}{\lambda+1}\right)^2\right)I.
$$
El escalar no se anula, pues ello daría $\lambda+\lambda^{-1}=2(2-d)/d$, racional estrictamente entre $-2$ y $-1$. El escalar es negativo por antisimetría real de R. La forma bilineal $v^\top Rw$ es alternante no degenerada en el espacio propio por el mismo argumento de perfectas, de modo que la multiplicidad es par. Cada longitud ocurre un número par de veces. Si hubiera una mayor longitud l con multiplicidad impar, una raíz primitiva de orden l para l impar o de orden $2l$ para l par sólo podría ser aportada por ciclos de longitud al menos l, con una aportación por ciclo de longitud l y contribución total par de los mayores. Además la raíz del ciclo más cercana a $-1$ dista angularmente $\pi/l$, así que
$$
           \cot^2(\pi/(2l))<d-1,\qquad
           l<\frac{\pi}{2\arctan(1/\sqrt{d-1})}.
$$
Estas condiciones no demuestran que todos los ciclos deban ser transposiciones.
