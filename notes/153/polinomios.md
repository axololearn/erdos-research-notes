# Ramas polinómicas de grado variable desde una referencia cuadrática

29 de diciembre de 2026 UTC. Extensión parcial para [Erdős 153](https://erdosproblemaday.com/problem/153). Se conserva la referencia cuadrática de [ramas](ramas.md), pero las ramas que se comparan con ella pueden ser polinomios de cualquier grado en el rango siguiente. Ningún recorte necesita un control de sus frecuencias. La prueba adapta a un producto de muchas proyecciones la separación de lugares de ramificación utilizada en [la nota de curvas para el 864](../864/curvas.md). Con [revisión por otra IA](../review-153-13.md).

## Enunciado

Con la notación de [ramas](ramas.md), p primo grande, $R\ge p$ entero, referencia $f_0(x)=ax^2+b_0x+c_0$ con $a\ne0$ y $|I|\ge\alpha p$, sea J un intervalo cíclico de H primeras coordenadas, $\tau=H/p\le1/8$. Tomar $m\ge1$ polinomios $f_i$ sobre F de grados a lo sumo D, con $D\ge3$ y
$$
 (D/\tau)^{m+2}\le p^{1/16}.                              \tag{10}
$$
Si A es de Sidon, el número de marcas de su cuadrícula con primera coordenada en J y segunda de la forma $f_i(z)$ para alguna de esas ramas es $O(H/\alpha)$, con constante absoluta.

Para las ramas de grado dos la afirmación se sigue de [ramas](ramas.md) y [curvaturas](curvaturas.md), pues (10) implica la condición (1) de la primera nota. Las de grado cero o uno contienen cada una $O(\sqrt p)$ marcas de A. Sus diferencias tienen a lo sumo p etiquetas módulo p en las dos coordenadas y cada etiqueta admite a lo sumo cuatro levantamientos enteros. El coste $O(m\sqrt p)$ es $o(H)$ por (10). Así podemos suponer todos los grados entre 3 y D y las ramas distintas. Desechar ramas sólo facilita (10).

## Geometría de las proyecciones

Trabajamos sobre $k=\overline F$. Poner $Q_i(z)=f_i(z)-az^2-b_0z$ y $e_i=\deg Q_i$. La etiqueta de diferencia $d=x-z$, $v=f_0(x)-f_i(z)-f_0(d)$ exige
$$
 Q_i(z)=s z+b,\qquad s=2ad,\quad b=-v.
$$
La curva de tangentes afines de la gráfica de $Q_i$ en coordenadas de pendiente e intercepto es la clausura de
$$
 (S_i(t),B_i(t))=(Q_i'(t), Q_i(t)-tQ_i'(t)).
$$
Es irreducible y tiene grado a lo sumo D porque la preimagen de una recta genérica tiene a lo sumo D puntos. Estas curvas para i distintos son distintas. En efecto $S_i'=Q_i''\ne0$ por $3\le e_i<p$, y en un punto genérico la pendiente de la tangente a esta nueva curva es $B_i'/S_i'=-t$. Esto recupera el parámetro de la gráfica original. Dos parametrizaciones de la misma curva tendrían por tanto el mismo t para el mismo punto genérico y darían $Q_i(t)=B_i(t)+t S_i(t)$ idénticos. Por Bézout hay a lo sumo $D^2$ tangentes afines comunes entre dos gráficas distintas.

Para un centro finito $(z,Y)$ que no pertenece a la gráfica i, las rectas por el centro la cortan según la proyección racional
$$
 t\longmapsto s=\frac{Q_i(t)-Y}{t-z}.                      \tag{11}
$$
Es de grado $e_i$, separable y moderada. En $t=z$ hay un polo simple y en el infinito un polo de orden $e_i-1$. Los valores de ramificación finitos provienen de tangentes por el centro, por diferenciación de (11). Hay $O(D)$ de ellos. Usaremos dos elecciones de centro.

* Para $(0,Y)$, aparte de $O(m^2D^2)$ valores de Y, el centro evita todas las gráficas y las proyecciones tienen conjuntos de valores de ramificación finitos disjuntos dos a dos. Cada tangente común es una recta no vertical y excluye un solo Y.
* Fijada una rama activa j, para el centro $(z,Q_j(z))$ usar sólo las proyecciones $i\ne j$. Aparte de $O(m^2D^3)$ valores de z se evita estar en otra gráfica o en una tangente común de las otras. Cada una de esas tangentes corta la gráfica j en a lo sumo D puntos. Usar ahora como parámetro proyectado $x=z+s/(2a)$, que conserva la disjunción dentro de un mismo centro.

Para el segundo caso y dos centros $z,z'$ se necesita además la disjunción **entre** las dos listas de valores finitos en x. Fijado $x_0\in k$, una ramificación sobre $x_0$ en la proyección de i exigiría que la tangente perteneciera a la curva
$$
 s=2a(x_0-z'),\qquad b=Q_j(z')-s z'.
$$
Esta última es una gráfica polinómica $b=L(s)$ de grado a lo sumo D. No puede coincidir con la curva de tangentes de i. De ocurrir, la identidad $B_i(t)=L(S_i(t))$ implicaría $-t=L'(Q_i'(t))$, imposible pues $\deg Q_i'\ge2$. Por Bézout hay a lo sumo $D^2$ centros $z'$ por i y $x_0$, pues la pendiente determina $z'$. Para cada z hay $O(mD)$ valores $x_0$ de su lista y m elecciones como máximo de i en la otra. Se concluye que, salvo $O(m^2D^3p)$ parejas $(z,z')\in F^2$, todas las proyecciones de ambos centros, $2(m-1)$ en total, tienen listas de ramificación finita disjuntas. Se comparan también dos copias de una misma rama para centros distintos.

