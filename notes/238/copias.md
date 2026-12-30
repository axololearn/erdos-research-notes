# El coste de reducir todas las diferencias a una sola

30 de diciembre de 2026 UTC. Pregunta planteada por el coordinador al revisar [inversa](inversa.md). Ver [fuentes](frontera.md). Si se dispusiera de una criba escasa en parejas de una diferencia D, una estrategia para [mínimos §5](minimos.md) sería transformar las parejas de cada diferencia h en parejas de diferencia D mediante varias aplicaciones afines. Medimos la cantidad necesaria de aplicaciones si se exige que cada imagen tenga ambos extremos libres de divisores primos hasta el tope de la criba. Se permite una elección de la aplicación distinta para cada pareja.

Sean y grande, $L=\log y$, $N=\lfloor y^2L^{16}\rfloor$, H fijo y
$$
                           T=(L/\log L)^2.
$$
Se prohíbe una clase $b_p$ por primo $p\le y$. Una pareja de tipo h significa dos posiciones $1\le i<i+h\le N$ que esquivan todas las prohibiciones, con $2\le h\le H$ par. Denotamos su cantidad por $M_h$. Una copia para h es una transformación $u\mapsto a+qu$ con a entero, q entero positivo, $(a,q)=1$ y $qh=D$, donde D es un entero positivo común. Al cambiar ambos signos la condición es idéntica para una pendiente negativa. La copia acierta en la pareja si sus dos imágenes son coprimas con el primorial hasta y.

## 1. Umbral de copias

**Teorema.** Fijar $C\ge 1$ y tomar m copias en total con $|a|,q\le y^C$. Para todos los tipos h salvo a lo sumo uno, el número de parejas en que acierta al menos una copia para h es
$$
             \ll_{C,H} \left(\frac mT+\frac1{\sqrt T}\right)
                                \frac N{L^2}.                     \tag{1}
$$
En particular, con $m=o(T)$ no se alcanzan $\gg N/L^2$ parejas en dos diferencias distintas.

En el sentido contrario, para todo $\delta>0$ y cualquier familia de prohibiciones, se puede tomar $D=\operatorname{mcm}(1,\ldots,H)$ y $O_{H,\delta}(T)$ copias de altura a lo sumo $y^{C_0}$ para un exponente absoluto $C_0$, acertando al menos en $(1-\delta)M_h$ parejas de cada tipo h. Esto último se afirma para la coprimalidad, **sin** exigir primalidad de las imágenes.

## 2. Determinantes y criba

Basta el caso $m\le T$, pues la criba de dimensión dos de [mínimos §3](minimos.md) siempre da $M_h\ll_H N/L^2$. Eliminar duplicados. Para cada copia j, de tipo h y datos a, q, considerar las tres fracciones
$$
                  -a/q+u h,\quad u=-1,0,1.
$$
Son reducidas, y dos copias de distintos tipos tienen denominadores distintos. Para copias del mismo tipo una misma fracción aparece en a lo sumo tres de ellas.

Tomar $V=L^{10}$ y considerar sólo $V<p\le y^\alpha$ para $\alpha$ pequeño absoluto. Omitir los primos que dividen alguna pendiente o el numerador de la diferencia de dos fracciones distintas de la lista. La suma recíproca de los omitidos en este rango es $o(1)$ uniformemente, porque hay $O(1+m^2)$ enteros no nulos con logaritmo absoluto $O_{C,H}(L)$, cada uno divisible por $O_{C,H}(L)$ primos distintos. Denotar por W la suma de $1/p$ restante. Por Mertens
$$
                    W=\log(L/\log L)+O(1).
$$

Para cada primo restante y copia j, sean $I_{jp}$ las clases comunes entre $\{b_p,b_p-h\}$ y $\{-a/q,-a/q-h\}$, contadas una vez. Si $|I_{jp}|>0$, alguna fracción de j coincide con $b_p$ módulo p. Por la exclusión de los determinantes, sólo se puede contribuir en un tipo h. Dentro de éste el coste total de intersecciones a lo sumo es cuatro, pues la coincidencia central vale dos y cada una de las laterales vale uno. Definir
$$
       w_j=\tfrac12\sum_p |I_{jp}|/p,\qquad w(h)=\max_{j\text{ de tipo }h}w_j
