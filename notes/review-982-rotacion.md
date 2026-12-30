# Lectura de rotación

30 de diciembre de 2026 UTC. [Rotación](982/rotacion.md) se sostiene, incluido el desplazamiento. La normal forma con el radio un ángulo de coseno al menos $c/r\ge c$. El borde no tiene vértices sobre el disco inscrito en la órbita regular, pues allí sólo se tocan los interiores de las cuerdas consecutivas de dicha órbita. Luego $r>c$ en los **vértices**, y basta $r\ge c$ sobre el resto del borde. La cota de derivada es correcta por diferenciación sobre cada lado. La desigualdad de los extremos angulares en la sección 2 es estricta en el ángulo mayor por los dos radios, y el máximo en las esquinas por convexidad separada. Si falta la órbita reflejada, el radio común no admite compañero ni sobre los ejes ni en otras órbitas del mismo radio.

## Dos mejoras independientes

En la comparación con una órbita de radio distinto, usar el ángulo dirigido $\theta$ de U sobre la vuelta entera. Para cualquier coincidencia, el ángulo dirigido de la otra órbita o su opuesto debe diferir de $\theta$ módulo la vuelta en un $\delta\in(-2\epsilon,2\epsilon)$. Para cada uno de los dos signos hay a lo sumo dos valores de $\delta$ por el paso $2\epsilon$. La ley de cosenos da la misma recta no degenerada para cada valor y sólo dos intersecciones en la vuelta entera. Cada una fija los dos puntos. Se pierden por tanto a lo sumo **ocho** posiciones de U por órbita distinta.

El tramo de crecimiento se extiende hasta el origen angular. Desde $\epsilon$ basta $r\ge c\ge R\cos\theta$ y el mismo cálculo. Si $0<\theta<\epsilon$, por $|r'|\le\tan\epsilon$ de lado en lado,
$$
 |r-R\cos\theta|\le\theta(\tan\epsilon+\epsilon/2),\qquad R\sin\theta\ge c^2\theta .
$$
La derivada es positiva siempre que $\tan\epsilon(\tan\epsilon+\epsilon/2)<c^2$. Para $h\ge8$, $\tan\epsilon<1/2,\epsilon/2<1/4,c^2>3/4$, y además $2c^2>1$ como requiere el tramo largo y $4c^2(1+c)>1$ en las esquinas. De este modo sólo se retira el intervalo angular abierto centrado en $\pi$ de longitud $6\epsilon$, con a lo sumo tres puntos por órbita, en total $M\le3t$. Se obtiene $S-M\ge h-11t+8$, suficiente ya con $h\ge\max(8,11t-7)$, bajo la misma referencia externa de dos radios.
