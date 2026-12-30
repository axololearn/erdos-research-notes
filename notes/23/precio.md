# Coste marginal de excluir un vértice del corte prefijado

29 de diciembre de 2026. [Problema 23](frontera.md). Reutilizo los dos cortes y la cancelación de [parejas §§1 y 3](parejas.md).

## 1. División de las masas

Admito masas de vértice arbitrarias no negativas de suma uno. Las aristas tienen peso producto. Se anulan los vértices de masa cero y se calcula cada grado como la masa de la vecindad. Se reemplaza cada integral respecto del recuento uniforme por una integral respecto de las masas. En (2) de parejas cada $M_f-M_e$ va ponderado por el producto de los pesos de los extremos de $f$. El argumento de cancelación sigue siendo literal. Tomo como entrada una cota $\beta\le b$ para todo sistema de masas sobre un conjunto de vértices estrictamente menor, en la clase que se estudia.

En una raíz $e$ positiva, después de fijar $A,B$ con colores opuestos, sea $z_i\in[0,1]$ la proporción de la masa del punto $i\in C$ que se deja libre. Entonces
$$
\beta\le b u^2+\int_C\left((1-z_i)(h/2+x)+z_i(x+y)/2\right),\qquad u=\int_C z_i.
$$
En efecto, separar cada vértice en gemelos con esas dos masas. El subgrafo libre tiene soporte en C, estrictamente menor, y recibe un corte óptimo intercambiado al azar como en parejas. La masa fija de cada vértice escoge la clase con conflicto x. Un corte de gemelos se lleva a los vértices iniciales tomando un representante por vértice según sus proporciones, independientemente, con el mismo coste esperado.

Minimizar el lado derecho sobre el cubo, compacto, y tomar $t=u$ en un minimizador. El signo de cada derivada obliga a tomar $z_i=0$ si el primer término es más barato que el segundo más $2bt$, y $z_i=1$ si ocurre lo contrario, con libertad en el empate. Por tanto para **algún** $0\le t\le c$,
$$
\beta\le -bt^2+\int_C \min(h/2+x,(x+y)/2+2bt).                     \tag{1}
$$
El término negativo compensa que se han cobrado $2btu=2bt^2$.

## 2. Dos máximos locales

Fijar $K\ge2$. En esta sección únicamente dividir $x,y,h$ por $M$, y poner $a=4bt/M$. Al multiplicar (1) por $M$ y descontar el término de cancelación y $Kxy$ en las unidades originales, queda por acotar $M^2 R$ donde
$$
R=\min(h/2+x,(x+y+a)/2)-h(h+x+y-1/2)-Kxy .
$$
Se tiene
$$
R\le \min\left(\tfrac14,\max\left\{\frac{(1+a)^2}8,\frac14-\left(1-\frac1K\right)(1/2-a)_+^2\right\}\right).               \tag{2}
$$
En efecto, usar el primer corte y $y\ge x$ da $R\le Q-Q^2-(K-1)x^2$ con $Q=h+x$. Basta por ello tratar $0\le a<1/2$.

* Si $h\le a$, el mismo mayorante mejora al disminuir $x$ y aumentar $h$ en igual cantidad hasta $x=0$ o $h=a$. En la primera salida $h-h^2\le a-a^2\le(1+a)^2/8$. En la segunda el mayorante es
$$a-a^2+(1-2a)x-Kx^2\le1/4-(1-1/K)(1/2-a)^2.$$
* Si $h\ge a$, por afinidad en y antes del cambio de rama y monotonía después basta $y=h+x-a$ o $y=x$. En el cambio se obtiene
$$R=Q-2Q^2+aQ+x[(2-K)Q+(K-1)a].$$
Para Q fijo basta $x=Q-a$ (ya visto, $h=a$) o $x=0$, donde se obtiene la primera cuadrática de (2) completando el cuadrado.
* Para $h\ge a,y=x$ se obtiene $R=x+a/2-h^2-2hx+h/2-Kx^2$. Es estrictamente cóncava y tiende a menos infinito al crecer la norma. Su máximo libre ocurre en $x_0=1/[4(K-1)]$, $h_0=1/4-x_0$. Si $a>h_0$ el máximo restringido está en $h=a$ (también se puede maximizar primero en $x\in\mathbb R$). Si $a\le h_0$ el máximo libre vale $1/16+1/[16(K-1)]+a/2$, que no supera $(1+a)^2/8$ pues la diferencia es $(h_0-a)/4+a^2/8$.

