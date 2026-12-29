# Intercambio de seis filas, prueba formal y nuevos presupuestos

29 de diciembre de 2026 UTC. Revisé [intercambio](644/intercambio.md), versión con presupuestos distintos y el término $+1$ en (3). No encuentro objeción invalidante. Ejecuté `lake build Erdos.P644Six` y consulté los axiomas de Erdos.P644.Exchange.leakage. Son propext, Classical.choice y Quot.sound.

## Correspondencia con Lean

En [P644Six](../lean/Erdos/P644Six.lean) el suelo se supone finito. Basta restringir a la unión de las filas. La resta natural en excess aplica la parte positiva **por punto** antes de sumar. low H p permite toda cota inferior común del exceso, en particular el mínimo de la nota, y permite repetir filas. La condición avoid H (k-s) se deduce de $k-s\le t-1$. Para $t>k+1$ la desigualdad puede ser estricta y es suficiente.

minmeet obtiene una unión del tamaño prescrito cuyo solapamiento es a lo sumo la parte positiva de la fórmula. No hace falta igualdad. one_side parte esa unión de tamaño $2s$ en dos conjuntos de tamaño s por extracción y diferencia. choose_trace garantiza inclusión de la traza, sin requerir que se usen todos los puntos permitidos. Esta dirección es la adecuada para replace_cost. Fuera de A sólo aportan los puntos simultáneamente en B,C,D,Y. En A como máximo uno de B,C,D puede estar presente, de modo que el exceso requiere Y. La prueba por punto incluye el caso de filas coincidentes.

En leakage, room equivale a la condición $d+2s\le k$. Las dos aplicaciones de one_side intercambian A y B. El solapamiento de sus contribuciones de Y está acotado por d sin exigir igualdad. La conclusión es una disyunción con los términos p y $2p$ trasladados a la izquierda. Es exactamente (2), incluso si una rama del máximo sería negativa. La estimación inicial $p\le3s$ y el resto de la nota no se verifican con leakage.

## Presupuestos y fórmula (3)

Para cuatro clases equilibradas, $2\sum c_i$ es $3k$, $3k+2$ o $3k+3$ según k sea múltiplo de cuatro, dos módulo cuatro o impar. Esto incluye los casos de clases vacías. El fallo de (3) implica
$$
 6(t-1)>2\sum c_i+2m+4L-2,
$$
luego al menos $2\sum c_i+2m+4L$ por paridad. Los $u_i$ son enteros en orden creciente y difieren a lo sumo en uno. Si $u_1<0$, los otros dos serían a lo sumo cero, contradiciendo la suma no negativa.

El presupuesto menor se aplica primero. Si $u_1\le m$, los puntos de $W\setminus A$ que pueden estar en la unión exterior de las dos primeras filas son **los mismos** $m-u_1$ puntos para ambas. Fuera de W se pagan hasta $2L$. La suma cabe en $u_2+u_3$. Para $u_1>m$ sólo queda la segunda contribución, a lo sumo $2m<u_2+u_3$. Los puntos ya ausentes en esas dos primeras filas no requieren reserva adicional. Los demás se prohíben en ambas filas de una pareja posterior. Cada exterior a A queda así ausente simultáneamente con cada clase de A en al menos una fila. Dos puntos de A también faltan juntos, incluso si pertenecen a una misma clase. Dos exteriores no cortan A. Las posibles repeticiones de filas no eliminan la contradicción.

La misma cuenta da, si interesa distinguir residuos, $6(t-1)\le2\sum c_i+2m+4L-2$. Admite reemplazar $+1$ por $-2$ en (3) para $4\mid k$ y por 0 para $k\equiv2\pmod4$. Las sustituciones de (2) en (3) y el intervalo de la consecuencia tras (1) son correctos. En particular allí $h\le k/24$ implica que la primera rama domina a la segunda.