$$
con máximo vacío cero. Resulta
$$
                 \sum_j w_j\le 2W,\qquad \sum_h w(h)\le W.       \tag{2}
$$

En los índices iniciales de parejas acertadas por j se evitan las clases prohibidas de las dos posiciones originales hasta $y^\alpha$. En cada p restante se evitan además $2-|I_{jp}|$ clases nuevas por la copia. La criba superior de dimensión a lo sumo cuatro da la cota
$$
                          \ll_H (N/L^2)e^{-2W+2w_j}.              \tag{3}
$$
En efecto omitir los primos de $6h$ y tomar nivel $y^{1/3}$, con restos $O(y^{1/3}(1+L)^3)$ al sumar $4^{\omega(d)}$ para d libres de cuadrados. El producto de los factores de partida es $O_H(L^{-2})$ y cada factor nuevo cuesta relativamente
$1-(2-|I_{jp}|)/(p-2)\le\exp(-(2-|I_{jp}|)/p)$. Los restos se absorben incluso para $w_j=0$.

Exceptuar un h con $w(h)$ máximo. En los demás tipos $w_j\le W/2$ por (2). Por la cuerda de la exponencial se tiene $e^{2w_j}\le1+2w_j(e^W-1)/W$. La suma en (3) usa por tanto a lo sumo $m+4(e^W-1)$ como suma de las exponenciales positivas. Como $e^W\asymp\sqrt T$, esto da (1).

## 3. Construcción al mismo orden

Usar el D del teorema y fijar un tipo h. Tomar $q=D/h$, $U=\prod_{p\le L}p=y^{1+o(1)}$. El teorema chino permite escoger $0\le a_0<U$ con
$$
 a_0\equiv-qb_p\pmod p\quad(p\le L,\ p\nmid q),\qquad
 a_0\equiv 1\pmod p\quad(p\mid q).
$$
Todos los factores primos de q son menores que L para y grande. Escoger $a=a_0+tU$ con t uniforme entre 1 y $\lfloor y^J\rfloor$, J absoluto suficientemente grande. Para una pareja dada, los primos hasta L no pueden impedir el acierto. Cada primo entre L e y prohíbe dos clases distintas de t porque el producto $UD$ es invertible en él. Por el [lema fundamental de dimensión dos](frontera.md), la probabilidad de acierto es al menos
$$
                  \tfrac12\prod_{L<p\le y}(1-2/p)\gg 1/T.
$$
Se puede tomar nivel $y^{J/2}$, con error de restos tras normalizar $O_J(y^{-J/2} L)$. Independientemente de la pareja, tras $\lceil C_\delta T\rceil$ elecciones independientes la probabilidad de no acertar es a lo sumo $\delta$ para $C_\delta$ grande. Por esperanza alguna lista acierta en la proporción indicada. Repetir por separado para cada uno de los tipos y tomar $C_0=J+2$.

La construcción de muchas copias reparte sus aciertos por una extensión grande de enteros. No produce una ventana de longitud N con pocas parejas de diferencia D. Tampoco se deduce de (1) que algún tipo deba escasear para una elección arbitraria de clases. Son afirmaciones sobre el alcance del procedimiento de transferencia.

## 4. Alcanzar el orden del umbral

Para $H\ge4$ hay sistemas de prohibiciones con $M_h\gg_H N/L^2$ simultáneamente para todos los tipos. En efecto, poner $s=\lfloor H/2\rfloor$ y prohibir el cero hasta $2H$. Para cada h hay $\gg_H N$ posibles inicios por el teorema chino, pues dos no obstruye las diferencias pares y cada primo impar excluye a lo sumo dos residuos. Tomar las clases de los demás primos uniformes e independientes. Para cualquier lista de una pareja inicial por cada h, el suceso conjunto de conservarlas tiene probabilidad al menos
$$
           \prod_{2H<p\le y} (1-2s/p)\gg_H L^{-2s}.
