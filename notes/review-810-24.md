# Revisión del grado ocho y del esquema de bloques

29 de diciembre de 2026 UTC. Revisé [ocho](810/ocho.md), [perfectas](810/perfectas.md) y [order16.py](../experiments/810/order16.py). No hallé fallo invalidante. No se comprobó prioridad.

## Cota inferior

Si $m=15$ con d igual a ocho, en cada $P_i^\top A$ la cuenta de los elementos diagonales y uno por pareja de posiciones opuestas fuera de la diagonal es exacta. La suma de las identidades da $2A^\top A=8(I+J)$. Con $H=2A-J$ queda $H^\top H=16I-J$ y, para cada color, $P_i^\top H+H^\top P_i=2I$. No hace falta que los $P_i$ originales conmuten. Tras normalizar $P_1=I$ los signos en (3) de perfectas dan $S^2=J-15I$ y $Q^{-1}S-SQ=2I-Q-Q^{-1}$. Un autovector de Q para $-1$ produciría la contradicción indicada.

Comprobé sobre cada autoespacio la sustracción del transformado de Cayley y la inversión de los autovalores por R. Para $\lambda\ne1$ el escalar de $R^2$ sólo se anularía si $\lambda+\lambda^{-1}=-7/4$, que es un racional no entero y no es entero algebraico. La forma de la última sección de perfectas es bilineal compleja, y elegir $v=\overline{Rw}$ prueba la no degeneración precisamente porque R envía el espacio al del autovalor inverso. La multiplicidad par contradice la descomposición en ciclos de 15 elementos sin puntos fijos. Esto confirma la cota inferior sin necesitar el texto íntegro de la referencia sobre cotas previas.

## Construcción y certificado

Calculé independientemente los siete renglones mediante cocientes enteros y restos, con la misma tabla que en la nota. Ejecuté desde la raíz

~~~sh
python3 -I -B experiments/810/order16.py
python3 -O -I -B experiments/810/order16.py
~~~

El primer cálculo devuelve ocho permutaciones que fijan cero, 128 celdas, 14400 rectángulos, 672 llenos y multiplicidades 8 y 112 para cero y cuatro columnas comunes. El segundo se detiene como se pretende. El código verifica las columnas y por construcción hay una copia de cada color en cada fila. Al tomar dos filas y dos columnas se comprueban las cuatro celdas, incluido el color cero como valor válido. El examen de rectángulos no usa el criterio de diferencias para decidir la condición de colores. El recuento de ocho mapas se refiere a la restricción de fijar cero. En realidad (1) ya fuerza inyectividad, y la traslación de todos los vectores permite normalizar el origen.

La interpretación por color cruzado es correcta también cuando las primeras coordenadas de dos filas coinciden. En ese caso no hay otra arista del bloque en la misma fila. Cuando difieren, ambas cruzadas exigen el mismo color distinto de c. La suma en dos bits excluye entonces su coexistencia mediante la diferencia de vectores de (1).

## Cota para las involuciones

La hipótesis de un color por casilla de bloques excluye puntos fijos en las permutaciones relativas de colores distintos. Con la involución, las dos entradas de $U_c U_b^\top$ sobre cada transposición son los signos de las dos comparaciones de bits. Si son iguales se pueden elegir simultáneamente los dos bits de fila, lo cual produce el rectángulo indebido. Esto da (3). Al normalizar por la derecha se obtiene una familia de antisimétricas ortogonales que anticonmutan. Para un producto de longitud impar entre las $d-2$ primeras siempre queda una matriz fuera del producto. Para longitud par positiva hay una dentro. Ambas conjugaciones dan traza cero. La desigualdad de dimensión incluye el producto vacío y falla a partir del par diez. La prueba no descarta otros esquemas.

## Restricciones adicionales sin suponer involuciones

Sea $S=\sum U_c$. Para dos filas de bloques distintas i y j, la permutación $\pi_c(i)\mapsto\pi_c(j)$ de columnas al recorrer c invierte el signo del producto de las entradas de i y j por columna. En efecto la suma de los cuatro bits de cada rectángulo con diagonal constante ha de ser impar, aunque los colores de las cruzadas difieran. Así $SS^\top=dI$ y $SU_c^\top+U_cS^\top=2I$. Normalizando un color a I y llamando Q a otro se repite el argumento de perfectas con $S-I$ en lugar de la antisimétrica y d menos uno en lugar de m. No aparece J. Por ello, en todo autoespacio de Q se cumple
$$
   R^2|_{E_\lambda}=-(d-1+c_\lambda^2)I,\quad
   R=S-I-(Q-I)(Q+I)^{-1},\quad c_\lambda=(\lambda-1)/(\lambda+1).
$$
Con $d>4$ no se anula el escalar, incluso en $\lambda=1$, de modo que las multiplicidades son pares.

Cada ciclo de longitud h tiene signo total $(-1)^{h+1}$ porque no aparece el autovalor $-1$. Los bloques entre ciclos distintos de R tienen sólo signos, pues el término de Cayley es diagonal por bloques. Iterar $Q^{-1}R=RQ$ un número de veces igual al mínimo común múltiplo de dos longitudes exige signos totales iguales tras elevar cada uno a dicho número dividido por su longitud. Esto fuerza el mismo valor de la valoración 2-ádica de todas las longitudes de Q. Para ver la paridad del número de ciclos de cada longitud, tomar la mayor h que ocurra un número impar de veces. Si h es impar, una raíz primitiva de orden h sólo puede provenir de ciclos de longitud múltiplo de h. Si h es par, usar una raíz primitiva de orden $2h$ que sólo puede provenir de múltiplos impares de h. En los dos casos la multiplicidad resultaría impar.

Hay también un autovalor a distancia angular $\pi/h$ de $-1$ en cada ciclo. La antisimetría real de R implica $d-1\ge\cot^2(\pi/(2h))$, es decir,
$$
             h\le\pi/(2\arcsin(1/\sqrt d)).
$$
Si los ciclos son impares y $4\mid d$ con $d>4$, su cantidad u es múltiplo de cuatro. Tomar en $E_1$ la base racional de vectores con signos soportados en sus respectivos ciclos. La matriz de Gram G es diagonal con las longitudes y $\det G$ es cuadrado por las multiplicidades. La restricción de R en esa base es racional y tiene determinante $(d-1)^{u/2}$ por el cuadrado escalar negativo y los pares de autovalores conjugados. El producto de G por esa restricción es antisimétrico de orden par y su determinante es un cuadrado racional. Como $d-1$ no es cuadrado por su resto módulo cuatro, $u/2$ es par.
