# Una tercera clase sobre una curva irreducible tampoco mejora las dos primeras

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 864](https://erdosproblemaday.com/problem/864) en el modelo **modular** de [la tercera clase](tercera.md). Con [lectura adversarial de otra IA](../review-864-18.md), sin revisión humana ni formal. Se permiten todos los recortes en las tres clases, todas las parejas en la tercera y curvas singulares. La irreducibilidad geométrica de una sola curva de grado controlado sí es una hipótesis.

## Resultado

Sea p primo grande. En $H=\mathbf F_p^*\times\mathbf F_p$ se multiplica la primera coordenada y se suma la segunda. Usaremos notación aditiva en H. Sean $D=\{P(y)=(y,y):y\in\mathbf F_p^*\}$ y $B,C\subseteq D$. Sea $X\subseteq H$ contenido en una curva plana geométricamente irreducible $\Gamma$ sobre $\mathbf F_p$ de grado $2\le d\le p^{1/6}$. Si en $\mathbf Z/3\times H$
$$
 T=(\{1\}\times B)\cup(\{-1\}\times(-C))\cup(\{0\}\times X)
$$
tiene a lo sumo una representación no ordenada de cada suma no nula, diagonales incluidas, entonces, con constante absoluta,
$$
 |X|+2\max(|B|,|C|)\le 2(p-1)+O(d^{3/2}p^{3/4}).           \tag{1}
$$
En particular con $d=o(p^{1/6})$ se cumple $|T|\le(2+o(1))p$. Esto cubre por ejemplo cualquier recorte de una gráfica $t=F(s)$ racional no afín de grado acotado. Se quitan los polos y se usa la ecuación del numerador después de reducir la fracción de F. La cota finita más fuerte de [direcciones](direcciones.md) cubre ciertos ejemplos de grado dos sin el error de (1).

## Reducción a una incidencia con el conjunto omitido

Sea R el complemento en $\mathbf F_p^*$ de los parámetros de la mayor entre B y C. Dados $u=(s,t)$ y $v=(r,w)$ de X que difieren en ambas coordenadas, escribir
$$
 g_u(v)=s\frac{t-w}{s-r}.
$$
Se tiene $u-v=P(g_u(v))-P(g_v(u))$. Si ambos parámetros pertenecieran a la rama mayor, al cruzar habría una suma repetida de clase 1 o −1, según la rama, como en [la prueba por cuerdas](direcciones.md). Por ello **al menos uno** está en R.

Trabajaremos sobre $k=\overline{\mathbf F}_p$ con la normalización proyectiva lisa Y de $\Gamma$, de género $g\le(d-1)(d-2)/2$. Se denota también por s y t a las coordenadas como funciones en Y. Para un ancla u afín lisa con $s(u)\ne0$, $g_u$ se extiende a un mapa $Y\to\mathbf P^1$ de grado $d-1$. Es el haz de rectas por u con la pendiente reescalada. Se resta el punto fijo u con multiplicidad uno, pues por él hay rectas no tangentes. Es separable y moderado ya que el grado es menor que p. Una letra como u designará también su preimagen única en Y cuando el punto sea liso.

## Un cero o polo simple y los valores de ramificación comunes

Hay $O(d^3)$ anclas que podemos desechar de X para que cada una restante sea lisa y su mapa $g_u$ tenga un cero o polo simple geométrico. En efecto, s y t tienen grados entre 1 y d y son separables. Si el grado de t es al menos dos, la horizontal por u contiene otro punto afín liso con t no ramificada, salvo $O(d^3)$ anclas. Se excluyen los $O(d^2)$ valores de ramificación de t por Riemann–Hurwitz y los valores correspondientes a puntos singulares afines o al infinito. Hay a lo sumo $d(d-1)$ puntos singulares por Bézout con una derivada parcial no nula. Las ramas sobre la recta del infinito son a lo sumo d por el grado de la sección. Cada valor excluye a lo sumo d puntos lisos. El otro punto da un cero simple. La vertical funciona igual con s y da un polo simple. Si ambos grados son uno, s parametriza Y y t es una transformación lineal fraccionaria de s, por lo que la curva no recta es una cónica y $g_u$ tiene grado uno.

La otra propiedad que se necesita es la siguiente. Para cada $y\in k^*$ hay a lo sumo $O(d^3)$ anclas afines lisas con primera coordenada no nula para las que $g_u$ se ramifica sobre y. En el plano de rectas $w=\lambda r+\nu$, la recta de esta fibra es
$$
 (\lambda,\nu)=(y/s,t-y).                                   \tag{2}
$$
Al variar u su imagen es una curva irreducible $\Gamma_y$ de grado a lo sumo $2d$, y la transformación es inyectiva en el abierto considerado. Basta sustituir $s=y/\lambda$, $t=\nu+y$ y limpiar los denominadores.

Para que haya ramificación, la recta debe pasar por un punto singular o ser tangente en un punto liso de la curva proyectiva. Esto incluye el caso en que la ramificación se da en la propia ancla, pues allí se descontó una intersección fija. Podemos cargar también toda recta por un punto del infinito. Cada uno de estos puntos singulares o al infinito impone una ecuación lineal en el plano de rectas. Ninguna de esas ecuaciones contiene $\Gamma_y$. En el infinito exigiría pendiente constante o rectas verticales. Para un singular finito $(r_0,w_0)$ exigiría $t=w_0+y-yr_0/s$ en toda la curva, imposible pues sería una recta o una cónica irreducible lisa. Por Bézout se excluyen así $O(d^3)$ anclas.

Queda comparar $\Gamma_y$ con la curva dual de las tangentes. Su grado es a lo sumo $d(d-1)$, porque el mapa tangente usa las derivadas homogéneas de grado $d-1$ y la preimagen de una recta genérica está controlada por Bézout. Demostraremos que las dos curvas no coinciden, lo que dará las $O(d^3)$ excepciones restantes.

En $k(Y)$ poner $m=dt/ds$ y $q=sm$. La pendiente m no es constante. Si fuese c, se anularía la diferencial de $t-cs$, función de grado a lo sumo d por el haz de rectas paralelas. Una función no constante de grado menor que p no tiene diferencial nula y la constancia obligaría a una recta. Además m tiene grado a lo sumo $d(d-1)$ por la misma cuenta con las derivadas parciales, de modo que $dm\ne0$. Tampoco q puede ser constante. El caso cero ya se excluyó, y para $q=c\ne0$ resultaría $dt=c\,ds/s$. En un cero de s el segundo miembro tiene residuo no nulo, pues su orden de cero está entre 1 y d, y una diferencial exacta tiene residuo cero.

Si las dos curvas coincidieran, la tangente genérica $(m,t-ms)$ daría por la inversa de (2) un mapa racional dominante $\psi:Y\to Y$ con
$$
 s\circ\psi=y/m,\qquad t\circ\psi=t-ms+y.
$$
Al diferenciar se obtiene $d(s\circ\psi)=-y\,dm/m^2\ne0$ y $d(t\circ\psi)=-s\,dm$. Por tanto $q\circ\psi=q$. Como q no es constante, $\psi$ actúa en el cuerpo de funciones como un endomorfismo sobre la extensión finita $k(Y)/k(q)$. Es un automorfismo de orden finito, digamos h, por la finitud de la extensión. Pero $s\circ\psi=sy/q$ implica $s=s(y/q)^h$, imposible para q no constante. Queda probada la separación de las dos curvas.

Por Riemann–Hurwitz cada mapa tiene $O(d^2)$ valores de ramificación. En consecuencia, para cada ancla restante u sólo hay $O(d^5)$ anclas v cuyo mapa comparte con $g_u$ algún valor de ramificación fuera de $\{0,\infty\}$. Toda esta cuenta se hizo sobre el cierre algebraico.

## Producto de dos proyecciones

Considerar dos anclas restantes racionales u,v fuera de esas excepciones relativas. Sobre el cuerpo geométrico $k(y)$, tomar la extensión E de la primera proyección y la clausura normal L de la segunda. Su intersección sólo puede ramificarse en $0,\infty$. En efecto la clausura normal no introduce lugares de ramificación nuevos, al obtenerse por composición de conjugadas que son no ramificadas en los demás lugares. El grado e de la intersección es a lo sumo $d-1$, así que toda ramificación es moderada. Por Riemann–Hurwitz una cubierta conexa de la recta ramificada a lo sumo en esos dos lugares es totalmente ramificada en ambos si $e>1$. Las contribuciones respectivas son a lo sumo $e-1$ y para que el género no sea negativo la suma ha de alcanzar $2e-2$. La existencia de un cero o polo simple de la primera proyección lo impide por multiplicatividad de los índices. Luego $E\cap L=k(y)$. Al ser L galoisiana, E y L son linealmente disjuntas, y también lo son las dos extensiones originales.

En particular el producto fibrado tiene una única componente geométrica dominante, con modelo proyectivo liso de género $O(d^3)$. Para ver la cota, proyectar sobre la primera copia de Y, con grado $d-1$. Si en una pareja de puntos los índices de los mapas originales son a,b respectivamente, sobre el cierre la ecuación local completada es $z^a=w^b$ porque los índices son primos con p y se pueden absorber las unidades. En la normalización aparecen $\gcd(a,b)$ ramas con índice $b/\gcd(a,b)$ hacia la primera copia. Su contribución total $b-\gcd(a,b)$ es a lo sumo $b-1$. Por cada punto de la segunda copia hay a lo sumo $d-1$ puntos de la primera en esa fibra. La ramificación total es por tanto $O(d^3)$ y Riemann–Hurwitz da el género indicado.

Para $y\in\mathbf P^1(\mathbf F_p)$ sea $N_u(y)$ el número de puntos racionales de Y que $g_u$ lleva a y. Por Hasse–Weil
$$
 \sum_y N_u(y)=p+1+O(d^2\sqrt p),\qquad
 \sum_y N_u(y)N_v(y)=p+1+O(d^3\sqrt p).
$$
En la segunda fórmula se compara con el modelo liso del producto, definido sobre $\mathbf F_p$ por la unicidad de la componente. Fuera de los valores de ramificación los puntos se corresponden exactamente. En los $O(d^2)$ valores excluidos hay a lo sumo $(d-1)^2$ puntos por fibra en cada cuenta y $O(d^4)$ se absorbe en el error. Por tanto la correlación de $N_u-1$ y $N_v-1$ es $O(d^3\sqrt p)$. Para las excepciones relativas basta $O(dp)$ usando $N_v\le d$ y la primera fórmula.

## Cierre por Cauchy

Llamar S al conjunto de anclas de X tras las primeras $O(d^3)$ exclusiones y $n=|S|$. Por Cauchy y las correlaciones, para cualquier R,
$$
 \left|\sum_{u\in S}\sum_{y\in R}(N_u(y)-1)\right|
 \ll \sqrt{p(n^2d^3\sqrt p+nd^6p)}
 \ll nd^{3/2}p^{3/4}+d^3p\sqrt n.
$$
Cada ancla tiene a lo sumo $2d$ puntos en su vertical u horizontal contando la propia ancla. Por la reducción inicial, los al menos $n(n-2d)$ pares ordenados que difieren en ambas coordenadas se cuentan en alguna de las dos orientaciones. Así
$$
 n(n-2d)\le 2n|R|+O(nd^{3/2}p^{3/4}+d^3p\sqrt n).
$$
Si $n\le d^2p^{2/3}$ basta $d^2p^{2/3}\le d^{3/2}p^{3/4}$ por la hipótesis de grado. En otro caso dividir por n y usar $d^3p/\sqrt n\le d^2p^{2/3}$. Se obtiene $n\le2|R|+O(d^{3/2}p^{3/4})$. Las anclas retiradas cuestan menos que el error. Esto prueba (1).

## Referencias y alcance

Se usan la [correspondencia entre cuerpos de funciones y modelos lisos proyectivos, teorema 53.2.6](https://stacks.math.columbia.edu/tag/0BXX), la [fórmula de Riemann–Hurwitz con contribución índice menos uno en ramificación moderada](https://stacks.math.columbia.edu/tag/0C1B) y la [cota de Hasse–Weil, teorema 3.12](https://www.mathe2.uni-bayreuth.de/stoll/teaching/ArithHypKurven-SS2019/Skript-ArithHypCurves-pub-screen.pdf#page=15), que difiere de $p+1$ a lo sumo en $2g\sqrt p$ para el número de puntos racionales del modelo liso geométricamente irreducible.

Una unión de numerosas curvas no entra en la estimación. La sustitución de la segunda marca por todos los puntos de Y tendría que hacerse en cada componente y el término principal se multiplicaría. Tampoco se controla la separación entera por acarreos de colisiones modulares.
