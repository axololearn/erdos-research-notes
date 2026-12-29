# Regularización exacta de un sistema de triángulos únicos

29 de diciembre de 2026 UTC. Para [Erdős 600](https://erdosproblemaday.com/problem/600), sea $F_r(n)$ el máximo de aristas en un grafo simple de orden n con entre uno y $r-1$ triángulos en cada arista. Se comparan las escalas de los máximos ordinarios y de máximos en que se piden grados uniformes. Los factores son constantes, no equivalencias asintóticas.

## 1. Resultado

**Lema.** Si un grafo de a vértices con exactamente un triángulo por arista tiene $3t$ aristas, para todo entero $1\le d\le t/(2a)$ existe un grafo tripartito de $54a$ vértices, $4d$-regular, con exactamente un triángulo por arista y partes iguales. Tiene $108ad$ aristas. Se puede construir de modo que cada vértice tenga el mismo número de vecinos en cada una de las dos partes restantes.

**Corolario.** Para todo r fijo al menos dos, en cada orden $216ra$ suficientemente grande existe un grafo tripartito regular con exactamente r triángulos en cada arista, tantas aristas como una fracción positiva dependiente sólo de r de $F_{r+1}(216ra)$, que requiere la pérdida $\Omega((j+\log r)/r)$ de [doble regularidad](doble-regularidad.md) para cada reducción j del máximo, incluso permitiendo aristas sin triángulos. La constante en esta última cota es absoluta. El multiplicador de la comparación con los máximos sí depende de r.

## 2. Preparación de los triángulos

En el hipergrafo con las t ternas de vértices de los triángulos, dos ternas se cortan en a lo sumo un vértice. Cualquier subfamilia de ternas, al tomar las tres aristas de cada una, conserva la propiedad de un único triángulo por arista. En efecto, los tres pares de un triángulo observado son aristas del grafo inicial y cada par sólo pudo conservarse mediante el propio triángulo observado.

Eliminar sucesivamente los vértices cuyo grado en ternas sea menor que d y todas las ternas que los contienen. Se pierden a lo sumo $a(d-1)$ ternas y quedan por lo menos $ad$. En lo restante proteger d ternas incidentes en cada vértice. Se protegen a lo sumo $ad$ ternas. Se pueden conservar exactamente $ad$ incluyendo las protegidas y eliminar las demás. Queda un sistema J de $ad$ ternas con todos los grados al menos d sobre el conjunto de vértices supervivientes.

Hacer tres partes, cada una copia de los vértices de J. Para cada terna de J tomar las seis asignaciones biyectivas de sus vértices a las partes y poner un triángulo por asignación. Hay $6ad$ triángulos y cada vértice de esta construcción pertenece al menos a $2d$ de ellos. La proyección de cada triángulo posible es un triángulo de J. Para cada arista entre partes, la tercera parte y el testigo proyectado están fijados. Por tanto toda arista pertenece a un único triángulo. Llamemos H al grafo tripartito obtenido.

## 3. Dos copias en cada casilla de una cuadrícula

Usar una cuadrícula de tres filas y tres columnas. Las nueve casillas se numeran con dos residuos módulo tres. Asignar a cada casilla una de tres clases, la suma de sus dos residuos. Cada fila y cada columna tiene una casilla de cada clase. Colocar una copia de H en cada una de las tres filas y de las tres columnas, con una parte en la casilla de la clase que le corresponde. Hasta ahora hay dos copias superpuestas en cada casilla, una de fila y otra de columna, todavía sin identificar vértices.

En cada casilla se preparan $6a$ posiciones. Los objetos a repartir son las **incidencias entre los vértices de esa casilla y sus triángulos**. Hay $6ad$ incidencias de la copia de fila, coloreadas en rojo, y otras tantas de columna, coloreadas en azul. Cada vértice original de cada color contribuye un bloque de al menos $2d$ incidencias. Hay tantos bloques rojos como azules por ser copias de la misma parte de H. Ordenarlos en una lista alternando los colores y manteniendo contiguo cada bloque. Partir la lista en $6a$ tramos consecutivos de $2d$ incidencias cada uno. Usar una posición por tramo.

Un tramo toca a lo sumo dos bloques, porque para tocar tres tendría que contener el intermedio entero y algo en ambos extremos. Si toca dos son de distinto color. Así cada posición recoge incidencias de **a lo sumo un vértice de cada copia** que utiliza la casilla. Se permite repartir las incidencias de un mismo vértice entre varias posiciones. Hacer esta operación de forma independiente en las nueve casillas. Para cada triángulo de las seis copias unir las tres posiciones asignadas a sus tres incidencias.

No hay aristas dentro de una casilla. Dos casillas que se ven por una arista determinan una sola fila o columna común. Dentro de esa copia, cada posición utilizada vuelve a un único vértice de H y cada par de vértices de H sólo puede provenir de una terna. Esto impide la duplicación de aristas. Tres casillas distintas adyacentes dos a dos están forzosamente en una misma fila o columna. De ahí que todo triángulo observado vuelva a una de las seis copias y en ella a un triángulo de H. Cada una de las tres aristas proyectadas se usó una sola vez, al colocar ese triángulo, así que el triángulo observado es el colocado entonces. Cada posición pertenece a $2d$ triángulos disjuntos en aristas, con un vecino de cada otra clase en cada uno. El orden es $54a$, el grado $4d$ y el número de aristas $108ad$. Esto prueba el lema.

## 4. Composición con la barrera de extracción

Tomar como partida un grafo que alcance $F_2(a)=3t$ y elegir $d=\lfloor t/(2a)\rfloor$. Para a grande se tiene $t/a\to\infty$ y $d\ge t/(4a)$. Basta para la divergencia usar los grafos en palabras ternarias de longitud k donde se exige diferencia en cada coordenada para formar arista. Sus $3^k$ vértices tienen grado $2^k$ y cada pareja adyacente tiene un único testigo. Se completa con aislados hasta el orden deseado usando la mayor k posible.

En el grafo del lema sustituir cada vértice por una fibra independiente de $4r$ posiciones. En cada triángulo colocar una copia del [grafo de doble regularidad](doble-regularidad.md), una parte por fibra. Cada arista pertenece a una sola copia, porque se proyecta a una arista de un único triángulo. Por la misma razón cada triángulo está en una sola copia. El grado de cada posición es $2d\cdot4r=8rd$, el orden $216ra$ y hay $864r^2ad$ aristas. Se tienen r triángulos en cada arista. La pérdida relativa se paga por separado en cada copia. Ambas partes restantes aportan por igual al grado de cada vértice, por los recuentos de aquella construcción y por el ejemplo del cubo para los r pequeños.

Para la comparación escribir $N=216ra$. Por [selección de triángulos separados](extraccion.md#4-comparabilidad-con-los-máximos-para-r-fijo) se cumple $F_{r+1}(N)\le(1+9(r-1)^2)F_2(N)$. En un óptimo para $F_2(N)$ tomar a vértices uniformemente y conservar sólo los triángulos completos. De ahí
$$
 F_2(a)\ge\frac{\binom a3}{\binom N3}F_2(N).
$$
El grafo construido tiene al menos $72r^2 F_2(a)$ aristas, luego la razón frente a $F_{r+1}(N)$ es positiva uniformemente en a para r fijo. Esto prueba el corolario. $\square$

## 5. Alcance

También el grafo del lema tiene al menos una fracción absoluta del máximo $F_2(54a)$ para a grande, por el mismo muestreo. En ambos resultados los órdenes se han fijado por múltiplos para mantener la regularidad exacta. Añadiendo vértices aislados hasta el orden siguiente se mantiene la comparabilidad y se pierde regularidad. No se deduce una comparación con razón tendente a uno ni que alguno de los ejemplos sea óptimo.
