# Separación con media paleta sin exigir coloración propia

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). La hipótesis de coloración propia se elimina en esta aplicación de [casi perfectas](casi-perfectas.md).

**Corolario.** Existe una constante $c>0$ tal que para n suficientemente grande, en una matriz de orden n con todos los rectángulos llenos de cuatro colores distintos y a lo sumo $n/2+c n/\log^2n$ colores hay a lo sumo $n^2/2-c n^2/\log^2n$ entradas presentes. Un grafo simple de orden n con el mismo límite de colores y todos los ciclos de cuatro multicolores tiene a lo sumo $n^2/4-c n^2/(2\log^2n)$ aristas.

## 1. Pérdida al retirar repeticiones

Si falla la primera afirmación, tomar una sucesión con $n\to\infty$, e entradas inicialmente presentes,
$$
            e\ge n^2/2-o(n^2/\log^2 n),\qquad
            q=n/2+o(n/\log^2 n)
$$
colores disponibles, añadiendo colores vacíos si hace falta para tener $q\ge n/2$.

En cada fila y cada color formar arbitrariamente parejas disjuntas de sus entradas, dejando como máximo una libre en ese grupo. Hacerlo también en cada columna, siempre sobre la matriz inicial. Sean P y Q los números de parejas de la primera y segunda operación. Por [mitad §1](mitad.md), $P+Q=o(n^2)$. Borrar ambas entradas de cada pareja en las dos operaciones, sin exigir que dos operaciones usen entradas disjuntas. Queda una matriz propia con $e'$ entradas. Poner $D=qn-e'\ge0$, de modo que $D=o(n^2)$ y $e-e'\le 2(P+Q)$. Los déficits de los grados respecto de q en la matriz propia suman D en cada orilla.

Acotemos P. Llamar alta a una columna cuyo déficit es a lo sumo $n/1000$. Cada pareja de columnas usada en P tiene exactamente una fila común en la matriz inicial, de modo que nunca se vuelve a usar. Hay a lo sumo $(1000D/n)^2$ parejas entre dos columnas que no sean altas.

Fijar ahora una columna de grado **inicial** al menos $n/100$. Sea t el número de columnas altas emparejadas con ella alguna vez. En la matriz propia conservar sólo esas t columnas y las v filas que inicialmente no veían a la columna fija. Son a lo sumo $0.99n$ filas. Cada columna conservada tenía grado al menos $q-n/1000$ y pierde como máximo una entrada al recortar las filas. Si $t>0$ y n es suficientemente grande, $v>0$ y hay al menos $(0.499n-1)t$ entradas en el recorte. Por la [cuenta rectangular](comunicacion.md) con q colores y v filas, el número de entradas es a lo sumo
$$
                       (2t+1)qv/(2q+v).
$$
En efecto se aplica $2\sum s_i^2+\sum u_j^2\le(2t+1)e''$ de [anchas §1](anchas.md), con grados de filas y tamaños de colores, y Cauchy a ambas sumas. Como $2qv/(2q+v)\le (0.99/1.99+o(1))n<0.498n$, necesariamente $t=O(1)$. Se cuentan así $O(n)$ parejas de P.

Sólo resta cobrar las que tocan una columna de grado inicial menor que $n/100$. Su déficit en la matriz propia es al menos $0.49n$. Hay a lo sumo $D/(0.49n)$ de ellas y cada una participa en menos de $0.01n$ parejas de P por disjunción dentro de cada fila. Así
$$
                   P\le D/49+O(n)+(1000D/n)^2,
$$
y lo mismo para Q. Como $D=o(n^2)$, el término cuadrático se puede absorber en
$$
         D=qn-e+e-e'\le o(n^2/\log^2n)+4D/49+O(n)+4(1000D/n)^2.
$$
Se obtiene $D=o(n^2/\log^2n)$.

## 2. Usar los colores grandes

El déficit D es también la suma sobre los q colores de lo que les falta para ser perfectos. Al menos la mitad tienen tamaño $\ge n-a$ con $a=\lceil 2D/q\rceil=o(n/\log^2n)$. Por (1) de [casi perfectas](casi-perfectas.md) se sigue
$$
        q^2/4\ll n(n+2+4a-2e'/n)\log^2n=o(n^2),
$$
imposible. Para el grafo se toma su matriz de adyacencia con las dos entradas de cada arista rotuladas por el mismo color. Un rectángulo lleno no puede tocar la diagonal y da un ciclo simple de cuatro aristas. Esto prueba la segunda afirmación con la misma c.

La paleta permitida en el problema original puede llegar hasta n colores.

Revisiones [de incidentes](../review-810-incidentes.md) y [de la absorción](../review-810-hadamard.md).
