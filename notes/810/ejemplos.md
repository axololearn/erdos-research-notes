# Treinta certificados de una sola órbita de colores

29 de diciembre de 2026 UTC. Datos finitos para [Erdős 810](fuentes.md), con la convención de [órbitas](orbitas.md). Para cada grupo cíclico de orden n entre 3 y 29 y para los grupos binarios elementales de órdenes 4, 8 y 16 se exhibe un conjunto de diferencias D de tamaño $k\ge n/2$ y una coloración con n colores del soporte de D en la que cada rectángulo completo es multicolor. El rango es finito. Quedan sin decidir la optimalidad y la posibilidad de continuar con densidad acotada inferiormente.

## Cómo leer un certificado

Por ejemplo, en el grupo cíclico de orden 29 tomar, en el orden dado,
$$
\begin{aligned}
 d&=(0,1,2,3,4,5,6,7,9,12,13,14,17,20,22),\\
 x&=(0,5,2,20,7,10,15,13,21,25,18,12,11,19,14).
\end{aligned}
$$
Para cada índice i poner una arista de color g entre la fila $g+x_i$ y la columna $g+x_i+d_i$, para cada g del grupo. La diferencia determina i y luego la fila determina g. Hay así $nk=435$ aristas en un grafo bipartito de 58 vértices. En este ejemplo se pueden refinar los colores hasta usar 58, pues separar aristas de un color en colores nuevos nunca introduce repeticiones.

La búsqueda toma $d_1=x_1=0$ y mantiene los posibles valores de cada $x_j$. Si ya se fijó $x_i$, descarta $x_j=x_i+t$ cuando **ambas** diferencias
$$
                          d_j+t,\quad d_i-t
$$
están en D. Son las diferencias en las cruzadas de dos aristas de color cero. Esto descarta también dos aristas con la misma fila o con la misma columna. Por traslación se descartan las repeticiones de cualquier color.

## Reproducción

En el directorio [de experimentos](../../experiments/810/) hay dos archivos, [cíclicos](../../experiments/810/cyclic.txt) y [binarios](../../experiments/810/binary.txt). Cada línea contiene n, k, la marca YES, dos contadores de la búsqueda y, separadas por barras verticales, las dos listas d y x. En el caso binario se usa la suma bit a bit módulo dos.

Desde la raíz, para regenerar dos ejemplos y verificar todos los certificados guardados, ejecutar

~~~sh
c++ -std=c++17 -O3 experiments/810/orbit.cpp -o /tmp/erdos810-orbit
/tmp/erdos810-orbit 29 15
/tmp/erdos810-orbit 16 9 binary
python3 -B experiments/810/check_orbits.py
~~~

El [verificador](../../experiments/810/check_orbits.py) no usa la poda del [generador](../../experiments/810/orbit.cpp). Expande las matrices, comprueba grados y colores en filas y columnas y cuenta para cada pareja de filas todas las parejas de columnas comunes. En cada uno de esos rectángulos exige cuatro colores distintos. Además cuenta las cuádruplas ordenadas de igual diferencia en $\{(d_i,x_i)\}$.

| Grupo | k | Rectángulos completos | Energía |
|---|---:|---:|---:|
| Cíclico de orden 29 | 15 | 10092 | 487 |
| Binario elemental de orden 16 | 9 | 1152 | 441 |

La energía de estos dos casos sirve para comprobar la convención de conteo. No proporciona una estimación asintótica.

La [revisión de antecedentes](frontera.md) muestra que los parámetros cíclicos 18 con 10, 21 con 12 y 27 con 14 ya se deducen por doble cubierta de circulantes propios conocidos. Se mantienen como ejemplos reproducibles.
