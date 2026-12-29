# Completar una coloración de las trazas que ya usa hasta k más uno colores

29 de diciembre de 2026 UTC. Segundo enfoque para el [19](frontera.md), ampliación de [sin repetición](sin-repeticion.md). En el método de [Varadarajan §3](https://doi.org/10.5281/zenodo.24989186) pueden surgir repeticiones en una misma fila al colorear las trazas en Q. Aquí se permite repararlas antes, usando colores adicionales. Se mide el número de colores distintos al acabar las reparaciones.

**Teorema.** Sea L una recta de k puntos y Q el conjunto de los m exteriores en un espacio lineal finito. Suponer $m,k\ge2$ y $k\ge m-1$. Si se pueden colorear propiamente las rectas con al menos dos puntos en Q con a lo sumo $k+1$ colores, entonces el espacio entero admite una coloración propia con $m+k$ colores.

**Versión de extensión.** Si la coloración dada de esas rectas utiliza efectivamente $w$ colores, $m+1\le w\le k+1$, se puede conservar esa coloración y tomar para L cualquier color ajeno a ella. Si $w\le m$ se usa la [prueba anterior](sin-repeticion.md), que puede cambiar un color en las rectas libres o elegir para L un color ya usado.

En particular si EFL(m) vale y tras colorear las trazas en Q hay r repeticiones, contadas como el número de trazas que habría que quitar para que en cada fila sus colores fueran distintos, basta $k\ge m+r-1$. Dar colores frescos distintos a las r trazas produce la hipótesis. También vale si las reparaciones se pueden hacer con r colores aunque haya más trazas que reparar. Esta condición añade casos por debajo del [umbral de extensión arbitraria](extension.md), a cambio de restringir el número de colores usados al principio. Falta demostrar que el rango $k\ge m-1$ sea suficiente en general.

## 1. Las demandas en filas y columnas

Mantener la notación de [sin repetición](sin-repeticion.md). Una fila es vacía si su punto de L no participa en ninguna de las rectas dadas. Sea b su número. En una columna j, contar $d_j$ filas ocupadas por rectas dadas, una por cada recta por j que también pasa por L. Quedan $k-d_j$ parejas por colorear. Una fila vacía tiene m parejas pendientes y una no vacía a lo sumo $m-2$.

Basta probar la extensión para $w=m+r$, $r\ge1$, $k\ge m+r-1$. Usar un color nuevo para L. Al final se reservarán
$$
                 H=k+m-w-1=k-r-1\ge m-2
$$
colores frescos para aplicar el teorema de aristas de König al grafo bipartito de parejas que quede. Antes necesitamos colorear con colores ya usados suficientes parejas para que quede grado a lo sumo H en ambas partes. Las demandas mínimas son
$$
 x=\max(0,m-H)\le2 \quad\text{por fila vacía},\qquad
 y_j=\max(0,r+1-d_j)\quad\text{en cada columna j}.
$$
No hay demanda mínima en las filas que ya llevan rectas dadas.

En j hay al menos $r+1$ colores usados ausentes de esa columna, pues las rectas dadas por j usan grupos de puntos disjuntos en $Q\setminus\{j\}$. Elegir $r+1$ colores ausentes cualesquiera en cada columna. Llamar oferta a cada par $(j,c)$ así elegido. Para cada color c sea $t_c$ su número de ofertas y $p_c$ el número de filas que lo tienen en una recta dada. Al menos una recta dada usa c. Las trazas de ese color son disjuntas en Q y cada una cubre dos o más puntos. Luego
$$
          t_c\le m-2,\qquad t_c\le m-2p_c,\qquad t_c+p_c\le m-1.       \tag{1}
$$

## 2. Satisfacer las demandas de las filas vacías

Elegiremos $bx$ ofertas asignando x a cada fila vacía. En una misma fila no han de repetirse ni columna ni color. Formar el grafo bipartito simple de ofertas entre las m columnas y los w colores. Basta una subfamilia de $bx$ aristas de grado máximo a lo sumo b. En efecto se colorean sus aristas con b colores por König, permitiendo colores sin usar, y se igualan los tamaños por intercambios. Si un color tiene al menos dos aristas más que otro, su unión se descompone en ciclos y caminos alternados, alguno con una arista más del color grande. Invertir ese camino disminuye estrictamente la suma de cuadrados de tamaños. Al terminar cada color tiene x aristas. Usar las b clases como filas da las asignaciones.

Si $bx=0$ no se necesita ninguna oferta. Si $x=1$ entonces $k=m+r$. Si $x=2$ entonces $k=m+r-1$. En ambos casos $b\le k$.

* Si $b\le m$ y $x\le b$, tomar x aristas en cada una de b columnas. El grado en los colores no supera b porque el grafo es simple.
* Si $b=1$ y $x=2$, tomar dos columnas distintas y usar en ellas colores distintos. Esto es posible pues cada columna ofrece al menos dos.
* Si $b>m$, tomar $\min(b,r+1)$ aristas por columna. El grado en los colores no supera m. Sobran o alcanzan las aristas. En efecto $mb\ge xb$. Para $x=1$ se tiene $m(r+1)\ge m+r\ge b$. Para $x=2$ se tiene $m(r+1)-2(m+r-1)=(r-1)(m-2)\ge0$. Descartar las sobrantes.

Las filas vacías permiten todas estas ofertas. En cada columna se eligen colores distintos por construcción y en cada color las entradas caen en filas distintas.

## 3. Satisfacer las demandas de las columnas

Si en j se han asignado menos de $y_j$ ofertas, marcar tantas más de esa columna como falten. No se intenta usar las sobrantes. Procesar las ofertas marcadas en cualquier orden. Al llegar a $(j,c)$ hay a lo sumo $y_j-1$ parejas ya coloreadas en esa columna. Otras $d_j$ filas ya estaban ocupadas ahí por las rectas iniciales. En total son a lo sumo $r$ filas prohibidas por la casilla, porque se procesan sólo columnas con $y_j>0$.

Por el color c se excluyen las $p_c$ filas iniciales y como máximo $t_c-1$ filas de ofertas anteriores de c, incluidas las de las filas vacías. Por (1) el número total de filas prohibidas es a lo sumo
$$
           r+p_c+t_c-1\le r+m-2<k .
$$
Se puede colocar la oferta. Al finalizar se cumplen ambas familias de demandas y König con la paleta reservada concluye la prueba.

## Límite de la reducción

En el caso mínimo $k=m-1$ la hipótesis de $k+1$ colores ya impone que las trazas no repitan color por fila. No se deduce por sí sola de EFL(m). Por ejemplo, en Q de cuatro puntos repartir las seis parejas en los tres emparejamientos perfectos y asignar a cada emparejamiento una fila distinta. Las seis rectas dadas son ahora ternas. Cualesquiera dos se cortan, ya sea en Q o en su fila. Requieren seis colores. Con L se obtiene el plano de Fano, que sí admite la coloración total pedida con siete. Esto muestra que incluso elegir mejor la coloración inicial con cuatro colores no basta para aplicar siempre este criterio.

## La necesidad de poder mover un color

Para todo $m\ge3$ y $k=m-1$, tomar L, todas las parejas de Q y todas las parejas cruzadas. Colorear las parejas de Q con a lo sumo m colores, por ejemplo con la suma de sus extremos módulo m tras numerar Q de cero a $m-1$. Dar a L otro color. En cada columna están prohibidos exactamente m colores, pues las $m-1$ parejas de Q por ese punto tienen colores diferentes. Las k parejas de ese punto a L deben por tanto usar **todos** los k colores restantes. Entre ellos hay un color común a todas las columnas, ya que $k+m-(m+1)=m-2>0$. Este color debería ocupar m filas distintas y sólo hay k. No existe extensión conservando los colores dados, aunque el teorema demuestra que se puede colorear el espacio. Es un ejemplo elemental de la diferencia entre las dos preguntas.

En [palette.py](../../experiments/19/palette.py) se enumeran precoloraciones con un color nuevo para L, hasta renombrado de filas y de los demás colores por orden de aparición. No se identifican las permutaciones de columnas. Para $m=4,k=3$ hay 28 no extensibles entre 549, 21 con alguna traza anclada. En la rama con a lo sumo m colores, todos admiten solución si se permite escoger el color de L. Para $m=4,k=4,5$ las 273 y 421 precoloraciones respectivas con $m+1\le w\le k+1$ se extienden directamente. Son ensayos finitos por retroceso, no pruebas de la afirmación para parámetros libres. [Recuento](../../experiments/19/palette.txt).

Los módulos [P19Konig](../../lean/Erdos/P19Konig.lean) y [P19Palette](../../lean/Erdos/P19Palette.lean) verifican el teorema de coloración bipartita a partir de Hall para grafos finitos, el cálculo de la cantidad de ofertas, la disponibilidad de una fila y la obstrucción de inyectividad del ejemplo. La asignación equilibrada, las marcas de la primera rama y la construcción global siguen en papel.
