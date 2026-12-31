# Aciertos después de omitir los factores intermedios

31 de diciembre UTC. [Bibliografía](frontera.md). Se propone otra vía a la necesidad de información de [acoplar §3](acoplar.md). Da una exclusión directa de rectas en el intervalo de enteros, con pendiente real y resto elegidos arbitrariamente para cada parte grande del módulo. En particular no se exige que esos datos vengan de funciones periódicas, de fases de Weyl ni de un autómata.

## 1. Saltar un intervalo de primos

Fijar un sistema del 25, una clase $a_q$ o ninguna por q, activada en q. Sea $U_j$ la unión periódica de las clases con $q\le j$, $U$ la unión de todas y $\tau_j=\mu(U\setminus U_j)$ bajo Haar. Dar a cada $1\le n\le X$ peso $1/(nH_X)$, con $H_X=\sum_{n\le X}1/n$. En ciertos puntos elegir un acierto $q=q(n)\le n$, sólo uno por punto. Se supone para cada j fijo, al crecer X, que los elegidos que están en $U_j$ tienen peso total $o(1)$. Se cumple si se está eligiendo el **primer** acierto y el menor q elegido tiende a infinito.

Suponer primero que por q la suma de los pesos elegidos es a lo sumo $C/(q H_X)$, para C fijo. Sea $m=m(X)\to\infty$ entero con $m\le X$. Escribir $q_{\le k}$ para la parte de q en primos hasta k y $q_{>m}=q/q_{\le m}$. Fijar un entero A positivo. Para cada entero fijo k y X suficientemente grande asignar a cada pareja
$$
                     b=q_{\le k},\qquad d=q_{>m}
$$
una lista de a lo sumo A posibles residuos módulo b. Si la lista de la pareja correspondiente contiene $n\bmod b$ para todos los puntos elegidos, su peso total tiende a cero. Basta tener listas para k arbitrariamente grandes. Los datos de la lista pueden depender de X y k. Se conocen las potencias exactas de todos los primos salvo los de $(k,m]$.

**Prueba.** Bajo la ley producto $\lambda$ de órdenes Y de un entero de Haar, poner $Q_j(Y)=\prod_{p\le j}p^{Y_p}$. Para $q\le X$,
$$
             \Pr(Q_X=q)=\frac1q\prod_{p\le X}(1-1/p).
$$
Por Mertens la masa de cualesquiera q seleccionados, incluso después de un descarte, está dominada por $C_1$ veces la probabilidad de esos q, con $C_1$ fijo. Bajo este muestreo los tres factores $Q_k,Q_m/Q_k,Q_X/Q_m$ son independientes para $k\le m\le X$.

