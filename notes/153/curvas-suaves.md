# Una obstrucción para el redondeo de perfiles suaves

29 de diciembre de 2026 UTC. Ensayo de construcción para [Erdős 153](https://erdosproblemaday.com/problem/153). Si la función que sitúa las marcas en orden es una potencia de exponente entre 1 y 2, la densidad de marcas puede ser no acotada y de cuadrado integrable en el extremo. La realización más directa falla ya por Sidon.

Con [lectura adversarial de otra IA](../review-153-21.md).

## Resultado

Sea $F\in C^3(0,b)$, con $F'>0$ y $F'(0+)=0$. Para enteros $0<i<bn$ tomar etiquetas
$$
 A_i=\lfloor n^2F(i/n)+c_n+e_{n,i}\rfloor,\qquad
 \max_i |e_{n,i}|=o(1).
$$
El desplazamiento $c_n$ es real arbitrario. Para todo n suficientemente grande hay $\gg_F n$ cuaternas de índices disjuntas con cuatro etiquetas distintas y dos diferencias iguales. En particular borrar $o(n)$ marcas no basta para obtener un conjunto de Sidon.

El mismo resultado, ahora con la constante dependiendo también de M, vale para **cualquier** sucesión de etiquetas enteras que cumpla
$$
 |A_i-n^2F(i/n)-c_n|\le M
$$
con M fijo, salvo posiblemente para las potencias exactas $F(t)=u+v t^\alpha$, $v>0$, $\alpha>1$, tales que $c^{1/(\alpha-1)}$ sea irracional para todo racional $c>1$. Por ejemplo, cualquier exponente racional queda cubierto incluso con errores acotados, eligiendo c potencia entera adecuada.

No se impone regularidad en el propio extremo. La escala discreta de error es esencial en la prueba. La sola convergencia a F tras dividir por $n^2$ no basta para aplicarla.

## Emparejar dos pendientes

En un intervalo abierto J donde $F''\ne0$, escoger $c=s/r>1$ racional, con r y s enteros positivos, y considerar la función creciente
$$
 G(x)=(F'|_J)^{-1}(c F'(x))
$$
en el intervalo de x en J donde esté definida. Se tiene $G(x)\ne x$ y $G'=cF''/(F''\circ G)>0$. Siempre trabajaremos sobre intervalos compactos en el interior con las dos ventanas de x y de $G(x)$ disjuntas.

Usaremos esta observación. Si $G'(x_*)$ es irracional, en todo entorno de $x_*$ y para todo $\delta>0$ fijo hay $\gg n$ índices i con
$$
 |nG(i/n)-j|<\delta                                             \tag{1}
$$
para algún entero j. En efecto, para $\gamma=G'(x_*)$ hay W finito tal que los múltiplos $k\gamma$, $0\le k<W$, son una $\delta/3$-red módulo uno, por densidad de la rotación irracional. Encoger el entorno hasta que $|G'-\gamma|<\delta/(3W)$. Cada bloque de W enteros consecutivos allí tiene una solución por el teorema del valor medio. También hay $\gg n$ soluciones exactas si $G(x)=ax/d$ con a y d enteros positivos, tomando i múltiplo de d. En ambos casos se toma a lo sumo una solución por i. Cada j aparece $O(1)$ veces porque $G'$ está acotada por debajo en la ventana.

## Error acotado y pendientes racionales en la transformación

Basta que $G'$ sea no constante o que $G(x)=ax/d$ como arriba. En el primer caso se escoge un punto donde $G'=a/d$ racional positivo y $G'$ no sea localmente constante. Existe porque $G\in C^2$ y $G''$ es no nula en algún subintervalo abierto, donde $G'$ es estrictamente monótona. En todo entorno del punto hay entonces alguna derivada irracional. En el segundo caso se toma cualquier punto interior.

Escribir $E_i=A_i-n^2F(i/n)-c_n$. Colorear cada error por un intervalo de longitud a lo sumo $1/8$ de una partición fija de $[-M,M]$. Fijar
$$
 L=\max(sa,rd).
$$
Por el teorema finito de van der Waerden existe W, dependiente sólo de L y del número de colores, tal que toda coloración de $\{0,\dots,W-1\}$ por **pares** de colores tiene una progresión monocromática de longitud $2L+1$.

Ahora escoger $\eta>0$ tan pequeño que $2adrW K\eta<1/4$, donde $K\ge1$ acota $|F''|$ en la segunda ventana ampliada ligeramente. Tomar un intervalo menor en la primera ventana con $|G'-a/d|<\eta/(2dW)$ y en él $\gg n$ soluciones de (1) con $\delta=\eta/2$. Esto es posible por la observación anterior, tomando una subventana alrededor de una derivada irracional cuando haga falta. Para cada solución se tiene
$$
 |nG((i+dk)/n)-(j+ak)|<\eta\quad(0\le k<W)
$$
por el valor medio. Se deja margen fijo hasta las fronteras de las ventanas.

Colorear k por los errores de $i+dk,j+ak$. Sean $k_0$ y h el centro y el paso de una progresión como arriba y poner $I=i+dk_0$, $J'=j+ak_0$. Comparar
$$
 A_{I+sadh}-A_{I-sadh},\qquad A_{J'+radh}-A_{J'-radh}.
$$
La primera usa $k_0\pm sah$ y la segunda $k_0\pm rdh$. En cada una los errores de los extremos difieren a lo sumo en $1/8$. Por Taylor simétrico, la resta de las partes suaves es
$$
 2adh n\big(s F'(I/n)-r F'(J'/n)\big)+o(1),
$$
de valor absoluto a lo sumo $2adWr K\eta+o(1)$. El resto es uniforme por acotación de los desplazamientos y continuidad de $F''$ en compactos. La resta entera tiene módulo menor que uno, luego es cero.

Las etiquetas son distintas por la separación de las ventanas y porque la pendiente de F está acotada inferiormente por una constante positiva en cada una. Cada índice pertenece a una cantidad acotada de cuaternas, pues los desplazamientos son acotados y cada i o j es centro inicial una cantidad acotada de veces. Una selección voraz da $\gg n$ cuaternas disjuntas.

## Cuándo se necesita el caso restante

Si $F'''$ es idénticamente cero, las hipótesis dan $F'(x)=kx$ con $k>0$, donde funciona $G(x)=2x$. Si no, hay una componente abierta J donde $F'''$ y $F''$ son ambos no nulos. Supongamos que para todo racional $c>1$ el mapa G correspondiente en J es afín donde está definido. Entonces $F'/F''$ es afín en J. En efecto, en todo compacto interior los cocientes
$$
 (G(x)-x)/(c-1)
$$
son afines para c racional suficientemente próximo a uno y convergen puntualmente a $F'(x)/F''(x)$. Un límite puntual de afines sobre un intervalo es afín, fijando dos puntos.

Una frontera de J interior a $(0,b)$ no permite que $F''$ se anule porque $F'>0$ y el cociente afín queda acotado. Tampoco permite que $F'''$ se anule, pues
$$
 (F'/F'')'=1-F'F'''/(F'')^2
$$
es constante, y en esa frontera tendría límite 1, contradictorio en J. Por tanto $J=(0,b)$ y $F''>0$ por $F'(0+)=0$. Si $F'/F''=kx+l$, necesariamente $l=0$, pues en otro caso integrar $(\log F')'=1/(kx+l)$ cerca de cero da límite positivo para $F'$. Así $k>0$ y F es una potencia como en el enunciado, con $k=1/(\alpha-1)$ y $G(x)=c^kx$. Cuando alguna de estas dilataciones es racional ya se aplica la prueba de error acotado.

## Potencias con todas las dilataciones irracionales

Usamos un hecho elemental. Para a y d irracionales fijos existe H tal que para cualesquiera reales $P,Q,C,D$ algún entero $1\le h\le H$ satisface
$$
 \|hP\|,\|hQ\|<1/32,\qquad
 \|C+h^2 a\|,\|D+h^2 d\|>1/8.                                  \tag{2}
$$
La norma denota distancia al entero más cercano. En efecto, ponderar los enteros h positivos por $w(hP)w(hQ)$, con $w(t)=(1-32\|t\|)_+$. Sus series de Fourier vienen de la autocorrelación de un intervalo, con coeficientes no negativos absolutamente sumables y término constante positivo. La media del peso tiene límite positivo por las sumas geométricas. Para todo entero no nulo m la media ponderada de $\exp(2\pi i m h^2 a)$ tiende a cero. Basta desarrollar los pesos y tratar una fase cuadrática irracional con término lineal cualquiera. Promediar primero T traslaciones fijas de esta fase, sin cambiar el límite si lo hay. Por Cauchy el límite superior del módulo al cuadrado de la media está acotado por $1/T$, pues los productos cruzados de traslaciones distintas tienen frecuencia lineal irracional. Tomar $T\to\infty$. Lo mismo vale para d. Aproximando los indicadores de arcos por arriba y por abajo con polinomios trigonométricos, la fracción ponderada de cada condición prohibida de longitud $1/4$ tiende a $1/4$. Su unión no agota el peso, sin hipótesis de independencia. Para cada cuádrupla de parámetros existe pues algún h. Los conjuntos abiertos de parámetros admisibles para cada h cubren el toro compacto de dimensión cuatro, dando H uniforme.

Tomar $G(x)=2^kx$ con k como en el apartado anterior. Elegir $x_0$ con $y_0=G(x_0)$ interior y $a=2F''(x_0)$, $d=F''(y_0)/2$ irracionales. Esto es posible por estricta monotonía de $F''$ en el caso restante. Fijar H por (2). En ventanas compactas disjuntas alrededor de estos puntos se puede exigir
$$
 |2F''(x)-a|,\quad |F''(y)/2-d| <1/(64H^2).
$$
Escoger por (1) $\gg n$ parejas con $i/n,j/n$ en las ventanas y $|P-Q|<1/(8H)$, donde $P=2nF'(i/n)$, $Q=nF'(j/n)$. Basta tomar $\delta$ suficientemente pequeño por el valor medio. En (2) usar $C=n^2F(i/n)+c_n$ y $D=n^2F(j/n)+c_n$. Los enteros más cercanos a $hP$ y a $hQ$ son el mismo entero m.

Por Taylor, antes de redondear, las entradas de $i\pm 2h$ son
$$
 C\pm hP+2h^2F''(i/n)+o(1)
$$
y las de $j\pm h$ son $D\pm hQ+h^2F''(j/n)/2+o(1)$. Los restos uniformes incluyen los errores $e_{n,i}$. Sustituir $hP,hQ$ por m y los coeficientes cuadráticos por a y d altera cada cantidad en menos de $1/8$ para n grande. Las expresiones sustituidas distan más de $1/8$ de los enteros por (2), así que el piso se conserva. Las dos diferencias valen $2m$. Se extraen cuaternas disjuntas como antes.
