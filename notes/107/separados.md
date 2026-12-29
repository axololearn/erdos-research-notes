# Recurrencia para contar polígonos en conjuntos con cortes verticales

29 de diciembre de 2026 UTC. [Estado previo](frontera.md). Esta comparación con [las extensiones de una tabla fija](celdas.md) da mínimos para una familia completa de tipos de orden.

Considerar conjuntos con abscisas distintas y sin tres puntos colineales que admitan la siguiente descomposición. Un punto es admisible. En cada división en dos partes no vacías A a la izquierda y B a la derecha, ambas deben ser admisibles, y todas las pendientes entre A y B deben superar a todas las internas o ser inferiores a todas las internas. Esto incluye la construcción por bloques de [dos](dos.md) si, al colocar cada bloque, se elige su altura suficientemente grande para superar también todas las pendientes entre los bloques anteriores. Para comparar con [Baek y Balko](https://drops.dagstuhl.de/storage/00lipics/lipics-vol332-socg2025/LIPIcs.SoCG.2025.13/LIPIcs.SoCG.2025.13.pdf#page=7), aquí las abscisas se separan en cada corte.

**Cálculo finito.** Para cada $5\le n\le11$, en esta clase el mínimo número de n-gonos convexos en $2^{n-2}+r$ puntos es

| r | 0 | 1 | 2 | 3 | 4 |
|---|---:|---:|---:|---:|---:|
| Mínimo | 0 | 1 | 2 | $n+2$ | $2n+2$ |

Las cotas superiores valen para todo $n\ge5$. En efecto, en [dos](dos.md) alargar cada una de las dos cadenas próximas a los extremos en cero, uno o dos puntos. Una cadena prolongada en uno aporta un único n-gono, con el extremo vecino. Prolongada en dos aporta uno interno y n elecciones de $n-1$ vértices que se pueden juntar con el extremo. No cambia la capacidad de esa cadena al usarla desde el lado contrario. Las dos contribuciones se suman sin interacción. Distribuir los r puntos entre ambas cadenas lo más equitativamente posible.

## 1. Fórmulas

A cada conjunto asignar su cardinalidad, el número F de n-gonos y para $1\le j<n$ los números $U_j,V_j$ de copas y arcos de j vértices, respectivamente. Cada punto cuenta una vez en ambas listas para j igual a uno. Para un corte con pendientes entre partes superiores a todas las internas,
$$
 F(A\cup B)=F(A)+F(B)+\sum_{i=1}^{n-1}U_i(A)V_{n-i}(B).
$$
En efecto, en un polígono que atraviesa el corte, todos los puntos de A salvo el primero están por debajo de la recta entre los vértices extremos por abscisa. Análogamente todos los de B salvo el último están por encima. Así A aporta una copa y B un arco. A la inversa, para cualquier copa y arco de ese tipo se prolonga la copa al último punto del arco por una pendiente mayor que las anteriores y se antepone al arco el primero de la copa por una pendiente mayor que las siguientes. Las dos cadenas son los bordes inferior y superior del polígono.

Para $a=|A|$, $b=|B|$, las cadenas de la unión cumplen
$$
 U_j=U_j(A)+U_j(B)+bU_{j-1}(A),\qquad
 V_j=V_j(A)+V_j(B)+aV_{j-1}(B),
$$
con $U_0=V_0=0$. Una copa mixta tiene exactamente un punto en B y un arco mixto exactamente uno en A. Un corte con pendientes inferiores se reduce al anterior por reflexión respecto de un eje vertical, que conserva las cantidades de cada tipo e intercambia los papeles de izquierda y derecha. Se prueban todos los pares ordenados de partes.

Recíprocamente, para cualquier par de realizaciones se puede trasladar la segunda hacia la derecha y hacia arriba lo suficiente para obtener el corte con pendientes superiores. En particular no hay un problema adicional de realizabilidad en esta recurrencia.

## 2. Cálculo y descartes

[Programa reproducible](../../experiments/107/separados.py). Para cada n de la tabla se retienen por cardinalidad las listas de cuentas no dominadas por otra menor o igual coordenada a coordenada. En efecto, las tres fórmulas anteriores son monótonas en todas las cuentas. Al conservar el tamaño de cada hijo, sustituirlo por otra realización con cuentas menores sólo puede disminuir las cantidades de los ancestros.

Se trunca cada entrada al umbral $2n+3$, superior a los mínimos buscados. Sumar o multiplicar naturales y truncar produce lo mismo si ya se truncaron antes las entradas, incluso cuando un factor es cero. Las listas que lleguen a ese umbral de n-gonos no pueden participar en un óptimo. El caso de un punto inicia el cálculo. Cada lista producida tiene una realización con esas cuentas truncadas por el argumento de §1. Recíprocamente, por inducción sobre el número de hojas de la descomposición, cualquier realización con F menor que el umbral queda dominada o representada por una lista del cálculo. Al ordenar candidatas por suma de coordenadas no se puede conservar una que sea estrictamente dominada por otra posterior.

Ejecutando `python3 experiments/107/separados.py` se obtienen las filas siguientes. La primera columna es n y las demás corresponden a r de cero a cuatro.

~~~
5  0 1 2  7 12
6  0 1 2  8 14
7  0 1 2  9 16
8  0 1 2 10 18
9  0 1 2 11 20
10 0 1 2 12 22
11 0 1 2 13 24
~~~

En particular en el caso de 36 puntos y heptágonos, esta familia da 16 frente a los 20 mínimos para una ampliación de [la tabla de Grenfell y colaboradores](celdas.md). Son dos restricciones distintas de la pregunta de multiplicidad. No se ha probado que 16 sea el mínimo sin restricciones.

## 3. Comparación con los tamaños menores

En [las fuentes y el control de testigos](frontera.md) se documentan los mínimos globales de pentágonos para estas cinco columnas, ya conocidos y coincidentes. En hexágonos las columnas de 19 y 20 puntos sí separan ambas preguntas. Los testigos de Gwon sólo tienen 5 y 10 hexágonos respectivamente. Por ello ninguno de los dos pertenece a esta subclase en ninguna representación de su tipo de orden.
