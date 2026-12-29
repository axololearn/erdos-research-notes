# Particiones según las rectas que evitan un lado

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Usamos las [dos orejas adyacentes](oreja.md) de una envolvente de $m+1$ vértices y escribimos I para los puntos interiores, todos situados en ambas orejas. La arista común de la envolvente es $p_m z$. Se llama X a una pareja de interiores cuya recta evita el segmento, e Y a las demás.

## 1. Otro patrón forzado

**Teorema.** Sean $m=5$ o $m=6$. Si entre los interiores no hay una terna con exactamente una pareja X, y el conjunto carece de un polígono convexo de $m+2$ vértices, entonces
$$
                    |I|\le 2^m-m-1 .
$$
En caso de igualdad las parejas X forman un grafo multipartito completo con tamaños de las partes $\binom mi-1$, para $1\le i\le m-1$. Existen configuraciones de igualdad.

Así, con 33 puntos y envolvente hexagonal en estas condiciones geométricas, la ausencia de heptágonos obligaría a **dos** patrones de tres interiores. Las tres rectas de un trío evitan el lado común por [la exclusión finita](oreja.md). Exactamente una recta lo evita en otro trío por el teorema presente. Este segundo resultado no usa SAT. No se exige que las partes tengan cortes internos.

## 2. Signos

Ordenar los puntos como en [oreja §1](oreja.md). En particular $E=I\cup\{z\}$ prolonga la copa P de m puntos y [el criterio de rangos](prolongaciones.md) da $W_e\le a_e\le m-O_e$. Escribimos $[i,j,k]$ para el determinante en las coordenadas transformadas. Para $i<j$ interiores se tiene
$$
 ij\in X\quad\Longleftrightarrow\quad [i,j,z]<0
       \quad\Longleftrightarrow\quad a_{ij}=m-1.
$$
La primera equivalencia usa $[p_m,i,j]<0$. Si $[i,j,z]>0$, entonces $O_{ij}\ge2$. Si es negativo, el signo de $[p_{m-1},i,j]$ es positivo por la regla de los cuatro signos, pues $[p_{m-1},i,z]$ y $[p_{m-1},j,z]$ son positivos por la segunda oreja. Esto da la segunda equivalencia.

Para $i<j<k$ en E con $i,j$ interiores tenemos por tanto

* si ij es X, el signo de ijk es negativo porque $O_{ij}=1$,
* si ij es Y y jk es X, el signo es positivo por la regla de los cuatro signos con $p_{m-1}$, al ser negativos y positivos respectivamente los signos de sus ternas con ij y jk,
* si ij es Y y $k=z$, el signo es positivo por definición.

No existir una terna con una sola X equivale a que Y, junto con la diagonal, sea una relación de equivalencia. Las clases son intervalos del orden, pues $i<j<k$ con ik en Y pero j en otra clase daría ij y jk de tipo X, imposible por la transitividad de X en orden creciente.

## 3. Capacidades sucesivas

Sean las clases no vacías $B_1,\ldots,B_b$ de izquierda a derecha. En cada sufijo formado por una clase y lo que queda a su derecha, incluido z, toda terna con los dos primeros de la clase y el tercero posterior tiene signo positivo. Toda terna con sólo el primero en la clase tiene signo negativo. Esto es precisamente lo que se usa en la reunión de una copa de la clase con un arco a su derecha para obtener posición convexa. Basta prolongar la copa con el último punto del arco y anteponer al arco el primero de la copa. Estas cadenas tienen pendientes ordenadas y extremos iguales.

Escribir $K_i$ para el máximo de vértices de un arco del sufijo desde $B_i$, con $K_{b+1}=1$. Se tiene $K_1\le m$ por la suma de rangos, y $K_i\ge K_{i+1}+1$ por anteposición. Para la clase $B_i$ abreviar $v=K_i$, $s=K_{i+1}$. Su arco máximo tiene a lo sumo v puntos y su copa máxima a lo sumo $m+1-s$ por la reunión de cadenas.

Además cada copa interna se prolonga por z. En consecuencia los rangos **internos** de cada pareja satisfacen
$$
                 O+W\le m-1,\qquad O\le m-s,\qquad W\le v-1.
$$
Las celdas posibles son los pares de enteros positivos con estas tres condiciones. A cada punto se asigna el ideal generado por las celdas de sus parejas hacia la derecha en la clase. Son distintos, pues la celda de una pareja no pertenece al ideal del segundo punto. Si perteneciera, una pareja siguiente con ambos rangos al menos tan grandes obligaría a aumentar estrictamente uno en la pareja inicial. Se incluye el ideal vacío, lo cual cubre también clases unitarias.

## 4. Tabla entera

La cantidad de ideales se calcula enumerando alturas de columnas no crecientes, de cero a $\min(v-1,m-1-j)$ en columna j para $1\le j\le\min(m-2,m-s)$. Para cada $v=2,\ldots,m$ listar los resultados en orden $s=v-1,\ldots,1$.

| v | m igual a cinco | m igual a seis |
|---|---|---|
| 2 | 4 | 5 |
| 3 | 9, 9 | 14, 14 |
| 4 | 9, 14, 14 | 19, 28, 28 |
| 5 | 4, 9, 14, 14 | 14, 28, 42, 42 |
| 6 | | 5, 14, 28, 42, 42 |

