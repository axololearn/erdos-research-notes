# Número exacto de columnas perdidas en el modelo abstracto

29 de diciembre de 2026 UTC. Corolario de la [rigidez de dos opciones](rigidez.md). El refinamiento por el recuento de incidencias comunes surgió de la propuesta del coordinador de sumar las pérdidas de todas las filas.

## Cota

Sea $r=q/2$ y sea $r-\ell$ el número de columnas completas en la matriz del teorema. Para $q$ suficientemente grande se cumple

$$
 \ell(m-2\ell+1)\le r. \tag{A}
$$

En particular
$$
 \ell\le \left\lfloor\frac{m+1-\sqrt{(m+1)^2-4q}}4\right\rfloor,
 \qquad \ell\le \frac{q}{2m}+O(1/m).
$$
Si $q/(2m)$ es fijo, entonces $\ell\le\lfloor q/(2m)\rfloor$ para todo $m$ suficientemente grande. Para $r/m=2^a$ con a entero no negativo fijo y m una potencia de dos suficientemente grande, los [testigos con etiquetas de campo](testigos.md) realizan esa cota.

**Prueba.** Usar las mitades U y V de la prueba de rigidez, con todas las columnas completas en V porque en U hay a lo sumo una fila buena activa por columna. Para cada fila j sea $s_j$ su número de ceros en V. La prueba da $S=\sum_j s_j=O(1)$. Sea b el número de filas con $s_j>0$. Se tiene $b\le S$ y $\ell\le S$. Dos filas sin pérdidas comparten r unos en V, luego ningún uno en U, por la media exacta de sus productos. Por tanto cada columna de U tiene a lo sumo una fila sin pérdidas activa.

Una fila con pérdidas y una sin ellas comparten exactamente $s_j$ unos en U, donde j es la fila con pérdidas. El total de pares mixtos en U, contando incidencias, es $(m-b)S$. Dos filas con pérdidas j y k comparten a lo sumo $s_j+s_k$ unos en U, luego el total de esos pares es a lo sumo $(b-1)S$. En cada columna de U con d filas activas entre las b primeras, la diferencia entre ambos recuentos es como mucho $d-\binom d2\le1$. Por ello

$$
 r\ge(m-2b+1)S\ge(m-2S+1)S\ge(m-2\ell+1)\ell .
$$
La última función es creciente entre cero y S para m grande. Al resolver la cuadrática se toma la raíz pequeña porque $\ell=O(1)$. El caso sin pérdidas es inmediato.

## Optimalidad en el modelo abstracto

Para cada entero fijo $\ell\ge1$, cada m suficientemente grande y $r=\ell(m-2\ell+1)$ hay una matriz de $m$ filas y $2r$ columnas con $L\le2$ que cumple (1) de la nota de rigidez y tiene exactamente $r-\ell$ columnas completas. Esto excluye la cota exacta $\ell\le\lfloor r/m\rfloor$ si $r/m$ puede acercarse a un entero desde abajo. Esta construcción se refiere a los soportes abstractos. No afirma la existencia adicional de etiquetas de diferencia para desarrollar un diseño. El [ejemplo con etiquetas](etiquetas.md) da por separado un fallo del redondeo a la baja.

Tomar el grupo diedral de orden $2r$. Escribimos sus elementos como $(x,b)$, con $x\in\mathbb Z/r$ y $b\in\{0,1\}$, y producto $(x,b)(y,c)=(x+(-1)^b y,b+c\bmod2)$. V corresponde a $b=0$ y U a $b=1$. La reflexión de parámetro a intercambia ambas mitades y actúa por $x\mapsto a-x$. Distinguir $\ell$ filas especiales j. En V activar todas las filas salvo que cada especial j falta en un lugar $u_j$ distinto.

Para una pareja de filas i y j se requiere que sus lugares compartidos en U sean exactamente las imágenes por su reflexión de los lugares de V donde falta al menos una de las dos. Proceder del modo siguiente.

1. Para cada pareja de especiales j,k elegir un parámetro $a_{jk}=a_{kj}$, distinto para cada pareja, de manera que los dos sitios $a_{jk}-u_j$ y $a_{jk}-u_k$ en U sean nuevos. Siempre se puede, pues hay sólo un número acotado de sitios y parámetros prohibidos mientras r crece. En ambos lugares activar j y k, junto con una fila ordinaria distinta en cada sitio, sin reutilizar ninguna de estas filas ordinarias. Esto fija las reflexiones entre especiales.
2. Cada pareja mixta ya situada en una de esas ternas tiene un único uno común en U. Falta colocar $(m-\ell)\ell-2\ell(\ell-1)$ parejas mixtas. Son exactamente tantos pares como lugares libres en U, puesto que las ternas ocupan $\ell(\ell-1)$ sitios. Asignar esos pares biyectivamente a los sitios restantes y activar sólo las dos filas de cada par. Para cada pareja mixta j,i, con j especial, el parámetro de reflexión es $h+u_j$, donde h es el único sitio de U común a ambas. Así se obtiene la imagen requerida de $u_j$.
3. Ningún parámetro se usa más de dos veces en una fila especial. En efecto, los usados con las ordinarias son todos distintos porque no se reutiliza sitio para una pareja mixta de esa especial. Los usados con otras especiales también son distintos. En una fila ordinaria se pueden evitar tres parámetros iguales eligiendo al azar la biyección del paso 2. Los dos parámetros preasignados por una terna en una misma fila son distintos porque los $u_j$ lo son. En cualquier triple de aristas mixtas de una fila ordinaria, si al menos dos están preasignadas, la coincidencia triple es imposible. En los demás casos su probabilidad es $O_\ell(r^{-2})$, pues al fijar un parámetro quedan prescritos dos sitios de una biyección uniforme sobre $r-O_\ell(1)$ lugares. Como hay $O_\ell(m)$ triples, existe una biyección válida.
4. Para cada pareja entre filas ordinarias elegir cualquier parámetro que no se haya usado dos veces en ninguno de los extremos. Al elegirlo se excluyen a lo sumo $2\lfloor(m-2)/2\rfloor\le m-2$ parámetros y $r>m-2$. Estas parejas están presentes en toda V y en ninguna columna de U.

Todas las reflexiones son involuciones, por lo que basta verificar las imágenes desde V. Las tres clases de parejas tienen exactamente las imágenes especificadas, lo que demuestra (1). Las columnas de U tienen a lo sumo tres filas activas y en V hay exactamente $r-\ell$ columnas completas.

## Un fallo del redondeo ingenuo incluso con L igual a uno

Fijar $\ell=2$, $m\ge4$ y $r=2m-2$. Con las mismas coordenadas diedrales, tomar dos filas especiales con pérdidas en 0 y $m-1$. Dar a su pareja la reflexión 0, que produce en U los sitios 0 y $m-1$. Asignar las parejas de la primera especial con las ordinarias a los sitios $1,\ldots,m-2$ de U en cualquier orden. Para la segunda especial usar esos mismos números como parámetros con otra permutación que difiera en cada posición, de modo que sus sitios sean $m,\ldots,2m-3$. En cada sitio de U activar sólo la pareja indicada. Las aristas restantes entre las $m-2$ filas ordinarias se colorean propiamente con los $m-2$ parámetros $m,\ldots,2m-3$, por ejemplo sumando índices distintos de las filas en $\mathbb Z/(m-2)$ y añadiendo m al representante. Se obtiene $L=1$ y dos pérdidas aunque $r/m<2$.
