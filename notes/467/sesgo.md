# Un sesgo de un signo en los primos medianos

30 de diciembre UTC. Continuación del [equilibrio hasta el tercio](tercio.md) con los mismos [antecedentes](frontera.md), en particular la comparación por criba de dimensión media de [Cinna Davis](https://itsdavis.com/solved-conjectures/results/erdos-467-two-prime-covers/balanced-partitions/). Las clases de congruencia pueden ser arbitrarias en **todos** los primos.

## 1. Una obstrucción para repartos que cambian con X

Fijar $1/4\le a<1/3$. Usar las notaciones de [tercio §1](tercio.md) sustituyendo **sólo en el enunciado de sus hipótesis y la normalización** r por a. Es decir, pedir equilibrio para $0<u<v\le a$, definir $w_C=\sqrt a\, V_C(X^a)$ y pedir la condición de colas (2) con ese peso. Esta última sólo restringe la parte inicial si se adopta su condición suficiente.

Suponer también que
$$
 \liminf_X \left(\sum_{X^u<p\le X^v,\ p\in R} \frac1p
       -\frac12\log(v/u)\right)\ge0\qquad(a\le u<v\le1-2a).
                                                                    \tag{1}
$$

**Resultado.** Si las dos coberturas son completas, o $\mathcal E=\sum_C E_C/(Xw_C)\to0$, el equilibrio se extiende hasta $1/3$. Por tanto se obtienen también las restricciones del [primer resultado](tercio.md), incluida su (4). De forma cuantitativa, si el sesgo en (1) tiene límite inferior estrictamente positivo para algún $[u,v]\subset[a,1/3]$, entonces $\liminf\mathcal E>0$, sin restricción sobre el reparto después de $1-2a$.

Por ejemplo, si las clases de colores hasta $X^{1/4}$ se reparten alternando los colores de los primos consecutivos, y el tramo $(X^{1/4},X^{1/3}]$ es enteramente rojo y el tramo siguiente hasta $\sqrt X$ alternado, hay $\gg X/\sqrt{\log X}$ fallos cualquiera que sea el reparto por encima de la raíz y sean cuales sean las clases elegidas. La alternancia sólo fija la proporción, no es una hipótesis general del resultado.

## 2. Expansión con tres primos

Pasar a una subsucesión donde en $[a,1]$ las sumas de pesos $1/p$ en la variable $t_p=(\log p)/\log X$ converjan débilmente en cada color. Las medidas están dominadas en el límite por $dt/t$ por Mertens y suman esa medida, por lo que existen las densidades
$$
 d\mu_R=(1/2+f(t))\,dt/t,\qquad d\mu_B=(1/2-f(t))\,dt/t,\qquad |f|\le1/2.
$$
La condición (1) exige $f\ge0$ casi en todas partes de $[a,1-2a]$. El cálculo de esta sección no usará su signo. Poner $s=1-t$, $v=1-t-r$ y definir
$$
 \mathcal P=\{a<r<t,\quad t+2r<1\}.
$$

Para cada color formar
$$
 J_C=b\int_{\mathcal P}
 \left(
 \int_a^{v}\frac{dw}{2w\sqrt{v-w}}
 -\int_a^r\frac{d\mu_C(w)}{\sqrt{v-w}}
 \right)d\mu_C(r)d\mu_C(t).
$$
Afirmo que
$$
 \liminf_X\mathcal E\ge 2L(1/a)
       -\int_a^1\frac{U((1-t)/a)}{t\sqrt{1-t}}dt+J_R+J_B.             \tag{2}
$$
La función L es la de [tercio §2](tercio.md), distinta de un logaritmo. Usar (5) de aquella nota con el nuevo corte a, prolongando los colores arbitrarios de abajo por una alternancia a partir de $X^a$. El argumento allí no requiere que el corte esté a distancia menor que $1/100$ de un tercio.

En efecto, en cada color hay al menos $(L(1/a)-o(1))X w_C$ supervivientes iniciales, y la suma de impactos de primos mayores que $X^a$ sobre ellos, normalizada y sumada entre colores, queda acotada superiormente por la integral en (2) más $o(1)$, por [tercio (6)](tercio.md) y la condición de colas. Sin embargo, cada nuevo impacto **salvo el primero** en cada superviviente cuesta una unidad menos de reparación. En una posición con al menos dos impactos, si el primero es q, contar una unidad por cada primo p posterior. Retener sólo pares con $r=t_q$, $t=t_p$ en $\mathcal P$ y $t+2r\le1-\eta$ con $\eta>0$ fijo. Es lícito exigir que q sea el primero, sin ninguna restricción sobre los demás impactos entre q y p.

Para cada pareja de primos del mismo color, la intersección de las dos clases tiene longitud $X/(pq)+O(1)$ en el índice de progresión y exponente v. Aplicar (5) allí, sustrayendo luego una cota superior por cada primo l del mismo color con $X^a<l<q$. Cada terna se trata por la misma criba al corte a, con exponente $v-t_l\ge\eta$. Todos los primos de la criba son coprimos con los pasos de progresión. Como $v\le1-2a\le2a$, en la terna $U((v-t_l)/a)=b$ y en el par
$$
             L(v/a)/\sqrt v=b\int_a^v\frac{dw}{2w\sqrt{v-w}} .
$$
Así la cota inferior de unidades ahorradas por cada pareja, dividida por $X w_C$, es
$$
 \frac b{pq}\left(
        \int_a^v \frac{dw}{2w\sqrt{v-w}}
         -\sum_{X^a<l<q,\ l\in C}\frac{1}{l\sqrt{v-t_l}}+o(1)
      \right).
$$
Se puede conservar esta expresión incluso si sale negativa. Los errores son uniformes para $\eta$ fijo y las masas recíprocas en la banda son acotadas. Las integrales límite son las de las medidas producto, pues sus fronteras están contenidas en hiperplanos de medida nula. Para retirar $\eta$, ambos términos son absolutamente integrables por acotación de las densidades y por $\int_a^v dw/\sqrt{v-w}\le2$. Se obtiene (2).

## 3. Cancelación en el término equilibrado

Cuando $f=0$, el lado derecho de (2) es cero. En efecto
$$
  2L(1/a)=\int_a^1\frac{U((1-t)/t)}{t\sqrt{1-t}}dt.
$$
Restando, la diferencia de las dos integrales que intervienen procede de
$$
  \frac{U(s/a)-U(s/t)}{\sqrt s}
  =\int_{a<r<\min(t,s/2)}
         \frac{L((s-r)/r)}{2r\sqrt{s-r}}\,dr.
$$
Esta es la ecuación de U mediante el cambio de variable $u=s/r$, recordando que U es constante hasta dos. El numerador de la integral dividido por $\sqrt{s-r}$ es $b\int_r^v dw/(2w\sqrt{v-w})$ porque $v\le2a$. Con dos medidas iguales $dt/(2t)$ esto es precisamente lo que aportan $J_R+J_B$ tras integrar en t.

Pasemos al caso general. La parte adicional de $J_R+J_B$, dividida por b, es
$$
  \int_{\mathcal P,\ a<w<v}
   \left[f(t)f(r)-\mathbf1_{w<r}
    \{f(t)f(r)+f(t)f(w)+f(r)f(w)\}\right]
       \frac{dt\,dr\,dw}{t r w\sqrt{1-t-r-w}}.
$$
Esto se ve multiplicando los tres factores de densidad y sumando en ambos colores, lo que elimina las partes lineal y cúbica.

Ordenar las variables como $x<y<z$ con $a<x$ y $x+y+z<1$. Para $w>r$ hay dos órdenes posibles, $(r,t,w)=(x,y,z),(x,z,y)$. La condición $t+2r<1$ es automática y la contribución conjunta es $f(x)(f(y)+f(z))$. Para $w<r$ sólo queda $(w,r,t)=(x,y,z)$, con contribución opuesta, que se incluye **sólo si** $z+2y<1$. El denominador es simétrico. Así
$$
  \liminf_X\mathcal E\ge b
   \int_{\substack{a<x<y<z,\ x+y+z<1\\z+2y>1}}
   \frac{f(x)(f(y)+f(z))}{xyz\sqrt{1-x-y-z}}\,dx\,dy\,dz.           \tag{3}
$$
La estimación vale en cada subsucesión con los límites de §2 sin exigir aún (1).

## 4. Uso del signo

Las tres variables en (3) son menores que $1-2a$, de modo que (1) hace el integrando no negativo. Si $f$ es positivo en una parte de medida positiva de $(a,1/3)$, tomar $x<y$ en ella. Todo z en $1-2y<z<1-x-y$ pertenece al dominio pues $1-2y>y$. Se obtiene un valor estrictamente positivo en (3). Si $\mathcal E\to0$, todo límite débil tiene $f=0$ casi en todas partes de $(a,1/3)$. Esto implica equilibrio hasta el tercio en la sucesión original. Así $w_C$ sólo cambia por un factor $1+o(1)$ al sustituir a por $1/3$. Para el resultado cuantitativo del §1, tomar una subsucesión que realice el límite inferior de $\mathcal E$ y luego límites débiles da la positividad requerida.

## 5. Una cota según el exceso armónico

Bajo (1), escribir
$$
 B_X=\sum_{X^a<p\le X^{1/3},\ p\in R}\frac1p
                       -\frac12\log(1/(3a)).
$$
Entonces
$$
                \mathcal E\ge \frac{2b}3\max(B_X,0)^{5/2}-o(1).       \tag{4}
$$
Para verlo tomar límites débiles como antes, $g(x)=f(x)/x$ en $[a,1/3]$ y $B=\int g$. El límite de $B_X$ es B y $0\le g\le2$. Para $a<x<y<1/3$, integrar sólo el término $f(x)f(y)$ de (3) en $1-2y<z<1-x-y$ da, al usar $z\le1/2$,
$$
         \liminf_X\mathcal E\ge4b\int_{a<x<y<1/3}
                              g(x)g(y)\sqrt{y-x}\,dx\,dy .
$$
La masa de pares ordenados con $|x-y|\le t^2$ es a lo sumo $4Bt^2$ por la cota de g. Por simetría la masa con $y-x>t^2$ es al menos $B^2/2-2Bt^2$. Integrar esta última cota en $0<t<\sqrt B/2$ da $B^{5/2}/6$ como cota inferior de la integral. Esto prueba (4) en toda subsucesión con los límites pedidos y, por extracción, en la original.

Además la constante $2b/3$ de (4) se puede reemplazar por $16b/(15\sqrt2)$ como observa la [segunda revisión](../review-467-unica.md). Para $B>0$, el inverso generalizado Q de la distribución de masa g transforma la medida de Lebesgue de $(0,B)$ en $g(x)dx$. Por la densidad acotada, $Q(t)-Q(s)\ge(t-s)/2$ para $0<s<t<B$. La última integral sin el factor $4b$ es entonces al menos $\int_{0<s<t<B}\sqrt{(t-s)/2}\,ds\,dt=4 B^{5/2}/(15\sqrt2)$.