## Productos y fases aditivas

Tomar r de estas proyecciones con disjunción de valores finitos y centros racionales, usando la misma variable de base u, que es s en el primer caso y x en el segundo. Sea N el producto de los grados, $N\le D^r$, con $r\le2m$. Las extensiones geométricas $k(t_i)/k(u)$ son conjuntamente linealmente disjuntas. Para añadir una de ellas al producto de las anteriores, su intersección con la clausura normal del producto sólo puede ramificarse en el infinito. Las conjugadas y su composición no introducen lugares de ramificación nuevos. La intersección tiene grado a lo sumo D, por tanto menor que p. Riemann–Hurwitz excluye un grado $h>1$, pues la única contribución posible a la ramificación sería a lo sumo $h-1<2h-2$. La intersección es trivial y la disjunción se sigue de ser galoisiana la clausura normal. Esto prueba la afirmación inductivamente.

El producto tiene así una única componente geométrica dominante. Su modelo proyectivo liso sobre F es una cubierta de grado N de la recta, moderada porque (10) implica $N<p$. Tiene género $O((r+1)DN)$ por Riemann–Hurwitz, ya que hay a lo sumo $O((r+1)D)$ valores de ramificación y cada uno contribuye a lo sumo N. Para u racional finito tomamos todas las tuplas racionales de preimágenes $t_i$, contando una sola vez una raíz múltiple. Las preimágenes son finitas por los polos de (11). Fuera de los valores de ramificación se cuentan exactamente los puntos racionales del modelo. En los valores restantes y en el infinito la diferencia de cuentas cuesta $O((r+1)DN)$. Por Hasse–Weil,
$$
 \sum_{u\in F}\sum_{(t_i)}1=p+O((r+1)DN\sqrt p).             \tag{12}
