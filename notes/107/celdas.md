# Ampliar por varios puntos una configuración de 32 sin heptágonos

29 de diciembre de 2026 UTC. [Frontera](frontera.md). Cálculo exacto, fuera de Lean.

Sea P la [tabla de 32 pares de coordenadas](../../experiments/107/treinta-dos.txt) de [Grenfell, Klopp, Askey, Brisbourne y McStay, tabla 2](https://hexagonmath.org/pdf/2612.08913#page=8). Para un conjunto finito de puntos Q sin tres colineales, sea $h(Q)$ la cantidad de sus subconjuntos de siete puntos en posición convexa. Se admiten puntos interiores.

**Proposición.** Al añadir r puntos arbitrarios a P manteniendo la posición general, el mínimo de $h$ vale
$$
\begin{array}{c|rrrrr}
 r&0&1&2&3&4\\ \hline
 \min h&0&1&2&9&20 .
\end{array}
$$
Para todo $r\ge4$ se tiene $h\ge11r-24$. De hecho, cuando se añaden al menos cinco puntos, entre cualesquiera cinco de los nuevos hay uno que participa en al menos once heptágonos cuyos demás vértices son antiguos o pertenecen a esos cinco.

El resultado vale para las coordenadas fijas y sus imágenes afines invertibles. No se ha extendido a todas las realizaciones del tipo de orden. La existencia de una ampliación con un heptágono se sigue ya del §5 de Grenfell y colaboradores. La [construcción en dos extremos](dos.md) da otro conjunto de 34 con dos. El interés de la tabla de mínimos es la cuantificación sobre **todas** las ampliaciones de la misma base de 32. No decide la conjetura de Erdős y Szekeres.

El coordinador cotejó las 32 filas con las dos columnas del PDF v1, página 8, extraídas mediante `pdftotext -layout`. Todas las coordenadas coinciden literalmente. La huella SHA-256 del PDF consultado es `c5733168382975dc8e395aa4dce80970c686dd24dc83e6e5c6be0db7b8ab2455`.

## 1. Celdas de coste pequeño

Construir el arreglo de las 496 rectas determinadas por parejas de puntos de P. Una celda abierta queda determinada por los signos de orientación $[i,j,x]$ donde i,j son antiguos y x es un nuevo punto. Cada patrón de signos define una intersección convexa de semiplanos abiertos, posiblemente vacía. Para toda celda C sea $a(C)$ la cantidad de hexágonos convexos de P que pasan a ser heptágonos convexos al añadir un punto de C.

Se enumeran los pentágonos, hexágonos y heptágonos en P por el criterio de cuatro puntos. Un conjunto de al menos cuatro puntos está en posición convexa si y sólo si cada cuaterna lo está, por el teorema de Carathéodory. Para cuatro puntos sin tres colineales la condición es que el producto de las cuatro orientaciones tomadas en el orden de sus etiquetas sea positivo. En efecto los coeficientes de la dependencia afín son, salvo un factor común, los cuatro menores con signos alternados. Dos coeficientes de cada signo dan diagonales que se cortan. Un signo aislado da el punto interior al triángulo de los otros. Alternar los signos de los menores no altera el producto.

Para un hexágono convexo y x fuera de las rectas de sus lados, contar los lados cuya recta separa x del interior. El heptágono es convexo exactamente cuando se cuenta un lado. Con ninguno, x es interior. En otro caso, los lados separados son la cadena visible desde x, entre sus dos tangencias al polígono. La envolvente nueva sustituye esa cadena por los dos segmentos hacia x. Todos los vértices antiguos se conservan exactamente si la cadena tiene un lado. Así $a(C)$ se obtiene sumando indicadores de visibilidad de un solo lado.

Para visitar todas las celdas, recorrer cada recta h entre dos puntos u y v en el parámetro $u+t(v-u)$. En cada intervalo abierto entre intersecciones, también los dos no acotados, probar ambos signos de h y los signos del intervalo para todas las demás rectas. En efecto todo punto interior de ese intervalo admite un pequeño desplazamiento a ambos lados sin cambiar los demás signos. Toda celda tiene al menos un lado de longitud positiva, por ejemplo saliendo de un punto interior hacia otra celda y evitando las finitísimas intersecciones. Se admiten visitas repetidas.

Cada signo distinto del de h está dado por $A+Bt$. Se empieza con el signo para t muy negativo. Ordenar las raíces racionales para $B\ne0$ y cambiar juntas todas las que coinciden antes de leer el intervalo siguiente. Esto importa en particular en los puntos de P. Para cada cambio se actualizan los contadores de los hexágonos que tienen esa recta como lado. Entre los dos barridos se restablecen los signos iniciales.

[El programa](../../experiments/107/celdas.cpp) cuenta 21 833 hexágonos, ningún heptágono y 434 496 visitas a intervalos con elección de lado. No hay celda de coste cero. Se deduplican por los signos todas las celdas de coste menor que once. Los 135 resultados se reparten así.

| Coste | 1 | 5 | 6 | 7 | 9 | 10 |
|---|---:|---:|---:|---:|---:|---:|
| Celdas | 81 | 12 | 11 | 9 | 8 | 14 |

## 2. Dos puntos nuevos en celdas fijadas

Para cada una de las 135 celdas C construir la familia $E_C$ de los pentágonos antiguos H tales que $H\cup\{x\}$ esté en posición convexa para $x\in C$. Basta el criterio de cuatro puntos. Guardar también los 64 patrones posibles
$$
                        w_i=[x,y,i]
$$
al variar la dirección de y vista desde x. En efecto, al cruzar la semirrecta desde x hacia un punto antiguo j sólo cambia $w_j$. Las otras entradas en ese cruce son $[x,j,i]=[j,i,x]$, conocidas por la celda. Dar ambos signos a $w_j$ y considerar también la dirección opuesta recorre todos los sectores. El total es 64 porque las 32 direcciones son distintas incluso salvo inversión.

Para puntos en C y D, su patrón w debe estar en la intersección de las dos listas, pues al observar desde y se invierte todo el patrón y cada lista está cerrada por inversión. Esto sólo da una condición necesaria. En el programa se guarda un representante por par de patrones opuestos. Para cada patrón común contar los $H\in E_C\cap E_D$ tales que en toda pareja $i,j\in H$ se tenga
$$
                  [i,j,x][i,j,y]w_iw_j=1.                          \tag{1}
$$
El criterio de cuatro puntos da exactamente esa condición para cada cuaterna con los dos puntos nuevos. Las demás cuaternas ya están cubiertas por las familias de pentágonos.

Sea $b(C,D)$ el menor de los conteos, truncado por arriba en 20. Si no hay patrón común se permite cualquier valor no negativo, ya que ese par sería imposible. Se incluyen $C=D$ y patrones que no lleguen a realizarse, siempre en el sentido de una cota inferior. Para toda lista de celdas $C_1,\ldots,C_r$ correspondientes a los nuevos puntos obtenemos
$$
              h\ge \sum_i a(C_i)+\sum_{i<j} b(C_i,C_j).             \tag{2}
$$
Sólo se cuentan heptágonos con uno o dos de los nuevos puntos. Se puede omitir de la segunda suma cualquier pareja que involucre una celda de coste al menos once.

## 3. Cuatro puntos y eliminación sucesiva

Para los r primeros casos basta (2). Cada punto aporta al menos uno por sí solo. Entre los multiconjuntos de tres celdas pequeñas el mínimo del lado derecho es nueve, y entre los de cuatro es veinte. Estos números se comprueban por bucles sobre índices no decrecientes o no crecientes, con repeticiones. Si en una terna hay una celda de coste al menos once, basta esa contribución sola para superar nueve. Si ocurre en una cuaterna, los otros tres ya aportan al menos nueve sin usar ese punto. Esto da veinte.

Para cada multiconjunto de cinco celdas pequeñas hay un índice i con
$$
                 a(C_i)+\sum_{j\ne i}b(C_i,C_j)\ge11.
$$
El recorrido final de `maincheck` busca un contraejemplo en orden no decreciente, descartando una lista parcial en cuanto una contribución llega a once. Esta poda es válida por no negatividad. Una lista completa no descartada dispararía una aserción. En presencia de una celda grande se cumple la desigualdad por su coste individual. Esto demuestra la afirmación sobre cualesquiera cinco puntos. Al eliminar uno de éstos con contribución al menos once se pierden al menos once heptágonos diferentes y la base queda intacta. Repetir hasta llegar a cuatro prueba la cota lineal, sin contar ningún heptágono dos veces.

## 4. Igualdad y reproducción

A las coordenadas de P agregar en el orden indicado los siguientes puntos.

$$
\begin{array}{r|rr}
33&4939732816070519 &848408434402313\\
34&4948787708730163 &857198958265293\\
35&24743938543596122/5 &857198958254609\\
36&617466602008815336/125&424204217201153921/500
\end{array}
$$

[El comprobador de testigos](../../experiments/107/testigos.py) multiplica todas las coordenadas por 500 y usa enteros de Python. Descarta colinealidades y enumera los polígonos por las dos cadenas de la envolvente convexa, sin usar el criterio de visibilidad ni el producto de signos. El recorrido deja de extender un subconjunto en cuanto uno de sus puntos deja de ser extremo. Con las primeras 34 entradas los dos heptágonos tienen vértices $1,2,3,4,6,7,33$ y $24,27,29,30,31,32,34$. Con 35 hay además siete heptágonos nuevos y con 36 otros once.

Desde la raíz del repositorio ejecutar

~~~sh
mkdir -p work/107
c++ -O3 -std=c++17 -Wall -Wextra experiments/107/celdas.cpp -o work/107/celdas
work/107/celdas < experiments/107/treinta-dos.txt
python3 experiments/107/testigos.py
~~~

Se necesita C++17 con enteros de 128 bits y aserciones activas. Las diferencias de coordenadas tienen magnitud menor que $2^{59}$, cada determinante menor que $2^{119}$. Para comparar dos fracciones no se multiplican los numeradores por los denominadores contrarios. La función `lt` usa cocientes enteros y residuos e invierte el orden al comparar los recíprocos. Las máscaras de conjuntos usan 64 bits para 32 índices, los contadores de lados de un hexágono permanecen entre cero y seis, y los índices de polígonos están acotados por $\binom{32}7$. La revisión del programa es independiente del alcance de Lean. Ningún teorema formal se presupone para este cálculo.
