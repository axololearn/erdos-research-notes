# Un giro de tres posiciones y los aislados del complemento

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Se mejora el umbral suficiente en [dos urnas](dos-urnas.md) para un mínimo interno alto sin hipótesis de grados cruzados.

**Proposición.** Si un grafo G de k vértices tiene grado mínimo al menos $5k/7$, contiene cualquier árbol de $k-\ell$ vértices con a lo sumo $\ell$ hojas.

**Consecuencia para el 580.** Basta que k puntos de grado total al menos k induzcan grado mínimo al menos $5k/7$. En efecto, del árbol T de k vértices quitamos sus $\ell$ hojas. Cada hoja del árbol N restante tenía al menos una hoja original colgante, distinta para distintas hojas de N. Los casos vacíos y de un punto son inmediatos. Se inserta pues N en los k altos y se añaden las hojas originales por grado total. No importa la cantidad de vértices restantes del huésped.

## 1. Cómo acotar el número de hojas por ambos lados

Poner $D=k-\delta(G)$ y contar como ausencia en una fila de G su propia posición. Si hubiera un fallo, elegir un subárbol conexo F de orden mínimo que no quepa en G. Su número de hojas s satisface $s\le\ell$, pues cada hoja se prolonga hasta una hoja distinta del árbol inicial. Tiene al menos tres vértices por el mínimo de grado y no es una estrella, pues en tal caso $s\le\min(\ell,k-\ell-1)\le\delta(G)$.

La cuenta de enlaces de [Kaul y Reiniger](https://arxiv.org/abs/2111.12762) da
\[
                         k\le 3D+s-2.                             \tag{1}
\]
Incluimos el argumento. Borrar una hoja de F e insertar lo que queda. El padre de la hoja tiene ocupados todos sus vecinos en G. Elegir cualquier posición libre. Ningún ocupante de esos al menos $k-D$ vecinos puede trasladarse a esa posición conservando las aristas, pues podríamos insertar la hoja. Cada ocupante tiene entonces un vecino del árbol situado en una de las a lo sumo D ausencias de la posición libre. La suma de grados en F de esos puntos es a lo sumo $2D+s-2$, pues la suma de los excesos positivos sobre dos es $s-2$. Esto demuestra (1).

## 2. Varias hojas del mismo padre

En los dos extremos de un diámetro de F tomar los penúltimos vértices. Son distintos, cada uno tiene un vecino hacia el interior y todos los demás son hojas. Elegir el de menor número t de estas hojas. Sean z el elegido y p su vecino interior. Tenemos $1\le t\le s/2$. Retirar las t hojas e insertar F sin ellas. Identificamos los puntos ya insertados con sus posiciones. Sea Z el conjunto de plazas libres, con $f=|Z|\ge\ell+t$. La posición z tiene menos de t vecinos en Z. Luego entre las **ocupadas**, aparte de la propia z, tiene a lo sumo $D-(\ell+1)-1=D-\ell-2$ ausencias. En particular $D\ge\ell+2$.

Llamar apta a una posición si ve al menos $t+1$ puntos de Z. El número de no aptas se acota por
\[
          Df/(f-t)\le D(1+t/\ell),
\]
contando las incidencias ausentes en Z. Toda posición apta vecina de p está ocupada, pues si estuviera libre se podría mover z allí y fácilmente añadir las t hojas. Entre los ocupantes distintos de z, a lo sumo $s-2-(t-1)=s-t-1$ tienen grado mayor que dos en F, descontando el exceso de z.

Así hay una posición apta y vecina de p cuyo ocupante tiene grado a lo sumo dos. En efecto, z no es apta y
\[
 2D+Dt/\ell+s-t-1\le 2D+\ell+(D-\ell)t/\ell-1 <3D \le k .
\]
Fijar tal posición y llamarla y. No es p y tampoco es vecina de z en el árbol recortado, ya que sólo p lo es.

## 3. La tercera posición

Buscar una posición u de G que cumpla las condiciones siguientes.

1. Ve las posiciones de todos los vecinos actuales de y en el árbol recortado.
2. Si está ocupada, su ocupante puede trasladarse a z conservando los contactos con sus vecinos actuales.
3. Es distinta de p, z, y y de los vecinos actuales de y en el árbol recortado.

La primera condición descarta a lo sumo $2D$ posiciones. La tercera descarta a lo sumo cinco. Para la segunda, ya excluido p, sólo pueden intervenir las ausencias ocupadas de z distintas de z. Sumar los grados de sus ocupantes descarta a lo sumo
\[
                   2(D-\ell-2)+s-t-1 .
\]
En efecto, de nuevo el exceso de z no interviene. En total se pierden como máximo
\[
                 4D-2\ell+s-t\le4D-\ell-t < k
\]
por (1), $s\le\ell$ y $7D\le2k$.

Mover z a y, el antiguo ocupante de y a u, y el de u a z si existe. No hay aristas del árbol recortado entre los trasladados, por lo cual las condiciones locales bastan. Se ha consumido a lo sumo una posición de Z. La nueva posición de z tenía $t+1$ vecinos libres o más antes del giro y conserva al menos t. Se sitúan las hojas pendientes, contra la elección de F.
