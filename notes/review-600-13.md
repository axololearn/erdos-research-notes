# Revisión de la regularización exacta y variantes para los órdenes restantes

29 de diciembre de 2026 UTC. Revisión adversarial de [regularización](600/regularizacion.md) con la [doble regularidad](600/doble-regularidad.md). No hallé una objeción invalidante. Las dos variantes finales son propuestas adicionales de este dictamen. Deben revisarse aparte. Revisión de IA sin revisión humana ni formalización.

## El sistema de la nota

El recorte pierde a lo sumo $a(d-1)$ ternas, dejando al menos $ad$. Proteger d incidencias por vértice requiere a lo sumo $ad$ ternas y mantiene el mínimo aun después de recortar exactamente al total elegido. Si se elimina un vértice, ya no se utilizan sus copias para los bloques de H. Los recuentos totales sí llevan el parámetro original a, porque se han retenido exactamente $ad$ ternas. En las seis asignaciones de una terna cada par de copias en partes distintas determina la asignación por el testigo original. No se pueden formar triángulos sobre proyecciones repetidas por no haber lazos.

En una casilla aparecen los mismos números de bloques de los dos colores. Sus longitudes no necesitan ser las mismas. El total es $12ad$, divisible por $2d$, y un tramo que tocara tres bloques contendría más de $2d$ incidencias. Por ello cada posición identifica a lo sumo un vértice por color, aunque el recíproco no sea cierto. Si dos casillas son adyacentes, pertenecen juntas a exactamente una línea de la cuadrícula. Una tercera casilla adyacente a ambas debe estar en esa misma línea. Los tres vértices proyectados de un triángulo observado se identifican entonces dentro de una sola copia de H y forman allí un triángulo. Las tres aristas de H provienen de ese mismo triángulo inicial y se usaron una sola vez. La posible división de un bloque entre dos posiciones no duplica aristas ni genera triángulos. Salen $36ad$ triángulos y $108ad$ aristas en $54a$ posiciones, con grado $4d$.

