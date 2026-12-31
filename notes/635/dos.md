# Dos primos grandes cerca de N

31 de diciembre UTC. [Antecedentes](frontera.md), [raíz](raiz.md). Mantenemos la notación de raíz, con $K=\log(2T^2)$ como en §4 de esa nota. En particular T, $\delta$ y la condición de reservas quedan sin cambio. Las palabras par e impar denotan enteros, salvo en la expresión pareja de puntos.

**Proposición.** En raíz §1 se puede suprimir la hipótesis 2. En efecto, para $t\ge2$ fijo y N suficientemente grande, basta la independencia de $S\cup R$ con las reservas de [ampliar](ampliar.md) y
$$
      y\ge N/4,\qquad w(y)\ge W=N^{1/2-\delta}\qquad (y\in S).
$$
Entonces con $L=\log N$, $B=12\delta L$, $V=\Gamma_N(S)\setminus Z$ e H exactamente como allí se tiene
$$
                      (L+B)(|S|-|V|)\le H+L/4 .                  \tag{1}
$$
De nuevo $H\le3L/4$ garantiza una inyección para $S\cup R$. No se ha eliminado el coste H de los terminales cuya parte impar es potencia de primo.

## 1. Dejar un margen al contar las marcas

Los §§2–4 de raíz se aplican sin la hipótesis 2. Usar el coeficiente
$$
        C(v)=2\log(w(v)/(T\sqrt N)),\quad
        G(v)=[C(v)-B]_+,\quad J(v)=[B-C(v)]_+
$$
y llamar $P(v)=G(v)-c(v)$ a la capacidad que queda de v. Usamos P con argumento para distinguirla de la raíz de N. Se tiene $P(v)\ge0$. En la suma limitada por $B|V|$ de raíz §4 las solicitudes de cada componente de puntos medios se pueden contabilizar por separado. Las marcas ordinarias de componentes distintas son disjuntas y las adicionales de (3) son distintas entre sí y de todas las ordinarias, siempre en el sentido de las marcas de puntos medios.

Si $\mathcal C$ es una de esas componentes, sean $n_{\mathcal C}$ el número de marcas ordinarias distintas y adicionales contadas allí, y
$$
          D_{\mathcal C}=B n_{\mathcal C}-\sum_{v\in\mathcal C} J(v).
$$
Las cotas explícitas de raíz §4 dan
$$
 \sum_{\mathcal C}[-D_{\mathcal C}]_+
 \le (42+36(K/\log2+1))\delta L+O_t(1)\le L/16
$$
para N grande, pues $\delta=1/(10000(1+\log(8T^2)))$. En esta cuenta se suman $2\delta L$ de los aislados y $40\delta L+36\delta L(K/\log 2+1)$ de las parejas. Los términos restantes están acotados para t fijo. Sin descartar las holguras positivas, queda en lugar de raíz (4)
$$
 (L+B)(|S|-|V|)\le L/16+\sum_d u(d)
       -\sum_{v\in S}P(v)-\sum_{\mathcal C}[D_{\mathcal C}]_+ .  \tag{2}
$$
Aquí se eligió por cada base prima con alguna potencia mala la mayor potencia mala $d=p^i$. Su coste $u(d)$ es la suma de $\log p$ por todos los niveles malos de esa base. Se sabe que
$$
   d\ge W,\qquad
   u(d)\le\min\{\log d,\ \log p+\log(d/W)\}.
$$
Los $d$ elegidos son coprimos dos a dos. Se denomina doble a un punto de S divisible por dos d elegidos. No hay tres por tamaño.

## 2. Reparto entre los divisores elegidos

Una capacidad $P(v)$ sólo se usará en los d elegidos que dividan a v. Para los d sin ningún doble usar raíz §5 hasta el primer párrafo de los puntos dobles, es decir, los argumentos para $b=1$ y para dos testigos no dobles. El coste que dejan ya está incluido en H. A partir de ahora todo d de interés divide algún doble y por tanto $W\le d\le N/W$.

Un doble v cumple
$$
         P(v)\ge (1-16\delta-.08)L-2\log T > .91L
$$
para N grande. Si uno de los dos divisores no es primo, basta P para cubrir los dos costes enteros. En efecto, el del compuesto es a lo sumo $(1/4+\delta/2+2\delta)L$ y el otro no supera $(1/2+\delta)L$. Retirar todos los grupos con tal posibilidad, usando una de estas capacidades para cada uno.

