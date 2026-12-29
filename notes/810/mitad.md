# Una cota local de un medio para rectángulos con ciclos de cuatro multicolores

29 de diciembre de 2026 UTC. Resultado parcial del [problema 810 de Erdős](https://erdosproblemaday.com/problem/810). Véanse [fuentes y alcance](fuentes.md). La coloración propia de una matriz con todos los rectángulos completos multicolores es la variante B de [Gyárfás y Sárközy, pregunta 1.3](https://users.renyi.hu/~gyarfas/Cikkek/204_studia.pdf#page=4). Su pregunta es si el número de entradas presentes debe ser subcuadrático. La [reducción por el grafo de conflictos de Davis](https://itsdavis.com/solved-conjectures/results/erdos-810-typical-latin/latin-profile/) permite pasar a una coloración propia conservando una fracción positiva. Para obtener aquí un coeficiente en el grafo original se conserva todo salvo un error subcuadrático.

## Resultado

Sea A una matriz cero-uno de hasta n filas y hasta n columnas. Asignar a cada uno de A uno de a lo sumo n colores. Si las cuatro entradas de cada rectángulo de unos en dos filas y dos columnas distintas reciben cuatro colores distintos, se tiene, **uniformemente** en los conjuntos de filas X y columnas Y,
$$
 \sum_{x\in X,y\in Y} A_{xy}\le \tfrac12|X||Y|+o(n^2).                     \tag{1}
$$
En particular, en el grafo original de n vértices y a lo sumo n colores, el máximo número de aristas cumple
$$
                            M(n)\le n^2/4+o(n^2).                          \tag{2}
$$
Esta cota no excluye una densidad positiva menor. No se afirma que la constante sea óptima.

## 1. Quitar repeticiones incidentes

En cada fila y para cada color emparejar arbitrariamente todas sus entradas de ese color salvo a lo sumo una. Una pareja de columnas que aparece en un emparejamiento de una fila no tiene otro vecino común en el lado de las filas, pues produciría el rectángulo prohibido. En particular esa pareja sólo se ha usado una vez.

Para cada pareja, con sus columnas en orden creciente, formar un triángulo entre la fila, la primera columna en una copia de las columnas y la segunda en otra copia. El grafo unión de esos triángulos tiene a lo sumo $3n$ vértices. Los triángulos son disjuntos en aristas por el emparejamiento y la unicidad de cada pareja. No hay triángulos adicionales, pues cualquier arista entre dos columnas ya tiene designada la única fila que es vecina de ambas. Hay $O(n^2)$ triángulos y se necesita borrar al menos una arista por cada uno para suprimirlos. El [lema de eliminación de triángulos](https://arxiv.org/abs/1006.1300) da por tanto $o(n^2)$ parejas. Suprimir sus dos entradas garantiza que cada color aparece a lo sumo una vez en cada fila. Repetir por columnas en la matriz restante. La pérdida total es $o(n^2)$ y queda una coloración propia.

Basta ahora probar (1) en una matriz propia de dimensiones arbitrarias a lo sumo n. Tomar una submatriz conserva las propiedades y el argumento de la sección siguiente da un error uniforme.

## 2. El desequilibrio en un grupo de filas

Fijar $0<\eta\le1/2$. Escribir X,Y para todas las filas y columnas de la submatriz considerada y suponer
$$
 \sum_{x,y} A_{xy}>\tfrac12|X||Y|+\eta n^2.                              \tag{3}
$$
Para una partición de X en grupos no vacíos P, escribir $a=|P|$ y
$$
 p_P(y)=a^{-1}\sum_{x\in P}A_{xy},\qquad
 d_y=(p_P(y)-1/2)_+,\qquad D_P=\sum_{y\in Y}d_y,\quad Y_P=\{y:d_y>0\}.
$$
La matriz W de promedios tiene entradas $W_{xy}=p_P(y)$ en las filas de P. Por (3), $\sum_P aD_P>\eta n^2$.

Fijar P. Dentro de $P\times Y_P$, las entradas de un color i forman un emparejamiento de tamaño $m_i$ entre conjuntos $U_i,V_i$. Para dos de esas entradas puede estar presente **a lo sumo una** de las dos cruzadas. Así
$$
 \sum_{x\in U_i,y\in V_i}A_{xy}\le m_i+\binom{m_i}2 .
$$
Restando de la suma de W sobre el mismo rectángulo,
$$
 \Delta_i:=\sum_{x\in U_i,y\in V_i}(W_{xy}-A_{xy})
 \ge m_i\sum_{y\in V_i}d_y-\tfrac12m_i .
$$
Poner $s_i=\sum_{y\in V_i}d_y$. Se tiene $m_i\ge2s_i$ y, por coloración propia de cada columna,
$$
 \sum_i s_i=a\sum_{y\in Y_P}p_P(y)d_y\ge aD_P/2 .
$$
Como $\sum_i m_i\le an$, Cauchy–Schwarz en los n colores, con ceros si hace falta, da
$$
                    \sum_i\Delta_i\ge \frac{a^2D_P^2}{2n}-\frac{an}2.       \tag{4}
$$

## 3. Refinar sólo las filas

Sea K el número de grupos de la partición. Operar sólo en los grupos con $a\ge\eta n/K$. Los otros suman menos de $\eta n$ filas, por lo que
$$
                  \sum_{P\ \mathrm{usado}} aD_P>\eta n^2/2.              \tag{5}
$$
En cada grupo usado elegir uniformemente sin reemplazo $r=\lfloor n/a\rfloor$ colores de los n y refinar P según la pertenencia o no a cada uno de los r conjuntos $U_i$ elegidos. No se refinan las columnas. Denotar por $W'$ la nueva matriz de promedios. Hay a lo sumo
$$
                         K\,2^{\lceil K/\eta\rceil}
$$
grupos nuevos en total. Formar la matriz T de multiplicidades, sumando los indicadores de los rectángulos $U_i\times V_i$ elegidos en cada grupo usado. En los grupos ignorados T es cero. Para el producto interno usual de matrices, sin normalizar,
$$
       \langle W-W',T\rangle=\langle W-A,T\rangle.                         \tag{6}
$$
En efecto cada $U_i$ usado es una unión de grupos nuevos y el promedio en cada columna se conserva sobre ellos.

Como $1/(2a)\le r/n\le1/a$, de (4), aplicando el factor inferior al término positivo y el superior a la pérdida, se deduce
$$
 \begin{aligned}
 \mathbb E\langle W-W',T\rangle
 &\ge \frac1{4n}\sum_{P\ \mathrm{usado}}aD_P^2-K n/2\\
 &\ge \eta^2 n^2/16-K n/2 .
 \end{aligned}                                                            \tag{7}
$$
En el último paso se usaron (5) y $\sum a\le n$. Si $n\ge16K/\eta^2$ esta cantidad es al menos $\eta^2 n^2/32$.

Para cada par $(x,y)$ en un grupo usado, a lo sumo a de los n colores pueden tener $y\in V_i$. El número de esos colores en la muestra tiene esperanza a lo sumo uno. Su segunda potencia factorial tiene esperanza a lo sumo uno, pues la probabilidad de seleccionar dos colores concretos distintos es $r(r-1)/(n(n-1))\le(r/n)^2$. Ese número domina a $T_{xy}$, así que
$$
                           \mathbb E\|T\|_F^2\le2n^2 .
$$
Por Cauchy–Schwarz en las entradas y la elección aleatoria, (6) y (7) implican
$$
             \mathbb E\|W'-W\|_F^2\ge \eta^4 n^2/2048.                    \tag{8}
$$
Aquí $\|\cdot\|_F$ es la norma de Frobenius. Por ortogonalidad del promedio anterior con su incremento, $\|W'\|_F^2=\|W\|_F^2+\|W'-W\|_F^2$. Existe por tanto un refinamiento que mejora la energía en al menos el lado derecho de (8).

## 4. Terminar el argumento

Poner $K_0=1$, $K_{i+1}=K_i2^{\lceil K_i/\eta\rceil}$ y $J=\lfloor2048\eta^{-4}\rfloor+1$. Si $n\ge16K_J/\eta^2$, empezando con la partición trivial se puede repetir J veces el incremento garantizado por (8). Es imposible porque todos los promedios están en $[0,1]$ y la energía nunca supera $n^2$. Así se excluye (3) para todo n suficientemente grande, de manera independiente de X,Y. Vuelve a añadirse la pérdida subcuadrática de la sección 1 para obtener (1).

Para un grafo simple usar dos copias de sus vértices, una en cada lado, y poner una entrada de su color por cada orientación de cada arista. Un rectángulo completo exige cuatro vértices distintos por ausencia de lazos, de modo que vale la hipótesis de los cuatro colores. Tomar ambas partes enteras en (1) cuenta cada arista dos veces y da (2).
