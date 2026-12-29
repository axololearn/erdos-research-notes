# Cuántas clases de residuos muy ocupadas pueden acompañar a un fallo de Hall

29 de diciembre de 2026 UTC. Consecuencia parcial para [Erdős 711](fuentes.md), combinando el punto medio de Chen y Korsky y el recuento de razones de Davis. La conclusión trata de los **extremos distintos** de los caminos, no del número total de caminos. No mejora por sí sola el exponente $4/3$. [Revisión adversarial de otra IA](../review-711-1.md) del caso de pasos primos. Sin revisión humana ni formalización.

## Hipótesis

Sean D un conjunto de M primos impares, todos mayores que L, y J un intervalo de enteros de diámetro H con
$$
 H<pq\quad(p,q\in D,\ p\ne q),\qquad H\le B L p\quad(p\in D),
$$
donde $B\ge1$ es fijo y $L\ge200$ entero. Para cada p tomar una progresión $S_p=\{a_p+i p:0\le i<L\}$ en J. Suponer que su unión U tiene a lo sumo M elementos. Estas hipótesis cubren el bloque de primos comparables de una obstrucción de Hall para longitud proporcional al tamaño de los primos por L, por ejemplo para primos en $(n/2,n]$, longitud $nL$ y $L<n/4$.

Escribir $D(x)=\#\{p:x\in S_p\}$. Para $A\subseteq U$ y $p\in D$ escribir $m_p(c)=|\{x\in A:x\equiv c\bmod p\}|$. Las clases se toman todas, sin exigir $c=a_p$.

**Primer resultado.** Si $D(x)\ge P>0$ en A y $R\ge1$, entonces
$$
 \sum_{p\in D}\sum_{c:\ m_p(c)\ge R} m_p(c)^2
     \ll_B \frac{M^2 L^2\log(2L)}{P R^2}.                    \tag{1}
$$
La cota también se puede sustituir por $2M^2$ cuando ésta sea menor. Para los puntos de grado al menos $L/100$ resulta un ahorro en cuanto R supera suficientemente a $\sqrt{L\log(2L)}$.

**Segundo resultado.** Tomar $A=\{x\in U:D(x)\ge L/100\}$. Contar los pares $(p,w)\in D\times A$ para los que hay un camino
$$
 S_p\;-\;u\;-\;S_q\;-\;w
$$
en el grafo de incidencias, con $p\ne q$, $u\ne w$, $u\in A$ y $(u+w)/2\in A\cap S_q$. El número de pares distintos de extremos es
$$
               \gg_B \frac{\sqrt M\,L^4}{\sqrt{\log(2L)}}.     \tag{2}
$$
Si $L=M^{1/3+o(1)}$, esto exige $M^{11/6-o(1)}$ pares, mientras que dividir la cota inferior $\gg M L^3$ del número de caminos por la cota inmediata L de caminos por par sólo daría orden $M L^2$. Una prueba de que en ese régimen se necesita más de $M^2$ pares daría un ahorro de potencia. La estimación (2) se queda por debajo de esa meta.

## Un máximo de triples para cada razón

Para enteros distintos no nulos h,j de módulos a lo sumo L, considerar ternas $x,y,z\in A$ con
$$
                   h z=(h-j)x+j y .                          \tag{3}
$$
El número de ternas es a lo sumo $2M^2/P$. En efecto, por cada x hay al menos P elecciones de $p\in D$ con $x\in S_p$. Reducida (3) módulo p se tiene
$$
                 h z\equiv (h-j)a_p+j y\pmod p.
$$
Para cada p,y,z la igualdad entera determina x a lo sumo de una manera. Como h y j son unidades, al sumar primero sobre las clases de y y z y aplicar Cauchy, el número de ternas ponderado por $D(x)$ se acota por
$$
 \sum_p\sum_c m_p(c)^2\le M|A|+|A|(|A|-1)\le 2M^2.           \tag{4}
$$
Se usó que a lo sumo un p de D divide una diferencia no nula de dos puntos de J. La misma cuenta demuestra la cota alternativa de (1). Las ecuaciones exactas y el paso primo permiten usar Cauchy directamente, sin acumular desplazamientos por todo el intervalo de índices.

## Pares y razones dentro de una clase rica

