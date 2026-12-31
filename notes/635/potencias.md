# Eliminación de las potencias de exponente mayor que uno

31 de diciembre UTC. [Antecedentes](frontera.md), [raíz](raiz.md) y [dos](dos.md).

**Proposición.** Con las mismas hipótesis que en dos y para $N$ suficientemente grande según $t$, podemos sustituir $H+L/4$ de dos (1) por
$$
   H_1+0.98L,\qquad
   H_1=\sum_{\substack{v\in S,\ N-v<w(v)\\ w(v)\ {\rm primo}}}
                                      [\log w(v)-G(v)]_+ .        \tag{1}
$$
Así hay inyección por vecinos para $S\cup R$ si en S no hay terminales de parte impar prima, o incluso si $H_1\le .02L$. Las reservas en R de coeficiente diádico a lo sumo $N^{.01}$ pueden ser arbitrarias, sujetas a la independencia. Aún se exige $v\ge N/4$ y $w(v)\ge W$ en S.

## 1. Recursos

Partimos de dos (2) con su notación. Guardamos además dos tipos de términos favorables en el lado derecho, que se pueden restar.

* Por cada potencia de primo $r=p^i$ en $[N^{.23},N^{.45}]$, el excedente $(|V_r|-2|S_r|)\log p$. Es no negativo porque $r<W$. Ninguno de estos excedentes se usa en raíz §2, pues los módulos afectados por las reservas son a lo sumo $N^{.01}$ y las cuentas de b en [ampliar §1](ampliar.md) cobran sólo con $b\ge N^{.48}$.
* Por cada marca de V que no figura entre las ordinarias **de puntos medios** ni entre las adicionales de raíz (3), la capacidad B. Esto es independiente del excedente anterior, como muestra la cuenta separada de $A(V)$ y $B|V|$ en raíz §§2–4.

Aparte de estos dos recursos y de las capacidades $P(v)$ y holguras ya contabilizadas, reservamos $L/8$ para las dos faltas globales de dos §§1 y 6. Se mantiene la elección de la mayor potencia mala d de cada base, con el mismo coste $u(d)$ y la misma definición de doble. Para ciertos d sin dobles se harán transferencias a otros v. Se pagará por adelantado el coste íntegro de cualquier otro grupo que pudiera necesitar la capacidad de v. **Esta convención no exige modificar el argumento de dos.** Un receptor v no será doble. Para las bases cuyo coste haya sido anticipado, se puede ejecutar el reparto de dos en el papel y luego omitir todos sus pagos y sus solicitudes de holgura. Como allí cada $P(v)$ sólo se usa en los grupos con $d\mid v$, ninguna cantidad conservada se solapa con la nueva asignación.

Para $d=p^j$ sin dobles, último múltiplo $y=Abd$, A diádico y b impar, la prueba de dos basta salvo si $b=1$. Si además $j=1$ se puede cargar el resto a (1), pues $c(y)=0$ como en raíz §5. Consideremos pues
$$
 y=A p^j,\quad N-y<p^j,\quad j\ge2,\qquad
 R_y=[u(d)-P(y)]_+,\quad
 \alpha=\log p/L,\quad \theta=j\alpha.
$$
Sólo nos interesan los $R_y>0$. Se supone $2\log T\le\delta L$. Cuando $c(y)>0$ se tiene $\theta>.98$, de modo que $j\ge3$ da $u(d)/L\le1/3+1/2+\delta$ y $P(y)/L\ge.96-13\delta-.08$, suficiente. Con $j=2$ y un solo nivel malo basta igualmente. Cuando $c(y)=0$,
$$
 \frac{R_y}L
 \le \alpha+\theta-1/2+\delta-[2\theta-1-13\delta]_+
 \le\min\{\alpha+8\delta,\ \alpha+1/2+14\delta-\theta\}.          \tag{2}
$$
La primera cota usa $u(d)\le\log p+\log(d/W)$ y la segunda maximiza en el punto de cambio de la parte positiva o usa su argumento. En particular $\theta<j(1/2+14\delta)/(j-1)$.

## 2. Exponentes desde cuatro

Sea $j\ge4$, con lo cual $\theta<.668$ y $\alpha<.167$. Tomar $i=\lfloor 2j/3\rfloor$ y $r=p^i$. Tenemos $N^{.249}\le r\le N^{.446}$ y
$$
                     R_y\le (j-i-1)\log p.                       \tag{3}
