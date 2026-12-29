# Repartir las diferencias en paquetes comunes a dos grupos de filas

29 de diciembre de 2026 UTC. Obstrucción al intento de asignar por separado, en paquetes pequeños de semillas, las diferencias entre filas de un corte equilibrado. Incluye semillas que usan varias posiciones de una misma fila. La prueba utiliza únicamente conteos de incidencias y también vale sin una acción de grupo. Lectura adversarial de IA documentada en REVIEW.md.

## El intento de construcción

Para un grupo H de orden h, elegir m filas de h puntos cada una, con $m\asymp h$. Una semilla c especifica $v_{ic}$ posiciones en la fila i. Se desarrollan h bloques por las traslaciones simultáneas de las posiciones. En el caso transversal $v_{ic}\in\{0,1\}$, la asignación de una posición de H a cada entrada activa es del tipo de los [diseños de Bhaskar Rao generalizados, sección 2](https://combinatorialpress.com/article/jcmcc/Volume%20046/vol-046-paper%201.pdf#page=3). En [binomios](binomios.md) se admiten varias posiciones a la vez.

Una posibilidad consistía en dividir las filas en dos mitades y asignar primero las diferencias cruzadas. Para cada par de filas de mitades distintas se reparten las h diferencias entre paquetes de semillas, pidiendo que todos los pares asignen la misma cantidad a cada paquete. Se deja que las diferencias específicas asignadas dependan del par. Por ejemplo, si a cada paquete se asigna una sola diferencia por par, se podrían usar semillas indexadas por las casillas de una cuadrícula. En cada paquete una mitad elige filas de la cuadrícula y la otra elige columnas. Las coincidencias dentro de cada mitad se intentarían resolver con las elecciones de varios paquetes. La obstrucción siguiente descarta esa estrategia con un número acotado de semillas por paquete incluso si se resuelven todas las ecuaciones de etiquetas.

## Resultado para incidencias abstractas

Sean m filas disjuntas de h puntos cada una, con $m\asymp h$. Partir los índices de filas en A y B, con $|A|,|B|\asymp h$. Suponer que se tienen bloques de tamaño al menos dos, con cada pareja de puntos cubierta a lo sumo una vez. Suponer que las parejas cruzadas entre filas de A y B quedan todas cubiertas por clases c de h bloques cada una. Las clases son disjuntas como listas de bloques y dentro de cada clase c todos los bloques tienen el mismo vector de conteos por filas $(v_{ic})_i$. No se exige que los bloques de la clase sean disjuntos en puntos. Se admiten otros bloques fuera de las clases.

Agrupar las clases en paquetes P de a lo sumo D clases cada uno, $D\ge1$, de modo que
$$
                 \sum_{c\in P}v_{ic}v_{jc}=\kappa_P
                      \qquad (i\in A,\ j\in B) .                 \tag{1}
$$
Es decir, $\kappa_P$ depende del paquete pero no del par cruzado. Entonces la multiplicidad máxima M de un tamaño de bloque cumple
$$
                      M\ge \frac{h^{3/2}}{(C D)^{C D}}           \tag{2}
$$
con C dependiente sólo de las constantes de comparación entre $h,m,|A|,|B|$. En particular, para D acotado se tiene $M\gg n^{3/4}$ con $n=mh$. Si $M=O(\sqrt n)$ entonces $D\gg\log h/\log\log h$. No se necesita una cota a priori del número de paquetes.

## Conteos de pares

El recuento de parejas en dos filas da $\sum_c v_{ic}v_{jc}\le h$ para $i\ne j$, con igualdad para los pares cruzados. En una misma fila da $\sum_c v_{ic}(v_{ic}-1)\le h-1$. Para una clase c, si $d_x$ es el número de sus bloques por el punto x, entonces dentro de la fila i se cumple $\sum d_x=h v_{ic}$. Por Cauchy y contando las intersecciones de pares ordenados de bloques distintos de esa clase,
$$
           h\sum_i v_{ic}(v_{ic}-1)
                \le \sum_x d_x(d_x-1)\le h(h-1).               \tag{3}
$$
En particular el tamaño $k_c=\sum_i v_{ic}$ satisface $k_c^2\le m(k_c+h-1)$, de modo que $k_c=O(h)$.

Retener sólo los paquetes con $\kappa_P>0$. Como $\sum_P\kappa_P=h$ y los $\kappa_P$ son enteros no negativos, se retienen a lo sumo Dh clases. En ellas poner
$$
                  u_c=\mathbb E_{i\in A}v_{ic},\qquad
                  w_c=\mathbb E_{i\in B}v_{ic}.
$$
Por (3), $u_c,w_c\le C_0$ para una constante absoluta dentro del régimen considerado. La suma de $u_cw_c$ es h, y en cada paquete su suma es $\kappa_P$. Para cada fila en las clases retenidas,
$$
          \sum_c v_{ic}^2\le Dh+2\sum_c v_{ic}(v_{ic}-1)
                                \le (D+2)h .
$$
Al promediar las desigualdades de pares de filas de una misma mitad, separando los sumandos diagonales, resulta $\|u\|_2^2,\|w\|_2^2\le h+O(D)$. Por tanto
$$
                         \|u-w\|_2^2=O(D).                       \tag{4}
$$

## Proyección en cada paquete

Sea $K=\lceil 2C_0^2D\rceil$. Los paquetes con $\kappa_P>K$ tienen a lo sumo $Dh/K$ clases entre todos y aportan a lo sumo $h/2$ a la suma de $u_c w_c$. En los paquetes restantes conservar sólo las clases con $u_c w_c>0$. Quedan $\gg h$ clases, pues cada aporte es a lo sumo $C_0^2$. Ningún producto de (1) cambia al quitar esas columnas de aporte nulo. En las clases conservadas todas las entradas $v_{ic}$ están entre cero y K, pues existe una entrada positiva de la otra mitad y (1) no contiene términos negativos.

En cada uno de estos paquetes considerar los vectores $x_i=(v_{ic})_{c\in P}$ de las filas $i\in A$ sobre las coordenadas conservadas. Escribir $u_P,w_P$ para las restricciones de las medias a esas coordenadas. La proyección ortogonal z de $w_P$ sobre el espacio generado por los $x_i$ es la única solución en ese espacio de
$$
                          x_i\cdot z=\kappa_P\quad(i\in A)
$$
por (1) promediada en B. Como $u_P$ pertenece al espacio,
$$
 \|u_P-z\|_2,\ \|w_P-z\|_2\le\|u_P-w_P\|_2 .
$$
Las coordenadas de z son racionales con denominador a lo sumo $R=(DK^2)^D$. En efecto, tomar una base de hasta D de esos vectores y resolver para los coeficientes de z con su matriz de Gram entera. El determinante positivo no supera el producto de los cuadrados de las normas por Hadamard. La regla de Cramer da la afirmación. Además $\|z\|_2\le\sqrt D C_0$. Por tanto en **todos** los paquetes juntos cada coordenada de z pertenece a una misma lista de a lo sumo $(C_1D)^{C_1D}$ números, contando posibles numeradores y denominadores.

El tamaño normalizado $k_c/m$ es una combinación convexa fija de $u_c,w_c$. Por (4), la suma de cuadrados de sus distancias a la lista en las clases conservadas es $O(D)$. Así $\gg h$ clases están a distancia $O(\sqrt{D/h})$ de la lista. Los tamaños enteros de esas clases pertenecen a lo sumo a $(C_1D)^{C_1D}$ intervalos, cada uno con $O(\sqrt{Dh})$ enteros. Al contar h bloques por clase se obtiene (2), cambiando C. ∎

## Límite de la obstrucción

En un desarrollo exacto la hipótesis (1) se satisface trivialmente usando un único paquete de todas las semillas. En ese caso D puede ser comparable a h y (2) no es eficaz. No se sabe forzar una partición con D pequeño ni un sustituto de (1) para una asignación independiente de diferencias en cada par.
