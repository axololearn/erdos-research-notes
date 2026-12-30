# Retirar altos sin controlar sus grados interiores

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). El huésped G tiene $2k$ vértices. La hipótesis se formula en función del conjunto R que se conserva.

**Teorema.** Para un entero $0\le r\le k/6$ basta que $k-r$ puntos R de grado total al menos k cumplan
\[
                    \delta(G[R])\ \ge\ (3k-r)/4.                  \tag{1}
\]
Entonces G contiene todos los árboles de k **vértices**. No se exige grado de ninguna clase en los $k+r$ puntos restantes.

En particular, si entre k altos H se ordenan $d_H(x)$ de menor a mayor como $h_1,\ldots,h_k$, basta que $4h_{r+1}\ge3k+3r$ para algún r del rango. Se descartan los primeros r y se pierden a lo sumo r vecinos por punto. Para $r=0$ el resultado de [varios libres](varios-libres.md) es más fuerte.

Poner $D=k-r-\delta(G[R])$, de modo que cada punto de R pierde a lo sumo D posiciones dentro de R, contando la propia, y $4D+3r\le k$. Sea T el árbol, con $\ell$ hojas. Basta considerar $k\ge3$. Las no hojas N forman un árbol, posiblemente de un solo punto. Cuando tiene al menos dos, cuenta a lo sumo $\ell$ hojas, pues a cada una le corresponde al menos una hoja original distinta.

## 1. Si hay al menos r hojas

Basta situar todo N en R y volver a poner las hojas por grado total. Si $\ell\ge D+r-1$, se puede crecer por el grado mínimo en R. De lo contrario, el razonamiento de [tres sitios §1](tres-sitios.md) con $k-r$ posiciones implica, si N no cabe,
\[
                   k-r\le3D+\ell-2\le4D+r-4<k-r.
\]
La cuenta de ese apartado sólo necesita una hoja del subárbol imposible mínimo y una posición libre al retirarla. Vale incluso cuando N cubre las $k-r$ posiciones. No se exige en esta fase que el número de aislados añadidos supere al de hojas.

## 2. Un conjunto de puntos de grado dos bien separados

Sea $\ell<r$, y $d=r-\ell>0$. Buscamos d puntos de grado dos de T, sin vecinos hoja y a distancias mutuas de al menos cinco.

Enraizar T en una hoja. En cada vértice con hijos, continuar por uno de ellos y cortar las demás aristas descendentes. Quedan $\ell-1$ caminos verticales, pues cada uno termina en una hoja distinta de la raíz y todas esas hojas son finales. Excluir los tres primeros puntos de cada camino, así como todas las hojas y sus vecinos y todos los puntos de grado tres o mayor. Sobreviven al menos
\[
       k-3(\ell-1)-2\ell-(\ell-2)=k-6\ell+5\ge5d .
\]
En cada camino tomar el primer superviviente, el sexto, el undécimo, etc. Hay al menos d selecciones en total. Dos puntos de caminos distintos también están a distancia al menos cinco. En efecto, de las raíces de ambos caminos se elige la de mayor profundidad, que no es la raíz de T. La arista ascendente desde ese comienzo lleva a un punto de ramificación. La otra selección no está en el subárbol bajo ese comienzo, ni es el mismo punto de ramificación. La primera selección dista al menos cuatro de la ramificación por las tres exclusiones iniciales.

Marcar d de los seleccionados. Los dos vecinos de cada marcado pertenecen a N. Esos $2d$ vecinos, que llamaremos fijos, son todos distintos e independientes. Cada punto no marcado ni fijo tiene a lo sumo un vecino fijo. En efecto, el contacto con los dos de un mismo marcado formaría un ciclo, y el contacto con fijos de dos marcas distintas acercaría esas marcas a distancia cuatro.

## 3. Elegir d estrellas disjuntas

Situar las d marcas en el exterior de R y sus dos vecinos en R. Cada punto de R tiene al menos $r+1$ vecinos exteriores por grado total. Tras elegir j estrellas, $j<d$, hay al menos $(k-r-2j)(r+1-j)$ incidencias entre las filas restantes y las columnas externas aún libres. Este número es mayor que $k+r-j$, pues $j\le r-3$, $r\le k/6$, y por tanto $k-r-2j\ge k/2$ y $r+1-j\ge4$. Alguna columna ve dos filas libres y vale para la siguiente estrella. Así se sitúan los marcados y sus fijos con todas las aristas incidentes en los marcados.

## 4. Un intercambio con algunas posiciones prescritas

Quedan exactamente
\[
                     m=k-r-2d=k-3r+2\ell
\]
puntos móviles de N, para las m plazas restantes de R. Falta satisfacer las aristas de N sin extremo marcado. Cada una tiene al menos un extremo móvil, y el grafo de las aristas es un bosque.

Si no hubiese solución, tomar un subconjunto no vacío de esas aristas mínimo entre los no realizables por una biyección sobre las plazas móviles. En ese subconjunto existe un punto móvil x de grado positivo a lo sumo dos. Si hay aristas entre móviles se usa una hoja de una componente no trivial del bosque sobre ellos, recordando que hay a lo sumo un vecino fijo. Si no las hay, basta un móvil incidente.

Quitar una arista de x y elegir una biyección que satisface las restantes. La arista quitada falla. Probar a intercambiar x con cada móvil y. Exigir que la plaza de y vea a los vecinos de x en el subconjunto mínimo, en sus plazas actuales. Se excluyen a lo sumo $2D$ candidatos. Entre ellos están x, por el fallo, y todos sus vecinos móviles por ausencia de lazos. Exigir también que la plaza de x vea a los vecinos de y. Se pierden a lo sumo $2D+\ell-2$ candidatos adicionales. En efecto, desde la plaza de x se pierden a lo sumo D posiciones en R, contando los fijos que falten. Sus ocupantes tienen suma de grados en T a lo sumo $2D+\ell-2$.

Como $4D+\ell-2<m$, queda un candidato. No hay arista del subconjunto entre los dos móviles intercambiados, y las condiciones conservan todas las aristas del subconjunto mínimo, contradicción. Se sitúa así todo N. Ninguna hoja original depende de un marcado, por lo que se añaden todas desde puntos de R, de grado total al menos k.
