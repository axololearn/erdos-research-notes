# Auditoría adversarial de las dos estrellas

29 de diciembre de 2026 UTC. Leí [estrellas](149/estrellas.md) §§3–5 y el mecanismo de Hall de §1. Detecté una objeción a la versión inicial, comunicada a coordinación. La conclusión se recupera con los dos ajustes siguientes.

## Las paletas de puntos adyacentes

Cuando se unen dos extremos que ya eran adyacentes, sus paletas **originales** comparten el color de esa arista. En general sólo se puede exigir intersección de tamaño a lo sumo uno. En efecto dos aristas interiores distintas incidentes respectivamente en esos extremos son incompatibles por la condición fuerte, y si la arista entre ellos es artificial no aparece en las paletas.

En un rectángulo obstructor para Hall se tiene $a+b\ge k-d$ y siempre $a,b\le (d+1)(d-1)$ por contar todas las paletas. Esto fuerza $a,b\ge4$ para $d=6$ y $a,b\ge6$ para $d=7$. En particular cada lado tiene al menos una línea del rectángulo cuyo color no es el único posible de la intersección excepcional. En esa línea se tocan paletas de como mucho d extremos del otro lado. Así se obtiene la cota $a,b\le d(d-1)$ de §1. Las áreas mínimas son entonces $30\cdot9=270$ y $42\cdot12=504$, mayores que $7\cdot25$ y $8\cdot36$, respectivamente.

## Dos parejas omitidas en §4

Una reserva frente a una coordenada pendiente podría caer en las dos paletas especiales del lado de la reserva. Perder $2(d-1)$ colores además de las reservas ya no se justifica con las cotas escritas. Se puede elegir simultáneamente las parejas evitando esa situación.

Para cada pareja de índices I omitida en A fijar una coloración del correspondiente grafo aumentado. Sea $h_A(I)$ el índice fuera de I cuya reserva es el color de ambas paletas de I, si lo hay. Es único por la distinción de las reservas en la estrella y la observación sobre la intersección. Definir $h_B(J)$ igual en B. Elegir (I,J) uniformemente entre las parejas disjuntas de índices, en orden. Condicionado a I, la probabilidad de que $h_A(I)$ exista y pertenezca a J es a lo sumo $2/(t-2)$. La estimación inversa vale al condicionar en J. Como $t\ge7$ la suma es menor que uno. Para una elección que evita ambos sucesos, cada reserva frente a una coordenada pendiente pertenece como mucho a una paleta omitida, como se requiere. Las parejas con ambas reservas no necesitan evitar ese color excepcional, porque los índices omitidos son disjuntos.

## Resto de los pasos

En §3 con un solo extremo de grado al menos dos en Y hay al menos cuatro índices de grado uno. Omitir sólo el j en B deja margen para la arista adicional, y el otro extremo de ésta admite las dos nuevas incidencias. La única paleta que pudiera tocar una reserva de B es la de j, incluso si la arista añadida ya existía. La de A sólo puede tocar la de i. Las listas pendientes conservan al menos $15-6-5=4$ o $19-7-6=6$ colores. Con dos extremos de multiplicidad mayor que uno no se necesita omitir en B. En §5 la descomposición de siete u ocho como suma de doses y treses exige un dos. Se omiten en A exactamente los dos vecinos de ese extremo, con $L(1,2)=10,13$ antes de elegir los otros colores. Las listas de segundas coordenadas pendientes conservan al menos 15 y 19 respectivamente, frente a las 8 y 15 exclusiones adicionales. No detecté otra objeción en estos apartados.

## Adenda tras la revisión y nuevo §6

Confirmo en la actualización la excepción de Hall y la elección conjunta en §4. El corolario de §6 se sostiene. Una repetición en A es necesariamente grado de corte dos por simplicidad y deja a lo sumo d extremos en A. La estrella cabe con una incidencia en cada uno, sin crear nuevos conflictos interiores al retirarla. Para esos extremos repetidos se mantiene la reserva en la arista al punto de B de mayor cuota, eligiendo un orden fijo en los empates. El otro punto tiene cuota a lo sumo tres o cuatro por la suma $d+1$, incluso sin la interna de B. Recuento para la pendiente $6\cdot4+2\cdot5+6=40$ o $7\cdot5+3\cdot6+7=60$. Se impone distinción global de los colores del corte, por lo que no hace falta seguir qué aristas de éste están a distancia dos. Si existe la interna de B, sus conflictos no superan $(d+1)(d-1)+(d+1)$, a saber 42 o 56, ambos menores que k.
