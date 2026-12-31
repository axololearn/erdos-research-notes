# Una barrera a cualquier ahorro por intercambios cortos

30 diciembre 2026 UTC. [Antecedentes](frontera3.md). Se refiere al método de cubrir filas usado para 719, y a la conjetura de Tuza si $k=3$.

**Teorema.** Fijados $k\ge3$ y $0<\varepsilon<1$, existen $c>0$ y $D<\infty$ y ejemplos con m arbitrariamente grande de la siguiente clase. Sea G un grafo de uniformidad $k-1$ y sea $\mathcal F$ la familia de **todos** sus símplices de k vértices. Un empaquetamiento toma filas de $\mathcal F$ sin repetir cara de tamaño $k-1$. Hay un empaquetamiento M de tamaño m tal que

* para cualquier otro empaquetamiento P con $0<|M\setminus P|\le c\log m$ se tiene $|P|<m$,
* toda cubierta de las filas por caras tiene tamaño $\tau\ge(k-\varepsilon)m$,
* cada fila exterior a M toca exactamente dos miembros de M, en caras diferentes. Cada una de sus restantes $k-2$ caras está sólo en esa fila. Toda cara está en a lo sumo D filas.

Además $(k-\varepsilon)m/2\le\nu\le km/2$ para el tamaño máximo de un empaquetamiento. No son contraejemplos al 719 ni a la desigualdad con el **máximo**. Incluso $\tau\le 2\nu$ en los ejemplos como se verá en §1. El problema para la búsqueda local persiste aunque se permita cambiar de solución conservando el tamaño antes de tratar de mejorarlo.

## 1. Dos grafos

Las filas iniciales u originales serán los miembros de M. Sus caras se llaman rojas. Cada interacción une dos originales $Rxy,Rzt$ con $|R|=k-2$ y cuatro puntos distintos fuera de R. Consiste en añadir una de las cuatro filas $Rxz,Rxt,Ryz,Ryt$. Suponemos de momento que se cumplen las propiedades de incidencia del enunciado, incluyendo que no aparecen otras filas. En el grafo A de los originales se pone una arista por interacción. En el grafo Q de las km caras rojas, esa misma interacción tiene por extremos las dos caras rojas de su fila. Sólo se permite una interacción por pareja de originales.

Basta que A tenga cintura mayor que $c\log m$ y $\alpha(Q)\le\varepsilon m$. En efecto, si se retiran j originales con $1\le j\le c\log m$, todas las adiciones posibles son aristas dentro del bosque inducido por esos j vértices, luego a lo sumo $j-1$. En una cubierta, las caras no rojas se pueden cambiar por extremos rojos porque sólo se usan en una fila. Las rojas elegidas cubren Q y cuestan al menos $km-\alpha(Q)$.

Un emparejamiento máximo de Q deja a lo sumo $\alpha(Q)$ vértices sin usar y da filas sin caras comunes, porque las no rojas son exclusivas. Completarlo con todos los originales en que ninguna cara se usó. Los extremos del emparejamiento y una cara por original añadido cubren todas las filas por maximalidad del emparejamiento. Esto prueba la comparación con $2\nu$, y $2\nu\le km$ porque toda fila usa al menos dos caras rojas.

## 2. Experimento y talla de la independencia

En n puntos tomar cada k-conjunto como original con probabilidad $p=\eta/n$, $\eta=n^{-2/3}$, independientemente. Poner $M_0=\binom nk p\asymp_k n^{k-1}\eta$. Retirar los originales que comparten alguna cara. El número esperado de parejas así es $O_k(n^{k+1}p^2)=o(M_0)$. Por concentración binomial y Markov, con probabilidad tendiendo a uno quedan entre $M_0/2$ y $2M_0$ originales.

En cada pareja posible de los que quedan activar la interacción con probabilidad $p'=d/(\eta n)$ y elegir una de sus cuatro formas uniformemente, con variables independientes de todo lo anterior y entre parejas. Aquí d es una constante grande según $k,\varepsilon$. Se pueden presortear antes de retirar los originales que comparten cara. Serán útiles los mayorantes de probabilidad $p^u(p')^v$ para u originales concretos y v interacciones concretas.

Condicionar en los originales supervivientes con la talla indicada. Fijar al menos $\varepsilon M_0/4$ de sus caras. Cada cara contiene $k-1$ núcleos R de tamaño $k-2$. Sumando en los núcleos las parejas de caras elegidas que los contienen, por Cauchy hay
$$
                \gg_k \varepsilon^2 M_0^2/n^{k-2}
$$
parejas. El término lineal $O_k(M_0)$ es despreciable ya que $M_0/n^{k-2}\to\infty$. Cabe también quitar las parejas dentro de un mismo original. Los demás originales considerados por parejas comparten exactamente su núcleo y aportan a lo sumo cuatro parejas de caras por pareja de originales.

Cada una de esas parejas de originales da arista interna entre caras elegidas con probabilidad al menos $p'/4$. Así la probabilidad de independencia del conjunto es
$$
          \le\exp(-c_k d\varepsilon^2 M_0).
$$
Con d grande vence las $2^{2kM_0}$ elecciones aun tras sumar sobre todas. Después sólo se borrarán originales **con todas sus interacciones** y Q pasará a un inducido.

## 3. Cintura y grado

Para cada original elegido hay $O_k(n^2)$ candidatos a socio antes del primer descarte. Cada condición de tener socio que también haya sido elegido y con interacción activada tiene probabilidad $pp'=d/n^2$ independiente entre candidatos dado el original. Por tanto el grado esperado es $O_k(d)$, y se puede elegir D de modo que el número esperado de originales con grado mayor que $D-1$ sea menor que $M_0/100$. Con probabilidad mayor que $3/4$ podemos retirar todos ellos a coste menor que $M_0/8$.