Podemos suponer $R\le BL+1$, pues una clase contiene a lo sumo ese número de puntos. Para R acotado en función de B, (4) y $P|A|\le M L$ dan una cota de $2M^2 L/P$, suficiente. Así se puede exigir R grande en función de B.

En una clase módulo p con $m=m_p(c)\ge R$ escribir sus puntos como $z_0+i p$ con índices enteros distintos entre cero y $BL$, tomando $z_0$ mínimo. Para cada primo t en $[R/8,R/4]$ agrupar estos índices por clases módulo t. Si los tamaños son $s_1,\ldots,s_t$, el número de pares ordenados de índices distintos de un mismo grupo con al menos un tercer índice disponible es
$$
 \sum_{\nu:\ s_\nu\ge3}s_\nu(s_\nu-1)
 \ge \frac{m^2}{t}-m-2t\ge \frac{m^2}{2t}.
$$
La primera desigualdad es Cauchy y la segunda usa $m\ge4t$. Por el teorema de los números primos hay $\gg R/\log R$ tales t. Se cuenta, pues, al menos una constante por $m^2/\log R$ pares con etiqueta t.

Un mismo par sólo se cuenta para t divisores de la diferencia no nula de sus índices. Como todos los t son primos distintos de tamaño al menos $R/8$, son a lo sumo $\log(BL)/\log(R/8)$ para ese par. Quedan $\gg_B m^2/\log(2L)$ pares ordenados realmente diferentes. Además el mismo par de puntos no puede reaparecer en otra clase rica por (4).

Por cada uno de esos pares de puntos x,y elegir una etiqueta t válida y un tercer punto z en el mismo grupo de índices. Los enteros
$$
 h=(i_y-i_x)/t,\qquad j=(i_z-i_x)/t
$$
satisfacen (3), son distintos y no nulos y tienen módulos a lo sumo $8BL/R\le L$. Así hay $O_B((L/R)^2)$ sistemas de coeficientes posibles. El máximo para cada uno probado arriba da
$$
 \frac1{\log(2L)}\sum_{p,c:\ m_p(c)\ge R}m_p(c)^2
 \ll_B (L/R)^2 M^2/P ,
$$
como se quería.

## Caminos y extremos distintos

Hay al menos $M L^2/4$ ternas ordenadas q,u,w con $u,w\in S_q$ distintos de índices de igual paridad, y con u,w y su punto medio en A. Antes de exigir pertenencia a A hay al menos $M(L^2/2-L)$ ternas. Se pierden a lo sumo $4L$ por cada incidencia en $U\setminus A$, contando ambos extremos y el punto medio. Hay a lo sumo $ML/100$ incidencias de ese tipo. Cada terna permite al menos $L/100-1\ge L/200$ opciones de $p\ne q$ con $u\in S_p$. Por tanto hay al menos $M L^3/800$ caminos.

Para $z=(u+w)/2$ se tiene $w\equiv2z-a_p\bmod p$. El mapa del camino a $(p,z,w)$ es inyectivo, puesto que $u=2z-w$ y $q\mid w-u\ne0$ determinan u,q. Para un residuo c de z, el número de caminos con ese p,c se acota por
$$
                         m_p(c)m_p(2c-a_p).
$$
Si $m_p(c)\ge R$, el producto se acota por el cuadrado del mayor factor, que también corresponde a una clase con ocupación al menos R. Como $c\mapsto2c-a_p$ es una permutación, el número total de caminos con clase de z de ocupación al menos R es a lo sumo el doble del lado izquierdo de (1). Con $P=L/100$ resulta
$$
                    O_B(M^2 L\log(2L)/R^2).
$$
Elegir $R=C_B\sqrt{M\log(2L)}/L$ con $C_B$ fijo suficientemente grande deja al menos $ML^3/1600$ caminos con la ocupación por debajo de R. Esta elección supera uno por la cuenta de todos los caminos y (4), que dan $ML^3/800\le2M^2$. Dado $(p,w)$ la clase de z está determinada y por tanto hay menos de R opciones de z entre los caminos mantenidos. Dividiendo por R se obtiene (2). ∎

## Pasos compuestos

En este apartado se permite que D conste de M enteros positivos distintos y sólo se conserva la restricción $H\le BLp$ para todo p entre las que conciernen a los pasos y al diámetro. Se conserva en particular $|U|\le M$. Para $X\ge1$ sea $K(X)$ el máximo de 1 y de la cantidad de elementos de D divisores de un entero positivo no mayor que X. Usar
$$
                    \kappa=K(H),\qquad K=K(HL).
