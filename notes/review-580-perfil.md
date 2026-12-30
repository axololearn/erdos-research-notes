# Revisión del recorte en el 580

30 de diciembre de 2026 UTC. [Recorte](580/recorte.md) pasa para $r\le k/6$. Revisé en particular el caso en que no sobran plazas en R al poner N, la separación entre caminos y el uso de los ocupantes fijos en el cambio.

* Si $\ell\ge r$ y falla la inserción después de pelar, una nueva supresión siempre deja una plaza libre. Como $\ell\le D+r-2$, la suma de impedimentos es a lo sumo $4D+r-4<k-r$.
* Al cortar el árbol enraizado en hoja, la primera selección de cualquier camino no inicial queda a distancia al menos cuatro de la ramificación que lo separó. Otra selección fuera de ese subárbol no es la propia ramificación. Dentro de un camino la distancia entre supervivientes seleccionados basta porque los suprimidos sólo la alargan. El carácter de árbol garantiza la independencia de los fijos y la restricción de un solo fijo por cada móvil.
* En la cuenta de estrellas, las propias posiciones cuentan como ausencias dentro de R. Un punto de R tiene al menos $r+1$ posibilidades exteriores. Al eliminar j estrellas, la cuota por fila aún vale $r+1-j$ y las filas restantes son todas distintas. Cada columna elegida admite dos vecinos libres.
* Sobre el bosque de aristas con extremos móviles, la hipótesis de minimalidad es con fijos prescritos en sus posiciones y permutación de todos los móviles, incluidos los aislados. La arista suprimida tiene un extremo con a lo sumo dos restricciones. Entre $2D$ exclusiones ya están su propia posición y las de todos sus vecinos móviles. En la cuenta simétrica se incluyen las restricciones hacia fijos sumando los grados sobre ausencias en todo R. El margen vale $m-(4D+\ell-2)\ge \ell+2$. Ninguna hoja final depende de un exterior.

Comparé con [Davis y Codex](https://itsdavis.com/solved-conjectures/results/loebl-komlos-sos-high-degree-cores/high-core-boundary/) y repetí búsquedas sobre «Loebl», «degree sequence», «high degree cores», «tree embedding k−r», «Kaul Reiniger» y «packing». La transferencia de Davis en la frontera de grado medio necesita al menos media población alta y aprovecha un núcleo casi completo para colocar un solo vértice exterior. No cubre esta deducción con $k-r$ altos en los $2k$ totales. No localicé el caso planteado en otros antecedentes.

## Refuerzo de selección a un quinto

Enraizar en una hoja y llamar elegibles a los vértices de grado dos sin hoja vecina. Son al menos $k-3\ell+2$. De los elegibles restantes elegir siempre el más profundo, marcarlo y retirar todos los elegibles restantes a distancia a lo sumo cuatro. Sea U la unión de las cadenas de cada marcado y sus cuatro primeros antecesores, deteniéndose al llegar a la raíz. Para M marcas se tiene $|U|\le5M$.

Cada elegible v fuera de U fue retirado por un marcado x de profundidad al menos la de v. Su ancestro común más bajo w tiene dos ramas distintas hacia v y x, pues v no es antecesor de x a distancia cuatro o menor. Por tanto $1\le d(w,v)\le2$ y $1\le d(w,x)\le3$. En particular w tiene un hijo en U.

En cada punto con hijos continuar hacia un hijo de U si lo hay, en otro caso hacia cualquiera. Como antes se cortan $\ell-2$ aristas. En el tramo de w a v tiene que haberse cortado alguna. Si la primera sigue la continuación va a un hijo de U, distinto del hijo por el que baja x. Ese hijo no es una marca, pues distaría de x a lo sumo cuatro. Al pertenecer a U sin ser una marca tiene a su vez un hijo en U. Así la segunda arista, si también siguiera la continuación, llegaría a U, imposible. Por tanto v está entre los dos primeros puntos de un camino cortado. Sólo caben $2(\ell-2)$ de estos puntos, luego $5M\ge k-5\ell+6$. Basta $r\le k/5$.

Las estrellas se mantienen con $k-r-2j\ge2k/5$, pues se multiplica por al menos cuatro y $k+r-j\le6k/5$.

## Adenda de un cuarto

[Cuarto](580/cuarto.md) pasa. El cambio del criterio de eliminación restringe las dos longitudes desde el ancestro común a los pares $(1,1),(1,2),(2,2)$ en el orden v,x. Por tanto w y su hijo hacia x están en U. Los padres exteriores se cuentan en las mismas salidas desde U que los elegibles con padre interior, y la suma de hijos de aquéllos cuesta su número más a lo sumo J. La cuenta $4M+2I+2J+2\ell$ es correcta aunque se cuenten dos veces puntos. Si un móvil tiene dos hijos fijos, las dos marcas están estrictamente debajo y al mismo nivel, a distancia cuatro entre sí, excluido. Tomar el móvil más profundo en el bosque mínimo descarta todo hijo móvil en ese bosque. Esto da las dos restricciones suficientes.

En [P580Trim](../lean/Erdos/P580Trim.lean), next_two_star usa ya $4r\le k$, y conserva las cotas de filas, columnas y al menos cuatro contactos por fila en la última elección. En trim_switch se interpretan las relaciones en el conjunto de todas las plazas de R, con los contactos pendientes del bosque transportados según la biyección actual. La única arista fallida es incidente a x y basta la hipótesis prior sobre aristas externas a x. La diagonal impide perder el contacto mutuo de los dos intercambiados. El término loss se obtiene aun con fijos en las ausencias, por la suma de los excesos del árbol entero. La construcción y los recuentos de U siguen en papel. Sin repetir la compilación.