El número esperado de ciclos de longitud j de A es a lo sumo
$$
                       M_0(C_k d)^{j-1}p'.
$$
En efecto empezar por un original y generar los $j-1$ siguientes en orden, cada uno con $C_k n^2$ posibles elecciones y coste $pp'$. Exigir el cierre cuesta otra probabilidad $p'$ porque es otra pareja. Para $b>0$ suficientemente pequeño según k y d, la suma hasta $b\log n$ es $o(M_0)$, incluso ponderando por j, pues $p'=dn^{-1/3}$. Se retiran los vértices de esos ciclos. En particular para n grande no quedan ciclos de longitud hasta $2k$.

## 4. Coincidencias y filas adicionales

Una fila indicada es un original o la fila asociada a una interacción. Para comprobar que ninguna cara exterior coincide con otra y que todas las filas de la sombra son indicadas, basta mirar a lo sumo k filas indicadas simultáneamente. En el primer problema comparar dos y en el segundo elegir, para cada cara de un posible símplice, una fila indicada que la contiene. El soporte de esas filas en A consta de los originales consultados, incluyendo los dos de cada interacción consultada, y de las aristas **consultadas**. Es un bosque sobre $u\le 2k$ vértices.

Si hay una sola componente tiene en su unión a lo sumo
$$
                      k+2(u-1)
$$
puntos, pues cada hijo comparte un núcleo con el padre. Si hay estrictamente menos, el número esperado de tales soportes es
$$
        O_k(n^{k+2(u-1)-1}p^u(p')^{u-1})=O_{k,d}(M_0/n).
$$
Sólo hay finitas formas de asignar los puntos y las interacciones para k fijo. Las cuentas de este apartado sirven como mayorantes antes de todo descarte.

Con igualdad cada hijo añade dos puntos nuevos en cualquier recorrido desde la raíz. En este caso las únicas coincidencias de caras son las prescritas y no hay símplices adicionales. Para probarlo añadir el último hijo $Rxy$ con padre $Rzt$ e interacción $Rxz$, siendo x,y puntos nuevos. De las caras añadidas únicamente $Rz$ ya existía. La otra roja del cruce es $Rx$ y las caras exteriores contienen x y z. Todas éstas son nuevas y no están en el hijo.

Todo símplice con y es el hijo, pues cada otro vértice comparte con y alguna cara al ser $k\ge3$. Si usa x sin y, la misma razón deja únicamente R y z para acompañarlo, dando la interacción. Sin ninguno de los dos no cambia nada. Esto prueba la afirmación por inducción, empezando en un solo original.

Quedan los bosques con $l\ge2$ componentes. Para una coincidencia de caras entre dos filas de componentes distintas necesariamente $l=2$ y hay al menos $k-1$ puntos comunes. Sobre las $lk+2(u-l)$ plazas máximas en la unión se ahorran así al menos $k-1$. La esperanza es
$$
 O_k(n^{lk+2(u-l)-(k-1)}p^u(p')^{u-l})
                  = O_{k,d}(n^{k-1}\eta^2)=o(M_0).
$$

Para k caras de un símplice, sea r el número de componentes que atestiguan dos o más de ellas. Esas componentes contienen los k puntos y las demás contienen al menos $k-1$. Al contar la unión hay un ahorro de al menos $l(k-1)+r-k$ respecto del máximo anterior a las coincidencias. La esperanza es entonces
$$
 O_k(n^{lk+2(u-l)-l(k-1)-r+k}p^u(p')^{u-l})
        =O_{k,d}(n^{k-r}\eta^l)=o(M_0).
$$
Para $r\ge1$ basta $l\ge2$. Para $r=0$ se tiene $l=k$ y $n\eta^{k-1}=o(1)$. La cuenta permite coincidencias de vértices entre componentes que no correspondan a un empalme de caras.

## 5. Conclusión

Retirar todos los originales de cada uno de los soportes contados con esperanza pequeña en §4. El coste total de éstos y los ciclos de §3 es $o(M_0)$ con probabilidad tendiendo a uno, de nuevo por Markov. Todas las condiciones anteriores coinciden con probabilidad positiva. Tomar como G la unión de las caras de las filas indicadas supervivientes. El control del §4 sigue valiendo después de retirar originales porque se contó cada posible testigo y se exigió la condición de árbol con dos puntos nuevos por hijo en el propio testigo. No basta saber que una fila estaba indicada antes del descarte.

Quedan $m\ge M_0/4$ originales, la independencia de Q es a lo sumo $\varepsilon m$ y $\log m\le k\log n$, así que sirve $c=b/k$. El grado de A es a lo sumo $D-1$ y cada cara roja sólo está en su original y en filas de interacción incidentes en él. Por §1 quedan probadas todas las afirmaciones.

## 6. Pérdida que tiende al máximo

Si se admite multiplicidad variable tomar $\varepsilon=1/\log n$ y $d=(\log n)^3$. En §2 el término lineal sigue siendo despreciable frente a $\varepsilon^2 M_0^2/n^{k-2}$ y el exponente vence el recuento de elecciones. En §§3–4 tomar $D=O_k(d)$, conservando los factores $d^{u-l}$ que son polilogarítmicos en los testigos de talla acotada. Los ciclos se pueden retirar hasta $b_k\log n/\log\log n$ pues
$$
             (C_kd)^{b_k\log n/\log\log n}=n^{3b_k+o(1)}
$$
y basta $3b_k<1/3$. Se obtiene $\tau/m\to k$ y $\nu/m\to k/2$ con un radio de orden $\log m/\log\log m$.