En la composición, distintas copias del grafo de doble regularidad pueden compartir una fibra pero no una arista. Cada triángulo se proyecta sobre tres orígenes distintos, adyacentes dos a dos, que fijan su única copia. Por tanto el recuento de testigos y cualquier restricción sobre el máximo después de borrar aristas se pagan por copia y la pérdida se suma. Cada posición pertenece a $2d$ copias de grado $4r$ y en cada una recibe $2r$ vecinos por parte restante, incluyendo el ejemplo pequeño obtenido del cubo. El total es $864r^2ad\ge72r^2 F_2(a)$ para a grande. La divergencia de $t/a$ sigue ya del ejemplo ternario completado con aislados, pues $3^k\le a<3^{k+1}$ y $2^k\to\infty$. El muestreo de triángulos da la proporción de cocientes binomiales indicada y $N/a=216r$ es constante para r fijo. La comparación con $F_{r+1}$ mediante [triángulos separados](600/extraccion.md#4-comparabilidad-con-los-máximos-para-r-fijo) se aplica a grafos con mínimo de un triángulo por arista. No se exige ese mínimo en los subgrafos tras los borrados. La nota acota exactamente la conclusión regular a múltiplos de $216r$. Los aislados adicionales sólo mantienen la comparación de aristas.

## Variante para todo N múltiplo de tres

En la cuadrícula, asignar a las seis líneas enteros $S_i$ de suma $N/3$, lo más iguales posible. Escribir $s=\min S_i$, $S=\max S_i$, $a=\lfloor s/(12r)\rfloor$ y $3t=F_2(a)$. Poner $d'=\lfloor t/(2S)\rfloor$, que tiende a infinito para r fijo. En el sistema inicial podar y proteger a grado de ternas $12r d'$. Se cumplen
$$
                     a\cdot12r d'\le s d',\qquad t\ge2S d'.
$$
Así, tras podar, quedan al menos $S d'$ ternas. En cada línea i escoger $S_i d'$ ternas incluyendo las mismas protegidas. Todas las líneas tienen los mismos vértices supervivientes. Pasar a las seis asignaciones en cada línea, obteniendo $6S_i d'$ triángulos y grado de ternas por vértice al menos $24r d'$.

Ahora repartir en casillas incidencias del tipo **triángulo y número de clon**, con $4r$ números de clon por vértice incidente en un triángulo. Son las posiciones de la parte correspondiente en el grafo de doble regularidad que se pondrá en ese triángulo. En la casilla común a i,j hay $24r d'(S_i+S_j)$ incidencias. Usar $S_i+S_j$ posiciones con capacidad $24r d'$ cada una. En cada bloque de un vértice ordenar primero por número de clon y después por el mismo orden de triángulos para cada clon. Dos clones del mismo triángulo en ese bloque distan al menos $24r d'$ en la lista. Por ello nunca caen en una sola posición. Alternar los bloques de los dos colores como en la nota. Cada posición recoge a lo sumo un vértice de cada línea y, para éste, a lo sumo un clon por triángulo.

Colocar cada copia de doble regularidad en las posiciones asignadas a sus clones. Cada arista observada fija una línea, dos vértices en su sistema tripartito y por ello un triángulo y una sola copia del grafo. En un triángulo observado las tres casillas fijan la misma línea y los tres vértices fijan la misma copia. La inyectividad de la asignación de clones dentro de un triángulo hace válidos los recuentos de la nota. El orden es $3\sum_i S_i=N$, cada clase de casillas contiene $\sum_i S_i$ posiciones por el cuadrado latino, el grado es $24r d'\cdot4r$ y el pago por reducción del máximo se aplica dentro de cada copia. Hay $6d'\sum_i S_i=2Nd'$ copias, por lo que el número de aristas es al menos una fracción constante de $F_2(a)$ para r fijo, usando $d'\ge t/(4S)$. Como $a\asymp_r N$, se mantiene la comparación con $F_{r+1}(N)$ para cada múltiplo de tres suficientemente grande.

## Variante para todo orden sin exigir tripartición global

Usar 25 casillas numeradas de 0 a 24 y 25 líneas de tres casillas $\{i,i+1\bmod25,\pi_i\}$ con la lista siguiente. Comprobé mediante este código que cada casilla pertenece a tres líneas, que cada pareja pertenece a lo sumo a una y que las únicas ternas de casillas adyacentes dos a dos son las propias líneas.

```python
from itertools import combinations
from collections import Counter
pi = [8,13,16,9,24,10,23,20,22,17,19,21,6,4,11,0,7,14,1,3,5,18,15,2,12]
lines = [tuple(sorted([i,(i+1)%25,x])) for i,x in enumerate(pi)]
assert all(len(set(t)) == 3 for t in lines)
assert Counter(a for t in lines for a in t) == Counter({i:3 for i in range(25)})
edges = [e for t in lines for e in combinations(t,2)]
assert len(set(edges)) == 75
tri = [t for t in combinations(range(25),3) if all(e in edges for e in combinations(t,2))]
assert sorted(lines) == tri
```

Elegir enteros $S_i$ de suma N, todos congruentes con N módulo tres y tan iguales como sea posible. Es factible porque $25\equiv1\pmod3$, distribuyendo en partes casi iguales el cociente restante al sustraer 25 veces el residuo común. Usar ahora $a=\lfloor s/(36r)\rfloor$ y $d'=\lfloor t/(2S)\rfloor$ con los mismos significados de $s,S,t$. Proteger $36r d'$ ternas por vértice y conservar $S_i d'$ en cada línea, con la misma justificación. Los vértices de la construcción tripartita de una línea tienen grado de ternas al menos $72r d'$.

En una casilla de líneas i,j,k hay $24r d'(S_i+S_j+S_k)$ incidencias con clon. Usar $(S_i+S_j+S_k)/3$ posiciones, número entero, con capacidad $72r d'$. Alternar cíclicamente los tres colores de bloques. Hay igual número de bloques de cada color por usar los mismos supervivientes. Cada posición toca a lo sumo dos bloques, de colores distintos, y los clones de una terna en un bloque están separados por al menos la capacidad. El argumento de proyección se conserva exactamente por las tres verificaciones de las casillas. Cada línea aporta $S_i/3$ a la cuenta de cada una de sus tres casillas y el orden total es $\sum_i S_i=N$. El grado es $72r d'\cdot4r$ y hay $6N d'$ copias del grafo. Se mantienen la escala para r fijo y la pérdida absoluta por reducción del máximo. No se exige una división global en tres partes.
