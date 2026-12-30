# Límite de las parametrizaciones por productos de formas lineales

30 de diciembre de 2026. [Búsqueda y alcance](frontera.md).

Sean $h_1,\ldots,h_4$ formas binarias racionales no nulas de igual grado $d>0$, sin factor común a todas, con $\sum h_i^3=0$. Excluir cancelaciones por parejas $h_i=-h_j$. En la aplicación se cambian los signos de las dos raíces interiores. Sean R los puntos racionales **distintos** de la recta proyectiva donde se anula alguna coordenada, y T los puntos no racionales del mismo tipo, contados sobre el cierre algebraico y sin multiplicidad. Entonces
$$
                       |R|\le d,\qquad |R|+|T|\ge d+2 .
$$
En particular no existe una parametrización de este tipo con las cuatro formas descompuestas en factores lineales sobre los racionales. Se permiten factores repetidos.

## Prueba

En cada punto de R se anulan exactamente dos coordenadas. Tres ceros forzarían cuatro, y un único cero daría una solución racional no trivial de la ecuación de Fermat de exponente tres. Las otras dos coordenadas son opuestas. Así todos esos puntos anulan $S=\sum_i h_i$. El polinomio S no es nulo, porque la identidad $h_4=-h_1-h_2-h_3$ daría $(h_1+h_2)(h_2+h_3)(h_3+h_1)=0$. Esto prueba la primera cota.

Sobre los complejos los cuatro cubos generan un espacio de dimensión tres. La dimensión uno contradiría la falta de factor común. Si la dimensión fuera dos, elegir dos cubos independientes como base. Un tercero con ambas coordenadas no nulas en esa base daría una aplicación no constante de la recta proyectiva a una cúbica plana diagonal lisa, imposible por Riemann–Hurwitz. En efecto, se divide antes el factor común de las tres formas y el cociente de las dos primeras sigue siendo no constante. Si todos los cubos estuvieran en una de las dos rectas coordenadas, la relación habría de cancelar por parejas, que para formas racionales implica signos opuestos. Así cualesquiera tres cubos son una base por la relación dada.

Mover el infinito fuera de los ceros y deshomogeneizar. El Wronskiano de tres de los cubos, usando derivadas de órdenes cero a dos, es no nulo, de grado a lo sumo $9d-6$. Basta triangular la base por grados, de máximos $3d,3d-1,3d-2$, y en el término superior usar Vandermonde en los tres grados distintos. Cambiar la terna sólo multiplica el Wronskiano por una constante no nula.

En cada cero usar una terna que contenga todas las formas allí nulas, una o dos, y llamar m a la suma de sus multiplicidades antes de tomar cubos. Cada término del determinante tiene orden al menos $3m-3$ en ese punto, pues todas las derivadas juntas restan a lo sumo tres. Sumando,
$$
                 12d-3(|R|+|T|)\le 9d-6 .
$$
Queda probada la segunda cota.

## Alcance

La misma exclusión vale en cualquier número de variables para formas racionales de igual grado, tras dividir factores comunes y restringir a una recta racional genérica. El lugar de base tiene codimensión al menos dos, de modo que una recta genérica lo evita y preserva tanto el grado como la ausencia de cancelaciones idénticas. La escisión se preservaría en tal recta. En dos variables, si cada forma es libre de cuadrados, los factores lineales sólo pueden sumar grado $2|R|\le2d$ de los $4d$ disponibles.

Para una parametrización por funciones racionales de una variable que sean cocientes de productos de factores lineales racionales, basta tomar denominador común, homogeneizar y dividir el máximo factor común de las cuatro coordenadas. Sólo puede quedar una cuaterna proporcional a otra constante o una cancelación trivial. Esto no descarta familias con factores cuadráticos ni argumentos sin parametrización.
