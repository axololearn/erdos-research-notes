# Un precio fraccionario y una medida de baja incidencia

30 diciembre 2026 UTC. [Antecedentes](frontera.md), apartado B. Como en [cadena](cadena.md), las aristas tienen tamaño r, se cumple la condición local del 616 y la transversal mínima es mayor que t, entero positivo. El peso de un conjunto A se denota por z(A).

## 1. El criterio

Si $3r<16t$, existe una ley finita sobre las aristas, con probabilidades de inclusión $p_x$, tal que
$$
                    \sum_x (3p_x-1)_+ \le 3t+1 .                 \tag{1}
$$
Equivalentemente, basta que haya pesos $z_x\in[0,1]$ de masa total finita Z con
$$
               3z(E)-Z>3t+1 \quad\text{para toda arista E}       \tag{2}
$$
para deducir $3r\ge16t$. La equivalencia de las dos alternativas por minimax se entiende para familias finitas. (1) se deducirá también para un contraejemplo infinito. En el caso de pesos indicadores, (2) es exactamente la hipótesis del [teorema 2 de López](https://erdosproblemaday.com/submission/j52tcg). La relajación no presupone redondeo simultáneo de los pesos.

Otra formulación útil de la conclusión en la franja prohibida es que para **cada** z existen seis aristas, permitidas repeticiones, con
$$
                    \sum_{i=1}^6 z(E_i)-2Z\le6t+2.             \tag{3}
$$
La ley de (1) puede ser mezcla de sextuplas. No se afirma que una misma sextupla funcione para todo z.

## 2. El salto a una intersección grande

Se puede suponer finita la familia tomando el árbol de exclusiones hasta profundidad t, como en [Osorio Oviedo](frontera.md). Desde una arista, para cada punto se crea una rama que toma una arista evitando el punto, y se repite en cada rama evitando juntos todos los puntos ya escogidos. Una transversal obligaría a encontrar $t+1$ de sus puntos distintos bajando por ese árbol. Tomemos como universo la unión finita obtenida. El resto no le aporta a (1).

Por [cadena §1](cadena.md), $r=5t+k$, $1\le k$, $3k<t$. Poner $R=r+2$. Ordenar los puntos y para cada $i\le k$ escribir $S_i$ para el prefijo de tamaño i y $m_i$ para la menor intersección de dos aristas que lo evitan. Llamar bajo al nivel i si $m_i\le 2(t-i)$. Cero es bajo. En un nivel bajo, realizar $m_i$ y cubrir la intersección por dos partes de tamaño $t-i$. Agregar para cada una una arista que la evite junto con $S_i$. Las cuatro tienen intersección vacía, todas evitan $S_i$ y el exceso es al menos $3m_i+2(t-i)$. Por tanto
$$
                 3m_i+2(t-i)\le R .                              \tag{4}
$$

Si h es el primer nivel que no es bajo, poner $T=t-h$, $m=m_{h-1}$, $M=m_h>2T$. Mostramos
$$
                       m\le R-6T-2.                               \tag{5}
$$
En efecto, $8T-R=3t-8h-k-2\ge1$, luego (4) da $m\le2T$. Sea f la menor intersección entre una arista que evita $S_h$ y otra que evita $S_{h-1}$.

Si $f>2T$, cubrir una intersección que realiza m con dos partes de tamaño T y agregar aristas que eviten respectivamente cada parte y todo $S_h$. Cada una encuentra la unión de las dos originales en al menos $2f-(m-T)$ puntos. El exceso es al menos $4f-m+2T\ge8T+4$, imposible. Luego $f\le2T$. Cubrir ahora una intersección que realiza f con dos partes de tamaño T y agregar respuestas que eviten también $S_h$. Cada una encuentra la primera arista en al menos M puntos y la segunda en al menos f, con a lo sumo $f-T$ comunes. Por tanto $R\ge f+2(M+T)\ge m+6T+2$, como se quería. En ambas coberturas los tamaños m y f son mayores que T pues toda pareja se corta en más de t puntos. No importa que la intersección pueda contener el último punto del prefijo, pues la exclusión usa **a lo sumo** t puntos.

## 3. Cobro de la masa

Para z dado, ordenar por pesos decrecientes. Tomar $i=k$ si todos los niveles son bajos, y $i=h-1$ si hay primer salto. En los dos casos tomar las cuatro aristas de (4) y repetir la pareja que realiza $m_i$. Su exceso ordinario al contar **una** primera incidencia gratis en las cuatro y otra en la pareja es a lo sumo $R+m_i$. Como todas evitan $S_i$, si L es el máximo peso fuera de $S_i$, descontando las dos masas Z en (3) queda a lo sumo
$$
              L(R+m_i)-2z(S_i) \le L(R+m_i-2i).
$$
Formalmente, para cada una de las dos listas se descuenta z de su unión, acotándose el resto por L veces su exceso. Luego se descuenta la masa exterior, que incluye $S_i$.

Si $i=k$, (4) y la integridad dan $m_i\le t+k$. Luego $R+m_i-2i\le6t+2$. Si $i=h-1$, (5) da
$$
          R+m_i-2i\le 2R-6t+4h \le 4t+6k+4\le6t+2 .
$$
Esto prueba (3). Por media se obtiene una arista con $3z(E)-Z\le3t+1$. Aplicar minimax finito al juego con estrategias aristas e indicadores de subconjuntos de puntos, y pago $3z(E)-Z$. Las mezclas del segundo jugador recorren exactamente el cubo de pesos. Para una ley sobre aristas, maximizar en ese cubo da precisamente el miembro izquierdo de (1).

En particular, la mejora que aún hace falta para cerrar el problema por este camino es forzar $\sum_x(3p_x-1)_+>3t+1$ para toda ley de aristas **en la franja de contradicción**. No se ha probado esa desigualdad.