Quedan divisores primos p, con coste $\log p\le(.5+\delta)L$. Si hay dos o más dobles para p, pagar la mitad de su coste en dos de ellos. Si hay sólo uno y algún v no doble en $S_p$ con $P(v)\ge .12L$, tomar $.12L$ en v y el resto en ese doble. Tales v no tienen otro usuario. Llamar **rígido** a p si sólo tiene un doble y ningún v no doble de $S_p$ alcanza esa capacidad. Asignar su coste a su doble. En cada doble con a lo sumo un primo rígido el total no supera $(1+2\delta-.12)L<.91L$, incluido el caso en que uno de los grupos ya se pagó en otro sitio.

El único problema es un doble y de dos primos rígidos distintos p y q. Necesariamente
$$
           y=A p q,\qquad A\le N^{2\delta},                       \tag{3}
$$
con A par. **Aún no hemos probado que A sea una potencia de dos.** Éste será el primer punto de la clasificación.

## 3. Saturación por debajo de un doble

Sea v no doble en $S_p$ para p rígido. De $P(v)<.12L$ y $c(v)\le.08L$ se deduce $w(v)\le N^{.61}$ para N grande. Su potencia de dos es por tanto al menos $N^{.39}/4$. Si $w(v)=pb$ con b impar mayor que uno, la saturación por los pasos de p obliga a
$$
                       v'=v-pb\pm p\in S_p.                       \tag{4}
$$
En efecto el vecino inferior $v-pb$ pertenece a V, pues todas las reservas tienen menor factor de la forma $A_0-1$ y otro primo mayor que $N^{.97}$, y ningún primo así divide $v-pb=(D(v)-1)w(v)$ con $D(v)\le N/W$. Ese vecino es múltiplo de p y la condición de que p sea malo deja ocupados todos esos puestos por pasos de p.

Aquí $b\le N^{.11+\delta}$, de modo que la parte diádica de $v'$ es a lo sumo $b+1$, por (4) y la divisibilidad de v por una potencia de dos mayor. Dado que $v'\ge N/4$, su parte impar supera $N^{.61}$. Ha de ser el único doble y de p. En particular, todo v de $S_p$ inferior a y tiene la forma Fp con F potencia de dos. Lo mismo para q.

Descomponer ahora $A=Dc$ con D diádico y c impar. Los dos vecinos de y obtenidos por los pasos inferiores $pq$ y $cpq$ son múltiplos de p y q y están en V, por su factorización en tres factores pequeños. Para p la saturación impone dos potencias de dos de la forma
$$
               F=(A-1)q+\sigma,\qquad F_1=(A-c)q+\sigma_1,
                         \quad \sigma,\sigma_1\in\{-1,1\}.
$$
Los usuarios $Fp,F_1p$ son inferiores a y porque ambos pasos son mayores que p. La combinación $(A-c)F-(A-1)F_1$ tiene módulo a lo sumo $2A$ y es múltiplo de $\min(F,F_1)>2A$. Su anulación exige $c=1$. Aplicando también q quedan
$$
      A=2^a,\qquad F=(A-1)q+\sigma,\qquad E=(A-1)p+\eta,          \tag{5}
$$
donde $Fp,Eq$ son dos puntos distintos de S y E y F son potencias de dos.

## 4. Restricción en A y localización en el borde

En (5) se tiene necesariamente **$A=2$ o $4$**. Si $a\ge3$, entonces $2^j\equiv\pm1\bmod(2^a-1)$ requiere el signo positivo y $a\mid j$, como se ve reduciendo el exponente módulo a. Así p y q tendrían la forma
$$
                   \frac{A^r-1}{A-1}
$$
con exponentes distintos r, cada uno primo por factorización. Pero todo primo h que divida a a ha de ser r. En efecto, poner $u=2^{a/h}$. Si $h\ne r$, entonces $1+u+\cdots+u^{r-1}$ divide a $1+u^h+\cdots+u^{(r-1)h}$ porque los exponentes se permutan módulo r y $u^r\equiv1$ módulo el primer número. Es un divisor propio mayor que uno. Así no puede haber dos exponentes distintos.