$$
En efecto para $4\le j\le6$ vale $i=j-2$. Si $p^{j-1}<W$ hay un solo nivel malo y en otro caso $\theta\ge 6(1/2-\delta)/5$, por lo que (2) basta. Para $j\ge7$ se tiene $(j-i-2)\alpha\ge .05$ usando $\theta\ge1/2-\delta$ y $(\lceil j/3\rceil-2)/j\ge 1/9$.

Los $j-i$ vecinos $y-p^k$, $i<k\le j$, son distintos y pertenecen a $V_r$ por tamaño de r. Si ninguno aparece entre los vecinos ordinarios de paso r, hay al menos $2|S_r|-1+j-i$ puntos en $V_r$. Pagamos (3) con el excedente de esa cuenta, utilizado una sola vez por base. En otro caso escogemos un receptor
$$
             v=y-p^k\pm p^i\in S,\qquad p^i\Vert v.               \tag{4}
$$
Tenemos $v<y$, $N-v<2N^{.668}$ y $c(v)=0$. Su parte diádica cumple
$$
                      D(v)\le 2j(p+1).                           \tag{5}
$$
En efecto la de $p^{k-i}\pm1$ satisface esa cota. Para exponente impar basta factorizar por $p\pm1$. Para exponente par, el signo más da parte diádica dos, y con el menos se factoriza repetidamente la diferencia de cuadrados. Uno de $p-1,p+1$ tiene parte diádica dos y los factores de suma de uno con una potencia par también. Así la parte diádica de la diferencia es a lo sumo $(p+1)2^{\nu_2(k-i)}$. La cota (5) es menor que $A=y/p^j$ al crecer N porque $j\le L/\log3$. Transferimos $R_y$ a v, con el detalle contable en §4.

Hay a lo sumo cuatro casos activos con $j=4$. Para fijar la clase de $\log_2 A$ módulo cuatro, las raíces cuartas de y están en una retícula de paso al menos uno. Como $N-y<N^{.668}$ todas están en un intervalo de longitud $o(1)$. Un mismo y determina p.

## 3. Dos niveles malos para cuadrados o cubos

Aquí $j=2,3$ y hay dos niveles malos. Son precisamente $d=p^j$ y $r=p^{j-1}$, ya que en el caso cúbico $p<W$. Tenemos $r\ge W$, $r<N^{.51}$ y
$$
             R_y/L\le 1-2(j-1)\alpha+13\delta+c(y)/L
                   \le 15\delta+c(y)/L <.09.                    \tag{6}
$$
Para la cota superior de r, el caso cuadrático es inmediato y el cúbico se sigue de (2), pues en este último $c(y)=0$. Si hay $v\in S_r$ distinto de y con $P(v)\ge.1L$, transferirle $R_y$. En lo que sigue suponer que no hay tal punto.

Todo $x=Ebr\in S_r$ distinto de y, con E diádico y b impar, tiene $w(x)\le N^{.60}$ y $E\ge N^{.39}$, ya que $G(x)<.18L$. Si $b>1$, la marca inferior $x-br$ pertenece a $V_r$. La saturación de r obliga a tener otro punto $x'=x-br+\tau r$ en $S_r$ con $\tau=\pm1$. Como $b\le N^{.101}$, su parte diádica es a lo sumo $b+1$, luego $x'=y$. En particular, todo punto de $S_r$ por debajo de y tiene parte impar r. Aplicando la saturación a $y-p^j$ se obtiene así un punto $Fr$ con
$$
                         F=(A-1)p+\sigma,\quad \sigma=\pm1,
$$
con F diádico al menos $N^{.39}$.

De hecho y es el último múltiplo de r. Si hubiese $x=Ebr\in S_r$ mayor que y con $b>1$, tendríamos $(E-1)b+\tau=Ap$, y entonces
$$
             (A-1)Eb-AF=(A-1)(b-\tau)-A\sigma .
$$
El lado izquierdo es múltiplo de $\min(E,F)$, y el derecho es menor en valor absoluto porque $A\le N^{.251}$ por $r\ge W$. La igualdad a cero es imposible, pues $(A-1)b$ sería una potencia de dos y $b>1$ es impar. Si $b=1$ entonces $F<E<(A+1)p$, usando $N-y<p^j$. Para $A\ge4$ esto contradice $E\ge2F$. Para $A=2$ sólo cabe $E=2F$ y la diferencia con y sería $2r$, que divide a y y contradice independencia. Como r es malo, su último múltiplo está en $S_r$, lo que demuestra la afirmación.

