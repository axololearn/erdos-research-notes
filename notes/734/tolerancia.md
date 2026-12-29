# Cada punto tiene multiplicidad uno frente a casi todos los compañeros de cada grupo

29 de diciembre de 2026 UTC. Refuerzo de [dos plantillas](dos-plantillas.md), con [revisión independiente de IA](../review-734-13.md). Se conserva la carga exacta frente a las celdas grandes. Todavía hay parejas sin cubrir y parejas dobles.

## Enunciado

Para cada $\varepsilon>0$ fijo, y todo n suficientemente grande según $\varepsilon$, se pueden conseguir simultáneamente las tres propiedades de la nota anterior y la siguiente condición. En la partición más fina en grupos G de tamaños $\asymp_\varepsilon\sqrt n$, para cada punto P y cada grupo G se cumple
$$
 \#\{Q\in G\setminus\{P\}:\lambda_{PQ}\ne1\}\le\varepsilon |G|.
$$
Las constantes de todas las estimaciones pueden depender de $\varepsilon$. La construcción se obtiene de dos plantillas de tamaños distintos. Se mantienen incluso la cota de dos para las parejas y la de cuatro para las intersecciones.

## Modificación de las dos escalas

Tomar $0<\delta<\min(1/10,\varepsilon/8)$ fijo. Cambiar la elección del primo p para que esté entre $A n^{1/4}$ y $2A n^{1/4}$, con $A^4=4000/\delta^3$. Así $m=\lfloor n/p^3\rfloor\asymp_\delta p$ y, al repartir $\lfloor p/20\rfloor$ paquetes entre las $M=m+1$ celdas, los números de paquetes están entre $100/\delta^3$ y $4000/\delta^3$ para p suficientemente grande. Para la sucesión de órdenes completos basta tomar $n=\lfloor p/(2A^4)\rfloor p^3$.

Usar $b=\lfloor\delta p/4\rfloor$ y dejar $d=p+4b$, $R=pd$, $W=2pb$. Conservar el argumento de paquetes con diez cuadrados, ahora repartiendo este nuevo pb. En cada paquete la norma cuadrada de la tupla de diez coordenadas es a lo sumo $\delta^4p^2/400+1$. Por tanto
$$
 |\delta_i(u)|<\delta^2 p/8,
$$
y cada valor de $\Delta(u)$ se repite $O_\delta(1)$ veces. Los restantes datos de la segunda escala no cambian.

En la primera escala conservamos las p parejas $c-z_j,c+1+z_j$ con $c=(d-1)/2$, pero pondremos todos los términos mayores en la primera plantilla y todos los menores en la segunda. Se requiere de nuevo
$$
 \sum_{j=1}^p\tau(z_j)=N=\frac{p(p^2-c^2-(c+1)^2)}4,\qquad
 \tau(z)=z(z+1)/2.
$$
Es entero como antes. Escribamos
$$
 D=\sqrt{2-(1+\delta)^2},\qquad \gamma=\delta^2/32,\qquad
 z_* =\left\lfloor (D/2-\gamma^2)p\right\rfloor.
$$
Formar un solo índice $z_*$ y $(p-1)/2$ parejas de índices $z_*\pm w_j$. La suma de los dos términos triangulares de cada pareja es $2\tau(z_*)+w_j^2$. Basta resolver
$$
 \sum_j w_j^2=S=N-p\tau(z_*),\qquad
 S/p^3\longrightarrow (D-\gamma^2)\gamma^2/2>0.
$$
Reservar $4L$ de los $w_j$, con $L=\lceil 1/\gamma\rceil$. Para los primeros $m_0=(p-1)/2-4L$ tomar $w_j=\lfloor\alpha j\rfloor$, donde $\alpha^2\sum_{j=1}^{m_0}j^2=S$. Así $\alpha/\gamma\to\sqrt{12(D-\gamma^2)}<4$, de modo que $w_j\le2\gamma p$ para p grande y cada valor se repite $O_\delta(1)$ veces. El error por defecto es a lo sumo $2\alpha\sum_{j=1}^{m_0}j\le\gamma p^2$. Repartirlo lo más equitativamente posible en L partes y usar cuatro cuadrados por parte. Los últimos $w_j$ son como máximo $\sqrt{\gamma p^2/L+1}\le 2\gamma p$ para p grande.

Todos los índices así obtenidos son no negativos. Se logra la suma de cuadrados de (2) de la nota anterior y cada valor se repite $O_\delta(1)$ veces. El intervalo de tamaños de (2) se sustituye por
$$
 (1-2\delta^2)p\le t_{(0,a)}\le(1-\delta^2/4)p,\qquad
 (\delta-\delta^2)p\le t_{(1,a)}\le(\delta+2\delta^2)p.
$$
En efecto, los cocientes por p están a distancia a lo sumo $3\gamma$ de $(1+\delta\pm D)/2$ para p grande, y
$$
 1-\frac{1+\delta+D}{2}=\frac{\delta^2}{1-\delta+D}
 \in[\delta^2/2,\delta^2].
$$
Las entradas $t_L+\delta_i(u)$ siguen estrictamente entre cero y p. Se conserva el resto del argumento, incluidas la elección de todas las etiquetas, la cobertura por celdas con multiplicidad, el recorte final y la cota de tamaño máximo de una clase de bloques.

## Comprobación de la propiedad adicional

Para cada grupo completo antes del recorte, la suma sobre u de sus indicadores de actividad para cada L es $t_L$ por (4) de la prueba anterior. En la primera plantilla quedan activos al menos $(1-2\delta^2)p^2$ de los $p^2$ índices de columna. En dos grupos distintos la intersección de sus conjuntos de columnas activas tiene tamaño al menos $(1-4\delta^2)p^2$. Para cada punto del primer grupo cada una de esas columnas produce un compañero del segundo grupo, distinto para columnas distintas por la inyectividad en una misma plantilla. Por tanto faltan a lo sumo $4\delta^2p^2$ compañeros de la primera plantilla. La segunda añade a lo sumo $(\delta+2\delta^2)p^2$ compañeros. De aquí que haya como máximo $(\delta+6\delta^2)p^2$ compañeros con multiplicidad distinta de uno en el segundo grupo. Dentro de un mismo grupo toda pareja se cubre una sola vez.

Al recortar sólo desaparecen posibles compañeros. Cada grupo superviviente conserva al menos $p^2/2$ puntos. La proporción de excepciones por grupo es entonces a lo sumo $2(\delta+6\delta^2)<\varepsilon$. No se cambia la multiplicidad de una pareja conservada al recortar. La propiedad es uniforme para todas las elecciones de P y G.

**Límite.** La cota no es uniforme en $\varepsilon$ en relación con las constantes de los tamaños y multiplicidades. Hacer depender $\varepsilon$ de n no da una construcción para el problema 734. La mejor precisión local se logra aquí acercando los tamaños de la primera plantilla al tamaño de la plantilla completa.