$$
Así la media del producto de los $M_h$ es $\gg_H(N/L^2)^s$. Para una elección que alcance la media, la cota individual de criba de §2 impone el orden indicado a cada uno de los factores.

Por ello, fijada una fracción positiva inferior a uno, el mínimo de copias para acertar esa fracción en todos los tipos, en el peor sistema de prohibiciones, es del orden de T para cualquier exponente de altura fijado $\ge C_0$. La cota inferior también vale para cualquier sistema concreto con dos tipos de ese orden. En cambio, si sólo hay un tipo abundante y sus clases son las de la divisibilidad ordinaria, una sola copia identidad acierta en todas sus parejas.

## 5. La disyuntiva para primos auténticos

Hay una variante con alturas mucho más pequeñas. Suponer (1) de [inversa](inversa.md) para x grande con las mismas notaciones y constantes que allí. Escribir $d=\operatorname{mcm}(1,\ldots,H)$ y
$$
 \lambda=\epsilon/4,\qquad U=\prod_{p\le\lambda L}p,\qquad
 Q=dU,\qquad X=y^{2+\epsilon}.
$$
Se puede elegir una misma diferencia $D\in\{2Q,4Q,\ldots,2\lfloor H/2\rfloor Q\}$ tal que, con $O_{A,H,\delta}(T)$ copias de altura menor que X, se envía al menos una proporción $1-\delta$ de las parejas de cada tipo a **parejas de primos reales** de diferencia D. La diferencia se puede tomar independientemente de la criba de partida. No se exige que los dos primos sean consecutivos.

En la clase uno módulo Q, dentro de $[X/2,3X/4]$, usar (3) de inversa en bloques disjuntos de N posiciones. Como $Q=y^{\lambda+o(1)}$ se tiene $QN=o(X)$ y $R_Q\asymp\log L$. Para algún $h_0$ par entre 2 y H hay
$$
                                \gg_{A,H} X/(QT)
$$
inicios de parejas de primos de diferencia $D=Qh_0$ en esa clase y ese intervalo. Para cada h tomar $q=D/h$ y separar los índices de las parejas de tipo h según su residuo r módulo h. Escoger a uniforme entre los enteros de $[X/4,X)$ congruentes con $1-qr$ módulo Q. Estos enteros son coprimos con q porque q es múltiplo de U y todos sus factores están en U. Para todo $i\equiv r\bmod h$ la imagen $a+qi$ recorre una progresión de clase uno módulo Q que abarca el intervalo central, ya que $qN=o(X)$ y $qh$ es múltiplo de Q. Así con probabilidad $\gg_{A,H}1/T$ la imagen es un inicio de los indicados. Usar el argumento de §3 por separado en cada clase no vacía. Hay a lo sumo $H^2$ clases en total.

En este sentido, si falla el 238 en una escala x, el orden de copias impuesto por (1) de esta nota se alcanza a esa escala incluso con el requisito de primalidad en las imágenes. La afirmación es condicional a esa desigualdad de fallo.

## 6. Una diferencia acotada y huecos consecutivos

A la misma escala de fallo se puede exigir $D\le dH$ y que ambas imágenes sean primos **consecutivos**, con los huecos vecinos mayores que la constante $\eta L$ de [inversa §3](inversa.md). En esta variante se reclama acertar en $\gg_{A,H} N/L^2$ parejas de cada tipo para algún sistema de prohibiciones. Se mantienen el número $O_{A,H}(T)$ de copias y la altura menor que X. Se pueden prescribir de antemano todas las prohibiciones hasta $\lambda L$.

Usar ahora el módulo d en inversa §3 con aislamiento, y la misma suma de bloques que en §5. Para algún $h_0$ par de la lista, hay $\gg_{A,H} X/L^2$ inicios en $[X/2,3X/4]$ de tales huecos de longitud $D=dh_0$. Tomar U como en §5. Los inicios pertenecen a clases c módulo U con $(c(c+D),U)=1$. Hay a lo sumo
$$
            U\prod_{p\mid U,\ p\nmid D}(1-2/p)\ll_H U/(\log L)^2
