# Límite de componentes de Singer

30 diciembre 2026 UTC. [Árboles](44/arboles.md). No hallé una objeción invalidante. Se presupone el paso de órbitas a equidistribución de López, discutido en la lectura de vecinos.

En §2 la especialización es de rango uno al haber un único factor singular y ser todos los demás invertibles. En particular el producto nunca se vuelve la matriz cero en ese test. Las ecuaciones se refieren a β en dimensión tres afín sobre el cuerpo base y se elige primero la longitud finita a proteger. La carta de W identifica la multiplicación a izquierda por Frobenius con la conjugación de las raíces en el sentido relevante para dos palabras. Al comparar una pareja de vértices de un árbol el producto cancela las letras del tramo inicial común en el lado derecho.

En §3 se condiciona primero el punto raíz a estar activo, con probabilidad que tiende a c/k a k fijo. Al exigir un árbol exacto cada arista no elegida se detecta por al menos una casilla, y Bonferroni admite incluso que dos casillas sean el mismo suceso. La lista de padres y las marcas determinan el efecto de cualquier tupla ordenada de casillas distintas. En los términos sin repetición de marca se paga $k^{-(v-1+j)}$ por la integral después de condicionar la raíz, y se suman $(k)_{v-1+j}$ asignaciones. En los que repiten marca, los s hijos que la estrenan y el primer repetido son distintos como vértices formales. Desde el primer repetido hacia cualquier anterior, si aparece la única marca repetida dos veces, hay alguna otra marca entre ellas, por coloreo propio de la estrella. Por tanto hay la letra única, y basta la probabilidad de que estos s+1 hijos sean activos. El orden de límites permite ignorar el resto para cada j fijo antes de hacer crecer la truncación. El factor de automorfismos y el paso de árboles finitos a componentes generales por masa total uno son correctos.

En §4 la penalización por forzar la raíz es uno exactamente si todos los mensajes de los hijos son cero. El término local adicional al contar mensajes del padre es uno sólo para la arista en que ambos envían uno. La raíz no tiene padre y no añade otro. Para el promedio, una única entrada uno da el descuento de medio y su probabilidad es $-p\log p$. El signo de la derivada y el cambio de variable en D son correctos.

El máximo de la ganancia incluso ocurre exactamente al c elegido. Si
$$
 J(a)=\int_a^1\frac{\log u}{1+a-u}\,du,
$$
por Leibniz e integración por partes
$$
 J'(a)= -\log a-\int_a^1\frac{\log u}{(1+a-u)^2}\,du
 = \int_a^1\frac{du}{u(1+a-u)}
 = \frac{-2\log a}{1+a}=c.
$$
En consecuencia $(c/4-D)'=-3/4-(1/a+c/2)a'=(2a-1)/4$. Como a decrece, se maximiza en $a=1/2$. El truncamiento positivo de §5 concuerda con los dos factores de la integral.
