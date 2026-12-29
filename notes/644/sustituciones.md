# Sustituir cada elemento de una base por una familia arbitraria

29 de diciembre de 2026 UTC. Resultado parcial sobre la segunda pregunta de [Erdős 644](https://erdosproblemaday.com/problem/644). Se usa el parámetro $c_r$ de [familias completas](https://erdosproblems.ai/wiki/research/erdos_644/complete_families), el método de [Plasma AI para matroides](https://erdosproblems.ai/wiki/research/erdos_644/matroid_base_families) y las reglas de [selección ordenada](preferencias.md). No se suponen simetrías, grado de extensión ni propiedad local en las familias que sustituyen a los elementos.

## Resultado

Fijar $r\ge3$. Todas las familias son finitas. Sea M un matroide de rango positivo sobre un conjunto finito de índices I y sea $\mathcal A$ una familia no vacía de bases cerrada bajo intercambios preferentes. Esto significa que hay un orden lineal de I en el cual sustituir un índice por otro anterior, si el resultado es base, conserva la pertenencia a $\mathcal A$. Se permite tomar todas las bases de M.

A cada índice i asociar una familia no vacía $\mathcal H_i$ de conjuntos no vacíos de rango $k_i$, en un suelo $V_i$. Los suelos son disjuntos. Formar
$$
  \mathcal H=
  \left\{\ \bigcup_{i\in A}E_i:
                  A\in\mathcal A,\quad E_i\in\mathcal H_i\ (i\in A)\ \right\}.
$$
Poner
$$
             K=\max_{B\text{ base de }M}\sum_{i\in B}k_i,
             \qquad W=\max_{i\in I} k_i.
$$
En K se incluyen aun las bases no permitidas. Cuando se permiten todas, K es exactamente el rango de $\mathcal H$. También es el rango si todos los $k_i$ son iguales.

**Teorema.** Si $\mathcal H$ cumple $P_r$, es decir, si toda selección de a lo sumo r miembros se corta con dos puntos como máximo, se tiene
$$
             \tau(\mathcal H)\le c_r K+2^{r-1}aW.                       \tag{1}
$$
Los enteros $m,a$ sólo dependen de r y se definen en la prueba. Para siete se obtiene
$$
                        \tau(\mathcal H)\le 3K/4+6W.                   \tag{2}
$$
Así el máximo dividido por K tiende a $c_r$ dentro de esta clase si se prescribe cualquier cota $1\le W\le h(K)=o(K)$. La afirmación se refiere al máximo con presupuesto K, no al límite para cada sucesión individual. Para la cota inferior se pueden tomar familias locales de un solo punto y todas las bases del matroide uniforme de rango K en $\lceil K/(1-\lambda_r)\rceil-1$ elementos, como en [el corolario sobre preferencias](preferencias.md). El mismo límite vale si sólo se admiten todas las bases y se exige uniformidad de las familias locales.

## Reducción por emparejamientos

En cada familia local escoger un emparejamiento maximal por inclusión $D_{i1},\dots,D_{ip_i}$. Sus miembros son dos a dos disjuntos y su unión es transversal de la familia local. El tamaño de cada uno no supera $k_i$. Hacer $p_i$ copias paralelas del índice i en el matroide. Formalmente un conjunto de copias es independiente si tiene proyecciones distintas y el conjunto proyectado es independiente en M. Esto da un matroide por el axioma de aumento en M. Las copias de un lazo siguen siendo lazos. Ordenar las copias por el orden de los índices, desempatando arbitrariamente dentro de cada grupo.

Sea $\mathcal B$ la familia de bases en las copias cuya proyección pertenece a $\mathcal A$. Hereda el cierre preferente. Un intercambio dentro de un grupo no cambia la proyección y uno entre grupos es un intercambio preferente entre los índices. Además $\mathcal B$ cumple $P_r$. Para cada base de copias elegida, tomar la unión de los $D_{ij}$ cuyas copias aparecen en ella. Por definición esas uniones pertenecen a $\mathcal H$. Dos puntos que las corten determinan a lo sumo dos copias, pues los $D_{ij}$ son disjuntos incluso entre grupos. Se omiten los puntos fuera de todos los $D_{ij}$.

Dar a cada copia de i peso $k_i$. Toda transversal minimal T de $\mathcal B$ consiste en grupos completos de copias. En efecto, si incluye una copia y deja fuera otra del mismo grupo, el testigo de minimalidad que sólo toca la primera admite una sustitución por la segunda y dejaría de estar cortado. Los índices de los grupos completos de T cortan todas las bases permitidas originales. En cada uno de esos grupos tomar la unión del emparejamiento local. Así se corta cada miembro de $\mathcal H$, con coste a lo sumo el peso de T. Por tanto
$$
                       \tau(\mathcal H)\le\min_T w(T).                 \tag{3}
$$
El peso de cualquier conjunto independiente en el nuevo matroide es a lo sumo K, por extensión a una base y por la definición del presupuesto.

## Cuentas con pesos

El número $\lambda_r$ es la menor carga máxima de una distribución sobre una familia dos a dos intersectante de subconjuntos no vacíos de $[r]$, donde la carga de una coordenada es la probabilidad de que aparezca. Como en [preferencias](preferencias.md), usar un multiconjunto de m máscaras de omisión con a apariciones de cada coordenada y $a/m=\lambda_r$, de manera que $d=m-a>0$ y $c_r=a/d$. El mínimo se alcanza por programación lineal racional y las cargas inferiores se igualan añadiendo coordenadas a las máscaras.

Procesar las copias en orden. En cada una de r filas aceptar la copia si aumenta el rango y la máscara de omisión elegida no contiene esa fila. Llamar activas a las filas donde aumenta el rango. Para cada posible conjunto de filas activas guardar m acumuladores de peso, inicialmente cero. Seleccionar la máscara cuyo acumulador en ese grupo de filas activas sea menor y añadirle el peso actual. La diferencia entre dos acumuladores de ese grupo es a lo sumo W por inducción.

Fijar una fila. Para cada conjunto activo que la contiene, el peso N de sus omisiones activas y el peso P de sus aceptaciones en ese grupo cumplen
$$
                N/a-P/d\le W
$$
por comparación de los promedios de los a y d acumuladores. Sumando los $2^{r-1}$ grupos, ahora con N y P totales para esa fila, resulta
$$
                  N\le c_r P+2^{r-1}aW.                              \tag{4}
$$

Dos copias no pueden cortar las r filas aceptadas, por la intersección de sus máscaras. Así alguna fila no contiene ningún miembro de $\mathcal B$. Su complemento contiene una transversal minimal T de $\mathcal B$. Toda copia $v\in T$ estuvo activa en esa fila. Para verlo, tomar una base permitida que corte T sólo en v. El cierre de los demás elementos de la base es un hiperplano que contiene todas las copias anteriores exteriores a T, pues una exterior anterior fuera de él permitiría sustituir v y evitar T. Ese hiperplano contiene en particular las aceptaciones anteriores y no contiene a v. En esta fila tenemos $w(T)\le N$ y $P\le K$. Las desigualdades (3) y (4) prueban (1).

## Siete filas

Usar las siete líneas de Fano como máscaras. Para un peso actual w escribir $u=w/W\in(0,1]$. La cuenta de cada fila aumenta en $4u$ por omisión activa y disminuye en $3u$ por aceptación. Separar las cuentas de pasos con las siete filas activas de los demás pasos.

En los pasos completos usar los siete acumuladores de peso y escoger siempre el menor. Cada fila se omite en tres de las líneas. La diferencia entre el promedio de los tres acumuladores que la omiten y el de los cuatro que la aceptan es como máximo W. La cuenta normalizada de esa fila en los pasos completos es por tanto a lo sumo doce.

En los pasos parciales poner $q=28/25$ y $\Phi=\sum_i q^{z_i}$ para las cuentas parciales $z_i$, inicialmente nulas. Escoger una fila inactiva y entre las tres líneas por ella elegir la de menor peso activo, usando como peso de cada fila activa $q^{z_i}$. El peso activo seleccionado es a lo sumo un tercio del peso activo total. Puesto que
$$
                  q^{4u}+2q^{-3u}\le3\qquad (0\le u\le1)
$$
por convexidad y evaluación en los extremos, el mismo cálculo de [las dos fases](secuencias.md) muestra que $\Phi$ no aumenta. Antes de todo incremento, $q^{z_i}\le\Phi/3\le7/3<q^8$. Después $z_i<12$. La suma de ambas cuentas es a lo sumo 24. En unidades originales, $4N-3P\le24W$. Usar la misma fila y la misma transversal minimal que en la prueba de (4), ahora para la elección nueva, prueba (2).

## Alcance de la sustitución

La reducción usa que todas las elecciones de los emparejamientos locales para una base permitida se realizan. Si se correlacionan arbitrariamente las elecciones entre suelos, sus uniones podrían faltar y ya no queda demostrada la propiedad local para las copias. El error es sublineal cuando $W=o(K)$. No se ha reducido toda familia de rango K a una sustitución de este tipo.
