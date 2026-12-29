# Valores exactos para los grados doce y dieciséis y exclusiones para veinte y veinticuatro

29 de diciembre de 2026 UTC. Prueba con apoyo computacional para la [variante perfecta](perfectas.md) de [Erdős 810](fuentes.md). Los ejemplos amplían la [construcción de grado ocho](ocho.md) en un sentido preciso. El cuadrado latino de bloques ya no tiene todas sus permutaciones relativas de orden dos.

**Teorema.** El mínimo número de vértices por lado en una coloración B perfecta satisface
$$
          f(12)=24,\qquad f(16)=32,\qquad f(20)\ge41,\qquad f(24)\ge49 .
$$
Se usa $f(d)\ge2d$ para $d\ge3$ de [perfectas](perfectas.md). Las dos primeras igualdades sólo requieren además dos testigos. Las últimas cotas requieren la reducción del [teorema de gemelos](gemelos.md) y agotar dos búsquedas finitas. No se deduce una cota superlineal.

## 1. Testigos que se pueden comprobar sin agotar la búsqueda

Cada archivo de [grado doce](../../experiments/810/signed12.txt) y [grado dieciséis](../../experiments/810/signed16.txt) empieza con el grado d, una matriz de signos S de orden d, $d-1$ permutaciones escritas por filas, con índices desde cero, y la marca de fin. Añadir la identidad a las permutaciones. Las líneas posteriores a la marca sólo describen el generador.

Cada permutación c aporta dos aristas de un mismo color por cada uno de sus bloques $(i,c(i))$. Allí, conectar el bit e con el mismo bit si el signo es positivo y con $1-e$ si es negativo. El [programa independiente](../../experiments/810/lift.py) comprueba la partición de los bloques, expande las dos matrices de aristas, verifica las paletas de cada fila y columna y examina todas las elecciones de dos filas y dos columnas. Las cantidades de rectángulos llenos, todos multicolores, son respectivamente 3960 de 76176 y 13440 de 246016. Ver [dictamen 28](../review-810-28.md).

~~~sh
python3 -B experiments/810/lift.py
~~~

## 2. Matrices necesarias para los otros dos grados

Por [gemelos, §5](gemelos.md#5-el-cuadrado-con-signos) una coloración de orden $2d$ proporciona una matriz de Hadamard S de orden d con una partición en d matrices de permutación con signos $U_c$ que satisfacen
$$
                   S U_c^\top + U_c S^\top =2 I.                     \tag{1}
$$
Permitir multiplicaciones simultáneas de todas las matrices a izquierda y a derecha por matrices de permutación con signos. Se conservan (1) y la partición. Multiplicar a derecha por la transpuesta de un color para hacer $U_0=I$. Así S tiene diagonal positiva y parte fuera de la diagonal antisimétrica. Conjugando por una diagonal de signos se puede hacer positiva toda la primera fila. Todavía cabe aplicar la misma permutación a filas y columnas fijando el primer índice.

El [buscador](../../experiments/810/signed.cpp) enumera estas matrices normalizadas por filas. El primer color ya está determinado. En cada fila las entradas a la izquierda de la diagonal vienen dadas por antisimetría y la diagonal es positiva. Entre columnas aún no tratadas que tienen idéntico prefijo en todas las filas anteriores basta probar cada posible número de signos positivos, colocándolos primero. En efecto las permutaciones simultáneas dentro de cada grupo no cambian el prefijo ya tratado. Los grupos son consecutivos, por la división de cada grupo anterior en positivos y negativos en cada paso, retirando el índice de la nueva fila. Se comprueba que cada fila completa tenga distancia de Hamming $d/2$ de las precedentes. Un prefijo que ya supera esa distancia o que no la alcanzaría ni difiriendo en todas las posiciones restantes se puede descartar. No se necesita que cada clase de equivalencia aparezca sólo una vez.

## 3. Búsqueda de las permutaciones

Para cada S ya formada, buscar permutaciones sin puntos fijos $\pi$ que puedan ser los demás colores. Los signos sobre la permutación son los de S. La condición exacta de (1) en dos filas i y j es
$$
             S_{i,\pi(i)} S_{j,\pi(i)}=-S_{i,\pi(j)} S_{j,\pi(j)}.      \tag{2}
$$
Al fijar una entrada en una fila, retener en cada otra fila no usada sólo las columnas cuyo producto de signos en ese par de filas sea el contrario al de la columna fijada. Es la operación de diferencia simétrica entre las máscaras de las filas, o su complemento. Esto impide también repetir la columna. Se elige la fila con menos opciones hasta terminar la permutación. Después se exige cubrir cada posición fuera de la diagonal exactamente una vez con las permutaciones admisibles. Para una posición sin cubrir se prueban todas las permutaciones que la cubren y que no se solapan con lo ya elegido. Si una posición no es alcanzable, ninguna partición sirve.

## 4. Cuentas y reproducción

Para grado 20 se alcanzaron 424 matrices S, de las cuales 7 no tienen ninguna permutación adicional y las demás tienen 21. En grado 24 se alcanzaron 104718 matrices, con el recuento siguiente.

| Permutaciones adicionales | 0 | 1 | 3 | 5 | 28 |
|---|---:|---:|---:|---:|---:|
| Matrices | 11 | 33865 | 32501 | 25749 | 12592 |

En ambos grados, en **todas** las matrices alguna posición fuera de la diagonal está ausente de todas las permutaciones admisibles. En el programa se ve también en que no se pasa de profundidad cero en la búsqueda de coberturas. Cuando se omite esa búsqueda por haber menos de $d-1$ permutaciones la ausencia se sigue por conteo. Se adjuntan [salida de grado 20](../../experiments/810/signed20.txt) y [salida de grado 24](../../experiments/810/signed24.txt). Las tres filas numéricas finales registran nodos por profundidad al construir S, al buscar cada permutación y al cubrir. Las cifras sobre las coberturas no se usan para los testigos afirmativos.

~~~sh
c++ -std=c++17 -O3 experiments/810/signed.cpp -o /tmp/erdos810-signed
/tmp/erdos810-signed 20
/tmp/erdos810-signed 24
~~~

La opción de parar en el primer testigo se activa con un argumento adicional. Las órdenes anteriores no la activan. Usar un compilador con las funciones de conteo de bits de GCC o Clang.
