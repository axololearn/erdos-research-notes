# Cortes de rango equilibrados y ternas de paso impar

29 de diciembre de 2026 UTC. Lemas para [Erdős 195](https://erdosproblemaday.com/problem/195). La compacidad para un corte y la parte simétrica siguen a [Montero Canete, §§5–7](https://github.com/mocca95/erdos-195-inversions/blob/ee68391795c063966c165ba618d3b8928da4c310/centre.tex). Añadimos el paso a todos los cortes y el argumento en el límite para el rango completo. La normalización de esta nota utiliza una sola lista de índices consecutivos.

Sea un orden de los índices $0,\ldots,m-1$, con $m\to\infty$ por una sucesión cualquiera. Supongamos que tiene $o(m^2)$ ternas aritméticas en orden, en cualquiera de los dos sentidos, de **paso impar**. Llamamos corte a un segmento inicial del orden y desequilibrio a la diferencia en valor absoluto de sus cantidades de índices pares e impares.

**Lema 1.** Si m es par y un corte difiere de su reflejo por $i\mapsto m-1-i$ en $o(m)$ posiciones, el tamaño de la menor de las dos partes del corte es $o(m)$.

**Lema 2.** Es imposible que el desequilibrio máximo entre todos los cortes sea $o(m)$.

## 1. Compacidad de un corte con desequilibrio pequeño

Si el desequilibrio de un corte vale $\Delta=o(m)$, representar su indicador por $f(i)$, extendido por cero a los índices exteriores. Sea
$$
                           A_h=\sum_i |f(i+h)-f(i)|.
$$
Fijar $\epsilon\in(0,1/10)$, $Q=\lfloor\epsilon m\rfloor$, $Y=\lceil1/\epsilon\rceil$. Para los módulos $\mathcal Q$ en $[Q,2Q)$ sin factores primos menores que Y, se tiene
$$
              \sum_{q\in\mathcal Q} A_q^2
                    \ll\epsilon Qm^2+o_\epsilon(Qm^2).                    \tag{1}
$$
En efecto, escribir $D_i$ para los miembros del corte de paridad $i=0,1$, y $D_i(q,v)$ para sus cantidades por clase. En las clases módulo q sin terna en orden de paso q, las comparaciones de índices adyacentes a lo largo de esa progresión alternan. Como q es impar, en esas comparaciones se prefiere siempre una misma paridad en cada clase. Por ser f un corte, las diferencias absolutas se pueden sumar en el sentido que pone primero la paridad preferida. Cada índice interior entra dos veces y los extremos una. Contando también la extensión por cero, la contribución es a lo sumo $2|D_0(q,v)-D_1(q,v)|+4$.

Si $b_q$ cuenta las clases con alguna de dichas ternas, entonces $\sum b_q=o(m^2)$ y $b_q\le2Q$. Cada clase de éstas aporta $O(m/Q)$. Restar las medias $|D_i|/q$ en las otras clases, con coste total $2\Delta$, aplicar Cauchy sobre los residuos y usar [la estimación de muestreo (3)](kendall.md#2-la-separación-cualitativa-que-se-usa) da
$$
 \sum_{q\in\mathcal Q} A_q^2
       \ll Q(Q+m/Y)m+Q\Delta^2+Q^3+(m/Q)^2\sum b_q^2 .
$$
Esto implica (1).

Para todo h par en $[0,Q/2]$ hay $\gg QY^{-2/3}$ módulos q con $q,q+h\in\mathcal Q$, para m suficientemente grande según Y. Basta inclusión y exclusión en $[Q,2Q-h)$, con a lo sumo dos residuos prohibidos por primo y sólo uno para dos. El error es $O(3^Y)$ y el producto se acota por abajo como en [Kendall](kendall.md#2-la-separación-cualitativa-que-se-usa), usando la suma sobre enteros coprimos con seis.

Por subaditividad $A_h\le A_q+A_{q+h}$, de modo que (1) da uniformemente $A_h/m\ll\epsilon^{1/6}+o_\epsilon(1)$ para esos h. El mismo límite vale para algún $A_q/m$ de q impar por el conteo de módulos con h cero. Como $q-1$ es suma de a lo sumo cinco enteros pares entre cero y $Q/2$ para Q grande, se controla también $A_1$ y con ello todos los h con $|h|\le Q/2$.

Poner $F_m(x)=f(i)$ en $[i/m,(i+1)/m)$. Su variación en norma $L^1$ por traslación t interpola linealmente entre $A_h/m$ y $A_{h+1}/m$ para $h=\lfloor tm\rfloor$. Por tanto
$$
 \limsup_m\sup_{|t|\le\epsilon/3}
            \| F_m(\cdot+t)-F_m\|_1\ll\epsilon^{1/6}.
$$
Al reemplazar $F_m$ por sus promedios en intervalos de longitud $1/k$ que parten $[0,1)$, el error en norma uno es a lo sumo $k\int_{-1/k}^{1/k}\|F_m(\cdot+t)-F_m\|_1\,dt$. Para k fijo las medias pertenecen a un cubo compacto. Extrayendo una subsucesión diagonal y luego haciendo crecer k se obtiene convergencia en $L^1$ a un indicador F.

## 2. Transferencia de comparaciones

Usaremos el mismo argumento de puntos de densidad para indicadores o funciones de rango. Supóngase que unas funciones constantes por celdas como arriba, acotadas entre cero y uno, convergen en norma uno a G. Considerar una progresión real fija $x,x+t,\ldots,x+kt$ interior a $(0,1)$ con $t>0$, formada por puntos de Lebesgue de G. Para cualquier tolerancia fija positiva, al tomar m grande, hay $\gg m^2$ progresiones enteras $i,i+h,\ldots,i+kh$ de paso h impar cuyos valores por celdas se acercan a los correspondientes valores de G dentro de la tolerancia. La constante puede depender de la progresión y la tolerancia.

En efecto, para $\delta>0$ pequeño, $|i/m-x|<\delta$ y $|h/m-t|<\delta$ ofrecen $\gg\delta^2 m^2$ elecciones. En cada una de las k+1 vecindades de radio $(k+1)\delta$ la cantidad de celdas fuera de tolerancia es $o_{\delta\downarrow0}(\delta)m+o_\delta(m)$, por la propiedad de Lebesgue y la convergencia. Se pueden incluir las celdas de los bordes ampliando los intervalos en $1/m$. Una celda incorrecta en una posición dada elimina $O(\delta m)$ elecciones. Fijar primero $\delta$ pequeño y luego m grande prueba la afirmación. Si las comparaciones entre valores obligan a una terna entre posiciones consecutivas de cada progresión, se contradice la hipótesis, pues cada terna se usa a lo sumo $k-1$ veces al fijar la posición de su primer índice.

## 3. Prueba del lema 1

La reflexión permuta paridades, por lo que el desequilibrio es $o(m)$. Si fallase el lema, pasando a subsucesiones se obtendría un indicador límite F por el apartado 1, simétrico alrededor de $1/2$ salvo un conjunto nulo, con integral estrictamente entre cero y uno. Cambiar coordenadas a $(-1,1)$, escribiendo $H(x)=F((x+1)/2)$.

Para cada impar positivo k se cumple $H(kx)=H(x)$ para casi todo $0<x<1/k$. De lo contrario, tomar el menor k que falla y elegir x de modo que
$$
                   -kx,\ -(k-2)x,\ \ldots,\ (k-2)x,\ kx
$$
sean puntos de Lebesgue, con ambos extremos de un color y todos los interiores del otro. Esto es posible porque las dilataciones no nulas preservan conjuntos nulos al tomar preimágenes. Por §2 se obtienen cuadráticamente muchas progresiones enteras con ese patrón de corte. La primera y la última comparación en el orden de cada progresión tienen signos opuestos. Como el número k de comparaciones es impar, no pueden alternar todas. Resultaría una terna de paso impar, contradicción.

Aplicando las dilataciones impares a $x/b$ con $a\le b$ positivos impares se tiene $H(ax/b)=H(x)$ para casi todo $0<x<1$. Por tanto $\int_0^{a/b}H=(a/b)\int_0^1 H$. La densidad de estas fracciones y la continuidad de la integral indefinida obligan a H a ser constante casi en todas partes en la mitad positiva, y por simetría en todo el intervalo. Esto contradice el valor de su integral.

## 4. Prueba del lema 2

Suponer que todos los desequilibrios son $o(m)$ uniformemente. Representar por celdas la función $R_m$ de rango, dando valor $i/m$ a la etiqueta de rango i en el orden, empezando por cero. Para cada racional fijo de $[0,1]$ los indicadores de los cortes por debajo de ese valor admiten convergencia en norma uno tras extracción. Una subsucesión diagonal sirve para todos. Aproximar los rangos en escalones de altura $1/k$ usando los cortes en $j/k$ con error uniforme a lo sumo $1/k$ muestra que $R_m$ converge en norma uno a una función R. Su distribución es uniforme en $[0,1]$ porque cada rango aparece una sola vez. Por ejemplo, para cualquier función continua en ese intervalo se puede pasar al límite en sus promedios por convergencia en medida y acotación.

Para casi todo par $(x,t)$ con $0<x<x+t<x+2t<1$ los tres valores de R son distintos y no forman una terna monótona. Los empates se excluyen porque la distribución no tiene átomos y cada par de posiciones depende lineal e invertiblemente de $(x,t)$. Se pueden exigir simultáneamente puntos de Lebesgue y aplicar §2 a cualquier terna con desigualdades estrictas. Esta conclusión también vale en todas las subprogresiones de cualquier malla finita de posiciones igualmente espaciadas en el intervalo para casi todos los parámetros de esa malla.

Escribir $S(x,t)=\operatorname{sgn}(R(x+t)-R(x))$. Para cada impar positivo k y casi todo $(x,t)$ con $0<t<(1-x)/2$, vale
$$
                       S(x,t)=S(x,t/k).                                  \tag{2}
$$
Aplicar la regla exacta de paridad de [Kendall, §2](kendall.md#2-la-separación-cualitativa-que-se-usa) a las $2k+1$ posiciones desde x hasta $x+2t$ de paso $t/k$, ordenadas por R. Los índices 0,1 y 0,k son parejas de paridades opuestas con reflexión posible. Ésta es la razón de (2).

Por Fubini, para casi todo x, $S(x,t)$ es invariante casi en todas partes por los cocientes positivos de impares que reducen t, en el intervalo $0<t<(1-x)/2$. En efecto se usa (2) con k igual al denominador y también con k igual al numerador en el argumento reducido. El mismo cálculo de integrales que en §3 muestra que $S(x,t)=s(x)$ para casi todo t de ese intervalo, con $s(x)\in\{-1,1\}$. Pero la ausencia de ternas impondría $s(x+t)=-s(x)$ para casi todo $(x,t)$ con $0<t<(1-x)/3$. Tomar tres puntos distintos en $(0,1/4)$ en orden creciente. Para casi toda elección sus tres pares satisfarían esa inversión, imposible con dos signos. Esto prueba el lema. $\square$