Por tanto $N-y<r\le N^{(j-1)/j}$ y $c(y)=0$. Las raíces de orden j de estos y están en un intervalo de longitud menor que uno para N grande, por la fórmula de la diferencia de potencias. Hay a lo sumo j de ellos usando $\log_2 A$ módulo j como en §2. El coste que queda en (6) para ambos exponentes suma a lo sumo $75\delta L$.

## 4. Compatibilidad de las transferencias

Un receptor no es ninguno de los puntos y de §1 con parte impar potencia pura seleccionada. En efecto (4) tiene exponente exacto i menor que j y en §3 se excluyó al propio y. Para otra base lo impide la divisibilidad. Así no se consume ninguna capacidad ya descontada al definir $R_y$.

Primero supongamos que v sólo recibe de §3. Si hay una sola transferencia y ningún d elegido de otra base lo divide, basta $P(v)\ge.1L$. En otro caso hay dos divisores coprimos de v al menos W, uno de ellos r de §3. Sólo puede haber dos bases de ese tamaño. Así $P(v)\ge.91L$. Cada transferencia cuesta menos de $.09L$ y cualquier d de una base ajena a las transferencias tiene $\log d\le(.5+\delta)L$. Se cubre todo, incluyendo el pago íntegro de esa base ajena, si existe. En particular v no puede ser doble, pues $p^j$ de §3 es al menos $W^{3/2}$ y $W^{5/2}>N$.

Ahora supongamos que v recibe de §2, con índices $h$ para las diferentes bases y notación $i_h,j_h,p_h,\alpha_h$. Puede haber además a lo sumo una base ajena a éstas con una potencia divisora de tamaño al menos W, pues $W^2N^{.249}>N$. Dejamos como $d'$ el r de cualquier transferencia de §3 a este v, en su defecto el d seleccionado de cualquier otra base que divida a v, y en su defecto uno. En el primer caso no hay además que pagar la base asociada a r, ya tratada en §3. En el segundo anticipamos todo su coste. Las cargas adicionales a las de §2 son por tanto a lo sumo $\log d'$. De nuevo v no es doble. Por coprimalidad y (5),
$$
 \begin{aligned}
 P(v)&\ge \log w(v)-\log D(v)-B-O_t(1)\\
     &\ge \log d'+L\left(\sum_h i_h\alpha_h-\min_h\alpha_h\right)
                            -B-O_t(\log L).
 \end{aligned}
$$
En la primera línea se usa $v\ge N/4$ y $c(v)=0$. Hay a lo sumo cuatro h. Por (2), si algún $j_h\ge5$ sobra margen, ya que $(i_h-2)\alpha_h\ge .07$ y $44\delta<.07$. Si todos tienen $j_h=4$, (3) da coste a lo sumo $\alpha_h L$ por cada uno y queda en total a lo sumo $B+O_t(\log L)\le14\delta L$ por receptor. Como hay a lo sumo cuatro de estos exponentes cuatro, las transferencias dejan en conjunto a lo sumo $56\delta L$.

Si un coste de otro grupo se anticipó más de una vez, basta conservar uno de los pagos. En particular se puede ejecutar simultáneamente este reparto para todos los receptores.

## 5. Un solo nivel malo para cubos

De $u(d)=\log p$ resulta
$$
            R_y/L\le\min\{\alpha,1+13\delta-5\alpha\}
                        \le (1+13\delta)/6 .
$$
Así $\theta<.601$ y, como antes por raíces cúbicas, hay a lo sumo tres casos. Si hay tres, sus exponentes $a_i=\log_2 A_i$ representan las tres clases módulo tres. Alguno de los tres primos es al menos $N^{.2-\delta}$. En caso contrario,
$$
            (y_1 y_2/y_3^2)^{1/3}
                   =2^{(a_1+a_2-2a_3)/3}p_1p_2/p_3^2
$$
es un racional distinto de uno, porque los primos son distintos, y dista de uno al menos $1/(2\max(p_3^2,p_1p_2))>N^{-.4+2\delta}/2$. En efecto, si la potencia de dos queda en el denominador, éste es a lo sumo $2p_1p_2$ por ser el racional mayor que $1/2$ para N grande. En otro caso basta el denominador $p_3^2$. Por otro lado cada $N-y_i<N^{.6-3\delta}$, contradicción para N grande. El caso de primo grande cuesta a lo sumo $18\delta L$. En total estos cubos cuestan a lo sumo $(1/3+23\delta)L$.

## 6. Un solo nivel malo para cuadrados

