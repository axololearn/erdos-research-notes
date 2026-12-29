# Inercia exacta de las esquinas en un ejemplo de dos tamaños

29 de diciembre de 2026 UTC. Contraste de la [compresión de esquinas](esquinas.md) y de la [ponderación](pesos.md) en el ejemplo [mixto](mixta.md), sin librerías numéricas de terceros. No es una prueba del comportamiento asintótico.

Desde la raíz de la investigación, ejecutar `python3 -B experiments/734/esquinas.py` para reproducir la [salida](../../experiments/734/esquinas.txt). El [programa](../../experiments/734/esquinas.py) usa los ejes $y=0$ e $y=x$, sin el origen, en los cuerpos de 4, 8, 16, 32 y 64 elementos. Se compara el peso constante uno con el peso $q/k_{ij}$ de valores uno y dos. El diseño tiene frecuencias de tamaños de orden n, de modo que no se le aplica la hipótesis $M=O(q)$.

Cada punto exterior z ocupa un emparejamiento parcial en el rectángulo. Comprimir a vectores constantes por fila y por columna sin normalizar. Para dos filas distintas, cada z presente en ambas aporta el producto de sus pesos en las dos posiciones. La misma fórmula vale entre columnas y ambas diagonales valen cero. Para fila i y columna j, un punto z en la casilla ij aporta
$$
 w_{ij}\left(\sum_{ab\colon z\in L_{ab}}w_{ab}-w_{ij}\right).
$$
En efecto, tras el intercambio de esquinas se elige la otra arista del emparejamiento. Se comprueban estas tres sumas por enumeración directa de las parejas de casillas cuando $q\le16$.

En cada eje se toma la base de diferencias contra el último vector. La matriz de productos escalares de las funciones de las casillas es el bloque diagonal B formado por dos copias de $(q-1)(\operatorname{Id}+J)$ de dimensión $q-2$, con J de unos. Sea H la matriz de la forma de adyacencia en esas bases. Para $s=0$ y $s=\lfloor q^{3/2}/4\rfloor$ se cuentan los autovalores de la compresión ortonormal menores que $-s-1/257$ usando los cambios de signo de los menores principales iniciales de
$$
 257 H+(257s+1)B.
$$
Ningún menor inicial es cero. Reducido módulo 257 es el de B y el determinante de una pieza inicial de tamaño m es $(q-1)^m(m+1)$, no divisible por 257. La eliminación entera de Bareiss comprueba los residuos cero en cada división. Los cocientes de determinantes consecutivos son los pivotes de una factorización por congruencia triangular, de donde sale el recuento.

En el ejemplo de 64 elementos por eje, sin pesos hay 22 autovalores por debajo de $-128-1/257$ entre las 124 dimensiones de la compresión. Con los dos pesos no hay ninguno tan bajo en esa compresión, aunque las 124 direcciones siguen por debajo de $-1/257$. La prueba sólo da un control sobre un subespacio. En particular el último resultado no asegura que el grafo completo admita la corrección pedida en el teorema de pesos.
