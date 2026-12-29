# Dictamen sobre el intercambio de seis filas

29 de diciembre de 2026 UTC. Revisé [intercambio](644/intercambio.md), versión con $+7$ antes de sustituir las dos ramas. Sin defecto invalidante. Se puede reducir ese error a $+1$ ajustando la reserva en (3).

## Controles

La propiedad local implica $t\le 2k$ porque una familia disjunta maximal tiene a lo sumo dos miembros. Su unión es transversal. Si se enuncia la primera sección independientemente conviene suponer t finito o suelo finito, para que s esté definido por la fórmula dada. No se requiere finitud de la familia para alcanzar p, porque sus valores posibles son enteros no negativos y están acotados por $6k$.

El argumento de A y B admite repeticiones. La elección de las dos subclases de tamaño s de $A\setminus B$ es posible precisamente por $d\le k-2s$. Se puede empezar con cualquier unión de tamaño $2s$ que minimice el solapamiento con Y y luego partir en dos. Un punto de A no puede pertenecer a dos de B,C,D. Un punto exterior sólo aporta exceso si pertenece simultáneamente a B,C,D,Y. De ahí la cota por $|Y\cap B|$ más el solapamiento elegido. Es correcto el paso a (2) en el umbral exacto $a=k-d-2s$, en que la parte positiva vale cero.

En (3), el tamaño de las dos clases prohibidas es a lo sumo $\lceil k/2\rceil+1$. La hipótesis por contradicción asegura que todavía se pueden excluir u puntos más y seguir por debajo de t. En el primer par de filas las prohibiciones exteriores se hacen sobre los mismos puntos de $W\setminus A$. Si $u>m$, los únicos puntos exteriores posibles están fuera de W y la unión tiene tamaño a lo sumo $2L\le 2u$. La partición de la unión garantiza que cada punto allí observado queda fuera de un par complementario posterior. Los no observados ya faltan del par inicial entero. Las filas se eligen después de fijar las prohibiciones y el argumento usa a lo sumo siete filas, contando A. Si dos filas elegidas coinciden, la contradicción subsiste en la subfamilia sin repeticiones.

Cuando $3s>k$, $4s-k/4+2>3s$, así que usar sólo $p\le3s$ es suficiente. Cuando $3s\le k$ y $L>m$, en la primera rama de (2) se obtiene $p<2s+2d-k\le4s-k$, y en la segunda $p<d\le s$. El cálculo con $L\le m$ y los errores de techo es correcto. En la consecuencia particular basta $3h\le k/8$, que sigue de la hipótesis.

## Ajuste de las clases

Supóngase $L\le m$. Se tiene $u=\lceil(m+2L)/3\rceil\le m$. Si k no es congruente con dos módulo cuatro, ninguna pareja de clases supera $\lceil k/2\rceil$. De ahí directamente $t\le\lceil k/2\rceil+u$. Si $k\equiv2\bmod4$, llamar A₁ y A₄ a las dos clases grandes y A₂ y A₃ a las pequeñas. Usar los pares complementarios de clases en el orden
$$
                   12/34,\qquad 13/24,\qquad14/23.
$$
Las cuatro primeras uniones tienen tamaño $k/2$. Las dos últimas tienen $k/2+1$ y $k/2-1$.

Intentando contradecir $t>k/2+u$, en las dos primeras filas se pueden excluir los mismos u puntos como antes. Si su unión exterior tiene a lo sumo $2u-1$ puntos, repartir en u y $u-1$ para las parejas restantes. Esto prueba la mejora siempre que $3u>m+2L$.

Incluso si $3u=m+2L$ y la unión exterior mide $2u$, cuando $L\ge1$ se puede concluir. En efecto se alcanza la cota $m-u+2L$, de modo que las dos filas iniciales contienen, fuera de W, L puntos cada una y sin solaparse. Escoger v que falte en la fila 12 y w que falte en la fila 34, cada uno presente en la otra. Apartar v y w y repartir los $2u-2$ puntos restantes en dos grupos de $u-1$, uno por pareja complementaria restante. Prohibir además v en 24 y 23, y w en 13 y 23. Cada uno queda fuera junto con cualquier clase, pues $12,24,23$ cubren las cuatro clases y $34,13,23$ también. Las cargas exteriores en $13,24,14,23$ son $u,u,u-1,u+1$, admisibles en las cuatro filas.

Así, en el cálculo para $L\le m$ sólo se necesita el uno adicional si k es par y $m+2L$ es múltiplo de tres. En ese caso ninguno de los techos introduce error. En todos los casos
$$
 k+1-s\le k/2+(k-d+2L)/3+7/6,
 \qquad k-6s+2d\le4L+1.
$$
La sustitución en (2) da una de las dos cotas
$$
                 4p\le16s-k+1,\qquad 8p\le3k+8s+1.
$$
Las ramas descartadas al principio ya satisfacen la mejora correspondiente. Se puede por tanto sustituir el máximo de (1) por $\max(4s-k/4+1/4,s+3k/8+1/8)$.
