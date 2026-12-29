# El cociente que sólo usa los encuentros presentes

29 de diciembre de 2026 UTC. Complemento de [Hilbert](hilbert.md) y de la [ampliación por pesos](../review-711-52.md#ampliación-por-pesos) del revisor. Aquí las etiquetas pueden depender de toda la configuración. El resultado es una restricción necesaria sobre cada familia de progresiones y una forma de medir las relaciones que se pierden al pensar sólo en los pasos.

## 1. Cociente de recorridos

Sean $M,L\ge1$ enteros y U la unión de M progresiones $b_q+tq$ de longitud L con pasos distintos no nulos. Construir un grafo en las posiciones de U. En una fila q, un movimiento entre los índices t y u aporta el vector $(u-t)e_q$ en $\mathbb Q^M$. Se permiten aristas paralelas si dos posiciones pertenecen a varias filas. Fijar $h\ge1$ entero. Tomar el cociente por el subespacio generado por las sumas de movimientos de todos los recorridos cerrados con a lo sumo $2h$ aristas, o de todos sin tope para $h=\infty$. Escribir $v_q$ para la imagen de $e_q$. La forma lineal de coeficientes q anula las relaciones, pues en las posiciones los desplazamientos se suman telescópicamente. Por tanto en el cociente queda una forma lineal l con $l(v_q)=q$.

Sea $R_j$ el rango de la evaluación de las formas homogéneas de grado j en los M vectores $v_q$. Incluir la coordenada q en ellos no cambia el rango por la propiedad de l. Escribir $r=R_{L-1}$. Entonces
$$
                     |U|\ge r^{-1/h}\sum_{j=0}^{L-1}R_j,              \tag{1}
$$
con factor uno cuando $h=\infty$.

Para h finito, al etiquetar una bola de filas de radio $i<h$ como en [Hilbert, §1](hilbert.md#1-criterio-de-rango), sólo usamos la anulación en el cociente de los recorridos cerrados formados por dos itinerarios al mismo destino, de longitudes a lo sumo $i+1$. Por ello se obtienen las mismas funciones afines en las filas con incrementos $v_q$. Tomar bases anidadas de filas en los grados de cero a $L-1$. Es posible porque multiplicar por l preserva la independencia de las evaluaciones al subir un grado. Dar a cada fila de la última base peso igual al número de bases que la contienen. Para cada bola de filas de esa última base el rango en un grado es al menos el número de las filas de la bola presentes en la base de ese grado. Por el argumento del coeficiente principal de [Hilbert](hilbert.md), la unión de la bola tiene cardinal al menos la suma de esos rangos, luego al menos el peso de la bola.

Minimizar la razón entre cardinal de la unión y peso sobre las subfamilias no vacías de la última base, y escribir $\rho$ para ese mínimo. En una subfamilia mínima elegir como origen una fila de peso máximo. El argumento de disjunción de vecindades de [Hilbert, (4)](hilbert.md#1-criterio-de-rango), con peso en lugar de número de filas, muestra que al pasar de una bola de radio $i<h$ a la siguiente se multiplica el peso por al menos $1/\rho$. Como el peso final es a lo sumo r veces el inicial, $\rho\ge r^{-1/h}$. Aplicar al peso de la última base da (1). Con $h=\infty$ basta elegir un ancla por componente del grafo de posiciones. Las funciones quedan definidas en todo U, se usan todos los grados a la vez y se obtiene la suma de los rangos sin pérdida.

## 2. Verificación exacta

El programa [bolas.py](../../experiments/711/bolas.py) se ejecuta con Python 3 sin dependencias. Para h finito se parte de cada posición y se retiene un recorrido mínimo a cada destino de distancia a lo sumo h. Se comparan los recorridos obtenidos prolongando un recorrido retenido de menos de h pasos por una arista, frente al recorrido retenido al nuevo destino. Esto basta porque cualquier recorrido de longitud a lo sumo h se reduce por inducción a su representante, reemplazando primero el prefijo y luego el último paso. Todo recorrido cerrado de longitud a lo sumo $2h$ es diferencia de dos recorridos de ese tipo a un mismo destino. Para $h=\infty$ basta un árbol por componente, comparando sobre todas las aristas.

El programa reduce las relaciones sobre los racionales y calcula el rango de los monomios de cada grado por una segunda eliminación. Comprueba (1) elevándola a h para trabajar con enteros, y la monotonía de los rangos al variar grado y longitud de recorridos. No se evalúa el caso $L=1$, donde (1) se reduce a $|U|\ge1$.

| Pasos | L | Elecciones de inicio ensayadas | Intervalo observado de $|U|$ |
| --- | --- | --- | --- |
| 3, 5, 7 | 3 | 105 | 6 a 9 |
| 5, 7, 9 | 4 | 315 | 9 a 12 |
| 5, 7, 11, 13 | 4 | 181 | 11 a 16 |
| 11, 13, 17, 19, 23, 29 | 6 | 181 | 28 a 36 |

Los dos primeros ensayos recorren todos los comienzos en $[0,q)$ por fila. Los otros dos usan 160 elecciones pseudoaleatorias con semilla y 21 familias de residuos de enteros comunes. Entre estos ensayos, ninguno daba un lado derecho de (1) en $h=2$ mayor que en $h=\infty$.

## 3. El recorte de recorridos sí puede ayudar

Tomar $a=37,b=41$ y $L=10$. Para cada $c\in\{a,b\}$ usar las tres filas de pasos $2c,3c,c$ con inicios $0,12c,33c$ respectivamente. La unión tiene tamaño 48. Dentro de cada terna las dos primeras filas comparten $12c,18c$ y las dos últimas $33c,36c,39c$. Por tanto ya en recorridos de longitud dos coinciden los vectores normalizados de las tres filas de una terna. Las dos ternas sólo comparten 0 y $ab$, pues cualquier intersección debe ser múltiplo de ambos primos y los valores no superan $42b<2ab$. Desde 0 a $ab$ dentro de una terna se necesitan tres avances, usando una fila de cada tipo.

Todo recorrido cerrado de longitud menor que seis aporta desplazamiento total cero en cada terna por separado. En consecuencia para $h=2$ los rangos son $1,2,\ldots,2$, pues asignar las velocidades de cada terna en su propio eje, iguales al paso en ese eje, respeta estos recorridos. Con seis pasos se igualan los vectores normalizados de ambas ternas. Para $h=3$ y en el cociente global todos los rangos son uno. Así (1) da $19/\sqrt2$ en $h=2$ y sólo 10 en el cociente global. Es un ejemplo de separación entre los métodos, no una obstrucción de Hall con pasos primos.

## 4. Una separación con pasos primos

En el último ensayo del programa, tomar $L=29$ y las filas
$$
\begin{array}{c|rrrrrrrrrr}
 q&37&41&43&47&53&59&61&67&71&73\\
 b_q&7&1&6&17&1&30&57&64&11&52 .
\end{array}
$$
Los pasos son primos en $(73/2,73]$ y mayores que L. La unión contiene 272 puntos. En $h=2$ los rangos de grados j de cero a 28 son $\min(j+1,10)$, con suma 245. En $h=3$ y en el caso global sólo queda una dimensión en cada grado. Por tanto (1) da $245/\sqrt{10}$ en el primer caso y 29 en el global. Aun en esta banda prima la elección de h modifica sustancialmente las restricciones de rango, aunque tampoco aquí se da una obstrucción.

Para admitir este ensayo de mayor longitud se optimizó el cálculo de los rangos en el programa. De un grado al siguiente sólo se multiplican los monomios de la base anterior por cada una de las coordenadas, una cada vez. Es suficiente porque el producto de cualquier relación de evaluaciones por una coordenada sigue siendo una relación en el grado siguiente. Se conservan los recuentos anteriores.

El [dictamen 53](../review-711-53.md) sobre las tres primeras secciones y la versión inicial del cálculo aporta dos mejoras a (1) mediante el tamaño exacto de la unión de las primeras filas.