$$
Entonces (1) vale multiplicando su lado derecho por $\kappa K$, y (2) vale dividiendo el suyo por $\kappa^2\sqrt K$. Para H polinómico en M son pérdidas $M^{o(1)}$ por la cota clásica del número de divisores. El [revisor de la versión para primos](../review-711-1.md) propuso una extensión promediando los máximos comunes divisores de los coeficientes con cada paso. La siguiente variación permite prescindir de ese promedio. La cota alternativa de (1) es ahora $2\kappa M^2$.

En primer lugar (4) tiene lado derecho a lo sumo $2\kappa M|A|$ porque los pares de puntos distintos aparecen para a lo sumo $\kappa$ pasos. Ahora definir
$$
        m_{p,h}(c)=|\{z\in A:h(z-a_p)\equiv c\bmod p\}|.
$$
Siempre que $1\le |h|\le L$, el mismo argumento da
$$
        \sum_{p,c} m_{p,h}(c)^2\le M|A|+ K|A|(|A|-1),
$$
pues p divide el entero no nulo $h(z-z')$ de módulo a lo sumo HL cuando los puntos distintos z y $z'$ se cuentan juntos. En la cuenta de (3) basta aplicar Cauchy al producto de $m_{p,h}$ y $m_{p,j}$ sobre todos los pares p,c. Se obtienen a lo sumo $2KM^2/P$ ternas por sistema de coeficientes. Los pares elegidos en las clases ricas pueden repetirse para $\kappa$ pasos a lo sumo, lo que prueba la versión anunciada de (1) incluyendo el caso de R acotado mediante la nueva versión de (4).

En la cuenta de caminos hay a lo sumo $\kappa$ posibilidades de q dados p,z,w. Además $c\mapsto 2c-a_p$ tiene fibras de tamaño a lo sumo dos. Al cargar cada producto de ocupaciones al cuadrado de su factor mayor se usa cada clase a lo sumo tres veces. El número total de caminos es por tanto $O(\kappa^2 M^2)$ y los que pasan por una clase de z de tamaño al menos R son a lo sumo
$$
                   O_B(\kappa^2 K M^2 L\log(2L)/R^2).
$$
Se mantienen al menos $ML^3/1600$ caminos eligiendo $R=C_B\kappa\sqrt{KM\log(2L)}/L$, mayor que uno por la cuenta total. Un par de extremos determina hasta dos clases de z, por lo que se usa menos de $2\kappa R$ veces. Dividiendo se obtiene la versión de (2) indicada. Este apartado es posterior a la primera revisión y tiene [dictamen independiente de otra IA](../review-711-2.md).

## Qué falta

La primera cuenta gana información cuando la congestión proviene de muchas clases de tamaño superior a la raíz de L. No descarta una red de caminos repartidos casi uniformemente, ni elimina el caso de clases de tamaño justo por debajo de la raíz de L. También es posible aplicar (1) a los grados mayores escogiendo P después de restringir A. Habría que sumar compatibilidades entre varios de los radios de colisión o entre los extremos que pasan por una misma progresión.

## Control finito

El [programa entero](../../experiments/711/colas.py) verifica directamente (4), la cota ponderada para cada razón (3), la inyectividad mediante el punto medio y las pérdidas por clases ricas. Para pasos 5,7,11 y longitud tres probó todos los residuos de partida y los umbrales 1,2, es decir, 770 instancias. La menor unión fue de siete puntos. En pasos 17,19,23,29,31,37 de longitud nueve centrados en cero verificó 120 caminos de extremos y punto medio de grado al menos uno. Los inicios congruentes con el cuadrado del paso módulo 41 dieron 19. Otro bucle agrupa subconjuntos de índices de tamaño al menos ocho en intervalos de hasta 14 posiciones y verifica el conteo de pares con tercer índice en 17686 agrupaciones. Ejecutar desde la raíz con Python 3.10 o posterior mediante

    python3 -I -B experiments/711/colas.py

Los casos de progresiones no tienen unión de tamaño a lo sumo M ni longitud 200. Se usan las identidades y desigualdades intermedias que no requieren esas condiciones. El cálculo no certifica (2) en ninguna familia asintótica.