Ahora
$$
               R_y/L\le\min\{\alpha,1+13\delta-3\alpha\}
                           \le (1+13\delta)/4 .
$$
En particular $\theta<.668$. Si $p^3<N/4$ hay a lo sumo dos casos. En efecto con $Q=(N/4)^{1/3}$ todos los y correspondientes están en $(N-Q^2,N]$ y $A>N/(2Q^2)$. En cada clase de $\log_2 A$ módulo dos las raíces cuadradas de y son múltiplos enteros del menor $\sqrt A$ de la clase, mientras que el intervalo de raíces tiene longitud a lo sumo $Q^2/\sqrt N<\sqrt N/(\sqrt 2 Q)$. El coste agregado es a lo sumo $(.5+8\delta)L$. Por el mismo razonamiento, con $Q=(T^2 N)^{1/3}$, hay $O_t(1)$ casos con $p^3<T^2 N$.

Para $p^3\ge N/4$ se cumple
$$
                 R_y\le[B+\log(T^2 N/p^3)]_+ .                   \tag{7}
$$
La marca $z=y-p^2=(A-1)p^2$ está en V y es distinta para cada terminal, por los intervalos disjuntos de [reservas](reservas.md) y porque z y A determinan p. Vamos a emplear la capacidad B de z.

No puede coincidir con la marca adicional de raíz (3), que haría
$$
                     r z=(rF-1)(D+\epsilon)m .
$$
En esta fórmula r es el de raíz (3). Como $p>m$ y ambos factores grandes son menores que $p^2$, p dividiría a ambos, contra la cota $1+rN^{9\delta}$ para su mcd en raíz §3.

Si z coincide con una marca de un punto medio, escribir $A=2^a$, $D=2^f$ para los coeficientes diádicos del terminal y del punto medio, respectivamente. Se tiene $D+\epsilon\mid (A-1)p^2$, $p^2>D+\epsilon$ y $D+\epsilon>A-1$. Luego con $h=\gcd(a,f)$,
$$
       N^{.165}<\frac{D+\epsilon}{p}
          =\gcd(2^a-1,2^f+\epsilon)\le2^h+1 .                   \tag{8}
$$
En efecto el cociente de $D+\epsilon$ por el mcd es un divisor de $p^2$ estrictamente entre uno y $p^2$. La cota superior se obtiene escribiendo h como combinación entera de a y f, pues dos es invertible módulo el mcd. Para la inferior usar $D\ge N^{1/2-8\delta}$ y $\alpha<(1+13\delta)/3$.

Por $N^{.331}<A<N^{.334}$ y $N^{.499}<D<N^{.501}$ resulta $a/h\le2$, $f/h\le3$ y $1<f/a<2$. La única opción es $a=2h,\ f=3h$. Con $x=2^h$, el mcd es exactamente $x+\epsilon$, pues $x^3+\epsilon\equiv x+\epsilon\bmod(x^2-1)$. De (8) se deduce $p=x^2-\epsilon x+1$ y $N\sim y\sim A^3$. Hay a lo sumo un A posible para N grande y dos signos. Estos casos dejan a lo sumo $2B+O_t(1)$ por (7).

En los restantes casos usamos B de z, y por (7) sólo queda algo si $p^3<T^2 N$. La cantidad restante es a lo sumo $\log(4T^2)$ por caso y por lo tanto $O_t(1)$ en conjunto.

## 7. Conclusión

Las faltas de dos, §§3 y 4 y los casos de §§5 y 6 dejan, además de $H_1$, a lo sumo
$$
       (1/8+1/3+1/2+(75+56+23+8+24)\delta)L+O_t(1)<0.98L.
$$
Esto prueba (1) en la forma anunciada. Para Hall se aplica el argumento a cualquier subconjunto de S manteniendo fijas las reservas, pues $H_1$ no aumenta. No se recurre a hipótesis de distribución de los primos.

## Comprobaciones

El [módulo de Lean](../../lean/Erdos/P635Powers.lean) verifica ocho lemas. Son la obtención del cociente p y de la razón de exponentes de (8), las divisibilidades y factorizaciones en x, la eliminación de la parte impar del coeficiente en dos §3, la identidad del último múltiplo y la suma racional final. No formaliza las estimaciones asintóticas ni toda la asignación. Para [los ensayos](../../experiments/635/powers.py) ejecutar desde la raíz `python3 experiments/635/powers.py` y contrastar con [la salida](../../experiments/635/powers.txt). Verifican casos finitos de las restricciones de (4), (5), (8) y la factorización de sumas geométricas en dos §4.
