# Un corte creciente y el grado del centroide

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se combinan [una región](region.md) y la distribución por ramas de [tres](tres.md).

**Teorema.** Sea G simple de orden $2k$ con al menos k vértices de grado al menos k. Supóngase que se separan dos de esos altos retirando s puntos distintos de ellos, con $s\ge5$ y $k\ge128s^2$. Se insertan todos los árboles de k vértices que tengan algún centroide de grado D con
\[
                 D(D+50s)\le(k+D)(k/s-17).                           \tag{1}
\]
En particular bastan $D\le k/\sqrt{s}$ o bien $s=5$ sin condición adicional en el árbol.

Si $D=k/\sqrt s$, tras dividir por k el margen en (1) es
$k/(s\sqrt s)-17(1+1/\sqrt s)-50\sqrt s>0$. El margen es cóncavo en D y positivo en cero. Para $s=5$ la misma prueba funciona hasta $D=k/2$ porque
$1+k/6+50s/3\le k/5-16$ para $k\ge3200$. Si un árbol no se inserta, el [teorema 1.2 de Liu](https://hexagonmath.org/2612.05424v1) usado como en tres da $D\le\ell\le k/2-4$. Se usa esta entrada externa para excluir cualquier $D>k/2$, incluso si el grado cumple (1).

## 1. Capacidades en la separación

Escribir L,R para los lados sin aristas entre sí y S para el separador, $|S|=s$. Para un lado Z denotar por $h_Z$ su número de altos y escribir
\[
 q_Z=|Z|+s-k-1,\qquad q_L+q_R=s-2.
\]
Los dos q son no negativos porque cada lado tiene un alto. Éstos se pierden a lo sumo $q_Z$ vecinos dentro de $Z\cup S$ aparte de sí mismos. Sean $a\le b$ los tamaños de las clases del árbol. Por [el lema de una región](region.md), si el árbol falta, $h_Z<a+7q_Z$ para ambos lados, incluyendo $q_Z=0$ por inserción directa. Como $h_L+h_R\ge k-s$,
\[
 k/2-8s\le h_Z\le k/2+7s.
\]
Existe un punto de S tal que las proporciones de altos de L y de R que le son adyacentes suman al menos $2-(q_L+q_R)/s=1+2/s$, por promedio. Se envía allí un centroide z como el del enunciado. Intercambiando L y R si hace falta, los números P y Q de altos vecinos de ese punto en L y en R cumplen
\[
 P\ge (1/2+1/s)(k/2-8s),\qquad Q\ge k/s-16,\qquad P+Q\ge k/2.
\]
La última desigualdad usa $(1+2/s)(k/2-8s)\ge k/2$.

## 2. Reparto de ramas

Supongamos $D\le k/2$ como ya se justificó. Ordenamos las D ramas de $T-z$ por tamaños $m_i$ no crecientes. Cada tamaño es a lo sumo $k/2$. En cada rama se fijan $w_i=\lceil m_i/2\rceil$ puntos que cubran todas sus aristas e incluyan la raíz vecina de z. Basta tomar la raíz y la clase menor en cada componente tras quitarla, y completar si falta. Para $W=\sum_i w_i$ y las capacidades auxiliares $C_Z$ se tiene
\[
 (k-1)/2\le W\le(k+D)/2,\qquad
 k/2-25s\le C_Z:=h_Z-q_Z-16s\le k/2-9s.
\]
Tomar el menor prefijo que tenga al menos $c_0=\max(1,D-P)$ ramas y peso al menos $W-C_L$. Se envía ese prefijo a R y el resto a L. Denotar por c y w el número de ramas y peso enviados a R.

Si $c=c_0$, entonces $c\le Q$ por $P+Q\ge D$ y $Q\ge1$. Para $c=1$, $w\le k/4+1\le C_R$. Para $c=D-P>1$,
\[
 w\le(k-1-D+2c)/2\le k/2+D/2-P
 \le k/2-k/(2s)+8s\le C_R.
\]
Quedan al menos $4s$ puntos para L, pues o bien se quitó sólo una rama o bien se dejaron P raíces.

Si $c>c_0$, las primeras $c-1$ ramas pesan menos de $W-C_L$. Como su peso medio es al menos $W/D$,
\[
 c\le1+D(1-C_L/W)\le1+\frac{D(D+50s)}{k+D}\le k/s-16\le Q.
\]
Cuando $c\ge3$, la última rama pesa como mucho la mitad de la suma anterior y
\[
 w\le 3(W-C_L)/2\le3k/8+75s/2\le C_R,
\]
usando $k\ge640s$. Si $c=2$ y $w>C_R$, las dos primeras ramas ocupan al menos $2w-2$ puntos, con lo que $W\le k+1-w<k/2+25s+1$. Así $w<2(W-C_L)\le100s+2<C_R$, imposible. En ambos casos el peso en L supera $C_L-w_c\ge k/4-25s-1\ge4s$.

En resumen las cantidades de raíces respetan P y Q, los pesos respetan $C_L,C_R$ y se dejan al menos $4s$ puntos en cada lado, ya que $w\ge W-C_L\ge9s-1/2$.

## 3. Extensión en cada lado

Ampliamos la cubierta de cada rama con todos sus vértices de grado en T superior a $k/(8s)$. Hay menos de $16s$ en todo el árbol por suma de grados. En cada lado Z el nuevo peso v es a lo sumo $h_Z-q_Z$. Colocamos las raíces en altos vecinos de la imagen de z. Completamos el bosque inducido por la cubierta en los altos, pues cada componente contiene a lo sumo una raíz y cada nuevo punto dispone de más de $q_Z$ plazas antes de exigir que vea a su padre.

Quedan j puntos independientes en ese lado. Cada uno dispone de al menos
\[
 |Z|-v-q_Z\frac{k}{8s}\ge 3k/8-8s\ge k/4
\]
plazas, por lo que Hall se cumple hasta tamaño $k/4$. En cualquier conjunto mayor algún punto tiene grado a lo sumo tres, pues la suma de los grados de todo conjunto independiente no supera $k-1$. Ese punto dispone de al menos $|Z|-v-3s$ plazas. Son al menos j porque se enviaron al menos $4s$ puntos al otro lado y $|Z|\ge k+1-s$. Esto completa la inserción sin usar el resto de S.
