# Ciclos de una permutación relativa en la igualdad de orden 2d

29 de diciembre de 2026 UTC. Resultado parcial para la [variante perfecta](perfectas.md). Se desarrolla la observación común a los [dictámenes 24](../review-810-24.md) y [25](../review-810-25.md) con una enumeración por ciclos. Continúa el [análisis de los grados 12 a 24](firmados.md).

**Teorema.** Se tiene $f(28)\ge57$ y $f(32)\ge65$.

## 1. Una pareja de colores

Es necesario excluir el orden $2d$, puesto que [perfectas](perfectas.md) ya excluye los menores. Por [gemelos](gemelos.md) hay un cuadrado latino de orden d con signos. La matriz S y sus d matrices de permutación con signos $U_i$ satisfacen
$$
 S=\sum_i U_i,\qquad SS^\top=dI,\qquad SU_i^\top+U_iS^\top=2I .
$$
Para $d>8$, por [ocho, §2](ocho.md#2-por-qué-no-basta-aumentar-el-número-de-bits) hay dos colores cuya permutación relativa tiene un ciclo de longitud mayor que dos. Multiplicar las matrices a derecha por la transpuesta de uno de estos colores. Llamar I y Q a los dos colores normalizados. La permutación de Q no tiene puntos fijos. Poner $K=S-I$. Se tiene
$$
 K^\top=-K,\quad K^2=-(d-1)I,\quad Q^{-1}K-KQ=2I-Q-Q^{-1}.
$$
Para la última igualdad se ha usado $Q^\top S+S^\top Q=2I$, que se deduce conjugando la ecuación inicial. No existe autovector real v no nulo con $Qv=-v$, pues la última igualdad daría $0=4\|v\|^2$ en su forma cuadrática. Así el producto de los signos de cada ciclo de longitud h de Q es $s_h=(-1)^{h+1}$, ya que sus autovalores son todas las raíces de orden h de ese producto.

Poner $C=(Q-I)(Q+I)^{-1}$ y $R=K-C$. Como en [perfectas, §2](perfectas.md#2-la-parte-antisimétrica-que-intercambia-autovalores),
$$
 R^\top=-R,\quad Q^{-1}R=RQ,\qquad
 R^2|_{E_\lambda}=-\left(d-1+
                   \left(\frac{\lambda-1}{\lambda+1}\right)^2\right)I,
$$
donde $E_\lambda$ es el autoespacio complejo de Q de valor propio $\lambda$. En efecto C y R anticonmutan, pues R intercambia los espacios de $\lambda$ y $\lambda^{-1}$ y C actúa por escalares opuestos en ellos. El escalar de $R^2$ no puede anularse, pues daría $\lambda+\lambda^{-1}=2(2-d)/d$, racional estrictamente entre $-2$ y $-1$, imposible para un entero algebraico. El escalar es negativo porque R es real antisimétrica.

La forma bilineal $v^\top Rw$ es alternante y no degenerada en $E_\lambda$. Si $0\ne w\in E_\lambda$, entonces $Rw\ne0$ y su conjugado pertenece a $E_\lambda$, por lo que se puede tomar $v=\overline{Rw}$. Así la multiplicidad de cada autovalor de Q es par. Se deducen tres restricciones para la lista de ciclos.

1. **Cada longitud tiene multiplicidad par.** De lo contrario tomar la mayor longitud h con multiplicidad impar. Una raíz primitiva de orden h si h es impar o de orden $2h$ si h es par aparece una vez en cada ciclo de longitud h. No aparece en ciclos menores, ya que la potencia de exponente l que vale $s_l$ exige $h\mid l$ en ambos casos. Los ciclos mayores aportan en total una cantidad par.
2. **Todas las longitudes tienen la misma valoración en dos.** Entre ciclos distintos el bloque de R coincide con el de S, pues C es diagonal por ciclos. No se anula ninguna entrada. Para dos longitudes h y l, con $g=\gcd(h,l)$, elevar el entrelazamiento a $hl/g$ da $s_h^{l/g}=s_l^{h/g}$. Si sus valoraciones en dos difieren, el ciclo con longitud más divisible por dos tiene signo negativo y se eleva a exponente impar, mientras el otro se eleva a exponente par, contradicción.
3. **Se tiene $49h^2<121d$.** En un ciclo de longitud h hay una raíz a distancia angular $\pi/h$ de $-1$. La negatividad anterior da $\cot^2(\pi/(2h))<d-1$, y por tanto $2h/\pi<\sqrt d$. Usar $\pi<22/7$.

De $4\mid d$ y las multiplicidades pares se sigue también que si todos los ciclos son impares, el número de ciclos es divisible por cuatro.

## 2. Bloques determinados por palabras de signos

Mediante conjugación simultánea por una permutación con signos se ordenan los ciclos por longitud decreciente. Cada bloque de Q tiene unos en la superdiagonal y $s_h$ abajo a la izquierda. El paso sólo renumera los ciclos y sus posiciones y pasa los signos al cierre del ciclo mediante cambios consecutivos de signo en la base.

Dentro de cada ciclo, el bloque diagonal de R es nulo. En efecto el bloque de Q de ese ciclo tiene autovalores simples y el bloque de R entrelaza esa matriz con su inversa. La forma alternante anterior, restringida a un autoespacio de ese bloque, se anula en dimensión uno. La conjugación del vector imagen sigue en ese autoespacio, de modo que la imagen por el bloque es cero. Así en dicho ciclo $S=I+C$ en el sentido de bloques diagonales. Allí
$$
             I+C=2Q(I+Q)^{-1}=\sum_{j=1}^h(-1)^{j-1}Q^j .
$$
La identidad sale de $(-Q)^h=-I$ en el bloque. Los signos por encima de la diagonal son por tanto positivos exactamente a distancia impar, los de debajo son los opuestos y los diagonales son positivos.

Entre dos ciclos de longitudes h y l el bloque de S es el de R. La relación $Q R Q=R$ transporta los valores en una fila hacia la siguiente con desplazamiento de una posición en el índice de columna. En índices desde cero el bloque se escribe
$$
                 R_{xy}=a(x+y),\qquad a(t+h)=s_h a(t),\qquad
                                   a(t+l)=s_l a(t).
$$
Para verlo, extender las coordenadas al cruzar cada extremo multiplicando por el signo de cierre. La igualdad se vuelve $R_{x+1,y-1}=R_{x,y}$ en los índices extendidos. Como $h/g$ y $l/g$ son impares, las dos reglas de extensión equivalen a $a(t+g)=s_g a(t)$. Se usa Bézout y el hecho de que una combinación de los dos cocientes que vale uno tiene suma de coeficientes impar. Basta recorrer las $2^g$ palabras iniciales. En la posición transpuesta se pone el negativo de la transpuesta.

Conjugando por potencias de cada ciclo con signos de Q, y también por el cambio de signo global en ese ciclo, se conserva Q y la forma de los bloques diagonales de S. Fijando el primer ciclo, en cada bloque de la primera fila de ciclos esto permite reducir la palabra a la menor máscara entre sus desplazamientos con signo y sus opuestas. Las acciones en los otros ciclos se eligen independientemente. Los ciclos de igual longitud distintos del primero se pueden ordenar por esas máscaras.

## 3. Comprobación finita

El [programa por ciclos](../../experiments/810/blocks.cpp) incluye [el verificador de particiones](../../experiments/810/signed.cpp). Recorre las listas con las tres restricciones del §1 y alguna longitud mayor que dos. Para cada lista fija simultáneamente la fila y columna de bloques siguiente de S. Se descarta si ya no se puede llegar a distancia de Hamming $d/2$ entre dos filas. Al terminar una fila de bloques se comprueban todas sus filas contra las anteriores y entre sí. En una matriz completa se prueban todas las permutaciones adicionales a la identidad por [el criterio de los cuatro signos](firmados.md#3-búsqueda-de-las-permutaciones). Para descartar basta incluso buscar una partición que no tenga Q prefijada.

Para d igual a 28, sin poda de prefijos de permutaciones, la [salida](../../experiments/810/blocks28.txt) da las cuentas siguientes. Las multiplicidades se escriben como exponentes.

| Ciclos | Matrices tras las pruebas de ortogonalidad | Resultado |
|---|---:|---|
| $7^4$ | 28 | 14 con una permutación adicional y 14 con ocho |
| $6^4 2^2$ | 48 | Ocho permutaciones adicionales en cada una |
| $6^2 2^8$ | 0 | Sin candidato |
| $5^2 3^6$ | 0 | Sin candidato |

Ninguna da siquiera las 27 permutaciones adicionales necesarias.

Para d igual a 32 se usa [una poda adicional](../../experiments/810/prefix.hpp). Entre los ciclos aún no tratados de la misma longitud con bloques idénticos en todas las filas de bloques anteriores se puede ordenar por la máscara actual, permutándolos simultáneamente en filas y columnas. Cuando hay al menos once filas ordinarias completas se prueba además lo siguiente, si la matriz no se ha terminado. En fila cero, para cada una de las columnas de índices $2,h_0,d-1$, con $h_0$ la longitud del primer ciclo, tiene que haber un color distinto de la identidad y Q. En efecto Q empieza en la columna uno y $h_0>2$. Por cada posición se busca una asignación compatible en las filas completas, evitando la identidad y Q, mediante la misma comparación de productos de signos. Se permite una asignación distinta e independiente para cada una de las tres posiciones. Si alguna no puede extenderse ni siquiera a las filas conocidas, la solución buscada que incluye Q es imposible.

La [salida para 32](../../experiments/810/blocks32.txt) recorre seis listas. Para $8^4$, $7^2 3^6$, $6^4 2^4$, $6^2 2^{10}$ y $5^4 3^4$ no se alcanza el final. Para $4^8$ se llega a dos matrices completas, ambas con sólo cinco permutaciones adicionales. Así tampoco hay solución.

Desde la raíz ejecutar

~~~sh
c++ -std=c++17 -O3 experiments/810/blocks.cpp -o /tmp/erdos810-blocks
/tmp/erdos810-blocks 28
c++ -std=c++17 -O3 -DPREFIX_CHECK experiments/810/blocks.cpp -o /tmp/erdos810-pruned
/tmp/erdos810-pruned 32
~~~

En las líneas sin testigo la lista anterior a la primera barra contiene todas las longitudes. La primera cifra de candidatos da las matrices que pasan todas las podas. Después se ven los nodos alcanzados en cada profundidad de bloques y un histograma en el que la clave es el número de permutaciones admisibles adicionales a la identidad. Estos cómputos no se extrapolan a grados superiores.
