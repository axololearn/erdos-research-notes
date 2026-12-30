# Cambios raros entre filas

Mantenemos la notación de [cuadrática](cuadratica.md) y $p\le B\le2p$. Ahora se permiten desplazamientos enteros $c_i$ arbitrariamente grandes, con
$$
    m_i=Bi+f(i)+c_i,\qquad
    \#\{0\le i<p-1:c_{i+1}\ne c_i\}=o(p).
$$
Si en $E\subset[0,p)$ estas marcas son distintas y forman un conjunto Sidon, entonces
$$
                       |E|/p\le (2+B/p)/4+o(1). \tag{1}
$$
Los desplazamientos se entienden prolongados a todas las filas. No se exige que sean múltiplos de p. El orden de las distintas tiras en la recta es libre. En especial las meras permutaciones de $o(p)$ tiras por traslación, seguidas de borrados, no dan el coeficiente uno en longitud $(1+o(1))p^2$ con $B=p$.

Pasemos a una subsucesión con $B/p\to\beta<2$. Sea r el número de cambios y elijamos $H\to\infty$ con $H(r+1)=o(p)$ y $H=o(\sqrt p)$. Usamos todos los casos de la ecuación (2) de cuadrática para $1\le h\le H$.
$$
       y=x+h,\quad z=w-h-1,\qquad
       w=h+(hx+\eta)/(h+1),\qquad \eta=(a-b-B)/(2a).
$$
Eligiendo h y cualquiera de las cuatro filas u, las otras quedan determinadas de forma afín biyectiva en el cuerpo. Para todo h de ese rango, salvo $O((H+1)(r+1))=o(p)$ opciones, las dos parejas no cruzan el extremo del intervalo ni un cambio entre tiras. En esas opciones válidas $c_x=c_y$, $c_w=c_z$.

**Promedio de los grados.** En el cuerpo sea $T=f(y)-f(x)$. Si u es x o y, escribimos $V=f(w)$. Si es w o z, escribimos $V=f(x)$. Para cada una de las cuatro posiciones y cada rectángulo fijo R del toro unidad,
$$
 \frac1p\sum_u
 \left|\frac1H\#\{h:(T/p,V/p)\in R\}-|R|\right|\to0. \tag{2}
$$
Para verlo consideramos una frecuencia fija $(m,n)\ne(0,0)$. Si $n\ne0$, el coeficiente cuadrático de $mT+nV$ como función de u es $na(h/(h+1))^2$ para el primer par y su análogo con el cociente invertido para el segundo. Para h distintos son distintos en el cuerpo, pues $h(h'+1)+h'(h+1)<p$ para p grande, y el signo positivo de igualdad de cocientes obliga a $h=h'$. Si $n=0$, el coeficiente lineal es $2mah$ para el primero y $2ma(h+1)$ para el segundo, de nuevo distintos. Al tomar el cuadrado de la norma en $L^2(u)$ del promedio de los caracteres sobre h, la diagonal aporta $1/H$ y los términos cruzados en conjunto a lo sumo $1/\sqrt p$ por Gauss. Por aproximación trigonométrica superior e inferior del indicador del rectángulo se sigue (2).

Sea $l=1-\beta/2$ y $0<\epsilon<l/4$, $L=l-2\epsilon$. Exigimos
$$
   |T/p-\beta/2|<\epsilon,\qquad f(x)/p,\, f(w)/p\in(0,L).
$$
En enteros $f(y)=f(x)+T$ y $f(z)=f(w)+B-T$ para p grande, quedando ambos en $[Lp,p)$. En las opciones válidas esto fuerza $m_y+m_z=m_x+m_w$, colisión no trivial si se retienen las cuatro filas.

Por (2) en la posición x y la equidistribución cuadrática de $f(x)/p$, el número de pruebas válidas es $(2\epsilon L^2+o(1))pH$. Para cada posición de u, el rectángulo de (2) con $|T/p-\beta/2|<\epsilon$, $V/p\in(0,L)$ es necesario y tiene área $2\epsilon L$. Cada fila descartada solo puede intervenir como x y w o como y y z por la separación en altura. Por tanto todas ellas cubren en conjunto a lo sumo
$$
              4\epsilon L(p-|E|)H+o(pH)
$$
pruebas por (2). Se pierde al menos la fracción $L/2-o(1)$ y basta hacer tender $\epsilon$ a cero.

La restricción se mantiene aunque una traslación cambie el residuo cuadrático de toda una tira, mientras que [flujo](flujo.md) permite un cambio en cada fila pero preservando el residuo.
