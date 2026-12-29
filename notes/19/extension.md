# Extender cualquier precoloración desde el umbral de tres medios

29 de diciembre de 2026 UTC. [Problema 19 y antecedentes](frontera.md). Se estudia el enunciado de extensión de [Ameztoy](https://erdosproblemaday.com/submission/c4y1vh), que permite conservar todos los colores anteriores y exige $2k\ge 3(m-1)$ junto con una segunda desigualdad cuadrática. No hemos consultado el código de esa prueba. El objetivo es suprimir la segunda condición. El inicio por una recta larga procede de [Varadarajan, §§3–4](https://doi.org/10.5281/zenodo.24989186).

**Teorema propuesto.** En un espacio lineal finito con una recta L de k puntos y m puntos exteriores, $k,m\ge2$, sea $h=m-1$. Si $k\ge\lfloor 3h/2\rfloor$, toda coloración propia de las rectas excepto las parejas entre L y su exterior, con colores de una paleta de $k+m$ colores, se extiende a todas las rectas conservando los colores iniciales.

**Consecuencia.** En este rango, si EFL(m) vale, bastan $k+m$ colores para el espacio. Esto trata espacios con una recta larga. No establece EFL para todo n. Para $m=10$ se permite $k=13$ en vez de 15 en el enunciado previo. Para $m=21$ se permite $k=30$ en vez de 32.

## 1. Cuadro de las incidencias

Las filas son los puntos de L y las columnas son los puntos exteriores. El color de L no se puede usar en el cuadro, de modo que hay $k+h$ colores posibles. En la casilla $(i,j)$ va el color de la recta determinada por i y j. Si esa recta contiene más puntos exteriores, todas sus casillas están ya fijadas con el mismo color. Llamaremos fijas a esas entradas y móviles a las demás. Cada grupo fijo en una fila ocupa al menos dos columnas. Dos grupos de una misma fila tienen colores diferentes. En una columna todos los colores puestos son distintos, pues corresponden a rectas distintas por el punto exterior.

En la columna j sea $U_j$ el conjunto de colores que quedan al excluir el de L y todos los de las rectas ya coloreadas por j. Cada una de estas últimas usa al menos otro punto exterior y sus otros puntos exteriores son disjuntos. Por ello $|U_j|\ge k$. Hay que asignar colores de $U_j$ a las casillas móviles, sin repetir colores en una columna ni usar en una fila un color de esa fila ya ocupado. Las repeticiones iniciales de un grupo fijo son las únicas permitidas.

Supongamos que esto es imposible. Elegir un llenado parcial de cardinal máximo entre las entradas móviles y fijar una columna q con un hueco. En todas las demás columnas mantener por ahora sus asignaciones. Decimos que el par fila-color $(i,c)$ está ocupado si el color c aparece en la fila i fuera de q. Contar con las entradas fijas incluidas, y para un grupo fijo de q contar sus apariciones en las otras columnas.

Sea $b_i$ el número de grupos fijos de la fila i que no tocan q y $b^c$ el número de grupos fijos de color c que no tocan q. La fila i tiene a lo sumo $h-b_i$ colores ocupados. Para el color c hay a lo sumo $h-b^c$ filas que lo ocupan. En ambos casos cada grupo incluido en b consume al menos dos de las h columnas restantes y en una misma columna tanto la fila como el color se usan a lo sumo una vez.

## 2. Dos rectángulos de ocupación forzada

Formar un grafo bipartito entre las filas móviles de q y los $K=|U_q|$ colores de q. Las aristas son las parejas no ocupadas. Las asignaciones actuales en q son un emparejamiento máximo M, por la maximalidad elegida. Orientar las aristas fuera de M de fila a color y las de M de color a fila.

Desde un hueco concreto de q alcanzar las filas S y los colores P por caminos dirigidos, incluyendo la fila inicial. Ningún color alcanzado está libre, o se podría aumentar M. Cada color de P está emparejado con una fila de S y todas las filas alcanzadas salvo la inicial se obtienen así. Luego $|P|=s-1$ para $s=|S|$. A la inversa, tomar el conjunto T de colores desde los que se alcanza algún color libre, incluidos todos los colores libres. P y T son disjuntos. Las filas desde las que se alcanza un color libre son exactamente las emparejadas a T. En efecto, si una fila así estuviera libre, aumentaría M, y su color emparejado también alcanzaría el color libre. Recíprocamente, todo color emparejado de T debe pasar a su propia fila como primer paso.

Sea $T^*=U_q\setminus P$ y $S^*$ el conjunto de filas móviles de q salvo las emparejadas a T. Si hay más de un hueco, eliminar de $S^*$ todos los huecos salvo el inicial. Con $t=|T|$ y $r=K+1-s-t\ge0$, se tiene
$$
 S\subseteq S^*,\quad T\subseteq T^*,\qquad
 |S^*|=s+r,\quad |T^*|=t+r.                                    \tag{1}
$$
En efecto quedan la fila inicial y una por cada color no perteneciente a T, todos éstos emparejados. Los dos rectángulos $S\times T^*$ y $S^*\times T$ están íntegramente ocupados por las demás columnas. Una arista disponible en el primero permitiría alcanzar otro color, y en el segundo permitiría alcanzar un color libre desde su fila. Ninguna de esas aristas es de M por definición.

Para cada $i\in S,c\in T$ se pueden dejar simultáneamente libres esa fila y ese color en q sin cambiar la cardinalidad de M. Invertir las aristas de un camino del hueco inicial a i y de otro de c a un color libre. Son disjuntos, pues un vértice común permitiría aumentar M. En particular, si otra columna ocupa $(i,c)$ con una entrada móvil, no puede liberarla permutando sólo dos de sus entradas ni cambiando un único color a uno disponible, siempre que los únicos pares nuevos involucren la fila i o el color c. El emparejamiento de q modificado dejaría ambos libres y se podría añadir la casilla de color c en i.

Poner $d=k-h$, $a=d+1$ y $L_0=h-d$. De (1) y las cotas de ocupación,
$$
 a\le s,t\le h,\qquad b_i\le s-a\ (i\in S),\qquad b^c\le t-a\ (c\in T).    \tag{2}
$$
La hipótesis del enunciado equivale a $a\ge L_0$. Si $a>h$ ya se obtuvo una contradicción. En adelante $L_0\ge1$.

## 3. Intercambiar en las demás columnas

Asignar cada par ocupado a una sola de las h columnas donde aparece, eligiendo cualquiera si es fijo. En cada columna j distinta de q, contar
* $n_j$ pares **móviles** de $S\times T$ asignados a j,
* $p_j$ pares, móviles o fijos, de $S\times(T^*\setminus T)$ asignados a j,
* $q_j$ pares, móviles o fijos, de $(S^*\setminus S)\times T$ asignados a j.

Escribamos $B$ para el número de pares fijos de $S\times T$ y $J=\{j:n_j>0\}$, $z=|J|$. Por los rectángulos,
$$
  \sum n_j=st-B,\qquad\sum p_j=sr,\quad\sum q_j=tr,\qquad p_j,q_j\le r.   \tag{3}
$$

Para cada entrada móvil $(i,c)$ contada en $n_j$ se tiene
$$
                      n_j+p_j+q_j\le L_0-b_i-b^c .                       \tag{4}
$$
En efecto, en $U_j$ quedan al menos $d+b_i$ colores no ocupados por la fila i fuera de q. Cada uno debe estar usado en j en una fila que ocupa c fuera de q. Si está libre, basta recolorear la casilla $(i,j)$. Si está en una fila que no ocupa c, se intercambian los dos colores de j. Ambas alternativas son imposibles por el último argumento de §2. Los colores de $U_j$ usados en j son móviles y c es admisible en j. Sólo hay $h-b^c$ filas que ocupan c. Entre ellas las de los $n_j+p_j+q_j$ pares son todas distintas y pertenecen a $S^*$. Sus colores están en $T^*$, luego ya están ocupados en i. No sirven para ninguno de los $d+b_i$ colores. Restarlos da (4).

Para $j\in J$ sea $e_j$ el máximo de $b_i+b^c$ entre sus $n_j$ entradas. Entonces
$$
  L_0\sum_{j\in J} e_j \ \ge\ \sum_{(i,c)\text{ móvil en }S\times T}(b_i+b^c)
                               \ \ge\ 2a B.                              \tag{5}
$$
La primera desigualdad usa $n_j\le L_0$. Para la segunda, sea $f_i$ el número de pares fijos en la fila i del rectángulo interior y $g_c$ el correspondiente en la columna de color c. Se tiene $f_i\le b_i$, $g_c\le b^c$ porque la fila i es móvil en q y c pertenece a $U_q$. Cada pareja fija $(i,c)$ aporta al menos $(t-f_i)+(s-g_c)\ge2a$ a la cuenta por filas y colores, usando (2).

## 4. Sumar los dos rectángulos sin contar dos veces su intersección

Sea $E=\sum_{j\in J}e_j$. De (5) se sigue $E\ge 2B$. Las cuentas (3) y (4), primero sólo para $n_j$ y luego para los tres tipos, dan
$$
             st+B\le zL_0,\qquad st+B+(s+t)r\le zL_0+2r(h-z).             \tag{6}
$$
Si $2r>L_0$, sustituir en la segunda $z\ge(st+B)/L_0$. Se obtiene
$$
                s+t\le 2(h-(st+B)/L_0)\le 2(h-a).
$$
Pero $s+t\ge2a$ y $2a>h$. Si $2r\le L_0$, la segunda cota da
$$
 hL_0\ge st+B+(s+t)r\ge s(K+1-s)+tr+B\ge ha+tr+B.
$$
La última desigualdad vale por $K+1\ge h+a$ y $(s-a)(h-s)\ge0$. Por tanto sólo hay que considerar igualdad con $a=L_0$, $r=B=0$, $K=k$ y $\{s,t\}=\{h,a\}$.

## 5. El caso de igualdad

Aquí $h=2a-1$, $d=a-1$, $a\ge2$ y $n_j=a$ en las h columnas por (3) y (4). Para cada entrada móvil $(i,c)$ en $S\times T$ de la columna j, todas las cuentas en (4) son igualdades. En particular $b_i=b^c=0$, el conjunto de colores ocupados de i y el de filas que ocupan c tienen ambos tamaño h. En j, los $d$ colores admisibles de $U_j$ que no están ocupados por i aparecen exactamente en las d filas que ocupan c y no se cuentan entre las a filas de los pares de $S\times T$ en j.

Si $s=h$, todas las filas de S ocupan cada color de T. En cada j las a filas de S que muestran un color de T tienen el **mismo conjunto de colores ocupados**, dado por $U_j$ menos los colores que se muestran en las otras d filas de S. Esto usa la igualdad $|U_j|=k$ y que todos sus h colores ocupados pertenecen a $U_j$, ambas necesarias para la igualdad en (4). Como $2a>h$, dos cualesquiera de esos grupos de a filas se cortan. Cubren S porque todo $S\times T$ es móvil y ocupado. Entonces todas las filas de S tienen los mismos colores ocupados. Imposible, pues en cada j las d restantes muestran colores no ocupados por las primeras.

Si $t=h$, todas las filas de S tienen como conjunto de colores ocupados precisamente T. En cada j, para los a colores de T usados en S, el conjunto de filas que los ocupan es el mismo. Es S unido a las filas donde se muestran los colores de $U_j\setminus T$, por la igualdad en (4). Como antes, los grupos de a colores se cortan dos a dos y cubren T. Todas las filas de esa unión ocupan entonces los h colores de T, lo que no deja lugar para ninguno de $U_j\setminus T$, de tamaño d positivo. Esta última contradicción concluye la prueba.

## 6. Obtener la precoloración

Por EFL(m), colorear con m colores las rectas contenidas en Q, completando por parejas si hace falta. Dar a L uno de esos m colores. Para las demás rectas que tocan L y tienen al menos dos puntos en Q, colorear por tamaño de traza decreciente, como en la estrategia de Varadarajan. Combinamos los dos recuentos de su §3.

Sea u el tamaño de la traza actual, $2\le u\le m$. Sea A el número de rectas ya coloreadas en otras filas que cortan la traza y F el número de **colores** distintos del de L que bloquean las rectas contenidas en Q que cortan la traza. En cada uno de los u puntos, las rectas ya coloreadas que pasan por él usan subconjuntos no vacíos y disjuntos de los $m-u$ puntos exteriores a la traza en Q. Las de A usan al menos $u-1$ puntos cada una en esa cuenta. Así
$$
       F+(u-1)A\le u(m-u),\quad F\le h,\qquad
       A+F\le\frac{u(m-u)+(u-2)h}{u-1}=2h-u.
$$
Las rectas ya coloreadas en la misma fila ocupan trazas disjuntas de tamaño al menos u en el complemento. En total se evitan, además del color de L, a lo sumo
$$
             2h-u+(m-u)/u \le 2h-2+(h-1)/2 < k+h
$$
colores. Siempre hay un color disponible. Esta construcción produce la precoloración que requiere el teorema.