$$
clases de esa forma por Mertens. Cada una admite a lo sumo $O_H(X/(UT))$ inicios, por la criba superior de dimensión dos en la progresión de clase c con primos entre $\lambda L$ e $y^\alpha$ como en §2. La longitud es comparable a $X/U\gg y^2$, por lo que se absorben los mismos restos. Separando las clases que contienen menos de $c_1 X/(UT)$ inicios, con $c_1>0$ suficientemente pequeño, quedan por tanto $\gg_{A,H} U/(\log L)^2$ clases buenas que superan o alcanzan el umbral.

Fijar h y poner $q=D/h$. Para cada clase buena c se pueden elegir un índice i y una ordenada a, ambos módulo U, de forma que $a+qi=c\bmod U$ y ambos índices $i,i+h$ eviten las prohibiciones prescritas. Para $p\mid U$ con $p\nmid q$ tomar $a=-qb_p\bmod p$, $i=b_p+c/q\bmod p$. Se usa que ni c ni $c+D$ se anula. Para $p\mid q$ tomar $a=c\bmod p$ e i cualquiera admisible, que existe porque h es par. Las elecciones de a en total pertenecen a un conjunto de tamaño acotado en función de H, pues sólo hay libertad en los primos de q. Por tanto para algún $a_h\bmod U$ fijo hay $\gg_{A,H} U/(\log L)^2$ clases distintas de i que sirven, pues c queda determinado por la pareja $(a_h,i)$. En $[1,N-h]$ esto da $\gg_{A,H} N/(\log L)^2$ inicios.

Repetir §4 sólo con estos inicios y escogiendo al azar las restantes prohibiciones. El producto de probabilidades es ahora al menos
$$
           \prod_{\lambda L<p\le y}(1-2s/p)\gg_H T^{-s}
$$
para y suficientemente grande en función de A y H. Queda un sistema con $\gg_{A,H} N/L^2$ inicios de los indicados para cada h a la vez. Para cada uno de ellos elegir a uniforme en $[X/4,X)$ de clase $a_h$ módulo U da probabilidad $\gg_{A,H}1/T$ de enviar la pareja a uno de los huecos aislados, por bondad de c. Se tiene $(a,q)=1$ y se abarca el intervalo central. Con $O_{A,H}(T)$ elecciones por h se acierta por ejemplo en la mitad de esos inicios.

Esta disyuntiva no da una contradicción. En particular las imágenes están en una escala de orden $y^{2+\epsilon}$, en la que la longitud de cadena que refutaría el fallo seguiría siendo de orden y, no de orden L.

## 7. Si la criba de llegada también se traslada

En vez de la divisibilidad de las imágenes, prohibir en ellas una clase arbitraria $c_p$ por primo. Se permite ahora $(a,q)>1$. Tomar D fijo y conservar la definición de altura polinómica. Si $m=o(T)$ copias aciertan en $\gg N/L^2$ parejas para **cada uno de dos tipos distintos**, entonces existe una fracción R de denominador a lo sumo D y numerador $O_D(y^C)$ tal que
$$
             \sum_{\substack{D<p\le y\\c_p\ne R\bmod p}}\frac1p=O(1).        \tag{6}
$$
La constante depende también del margen en $\gg$. Los parámetros, incluso R, pueden cambiar con y.

En cada uno de los dos tipos se conserva el análisis de §2 **por separado**. Omitir primos hasta D. Como q es el mismo en todas las copias del tipo, las fracciones ahora son $c_p/q+(-a/q+u h)$ y para compararlas se cancela el sumando común. Eliminar los duplicados y los primos grandes que dividen algún determinante no nulo de ese tipo como en §2. Por tanto $\sum w_j\le2W$ dentro del tipo, y (3) sigue valiendo. Las copias con $w_j\le W/2$ suman aciertos en $o(N/L^2)$ por la última cuenta de §2. De las restantes hay a lo sumo cuatro. Luego para cada tipo una copia individual acierta en $\gg N/L^2$ parejas.