$$
Aquí y en la disjunción se usan la [correspondencia con modelos lisos](https://stacks.math.columbia.edu/tag/0BXX), [Riemann–Hurwitz](https://stacks.math.columbia.edu/tag/0C1B) y [Hasse–Weil](https://www.mathe2.uni-bayreuth.de/stoll/teaching/ArithHypKurven-SS2019/Skript-ArithHypCurves-pub-screen.pdf#page=15), en las mismas formas que en la [nota de curvas](../864/curvas.md).

Si al menos un coeficiente $\xi_i\in F$ es no nulo, se tiene también
$$
 \sum_{u\in F}\sum_{(t_i)} e_p\left(\sum_i\xi_i t_i\right)
 =O((r+1)DN\sqrt p).                                         \tag{13}
$$
La fase no es constante. Si lo fuera, la coordenada con coeficiente no nulo pertenecería al compuesto de todas las demás, contrariando la disjunción y su grado $e_i>1$. Todos los polos están sobre el infinito. En cualquier punto sobre él, el orden polar de cada $t_i$ es a lo sumo el de u, por (11) y el cambio afín de base. Por tanto el grado polar de la fase es a lo sumo N y todo orden polar es menor que p. Esto excluye una función de la forma $g^p-g$ sobre k. La [cota de Bombieri para sumas aditivas, teorema 5](https://drops.dagstuhl.de/storage/00lipics/lipics-vol374-icalp2026/html/LIPIcs.ICALP.2026.68/LIPIcs.ICALP.2026.68.html), con el género anterior, da (13). Las constantes de (12) y (13) son absolutas.

## Medias contra los recortes

Asignar cada marca contada a una única rama y usar los conjuntos $X_i\subseteq J$, el peso triangular h, el centro uniforme en $C=J+[-H,H]$ o en F y las notaciones de [ramas](ramas.md). Para cada $s,b$ tomar todas las tuplas $(z_i)$ con $Q_i(z_i)=s z_i+b$ y sumar el peso $W_C$ sobre ellas, obteniendo $Z_C(s,b)$. Para $s=0$ poner el resultado a cero. Definir también $Z_{F,j}(0,b)=0$ y, para $s\ne0$, definir $Z_{F,j}$ usando centros uniformes en F y multiplicando antes de sumar por $\mathbf1_{X_j}(z_j)\mathbf1_I(z_j+s/(2a))$.

A b fijo aplicar (12) y (13) a la familia con centro $(0,b)$ y variable s. El vector de frecuencias cero del producto de pesos tiene masa $\tau^m$ y la suma de valores absolutos de todos sus coeficientes es uno. En los b excepcionales y en $s=0$ basta la cota $D^m$. Se sigue que
$$
 \mathbb E_{s,b} Z_C=\tau^m+O(m^2D^{m+2}p^{-1/2}).           \tag{14}
$$
Para la otra media cambiar de $s,b,z_j$ a $x,z$ por $z=z_j$, $s=2a(x-z)$, $b=Q_j(z)-s z$. Es una biyección y las otras ramas se resuelven por (11) para el segundo tipo de centro salvo las excepciones descritas. En todos los casos se usan como definición las ecuaciones polinómicas originales. Así las tuplas no superan $D^{m-1}$ por $x,z$, incluso si el centro está en otra gráfica. Restituir temporalmente $s=0$ cuesta $O(D^{m-1}/p)$ en la media.

Tras la media del centro en F sólo hay frecuencias con $\sum_i\xi_i=0$. Para cada una sea $K(x,z)$ la suma de su fase exponencial sobre las tuplas de las otras ramas, incluyendo el factor $e_p(\xi_j z)$ y restando **una** unidad tras la suma si el vector es cero. Para toda pareja de centros no excepcional se tiene
$$
 \left|\sum_x K(x,z)\overline{K(x,z')}\right|\ll mD^{2m+1}\sqrt p .
$$
En efecto, con frecuencia no nula sobrevive al menos un coeficiente fuera de j y vale (13) sobre el producto conjunto. Para frecuencia cero, (12) en el producto conjunto y en cada una de las dos subfamilias da los términos principales $p-p-p+p$. Con $m=1$ el núcleo centrado es cero. En las $O(m^2D^3p)$ parejas excepcionales se usa $O(D^{2m}p)$.

Por Cauchy sobre x el cuadrado de la suma de K en $I\times X_j$ es a lo sumo
$$
 O\big(p(mD^{2m+1}p^{5/2}+m^2D^{2m+3}p^2)\big).
$$
Dividir la raíz por $p^2$ y sumar las frecuencias con sus coeficientes da
$$
 \mathbb E_{s,b} Z_{F,j}
 =\tau^m |I|\,|X_j|/p^2+O(mD^{m+2}p^{-1/4}).               \tag{15}
$$

Para cada tupla con $s\ne0$ la suma de indicadores de actividad es a lo sumo cuatro por los cuatro levantamientos de la etiqueta. En cada término activo vale la identidad de soporte (4) de [ramas](ramas.md). Multiplicando por el peso, sumando las tuplas y usando (14) y (15),
$$
 \alpha\tau^m\frac{\sum_j|X_j|}{p}
 \le4\frac{|C|}{p}\left(\tau^m+O(m^2D^{m+2}p^{-1/2})\right)
 +O(m^2D^{m+2}p^{-1/4}).
$$
Por (10) el error es $o(\tau^{m+1})$ uniformemente, pues $m=O(\log p)$. Esto prueba la afirmación.

## Alcance

Las consecuencias por escalas de [ramas](ramas.md) se conservan si en la escala j hay $m_j$ polinomios de grados a lo sumo $D_j\ge3$ y $(D_j 2^j)^{m_j+2}\le p^{1/16}$. En particular, con una referencia cuadrática fija en densidad, basta que para cada $\varepsilon>0$ se cubran todas salvo $\varepsilon p$ marcas mediante un número y grado acotados en función de $\varepsilon$. Ni la presencia de esa referencia ni la cobertura se derivan aquí de la condición de Sidon.
