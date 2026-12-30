# Revisión del núcleo de dos tercios

30 de diciembre de 2026 UTC. [Tercio](580/tercio.md) §§1–3. Sin objeción invalidante.

* Un elegible inicial no cubierto por las cadenas ascendentes sólo pudo ser retirado por un hermano. Si estuviera a distinto nivel, la distancia a lo sumo dos y la prioridad por profundidad obligarían a que fuera antecesor de la marca. Se usa la cota del exceso sólo en las ramificaciones que son padres de alguna marca, sin solaparla con el descuento de ramificaciones exteriores.
* La distancia mínima tres ya permite aristas entre fijos pertenecientes a estrellas diferentes, de ahí la importancia del bosque contraído. No puede haber bucles exteriores, dos aristas entre piezas ni ciclos por ser subbosque. El extremo de la única arista de contacto en una nueva estrella es uno de sus vecinos fijos. La clausura por hijos fijos preserva este argumento y sólo absorbe ramificaciones.
* El número de ausencias de una fila entre las columnas usadas es $j$ menos el número de contactos usados, a lo sumo $j-(r+1-a)=a-t-1$. En W la suma de los a no excede B. Una mala pierde al menos $f-D-(D+1)$ filas de W. El denominador es positivo por la cota de f y permite separar el término $-(t+1)$ como se indica. Los descuentos en A cubren todos los ocupantes inamovibles, y el grado que importa es el del vecino, no el del centro. La estimación estricta en $t\ge4$ usa $0.45\cdot4/3=0.6$.
* No se mueve al contacto p. Dos ocupantes adyacentes entre sí son trasladables, ya que en el segundo movimiento se usa la posición actual del primero. Aunque sus marcas coincidiesen se conservan los dos contactos con la columna original. Un ocupante libre de obligación adicional sólo necesita no pisar la posición reservada. Quedan todas las plazas no utilizadas para el cierre por el móvil incidente más profundo.

## Margen de tres unidades

La misma prueba soporta $3r+4D\le k+3$. Sigue siendo $3r\le k-1$ pues $D\ge1$. Con muchas hojas, el último término de la cadena de [recorte §1](580/recorte.md) cumple $4D+r-4\le k-2r-1<k-r$. Con pocas hojas $3M\ge k-3\ell+2\ge3d+3$, y $m\ge4D+\ell-1$ basta. Se pierde a lo sumo $D-1$ sobre F para obtener W, pues la propia fila de p no está libre.

Declarar mala una columna usada con a lo sumo D contactos en F. Cuando hay un contacto adicional para mover a un ocupante, el extremo opuesto, si está fuera de F, sólo excluye $D-1$ posiciones de F. Si está en F es el primer ocupante ya trasladado y su plaza cuenta a la vez como reserva y como ausencia diagonal. Siempre basta tener $D+1$ contactos originalmente en F. Por tanto
$$c(f-2D+1)\le B-(t+1)(f-D+1),\qquad f-2D+1\ge2D+2t-\ell\ge t+3.$$
Ahora $k-r-D\ge2k/3-2/3$. Para $t=3$ se usa $(2/6+1/4)(k+3)<2k/3+8-2/3$. Para $t\ge4$ basta $(2/7+1/5)(4k/3)<2k/3$. Así permanece la desigualdad estricta de A.

## Adenda de P580RowsFree

Revisé [P580RowsFree](../lean/Erdos/P580RowsFree.lean) y su [alcance](580/lean.md). Sin objeción. En shift_one sólo importa la parte de las ausencias M en el conjunto F de plazas originalmente libres. Una ausencia exterior hace estricta la cota de la intersección y permite una reserva adicional. Si la reserva coincide con una ausencia no hay coste adicional. En shift_two la primera reserva puede ser vacía porque se van a desocupar dos filas no libres, y la segunda es el destino del primero. La relación de prohibiciones del segundo se reevalúa en ese destino, como se requiere incluso para los dos ocupantes adyacentes. La obtención de esas ausencias y la verificación final de la incrustación siguen en papel.
