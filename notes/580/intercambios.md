# Cambio de imagen de un penúltimo vértice

29 de diciembre de 2026. [Frontera](frontera.md). El [injerto](injerto.md) reduce el problema 580 a un árbol cruzado entre dos listas y una extensión desde lugares fijos. Damos cotas para ambos problemas sin reservar hojas. Las cotas para árboles son válidas en huéspedes arbitrarios, sin suponer los grados totales del 580.

Para un árbol T sea $D(j)$ la suma de los j mayores grados, completados con ceros. Si tiene $\ell$ hojas y $\Delta$ es el mayor grado,
\[
 D(j)\le\min(j\Delta,2j+\ell-2)\qquad (|T|\ge2).
\]
Se pueden usar los grados del subárbol en ejecución o sustituirlos por los de T. Un punto huésped es malo si su grado hacia la lista pertinente no alcanza la cuota completa.

## 1. Dos listas

Un árbol de al menos dos puntos tiene clases X, Y de tamaños n y s. Se pide X en P e Y en Q, listas disjuntas y no vacías. Las cuotas de grado cruzado en P y Q son s y n, las pérdidas máximas sobre esas cuotas son e y f, y los números de malos son r y u respectivamente. Se truncan las pérdidas inferiores a cero a cero. Suponer
\[
 \begin{array}{ll}
 n> f+r+D(e-1) &\text{si }r>0,\\
 s> e+u+D(f-1) &\text{si }u>0.
 \end{array}                                                    \tag{1}
\]
Aquí sólo hace falta sumar grados en Y en la primera fila, y en X en la segunda.

**Lema.** Bajo (1) existe la inserción pedida.

En otro caso tomar un subárbol conexo imposible de orden mínimo, conservando los mismos lados y las mismas cuotas originales. Tiene al menos tres vértices, pues hay una arista entre las listas. En efecto, si no hay malas filas esto se deduce del tamaño positivo de Y, y si hay una entonces $n>f$ y toda columna tiene grado positivo.

Elegir un penúltimo z en un camino más largo. Conservar el vecino p hacia el interior y quitar los otros $t\ge1$ vecinos, todos hojas. Si el árbol es estrella conservar cualquiera de los vecinos. Supondremos $z\in X$. Se dispone de una inserción de lo que queda. Denotamos a cada vértice ya colocado y su imagen por la misma letra.

Si z fuera bueno, cabrían las t hojas. Como no caben, z es malo, tiene a lo sumo $t-1$ vecinos libres y ve al menos $s-e-t+1$ puntos usados de Q. De los a lo sumo $s-t$ puntos usados de Q, pierde entonces a lo sumo $e-1$.

El padre p no puede ver ningún lugar bueno libre en P, pues se trasladaría z allí y se añadirían las t hojas. Así al menos $n-f-r$ vecinos de p son lugares buenos ya utilizados. Sus ocupantes son candidatos a intercambiarse con z. Se excluyen los que toquen en el árbol un punto de Q usado pero no adyacente a z. Se pierden a lo sumo $D(e-1)$ candidatos. Por (1) queda uno. El intercambio funciona porque z sólo necesita ver a p desde su nueva posición y el otro punto ve a todos sus vecinos desde la antigua posición de z. Se pueden añadir las hojas. La otra orientación usa la segunda fila.

## 2. Una continuación con posiciones fijas

Dados un árbol y una parte inicial conexa de n puntos ya situada, suponemos que todos los padres de aristas que salen de la parte inicial están en una lista H. Contamos sólo los puntos iniciales situados en H, en cantidad $n_H$. Los lugares fijos fuera de H no habrán de recibir hijos nuevos. Suponemos que los demás $L\ge1$ puntos del árbol deben situarse en H y ponemos $m=n_H+L$. El grado dentro de H ha de llegar a $m-1$ salvo en a lo sumo r puntos cuya pérdida máxima es e. Si no hay puntos malos basta el crecimiento directo. De otro modo basta
\[
            L\ge e+D(r),\qquad L>1+e+r+D(e-1).                      \tag{2}
\]
Puede usarse en la primera desigualdad el número máximo de hijos exteriores de r puntos iniciales, en lugar de $D(r)$. En la segunda basta sumar grados de puntos interiores a H en el árbol de la extensión, omitiendo las aristas con los puntos fijos externos.

**Prueba.** Orientamos las ramas desde la parte fija y tomamos una extensión imposible con un mínimo de puntos adicionales, cerrados hacia la raíz. Si sólo hay hijos directos de las posiciones fijas, se atienden primero los que tengan padre malo. Hay a lo sumo $D(r)\le L-e$ y sus padres tienen dentro de H al menos $m-1-e$ vecinos, suficientes. Los demás tienen padres buenos.

En otro caso, el padre móvil z de un vértice a distancia máxima de la parte fija tiene t hijos, todos hojas, con $t\ge1$. Borramos esos hijos y colocamos el resto. Como antes z es malo. Entre los $q\le m-t$ lugares usados de H, los vecinos de z son al menos $m-1-e-(t-1)=m-e-t$. Además del mismo z, que no tiene lazo, quedan a lo sumo $e-1$ lugares usados no adyacentes a z.

El padre p de z no ve lugar bueno libre en H. De los al menos $m-1-e$ vecinos de p en H, como máximo r son malos, incluido z. Quedan al menos $m-1-e-r$ vecinos buenos ya usados. Excluyendo los lugares iniciales, entre los que el propio p no es vecino de sí mismo si es fijo, quedan por lo menos $L-1-e-r$ candidatos móviles. Este número supera $D(e-1)$ por (2). El único vecino de z en el árbol recortado es p, que no es candidato. Así basta excluir a los puntos que usen algún vecino de árbol entre los otros $e-1$ lugares perdidos. Intercambiar uno de los restantes con z y añadir los hijos, como en §1. No hay arista obligada entre los dos puntos intercambiados.

## 3. Combinación

En [injerto](injerto.md), fijar S como allí, o tomar cualquier conjunto conexo de no hojas en el cuadrado de B, no necesariamente inicial. Para el primer árbol usar §1, con $n=|N_T(S)|$, $s=|S|$, $P=H$ y $Q=O$. Para la continuación usar §2 con
\[
                  m=k-\ell-|S|+\sum_{v\in S}t(v),\qquad L=m-n.
\]
Si $L=0$ la segunda fase es vacía. Los vértices de S que están en O ya tienen a todos sus vecinos insertados. Finalmente, las hojas restantes van en vecinos libres de sus padres altos por el grado total al menos k, conservando ambas inserciones. Si se usa el prefijo vacío se puede fijar una primera no hoja en H arbitrariamente y aplicar sólo §2 con $n_H=1$.

Las dos pruebas exigen controlar cuántos puntos fallan. Una pérdida de grado pequeña en casi todos los puntos no basta para que se cumplan las cotas.