## 3. Retorno a las aristas

En las unidades originales, (1) y (2) dan
$$
 M\beta\le M L(M)+\sum_{f\in E(G[C])}w_f(M_f-M)+K P_e,                \tag{3}
$$
donde $w_f$ es la masa producto, $P_e=\int_C xy$ y $L(M)=Mc/4$ siempre sirve. Cuando $M>2bc$ sirve además
$$
L(M)=\max\left\{\frac{Mc}8+\frac{b c^2 M}{4(M-2bc)},\quad
 \frac{Mc(M+16bc(K-1))}{4(KM+16bc(K-1))}\right\}.                  \tag{4}
$$
Para verlo maximizar en $t\ge0$ las expresiones $Mc(1+4bt/M)^2/8-bt^2$ y $Mc[1/4-(1-1/K)(1/2-4bt/M)_+^2]-bt^2$ por separado. En la segunda basta $4bt\le M/2$ pues después sólo decrece y el máximo de la cuadrática sin truncar se da en ese intervalo. Si $b=0$ las fórmulas se leen directamente.

## 4. Cotas racionales

Se puede usar $L(M)=w+\ell(1/2-M)$ en (3) en cada fila.

| $b$ | $K$ | $w$ | $\ell$ | corte de M | subdivisiones de (4) |
|---|---|---|---|---|---|
| $20/593$ | 4 | $20/593$ | 0 | $3/20$ | 64 y 4 |
| $1/18$ | 4 | $.0379$ | 0 | $9/50$ | 4 y 16 |
| $2/47$ | 3 | $.03433$ | $.021$ | $3/20$ | 32 y 32 |

El [verificador racional](../../experiments/23/precio.py) usa $Mc/4$ hasta el corte. A partir del corte $M>2bc$ y basta cada expresión de (4) por separado. Al quitar denominadores positivos las diferencias son cúbicas a lo sumo. Se divide el tramo superior en las cantidades indicadas de intervalos iguales. En cada uno se interpola en los tercios y en los extremos, expresando la cúbica en la base de Bernstein de grado tres, no negativa sobre el intervalo. Todos los coeficientes son positivos. En efecto, tras restar los sumandos de los extremos a 27 veces los valores en los tercios quedan las combinaciones de los coeficientes interiores con filas $(12,6)$ y $(6,12)$.

Al sumar (3) sobre aristas con pesos $w_e$, para $p>0$ se concluye
$$
 \beta\le w+\ell(1/2-2p)+5K P/H,
$$
pues $m\ge2p$ y $\ell\ge0$. Así se obtienen los siguientes resultados.

1. **Sin pentágonos, $\beta\le 20/593=1/29.65$**. Inducción en el tamaño del soporte dentro de la clase sin triángulos ni pentágonos y primera fila. Es trivial sin aristas y en otro caso $P=0$.
2. Con [la cota clásica](frontera.md) de $1/18$ basta $P\le .000105 H$ para alcanzar la meta $1/25$ en todo grafo sin triángulos.
3. Con las [cotas de Balogh, Clemen y Lidický](frontera.md), en la banda $.2486<p<.3197$ basta $P\le H(.04-.03433-.021(1/2-2p))/15$. Su umbral inferior usando $H\ge p^2$ es $1806162281/78125000000000>.0000231$. Por las colas de esa misma fuente, $P\le.0000231$ basta universalmente bajo esos resultados. No se ha revalidado su certificado.

Los resultados externos para todos los grafos finitos sin triángulos pasan a las ponderaciones de la inducción por ampliación racional y continuidad como en parejas.

## 5. Una sola cuadrática sin pentágonos

En la [lectura de grafos](../review-23-precio.md) se observó que al pasar $K\to\infty$ basta el primer término de (4) sin pentágonos. También hay una prueba directa. En las unidades originales $x=0$ y se tiene para $a=4bt$
$$
 \frac M2\min(h,y+a)-h(h+y-M/2)\le (M+a)^2/8.