Se cumple $N-y<pq$. Si no, el vecino superior $y+pq$ tampoco es reserva y la saturación de p da un v de $S_p$ de la forma
$$
                        v/p=(A+1)q+\sigma',\qquad \sigma'=\pm1.
$$
Ahora $v>y$, así que v no es doble. Su potencia de dos es al menos $N^{.39}/4$. Al eliminar q con F de (5), el número $(A+1)\sigma-(A-1)\sigma'$ sería divisible por una potencia de dos que excede a su módulo, pero es distinto de cero.

Para un control más preciso considerar el último múltiplo x de p que por ser p malo pertenece a S. Si $x\ne y$, es un v no doble como al comienzo de §3. Si su parte impar es mayor que p, (4) ha de dar y, de donde $N-y\le N^{.61}+2p$. Si x tiene la forma $F'p$ con $F'$ diádico, entonces
$$
         F<F',\qquad F'<(A+1)q,\qquad
                           1<F'/F<4 .
$$
Luego $F'=2F$. Para $A=4$ esto supera $(A+1)q$ y para $A=2$ implica que x e y difieren en $2p$, que divide a ambos, contra independencia. Incluido el caso $x=y$, obtenemos
$$
                         N-y<N^{.62},\qquad c(y)=0 .              \tag{6}
$$
La segunda conclusión usa el soporte de c en raíz §2.

## 5. Una holgura cerca del vecino común

Los puntos $Fp,Eq$ de (5) son medios pues $p,q\le N/W$. Comparten la marca $(A-1)pq$. Su componente $\mathcal C$ de raíz §3 se encuentra a distancia $O(N^{1/2+7\delta})$ de esa marca porque hay a lo sumo cuatro vértices y cada paso cuesta a lo sumo esa magnitud. Como $A\le4$, todos son interiores y tienen dos marcas.

Una componente de dos tiene tres marcas, y proporciona
$$
     D_{\mathcal C}=B+C(Fp)+C(Eq)
      = B+2\log(pq/(T^2 N))\ge B-2\log(8T^2)
$$
por (6). Una de tres tiene cuatro marcas ordinarias más una adicional según raíz §3. Una de cuatro tiene las cuatro ordinarias más dos adicionales. En ambos casos
$$
         D_{\mathcal C}\ge2B-4(2\delta L+2\log T)\ge B
$$
para N suficientemente grande. Por tanto en todos los casos hay una holgura al menos $B-2\log(8T^2)$.

Dos dobles distintos de la clase pendiente no pueden requerir la misma componente. En efecto sus primos son disjuntos por rigidez, de modo que se necesitarían cuatro vértices con parte impar prima. En una componente de cuatro aparecen las dos partes impares $(D'-1)m,(D'+1)m$ de raíz (2), con $D'$ diádico grande. Una es múltiplo de tres mayor que tres, lo que lo impide. Puede usarse pues esta holgura una vez por cada y. No hay duplicación con $P(v)$, porque la holgura se refiere exclusivamente a la capacidad adicional de marcas en (2).

## 6. Lo que queda por pagar

Por (6) la diferencia entre el coste $\log(pq)$ de ambos grupos y la capacidad $P(y)$ es
$$
                 B+\log(T^2N/(pq))\le B+\log(8T^2).
$$
Al aplicar §5 quedan a lo sumo $3\log(8T^2)$ por y. Para cada A, todos los valores posibles de $EF$ en (5) son potencias de dos a distancia $O(N^{.62})$ del mismo número $(A-1)^2 N/A$ por (6), de modo que hay a lo sumo uno. Se tienen a lo sumo $2\delta L/\log2+4$ opciones para F pues $W\le q\le N/W$. F determina E y quedan las dos elecciones de cada signo. El número de dobles pendientes no supera
$$
                    8(2\delta L/\log2+4).
$$
El coste restante es menor que $L/16$ para N grande por elección de $\delta$. En (2), incluyendo el término $L/16$ ya descontado, se obtiene incluso $H+L/8$ como cota. Así queda margen en (1). Las hipótesis sobre S pasan a cada subconjunto dejando R intacto, y H no aumenta. Como en raíz, la desigualdad estricta para el déficit entero da la inyección por Hall si $H\le3L/4$.

El argumento elimina una restricción del régimen de raíz. Para deducir el máximo completo haría falta tratar los terminales de parte impar potencia de primo, los pares bajos, y las partes impares menores que W.
