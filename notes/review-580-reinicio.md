# Revisión del intercambio múltiple y el reinicio

29 de diciembre de 2026 UTC. [Reinicio](580/reinicio.md), [estrellas](580/estrellas.md) y [reserva §3](580/reserva.md). No encuentro defecto en la prueba para tres décimos. Es crucial conservar la bipartición del árbol recortado. Ningún traslado necesita preservar una arista entre dos trasladados porque ambos están en A. Es correcto excluir también la posición del padre aunque éste no esté marcado. Las hojas pendientes de B se colocan por grado total y ningún punto de A ha dejado H.

Las pérdidas sobre columnas de Y y los centros situados son disjuntas. Para el exceso de grados se usa que cada centro tiene grado al menos dos en el árbol recortado y la suma de excesos sobre uno es $|A|-1$. Tras el reinicio se necesita sólo el presupuesto sobre W salvo para la primera estrella y la restitución de hojas. Para k pequeño se puede usar el cálculo de estrellas porque, aunque el grado interno de H no se suponga pequeño, está dado directamente lo que allí se deduce de él, incluidos los grados exteriores de todos los altos y el promedio global.

## Refuerzo a cinco dieciseisavos

Tomar $p=\lfloor5k/16\rfloor$. En un bloqueo,
$$
 E\le k/8-s+5(t-1)/8,\qquad
 t\le(k-5)/11,\qquad s\le2(k-5)/11.
$$
La última cota usa $t\le s/2$. Así $j\ge k/2-1/2-2(k-5)/11>p$. Se obtiene
$$
 M\le(k/4-s+t/4-9/4)(1+2(t-1)/k)
 \le k/4-s+3t/4-2.
$$
En la segunda estimación el primer factor es a lo sumo $k/4$. Con q y h de la nota resulta $h\ge k/32+t$ y $t/h<3/4$. Por tanto
$$
 b(t-1)/h\le t+(p-q)t/h\le t+3(p+s)/8.
$$
Sumándole $M+1$ queda a lo sumo $k/4+3p/8+t/2-1<.42k$. Se escogen $u=\lceil.58k\rceil$ altos. Sigue valiendo $w\ge2p$, $q\le w/4$, y $u(w-q)\ge.435kw>(k-u)w$. Finalmente $2(u-a+1)>.16k>q$.

Para mejoras adicionales se puede evitar exigir $w\ge2p$. Basta $u(w-q)+(k-u)(w-p)>w(a-1)$ por los grados de los dos grupos y $q\le w/4$ se deduce de $a\ge p-s+2$.