En cada casilla se obtiene como máximo
$$
                 \sum_{t=s}^{v-1}\left(\binom mt-1\right),
$$
con igualdad sólo para $s=v-1$. Se comprueba directamente con las listas $4,9,9,4$ y $5,14,19,14,5$. Al sumar, los intervalos de índices son consecutivos y disjuntos entre 1 y $K_1-1$. Esto demuestra el límite y la necesidad de todos los tamaños indicados para la igualdad.

La construcción de [perfil §3](perfil.md) con $u=v=m$ da la igualdad. En su sucesión de hijos derechos, mientras $v>2$ el corte tiene nivel $m-1$ y separa una parte de tamaño $\binom m{v-1}-1$. En el último bloque, $v=2$, el bloque clásico es una copa de m puntos. Su corte final deja z solo a la derecha. Elevar a $m-1$ el nivel de este corte final es admisible porque las parejas que terminan en z tienen los dos rangos iguales a uno. Se realiza el árbol con esos niveles, imponiendo en la inserción todas las alturas prescritas como se detalla al final de [perfil](perfil.md). Toda pareja que termina en z tiene entonces nivel $m-1$ y por tanto $[p_{m-1},i,z]>0$ para cada interior i. Junto con la primera oreja esto sitúa a cada i en la segunda, pues en el hexágono o heptágono la cuerda $p_{m-1}z$ aísla precisamente $p_m$. Las parejas en una misma parte izquierda tienen signo positivo con z y las de partes distintas, negativo, por los cortes. Así las X forman el grafo multipartito requerido.

Esta prueba es en papel. Para $m\ge7$ no siempre basta la comparación de ideales usada en la tabla.

## 5. Número de ternas excepcionales

**Refuerzo.** Con las mismas dos orejas adyacentes y sin $m+2$ puntos en posición convexa, tomar $N=|I|>2^m-m-1$. Escribir T para el número de ternas de interiores con exactamente una recta que evita el lado compartido. Entonces
$$
 T\ge N-(2^m-m-1)+
 \begin{cases}
 11 & m=5,\\
 17 & m=6.
 \end{cases}
$$
Así para 33 y 65 puntos, respectivamente, hay al menos 12 y 18 ternas de ese tipo.

Partir I en las componentes conexas del grafo de parejas Y. Son intervalos. Para cada arista ik de Y todo punto j intermedio está unido en Y a i o a k por transitividad de X. Aplicar esto sobre las aristas de un camino cubre el intervalo entre sus extremos. Las parejas entre componentes diferentes son todas X.

Volver a definir las capacidades $K_i$ sobre los sufijos de **componentes**. Si la componente es completa, vale sin cambios el argumento de §§3–4 para su tamaño. En efecto sólo se necesitan Y dentro de la componente actual y X desde ella hacia las posteriores. Si no es completa, tiene una pareja X. Anteponer los dos puntos de esa pareja al máximo arco del sufijo siguiente da un arco, por los signos de §2, aun si sólo queda z. Por ello $K_i\ge K_{i+1}+2$.

En una componente no completa de b puntos hay por lo menos $b-2$ ternas contadas. Son caminos inducidos de dos aristas en Y. Empezar con uno, que existe tomando los tres primeros puntos de un camino mínimo entre no vecinos. Ir añadiendo puntos adyacentes a alguno de los anteriores hasta agotar la componente. Si el punto nuevo ve a todos los anteriores, forma otro camino inducido con dos anteriores no adyacentes. Si no, hay una arista anterior que separa vecinos de no vecinos del nuevo punto por conectividad, y también resulta un camino inducido adicional.

Cada componente no completa consume al menos dos posiciones consecutivas de la lista de §4. Su coste binomial es por tanto al menos 13 en el primer caso y 19 en el segundo. Su tamaño menos el número de ternas que aporta es a lo sumo dos. Al sumar sobre componentes e índices se obtiene la cota para $N-T$, pues hay al menos una componente no completa por el teorema de §1. No se alega optimalidad de las nuevas cifras.

## 6. Testigos enteros

El [programa reproducible](../../experiments/107/lado.py) incluye la enumeración de la tabla y coordenadas enteras explícitas por recurrencia. En cada hueco de la lista de prolongaciones usar el nivel a del nodo correspondiente y su altura h desde las hojas. Elegir como desplazamiento horizontal $10000^h$ y como pendiente $100a+h$. Se traslada toda la lista por 10000 veces su ancho a la derecha y se añade P con abscisas cuadráticas. Para estos dos tamaños se comprueba el resultado final directamente con enteros.

Ejecuté `python3 experiments/107/lado.py`. Los dos testigos pasan el control de posición general, envolvente y pertenencia a ambas orejas. Se comprueba para cada pareja interior que su recta evita el segmento exactamente cuando los índices corresponden a partes distintas. Para el control de convexidad se fija un extremo izquierdo y se calcula la máxima longitud en aristas de cada signo para cada última arista alcanzable desde él. La suma de los máximos de ambos signos en el mismo extremo derecho da el máximo polígono entre esos extremos. Se obtienen 6 y 7 vértices para los tamaños 32 y 64, con coordenadas de a lo sumo 35 y 43 cifras respectivamente.
