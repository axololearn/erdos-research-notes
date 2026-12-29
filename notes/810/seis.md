# Catorce vértices por lado en grado seis

29 de diciembre de 2026 UTC. Resultado parcial asistido por ordenador para [Erdős 810](fuentes.md). Para la variante de [coloraciones B perfectas](perfectas.md), [Gyárfás, Sárközy y Wagner](https://doi.org/10.1016/j.disc.2026.115005) dan [el intervalo de 12 a 14 para el grado seis](https://eurekamag.com/research/102/778/102778796.php). Se determina aquí el valor dentro de ese intervalo. Se incluye también un certificado propio para el extremo superior, ya conocido. La pregunta asintótica permanece abierta.

**Teorema.** El menor m para el cual existe un grafo bipartito 6-regular de m vértices por lado con una coloración propia de seis colores en que cada ciclo de cuatro usa cuatro colores es
$$
                                    f(6)=14 .
$$

## Reducción a conjuntos de filas

Un color cualquiera es un emparejamiento perfecto. Ordenar las filas y columnas para poner ese color en la diagonal. Sea A la matriz binaria de presencia de aristas. Para $i\ne j$, las entradas $A_{ij},A_{ji}$ no pueden valer uno a la vez. Marcar la pareja $\{i,j\}$ como hueco si ambas valen cero. En las demás parejas hay que orientar una arista, con $i\to j$ si $A_{ij}=1$. Cada índice tiene cinco entradas y cinco salidas fuera de la diagonal. Así, el grafo D de huecos es regular de grado $m-11$. Por [la exclusión del orden 2d−1](perfectas.md) basta descartar los órdenes doce y trece para la cota inferior.

* Para doce, D es un emparejamiento perfecto. Numerar consecutivamente sus parejas.
* Para trece, D es una unión disjunta de ciclos simples. Enumerar las particiones de trece en partes de al menos tres en orden no creciente. Cada partición se realiza con ciclos consecutivos en ese orden. Esto cubre todas las posibilidades mediante una permutación simultánea de filas y columnas.

Escribir $A_i$ para las columnas en la fila i y $B_i$ para las filas en la columna i. Los dos conjuntos están ligados por
$$
                   B_i=\{i\}\cup([0,m-1]\setminus(A_i\cup D_i)),
$$
donde $D_i$ es el conjunto de vecinos de i en D. Para cada i hay $\binom{10}{5}=252$ posibilidades de $A_i$ que contienen i y evitan sus huecos. Exigir para toda pareja $i\ne j$
$$
        |A_i\cap A_j|,\ |B_i\cap B_j|\ \le 3-{\bf1}_{\{i,j\}\in D}.            \tag{1}
$$
En efecto en el rectángulo de dos filas y todas sus columnas comunes los colores son mutuamente distintos. Dos entradas en fila o columna común tienen colores diferentes por propiedad de la coloración, y dos opuestas están en un ciclo de cuatro. Sólo hay seis colores. Si la pareja es un hueco, ninguna entrada diagonal pertenece al rectángulo y sólo quedan cinco colores. La misma prueba se aplica a las columnas.

## Comprobación exhaustiva

En [orders.cpp](../../experiments/810/orders.cpp) las filas se recorren en orden, guardando también la columna correspondiente completa en cuanto se conoce la fila. Para cada $j<i$ se exige $j\in A_i$ si y sólo si $i\in B_j$. Se descartan las violaciones de (1) respecto de cada índice anterior. Cuando se cubren todos los índices se han enumerado todas las matrices candidatas, sin introducir hipótesis sobre diseños ni sobre la simetría de sus coloraciones.

Por defecto, en la primera fila se conserva el menor patrón binario dentro de cada componente de D, bajo rotaciones y reflexiones que fijan el índice cero si pertenece a esa componente. Se trata de permutaciones independientes de los índices que fijan la fila cero y preservan D. Son válidas igualmente para una pareja. La opción de compilación ALL_ROWS prescinde de este ahorro. Las dos ejecuciones se detallan abajo.

Dada A, hay que cubrir su parte fuera de la diagonal por cinco permutaciones. Para el color siguiente se toma la primera celda libre de la fila cero, lo que sólo fija el orden de los nombres de los colores que quedan. En las filas aún por cubrir por este color se elige aquella con menos columnas posibles y se ensayan todas esas columnas. Elegir $(r,c)$ impide repetir c y, en cada fila j pendiente con $c\in A_j$, impide todas las columnas de $A_r$. Son exactamente los conflictos incidentes y las diagonales repetidas de un ciclo completo. Para detectar las cruzadas se usa **todo** A, incluso las entradas ya coloreadas. Al completar una permutación, eliminar sus celdas de las libres y seguir con el próximo color. La salida registra cuántas veces se completaron k colores adicionales en cada nivel. El último contador, el de cinco, decide existencia.

El siguiente cuadro presenta los contadores de soportes (k igual a cero), uno y dos colores adicionales. No se alcanzan tres en ninguna fila. Las dos ternas se refieren a enumerar con y sin la reducción de la primera fila. Se cuentan nodos de búsqueda, por lo que no se pretende que dos nodos distintos den soluciones no isomorfas.

| Componentes de D | Con reducción | Sin reducción |
|---|---:|---:|
| 2 + 2 + 2 + 2 + 2 + 2 | 3936, 720, 240 | 33792, 5760, 1920 |
| 13 | 1940, 19, 0 | 3880, 41, 0 |
| 10 + 3 | 1336, 0, 0 | 6600, 0, 0 |
| 9 + 4 | 140, 0, 0 | 864, 0, 0 |
| 8 + 5 | 268, 0, 0 | 2400, 0, 0 |
| 7 + 6 | 627, 1, 0 | 6888, 12, 0 |
| 7 + 3 + 3 | 2144, 16, 0 | 26208, 144, 0 |
| 6 + 4 + 3 | 200, 0, 0 | 2304, 0, 0 |
| 5 + 5 + 3 | 424, 4, 0 | 10800, 48, 0 |
| 5 + 4 + 4 | 712, 36, 0 | 11520, 480, 0 |
| 4 + 3 + 3 + 3 | 2304, 0, 0 | 20736, 0, 0 |

Reproducir desde la raíz del proyecto con un compilador de C++17 compatible con las operaciones de bits de GCC o Clang.

~~~sh
c++ -std=c++17 -O3 experiments/810/orders.cpp -o /tmp/ep810-orders
/tmp/ep810-orders
c++ -std=c++17 -O3 -DALL_ROWS experiments/810/orders.cpp -o /tmp/ep810-all
/tmp/ep810-all
~~~

## Un certificado para catorce

Usar los índices de 0 a 13. Sea $G=\mathbb Z/3\times\mathbb Z/2$ y numerar sus elementos por $a+3b$ para $(a,b)\in G$. G actúa por traslación en las filas 2 a 7 y 8 a 13, identificando cada bloque de seis en ese orden con G. Las filas 0 y 1 son fijas. Actúa también por traslación en los bloques de columnas 0 a 5 y 6 a 11, y por la segunda coordenada en las columnas 12 y 13. Para el color cero usar las imágenes sucesivas de las catorce filas
$$
                  (0,6,1,9,12,10,2,11,3,8,13,7,5,4).
$$
Para el color g trasladar las parejas fila-columna de esa permutación por g con las acciones indicadas. [order14.py](../../experiments/810/order14.py) verifica la disyunción, las condiciones de las filas y columnas y los $\binom{14}2^2=8281$ rectángulos. Los 150 presentes tienen cada uno cuatro colores diferentes. La búsqueda opcional reconstruye el testigo desde las dos acciones. Durante esa búsqueda basta evitar cruzadas prohibidas en el color cero porque el soporte de las órbitas parciales es invariante y todos los colores son trasladados de cero. La verificación final comprueba los seis directamente.

~~~sh
python3 -B experiments/810/order14.py --search
~~~

La cota inferior es una prueba por enumeración finita reproducible. La superior necesita sólo el certificado de catorce. Ninguna de las dos estima el crecimiento de $f(d)$ en grados arbitrariamente grandes.
