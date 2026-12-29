# El máximo con un número dado de filas y suficientes columnas

29 de diciembre de 2026 UTC. Resultado para la [versión propia bipartita de Erdős 810](fuentes.md). Un color es un conjunto de engaño de la matriz de presencia, en el sentido de la [complejidad de comunicación](https://cs-people.bu.edu/mbun/courses/591_F19/notes/lec2.pdf). En efecto, de dos entradas distintas del color al menos una de las dos cruzadas debe ser cero. Si están en una fila o columna común esto es imposible. La restricción en ambas cruzadas para cada pareja es también suficiente para tener coloración propia y todos los rectángulos llenos multicolores.

## Teorema

Sea $B(m,n)$ el máximo número de entradas presentes en una matriz de m filas y n columnas con una coloración de ese tipo en a lo sumo n colores. Sean m,n positivos. Definir
$$
 b_{3k}=2k+\frac{k}{3k+1},\qquad
 b_{3k+1}=2k+1,\qquad
 b_{3k+2}=2k+1+\frac{2k+1}{3k+2}.
$$
Entonces $B(m,n)\le n b_m$. Para todo m hay un entero $N_m$ tal que la igualdad se alcanza para **todos los múltiplos** de $N_m$. Por tanto
$$
                     B(m,n)=n b_m+O_m(1)
$$
al tender n a infinito con m fijo. Esto deja abierta la cuestión de densidad positiva para m comparable con n.

## 1. Dos cuentas de ausencias

Llamar $S_y$ al conjunto de filas presentes en la columna y, y $U_c$ al conjunto de filas que contienen el color c. Añadir colores vacíos hasta tener n. Escribir $s_y=|S_y|$, $u_c=|U_c|$ y $e=\sum_y s_y=\sum_c u_c$. Para cada color c y pareja de filas distintas de $U_c$, al menos una de las dos celdas cruzadas falta. Por tanto
$$
                  \sum_y s_y(m-s_y)\ge\sum_c\binom{u_c}{2}.              \tag{1}
$$
A la izquierda, para cada entrada presente de una columna se pagan las filas ausentes en ella. Cada pago identifica el color, la fila presente y la ausente, de modo que no cubre exigencias de dos parejas diferentes. Así
$$
                2\sum_y s_y^2+\sum_c u_c^2\le(2m+1)e .                \tag{2}
$$
Poner $a=e/n$. Por convexidad $a\le(2m+1)/3$. Para el ajuste entero tomar $h=\lfloor(2m+1)/3\rfloor$, y usar $t^2\ge(2h+1)t-h(h+1)$ para cada entero t. Al sustituir en (2) resulta
$$
                   (6h+2-2m)a\le3h(h+1),
$$
que en los tres residuos da exactamente el límite anunciado.

## 2. De torneos a colores y columnas

Usaremos colores de tamaño h o $h+1$, sólo h si $m=3k+1$. La proporción de tamaño $h+1$ será $\tau=b_m-h$. Para cada tamaño u utilizado, tomar un torneo de u vértices en que los grados de salida difieren a lo sumo en uno. Si u es impar basta el torneo circular en que se apunta a los $(u-1)/2$ vértices siguientes. Si u es par se borra un vértice del torneo circular de orden $u+1$, quedando la mitad de los grados iguales a $u/2$ y los restantes iguales a $u/2-1$.

Usar como colores de tamaño u **todas** las inyecciones de sus u vértices en las m filas, conservando el torneo transportado. Repetir cada inyección el mismo número de veces para ese tamaño. Las repeticiones se consideran colores distintos. Se pueden elegir enteros para que la proporción de ambos tamaños sea la especificada, pues es racional y el número de inyecciones de cada tamaño utilizado es positivo.

Para cada color c y cada fila $x\in U_c$ se quiere colocar una entrada de c en fila x y en una columna cuyo conjunto de filas ausentes $D$ sea exactamente el conjunto de salidas desde x en ese torneo. Así se evitan todas las repeticiones diagonales. Además, en un mismo color nunca se solicita dos veces el mismo D, pues para dos filas una aparece entre las salidas de la otra y no entre las suyas propias.

Llamar $s=m-|D|$ al tamaño de columna exigido. Por simetría bajo todas las permutaciones de filas, para s fijo cada pareja $(D,x)$ con $|D|=m-s$ y $x\notin D$ se solicita el mismo número entero $l_s$ de veces. Por cada D crear exactamente $l_s$ columnas idénticas en soporte. La asignación se completa biyectivamente en cada fila por separado. No hay conflicto, ya que no se ha pedido dos veces D para el mismo color y no se ha pedido dos veces la misma fila en un color.

## 3. Se usa el mismo número de columnas que de colores

Sea N el número total de colores de esa construcción. La cantidad de columnas de tamaño s es el total de peticiones de ese tamaño dividido por s.

* Para $m=3k+1$, cada torneo tiene $2k+1$ filas, todas sus salidas tienen tamaño k y todas las columnas exigidas son de tamaño $2k+1$. Se usan N columnas.
* Para $m=3k$, un torneo de $2k$ filas exige k veces cada tamaño $2k$ y $2k+1$. El de $2k+1$ pide siempre $2k$. Por $k(1-\tau)=(2k+1)\tau$ hay $N\tau$ columnas grandes.
* Para $m=3k+2$, el torneo de $2k+1$ pide sólo $2k+2$. El de $2k+2$ exige $k+1$ veces cada tamaño. De $(k+1)\tau=(2k+1)(1-\tau)$ salen $N(1-\tau)$ columnas pequeñas.

En los dos últimos casos la suma de entradas $Nb_m$ implica que el otro tamaño de columna tiene también el número deseado. Así hay N columnas. Se puede tomar $N_m=N$. Yuxtaponer copias con paletas disjuntas funciona porque las únicas parejas del mismo color pertenecen a la misma copia. Para n arbitrario completar el último resto con columnas vacías. La pérdida es menor que $N_m b_m$.

El [dictamen 34](../review-810-34.md) explicita un período para este procedimiento. El [verificador](../../experiments/810/wide.py) lo usa para una a siete filas y compara los conteos de celdas con los valores previstos y comprueba cada pareja de un mismo color.