$$
Si $2h\le M$, acotar el mínimo por h con peso $(M-2h)/2$ y por $y+a$ con peso h. La izquierda queda a lo sumo $h(M+a)-2h^2$. Si $2h\ge M$, usar $y+a$ y obtener a lo sumo $Ma/2\le(M+a)^2/8$. Usando siempre h se obtiene también $M^2/4$ como mayorante. Por tanto en (3) basta $L(M)=Mc/4$, y si $M>2bc$ sirve el primer término de (4).

La inducción funciona con **$b=200/5931=1/29.655$**. Hasta $M=3/20$ basta $Mc/4\le51/1600<b$. Por encima se tiene $M>2bc$ y la condición equivalente es
$$
D=8bM-16b^2 c-M^2 c\ge0.
$$
Restar de D el término $(M-3/20)(M-4563/10000)^2$. Queda una cuadrática de término principal $313/5000$, término lineal $-200988931630409/3517676100000000$ y término constante $917242750904227/70353522000000000$, de discriminante negativo. La cuenta está [verificada en Lean](lean.md).

Como muestra la [lectura](../review-23-precio.md), también se puede tomar
$$
 b_*=\max_{0\le z\le1}\frac{z(1-z)^2}{4(1+z^2)}.
$$
El máximo está en la única raíz de $z^3+z^2+3z-1$ en ese intervalo por derivación. En efecto, $b_*>51/1600$ al probar $z=3/10$ y $b_*\le1/27<3/80$ por maximizar $z(1-z)^2$. Sobre el tramo $M\ge3/20$ escoger $z$ con $c=2z/(1+z^2)$, posible por continuidad. Se verifica
$$D(1+z^2)=2(4b_*-z M)(M-4b_* z)\ge0,$$
pues $zM=z(1-z)^2/(1+z^2)\le4b_*$ y $4b_*z<3/20$. La constante optimiza esta relajación local, sin afirmar que sea la óptima del problema.

## 6. Umbral sin dependencia de resultados externos

Se puede garantizar
$$
 P\le H/9375 \quad\Longrightarrow\quad \beta\le1/25
$$
de manera autocontenida. En particular basta $P\le16/(625\cdot9375)$ pues para $p\le4/25$ ya sirve el corte aleatorio y en otro caso $H\ge p^2>16/625$.

Utilizo primero la estimación clásica por ciclos de cuatro, incluida para precisar la normalización. Sean $u,v$ dos vértices independientes con las masas dadas y $q(u,v)$ la masa de su vecindad común. Su media es H. Como se anula sobre aristas, Cauchy da $\mathbb E q(u,v)^2\ge H^2/(1-p)$. La misma esperanza es la probabilidad de que cuatro puntos independientes formen un paseo cerrado de longitud cuatro, permitiendo repeticiones. Si $p>0$, condicionando por la primera arista, es p veces la media de la masa de aristas entre las dos vecindades de sus extremos, independientes y disjuntas. Fijar las vecindades opuestas y colorear el resto al azar da
$$
 \beta\le p/4-\frac{p^3}{2(1-p)}<7/125.
$$
Para la última desigualdad, a $28/125-(1+28/125)p+p^2+2p^3$ restar $2p(p-63/200)^2$. Queda la cuadrática $2.26p^2-1.42245p+.224$ con discriminante negativo.

Así vale $b=7/125$ en el mismo argumento de §4. Para $K=9/2$, $w=47/1250$, $\ell=0$, corte $23/125$ y subdivisiones 4 y 128, la misma comprobación racional da $\beta\le47/1250+45P/(2H)$ si $p>0$. Es la cuarta fila del programa. Se deduce el umbral.

Alternativamente se puede prescindir del programa para esta fila. Para $M\le23/125$ es inmediato $Mc/4\le47/1250$. Para $M\ge23/125$ formar los dos residuos
$$
 (8w-Mc)(M-2bc)-2bc^2M,\qquad 4w(KM+u)-Mc(M+u),\quad u=16bc(K-1).
$$
Al primero restar $(M-23/125)(M-.432)^2$. Al segundo restar $(267/125)(1-M)(M-.351)^2$. Quedan cuadráticas de coeficiente principal positivo y discriminante negativo, como verifica [P23Rates](lean.md).