Para esa copia repetir la criba superior sin descartar determinantes, usando $p>\max(6,H,D)$ hasta $y^\alpha$. Ningún primo de q interviene. Si $b_p\ne(c_p-a)/q$ se paga al menos una clase adicional, pues dos traslaciones de la pareja $\{0,-h\}$ sólo coinciden si son iguales. Así la suma recíproca de los p con esa discrepancia está acotada. Extender hasta y cuesta $O(1)$ por Mertens, e incluir los primos omitidos entre D y $\max(6,H,D)$ tiene coste acotado.

Para las dos copias distinguidas se tiene entonces fuera de esas excepciones
$$
     c_p=a_1+q_1 b_p=a_2+q_2 b_p\pmod p,\qquad
     R=\frac{q_1a_2-q_2a_1}{q_1-q_2}.
$$
Como $q_1\ne q_2$, esto prueba (6).

La restricción es efectiva. Poner $d=\operatorname{mcm}(1,\ldots,H)$ y tomar $D=d\prod_{p\le H}p$. Prohibir en la llegada el uno para $p\le H$ y cero para $p>H$. En la partida prohibir siempre cero. Para cada h la copia con $a=0,q=D/h$ acierta en **todas** las parejas, porque q es divisible por todos los primos hasta H y coprimo con los demás. Así una traslación especial con pocas parejas de una sola diferencia D en $[1,DN]$ bastaría para tener pocas parejas simultáneamente en la partida. No se conoce esa escasez. Las imágenes están forzadas a tener factores pequeños y el ejemplo no proporciona directamente parejas de primos.

## 8. Uniformidad al variar el sistema de partida

Para D fijo y $\gamma>0$ existen $\alpha_0,\beta>0$ tales que si se toman $c_p$ uniformes independientes, con probabilidad al menos $1-\exp(-y^\beta)$ **ninguna** elección de los $b_p$ y de $m\le\alpha_0 T$ copias de altura $\le y^C$ acierta en $\ge\gamma N/L^2$ parejas por cada uno de dos tipos.

En efecto en §7 las copias con $w_j\le W/2$ pagan el techo (1) dentro de cada tipo. Sea B una constante uniforme en ese techo. Tomar $0<\alpha_0<\min(1,\gamma/(4B))$. Para y suficientemente grande se tiene $B(\alpha_0+1/\sqrt T)<\gamma/2$, de modo que esas copias aportan menos de $\gamma N/(2L^2)$ aciertos por tipo. Si se supera el umbral en dos tipos resulta (6) con constante $K=K_{D,H,C,\gamma}$. Para $\sigma=e^{-K-3}$ la suma de recíprocos de primos de $[y^\sigma,y]$ tiende a $K+3$, exigiendo al menos $n=\lfloor y^\sigma\rfloor$ coincidencias con una misma R en esa banda. Fijada R la probabilidad es a lo sumo $(K+4)^n/n!$ sumando sobre subconjuntos de n primos distintos. Hay $O_D(y^C)$ fracciones posibles, así que basta unir los sucesos y tomar $\beta=\sigma$ para y grande. No cabe presuponer aleatoriedad de una clase elegida por su escasez de parejas.

## Comprobación finita

[El programa de control](../../experiments/238/copies.py) ejecutado con Python 3 y -O verifica los presupuestos locales para 176 aplicaciones con $D=24$. En el primer ensayo sólo se ensayaban primos entre 11 y 400, y todos esos primos producen coincidencias de fracciones distintas, por lo que el programa rechazó el control vacío. Se agregaron los cuatro últimos primos antes de 3000. Al recorrer todos los residuos iniciales de los cuatro primos se obtienen 352 casos de carga cuatro, sin excederla ni tener dos tipos a la vez. La segunda comprobación usa el ejemplo final del §7 con $H=8$ y $D=176400$. En las posiciones de 1 a 10000 cribadas hasta 127, las 195, 191, 392 y 198 parejas de tipos 2, 4, 6 y 8 respectivamente alcanzan todas una pareja válida en la llegada desplazada. Es un control local, no una prueba de la estimación asintótica.
