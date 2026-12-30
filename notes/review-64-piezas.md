# Control de los cinco ejemplos de giros

30 de diciembre de 2026 UTC. [Giros §6](64/giros.md), [giros.py](../experiments/64/giros.py). Repetí la ejecución. Verifiqué independientemente las aristas por índice $j(j-1)/2+i$ para $i<j$ contando los bits desde el de mayor peso. Para cada puerto de partida enumeré mediante programación dinámica los estados de conjunto de vértices usados y último vértice. Los otros puertos pueden atravesarse sin usar la arista de salida. Con etiquetas desde cero se obtienen

| Pieza | Puertos en orden | Mínimos para 12,13,23 | Máximo común |
|---|---|---|---|
| A7 | 1,2,3 | 2,2,2 | 6 |
| B7 | 1,2,3 | 2,2,3 | 6 |
| A8 | 2,3,4 | 2,3,3 | 7 |
| B8 | 2,3,4 | 2,2,2 | 7 |
| F15 | 4,6,9 | 3,3,5 | 14 |

No faltan longitudes intermedias. Los dos ejemplos de ocho sí tienen un vértice de grado cuatro, permitido en los reemplazos. Por tanto no se presentarán como piezas internas de un cúbico. Las restantes tienen grados tres salvo los puertos. Los programas no requieren confiar en un censo de completitud ni verifican que las piezas sean originales. Los perfiles clásicos y el uso exploratorio de geng están explícitos en [fuentes](64/frontera-giros.md). La ausencia de ciclos prohibidos internos no hace falta en esta aplicación.

La conversión de camino de longitud a en contribución a+1 es correcta porque se cobra una arista exterior y los vértices se cuentan sin repetir el puerto final en la pieza siguiente. Las restricciones (1) para $p_v=m/7$ valen incluso en B7 con el peor s igual a menos uno y suma uno. Poner $p_v=-3$ en las piezas externas anula su término de cobertura. Al multiplicar por siete, (2) da la suma de $m+21$ sobre las piezas marcadas visitadas al menos $N-21b-7\varepsilon n$. Los factores 3/29 general y 3/28 sin órdenes ocho son correctos, igual que la cota necesaria usando §5.

## Mejora por el extremo superior

En cada ciclo que admite una potencia escoger la mayor $p\le U$, de modo que $p>U/2$ y $p\ge I$. La suma de m sobre las piezas marcadas visitadas es al menos $(N-21b-7\varepsilon n)/4$, por $m+21\le4m$. Así se cubren al menos $(N-21b-7\varepsilon n)/8$ vértices en el grafo total. Para contar sólo los de la tabla maximizar su contribución en cada ciclo. Se consigue exactamente $\min(\sum m,p-\sum_{\rm otros} l)$ en las piezas de tabla visitadas en ese ciclo por ausencia de huecos. Cada uno de los otros giros tiene $2l-u=1$. La contribución es por tanto al menos $(\sum m-b_C)/2$ con $b_C$ el número de otras piezas del ciclo. Se obtiene $(N-25b-7\varepsilon n)/8$ vértices en las de tabla. En particular para $b=0$ se mejora la cobertura sin tope a un octavo y con tope logarítmico a un octavo menos cualquier constante positiva. Esta elección de p no eleva el tope (3).
