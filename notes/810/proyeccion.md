# Grado 36 mediante proyección sobre las constantes de cada ciclo

29 de diciembre de 2026 UTC. Extensión de la [prueba por ciclos](ciclos.md) en la [variante perfecta](perfectas.md) de Erdős 810. La cuenta finita utiliza el programa de esa prueba con una opción adicional para una de las ocho listas de longitudes.

**Resultado.** Se tiene $f(36)\ge73$.

## 1. Ocho listas

Si $f(36)=72$ existe una pareja de colores con algún ciclo de longitud mayor que dos. Según [ciclos, §1](ciclos.md#1-una-pareja-de-colores), al dividir las multiplicidades entre dos se obtiene una partición de 18 en números de 2 a 9 de igual valoración en dos, omitiendo la partición en doses. Las posibilidades, todavía con multiplicidades divididas, son
$$
  (9,9),\quad (9,3^3),\quad (7,5,3,3),\quad (6^3),\quad
  (6,6,2^3),\quad (6,2^6),\quad (5^3,3),\quad (3^6).
$$
En efecto para longitudes pares sólo sirven el dos y el seis por el residuo de 18 módulo cuatro. Para impares hay dos, cuatro o seis sumandos y se listan en orden decreciente. Las siete primeras se recorren con las mismas podas que para grado 32. En ninguna se obtiene una matriz terminal.

## 2. El caso de doce ciclos de longitud tres

En la matriz S de [ciclos, §2](ciclos.md#2-bloques-determinados-por-palabras-de-signos) los bloques diagonales tienen filas cíclicas de suma uno, con primera fila $(1,1,-1)$. Los de fuera de la diagonal tienen la forma $a(x+y\bmod 3)$ con $a\in\{-1,1\}^3$, y suman lo mismo en cada fila y cada columna. El subespacio de vectores constantes dentro de cada ciclo es invariante tanto por S como por su traspuesta. En la base ortonormal de indicadores normalizados la matriz de la restricción es $I+T$, donde T es antisimétrica y su entrada ij fuera de la diagonal es la suma de la palabra de ese bloque. Entonces
$$
               (I+T)(I-T)=36I,\qquad TT^\top=35I .
$$
Cada fila tiene once posiciones fuera de la diagonal, con magnitudes uno y tres. Así exactamente tres entradas tienen magnitud tres porque $11+8\cdot3=35$.

El [código de la proyección](../../experiments/810/project.hpp) elige sucesivamente las entradas de T por encima de la diagonal. Por conjugación simultánea por signos constantes en cada ciclo se puede imponer primera fila positiva fuera de la diagonal. Entre columnas consecutivas aún no procesadas e iguales en todas las filas completadas de T se exige orden creciente no estricto de la nueva entrada. Corresponde a permutar los ciclos respectivos en ambos lados antes de fijar palabra alguna. Se controla que pueda completarse la cuenta de magnitudes tres tanto para la fila i como para la columna j al elegir la entrada ij, usando que quedan $11-j$ y $10-i$ posiciones respectivamente en índices desde cero. Se comprueban todos los productos escalares de cada fila completa con las anteriores. Se obtienen 1362 matrices, sin afirmar inequivalencia entre ellas.

Dada una de esas matrices, si la magnitud es tres la palabra es constante. Para magnitud uno se prueban las tres posiciones del único signo minoritario. Si en el ciclo de columnas j todos los bloques ya fijados de filas anteriores son constantes, todavía se puede girar ese ciclo poniéndolo simultáneamente en filas y columnas. Tal giro conserva el bloque diagonal, Q, todas las sumas y todas las palabras anteriores. Por tanto, para el primer bloque no constante en esa columna se puede fijar la posición minoritaria en cero.

Después de cada fila de bloques se comprueban las distancias entre las filas que acaban de completarse y todas las anteriores, incluidas las del mismo ciclo. Se usa también la prueba de existencia de permutaciones en prefijos completos de al menos once filas de [ciclos, §3](ciclos.md#3-comprobación-finita). La identidad y Q están prefijadas, así que en la fila cero las columnas de índices 2, 3 y 35 han de pertenecer a otras permutaciones. Basta probarlas por separado.

## 3. Reproducción

Desde la raíz ejecutar

~~~sh
c++ -std=c++17 -O3 -DPREFIX_CHECK -DPROJECT_THREES experiments/810/blocks.cpp -o /tmp/erdos810-proyectar
/tmp/erdos810-proyectar 36
~~~

La [salida](../../experiments/810/blocks36.txt) muestra para la última lista los recuentos de nodos por profundidad, primero en la construcción de T y después en la restitución de los signos. De las 1117887 asignaciones parciales que alcanzan el cuarto nivel de bloques quedan 816 que llegan al quinto y ninguna que llegue al sexto. No puede existir la solución de orden 72. La exclusión de órdenes inferiores ya se demostró en [perfectas](perfectas.md).