Fijar k de los que dan listas. Para un b posible y $a\bmod b$, considerar el suceso en los primos mayores que k
$$
 E_{b,a}=\{\exists q'>k:\ q'\text{ usado en el sistema},\
   q'_{\le k}=b,\ a_{q'}\equiv a\bmod b,\
          v_p(q')\le Y_p\ (p>k)\}.
$$
Sea $g(b,a)=\Pr(E_{b,a})$. Todo acierto elegido con $q>k$ acredita $E_{b,a}$ para $b=Q_k$ y $a=n\bmod b$ cuando $Q_X=q$.

Fijar $\eta>0$. Los n elegidos con $g(b,a)>\eta$ pesan a lo sumo $\tau_k/\eta+o(1)$ en límite superior. En efecto para cada n que evita $U_k$, y sus valores exactos en las coordenadas de primos hasta k, la sección de $U\setminus U_k$ en las demás coordenadas tiene masa al menos $g(b,a)$. Todas las clases de la definición satisfacen la parte baja por la congruencia con n. En la parte alta se pueden comprimir al cero las clases sin aumentar la unión, primero en familias finitas y luego por continuidad creciente, como en [acoplar §3](acoplar.md). La mayorante por la sección vale para cualquier prolongación de ese mismo residuo a la parte baja que siga evitando $U_k$.

Para justificar el promedio pese a que b no tenga cota fija, restringir primero a $b\le B$. Los n fuera de $U_k$ que tienen **algún** b así con $g(b,n\bmod b)>\eta$ forman un conjunto periódico, de medida a lo sumo $\tau_k/\eta$ por la sección anterior y Markov. Su proporción armónica converge a esa medida. Los seleccionados con $b>B$ cuestan a lo sumo $C_1\Pr(Q_k>B)$, que tiende a cero al crecer B para k fijo. Los situados en $U_k$ ya tenían coste despreciable.

Para $g(b,a)\le\eta$, mantener primero $b\le B$. Reemplazar $E_{b,a}$ por el suceso más pequeño que exige además $q'\le m$. El error, **antes** de seleccionar los residuos, tiene probabilidad a lo sumo
$$
                   \sum_{b\le B}\sum_{0\le a<b}
               \Pr(E_{b,a}\setminus E_{b,a}^{\le m})=o(1)
$$
por continuidad creciente para k y B fijos. Se suman sólo b posibles. El suceso recortado sólo mira los primos de $(k,m]$. Condicionados $Q_k$ y $Q_X/Q_m$, las listas quedan fijas. La probabilidad de acertar algún suceso recortado de ellas con $g\le\eta$ es a lo sumo $A\eta$ por independencia. Al volver a los pesos el coste es a lo sumo $C_1 A\eta+o(1)$, y se puede retirar B como antes. Para $q\le k$ todos los n estarían en $U_k$.

En total el límite superior es a lo sumo $\tau_k/\eta+C_1 A\eta$. Hacer k arbitrariamente grande y después $\eta$ arbitrariamente pequeño. Esto prueba el criterio. La reducción del suceso a $q'\le m$ usa el sistema fijo y la dominación de los q. No supone que un n satisfaga alguna de esas clases recortadas.

## 2. Progresiones enteras

Fijar $K\ge1$ y A. Escribir $q=Bd$ con $B=q_{\le m}$ y $d=q_{>m}$. Para cada d, con libertad de cambiar las elecciones con m y X, especificar hasta A pares
$$
               0\le r<d\text{ entero},\qquad 0\le\alpha\le K
                   \text{ real}.
$$
La proporción armónica de los enteros con primer acierto q, $q\le n\le Kq$, que para algún par de su d cumplen
$$
             n\equiv r\bmod d,\qquad |n-\alpha q|\le\epsilon_X d
                                                        \tag{1}
$$
tiende a cero si $\epsilon_X\to0$ y $m=m(X)\to\infty$, $m\le X$. Equivale a preguntar cuántos de los enteros $(n-r)/d$ en esa progresión pueden estar a distancia $o(1)$ de la recta $\alpha B-r/d$. Se permiten pendientes distintas para etiquetas distintas en un mismo d. Se supone que el sistema es fijo. No hace falta retirar expresamente los q pequeños, pues cada q sirve a lo sumo a K puntos y por ello la condición sobre $U_j$ de §1 vale para todo j. En efecto fuera de los primeros j enteros la pertenencia a $U_j$ implica primer acierto a más tardar en j.

Fijar un entero $H\ge2$. Cuando $1\le h<H$ cumple $B\|h\alpha\|\le1$, tomar a el entero más próximo a $h\alpha$. Entonces para X grande
$$
      T=h n-a q,\qquad |T|\le(1+h\epsilon_X)d\le 2d,\qquad
                          T\equiv hr\bmod d .
$$
Hay a lo sumo cinco posibles T por h y par, dados sólo d, X y los parámetros fijados. Para todo $k\le m$ conocer $b=q_{\le k}$ reduce $n\bmod b$ a las soluciones de $h n\equiv T\bmod b$, a lo sumo h. Por §1 estos casos tienen masa despreciable, usando $5AH^2$ candidatos por lista y $C=K$.

Para todo lo restante usar que B está distribuido con pesos acotados por los de $Q_m$ tras fijar d en el muestreo producto y antes de seleccionar. En concreto se aplica la dominación global a la unión de los sucesos siguientes, cuya probabilidad se calcula condicionando d bajo $\lambda$. Por Mertens y la suma de $\log p/p$ sobre primos
$$
 \Pr(Q_m=B)\ll\frac1{B\log m},\quad
 \mathbb E\log Q_m=\sum_{p\le m}\frac{\log p}{p-1}\ll\log m .
$$
Así $B>m^J$ cuesta $O(1/J)$ para J fijo grande. Para un par dado quedan sólo los enteros B con
$$
         B\le m^J,\quad \|\alpha B-r/d\|\le\epsilon_X,\quad
                  B\|h\alpha\|>1\quad(1\le h<H).
$$
La última condición define una cola de enteros, posiblemente vacía. En ella cada suma de $e^{2\pi i h\alpha B}/B$ hasta $m^J$ es $O(1)$ por la suma geométrica y sumación parcial, pues el primer B supera $1/\|h\alpha\|$. Para X grande la segunda condición implica
$$
         \left|H^{-1}\sum_{l=0}^{H-1} e^{2\pi i l(\alpha B-r/d)}
               \right|^2\ge 1/4.
$$
Desarrollar el cuadrado y sumar con peso $1/B$ sobre la cola truncada. El coste diagonal es a lo sumo $(1+J\log m)/H$ y el de las demás frecuencias es $O(1)$ porque la suma de los pesos es a lo sumo uno. En esta cota se permite todo entero B, sin pedir que sea liso. Por tanto el coste en la probabilidad condicionada es $O(J/H+1/\log m)$ por par, uniforme en d. Hacer primero $X\to\infty$, luego $H\to\infty$ y después $J\to\infty$. Queda (1) con la conclusión indicada.

En la subfamilia de pendientes racionales con denominadores acotados se puede reemplazar $\epsilon_X$ por una constante cualquiera. Basta tomar h igual al denominador, que sólo cambia la longitud de las listas en la prueba de §1. Nada de esto descarta por sí solo un sistema cuyos restos y pendientes varían con la parte B. En particular, en (1) el margen relativo es $\epsilon_X/B$, que puede ser mucho menor que un margen fijo.

## 3. Una cota lineal sin cota de cociente

Se puede quitar por completo la cota K de §2 y obtener una cota proporcional a la anchura, incluso admitiendo un término independiente variable. Fijar $A\in\mathbb N$ y $0\le L<1$. Para cada d especificar a lo sumo A ternas $(r,\alpha,c)$ con $0\le r<d$ entero y $\alpha,c$ **reales arbitrarios**, pudiendo variar con d, m y X. Mantener la descomposición $q=Bd$, $m=m(X)\to\infty$, $m\le X$. Para cada entero con primer acierto q exigir que alguna de las ternas correspondientes cumpla
$$
          n\equiv r\bmod d,\qquad
                    c\le (n-\alpha q)/d\le c+L .                  \tag{2}
$$
Entonces la proporción armónica de tales n hasta X tiene límite superior a lo sumo
$$
                               A L ,                   \tag{3}
$$
donde el peso total se normaliza a uno. En particular es cero si se toma en (2) un ancho $L_X\to0$, por comparación con cualquier L fijo. Como sigue tratándose de bandas estrechas en cada progresión, no se deduce el 25.

### 3.1. Media en números lisos

Para la ley de $B=Q_m$ de §1 tenemos, uniformemente en $\theta\in\mathbb R$ con $\|\theta\|>0$ y en $T\ge 1/\|\theta\|$,
$$
                     \mathbb E 1_{B>T} e(\theta B)=o(1),\qquad
                         e(v)=e^{2\pi i v}.                      \tag{4}
$$
Damos una prueba elemental para dejar claro el efecto de un corte dependiente de la frecuencia.

Podemos reemplazar $\theta$ por $t=\|\theta\|$ por periodicidad y conjugación. Descartar $B>m^J$ a coste $O(1/J)$ como en §2, con J grande fijo. Tras quitar el factor $\prod_{p\le m}(1-1/p)\ll1/\log m$ queda la suma de $e(tB)/B$ sobre números lisos entre T excluido y $m^J$ incluido. Imponer la lisura por inclusión y exclusión. Para cada entero libre de cuadrados $v\le m^J$ con todos sus primos mayores que m, incluido uno, se paga a lo sumo
$$
               \frac1v\left|\sum_{T/v<l\le m^J/v}
                                      \frac{e(tv l)}l\right|.    \tag{5}
$$
La suma de $1/v$ en la lista es $O_J(1)$ por el producto de $1+1/p$ para $m<p\le m^J$. Para v=1 el valor es $O(1)$ como en §2. Para $v>1$ con $tv\le1/2$ se tiene $(T/v)\|tv\|\ge1$, por lo que en (5) se paga $O(1/v)$. Para los demás basta que para todo $0<\delta<1$ fijo
$$
            \sum_{\substack{v\text{ en la lista},\ v>1,\ tv>1/2\\
                             \|t v\|\le m^{-\delta}}}1/v=o(1).    \tag{6}
$$
En efecto, en los v de (6) se paga a lo sumo $(1+J\log m)/v$. Para los demás con $tv>1/2$ se paga $O((1+\delta\log m)/v)$ al separar $l\le m^\delta$ y usar para la cola la suma geométrica y sumación parcial. Con J fijo y tras normalizar, el límite superior del error de la suma truncada es $O_J(\delta)$.

Para (6) poner $D=\lfloor m^{\delta/2}\rfloor$ y aproximar $t=a/s+\xi$ con $1\le s\le D$, $(a,s)=1$ y $|\xi|\le1/(sD)$ por Dirichlet. Si $s\ge2$, para todo v de nuestra lista $\|a v/s\|\ge1/s$ por coprimalidad, así el requisito en (6) fuerza $v|\xi|\ge1/(2s)$ para m grande. Si $s=1$, para m grande $a=0$ y la misma cota sale de $tv>1/2$. Así se puede suponer $\xi\ne0$.

En una banda $V<v\le2V$ que contribuye se tiene $V|\xi|\ge1/(4s)$. Para cada clase módulo s, el número de enteros en la banda a distancia a lo sumo $m^{-\delta}$ de una fase entera en $a v/s+\xi v$ está acotado por
$$
       O\big((1+V|\xi|)(1+m^{-\delta}/(s|\xi|))\big).
$$
En efecto el término racional es constante módulo uno en esa clase y las fases restantes avanzan por pasos de talla $s|\xi|$. Sumar sobre las s clases y dividir por V da
$$
 O\big(s/V+s|\xi|+m^{-\delta}/(V|\xi|)+m^{-\delta}\big)
       =O\big(D/m+1/D+D m^{-\delta}\big)
$$
pues $v>m$ y se puede usar $V\ge m$. Sumar en las $O_J(\log m)$ bandas diádicas a partir de m da (6). Hacer $\delta\to0$ para J fijo y finalmente $J\to\infty$. Queda (4).
### 3.2. Intervalos de cualquier fase

Para una sola terna y q fijo hay a lo sumo un n por el ancho $L<1$ y el paso d. Por ello §1 vale con $C=A$ aunque $n/q$ sea arbitrariamente grande. Para cada j fijo son a lo sumo Aj los n elegidos en $U_j$ con $n\ge j$, pues esos n tienen primer acierto hasta j.

Fijar H entero grande. Si $B\|h\alpha\|\le1$ para algún $1\le h\le H$, con a el entero más próximo a $h\alpha$, el valor $T'=h n-aq$ cumple
$$
             (hc-1)d\le T'\le (h(c+L)+1)d,\qquad
                              T'\equiv hr\bmod d.
$$
Hay a lo sumo $h+3$ posibles valores dados la terna, h y d. De nuevo las listas residuales de §1 tienen talla acotada en función de A y H. Se elimina este caso.

Para los demás, en cada terna dada, B está en la cola común, truncada por $q\le X$,
$$
       T_0<B\le X/d,\qquad T_0=\max_{1\le h\le H}1/\|h\alpha\|.
$$
Si algún denominador se anula la cola es vacía. Además $r/d-\alpha B$ módulo uno está en la imagen de $[c,c+L]$. Para cualquier $\rho>0$, hay un polinomio trigonométrico real mayorante de la indicadora de $[0,L]$ en el círculo de integral a lo sumo $L+\rho$. Basta aproximar uniformemente una mayorante continua de integral menor que $L+\rho/2$ y aumentar el término constante en la tolerancia del error, tomada menor que $\rho/4$. Elegir H al menos su grado. Usar el polinomio en $r/d-\alpha B-c$. En esa banda los términos de frecuencia no nula contribuyen $o(1)$ en esperanza por diferencia de dos colas de (4), pues en una banda no vacía $X/d>T_0\ge1/\|h\alpha\|$ para cada una. El término constante cuesta a lo sumo $(L+\rho)\Pr(Q_m\le X/d)$.

Se ha estimado la probabilidad en la ley producto para B, condicional a d, con error uniforme. Bajo la ley de $Q_X$ sumar en las A ternas. El peso armónico real de cada n está acotado por $1/(qH_X)$, que coincide con $\Pr(Q_X=q)$ multiplicada por
$$
             \frac1{H_X\prod_{p\le X}(1-1/p)}
                         \longrightarrow e^\gamma.
$$
Aquí $\gamma$ es la constante de Euler y se usa otra vez que hay a lo sumo un n por terna y q. Ese multiplicador, acotado para tratar los errores, se cancela **exactamente** en la parte constante pues al promediar $\Pr(Q_m\le X/d)$ en d queda
$$
           \Pr(Q_X\le X)=H_X\prod_{p\le X}(1-1/p).
$$
Dejar tender $\rho$ a cero después de tomar el límite superior en X da (3).
