# En cada bloque de índices hay un salto con exponente uno

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 600](https://erdosproblemaday.com/problem/600). Escribir $F_i(n)$ para el máximo de aristas en un grafo simple de orden n con entre uno e $i-1$ triángulos por arista. Poner $p_i(n)=2F_i(n)/n^2$ y $u_i(n)=\log(F_{i+1}(n)/F_i(n))$.

**Teorema.** Sean $r,a\ge2$ enteros fijos, $b=1+a(r-1)$ y $0\le h<\tfrac12\log a$. Para $I_h(n)=[e^{-h}n,e^h n]\cap\mathbb Z_{\ge3}$ se tiene, uniformemente en $N\ge M\ge3$,
$$
 \sum_{n=M}^N\frac1n\min_{j\in I_h(n)}
         \log\frac{F_b(j)}{F_r(j)}
 \ \ge\ \left(\tfrac12\log a-h\right)\log\big(1+p_r(M)^2\log(N/M)\big)
          -O_{r,a,h}(1).                                                       \tag{1}
$$

**Corolario.** Para cada $r\ge2$ existe un índice fijo $i\in[r,2r-2]$ y hay constantes $c,d>0$ tales que, para el conjunto $S_i$ de centros $n\ge3$ donde se cumple
$$
  F_{i+1}(j)-F_i(j)\ge d F_i(j)/\log j
    \qquad (j\ge3,\quad |j-n|\le cn/\log n),
$$
se tiene
$$
        \limsup_{N\to\infty}\frac1{\log\log N}
                     \sum_{\substack{n\le N\\n\in S_i}}\frac1n>0.              \tag{2}
$$
En particular hay infinitos índices fijos con esta conclusión. Para cada r pueden prescribirse de antemano cualesquiera $c,d>0$ con $(r-1)(3c+d)<(\log2)/2$, dejando que i dependa de ellos. El índice i es el mismo para toda la sucesión de centros que proporciona el límite superior. La suma de recíprocos de esos centros diverge.

El [antecedente de Alcántara](https://erdosproblemaday.com/submission/grz42y) da para cada índice al menos tres ventanas de exponente $2+\epsilon$ en el radio y la ganancia. Los [mínimos móviles](moviles.md) mejoran el radio a exponente $1+\epsilon$ para cada índice. Aquí se llega al exponente uno en las dos cantidades para un índice de cada bloque. No se demuestra que esto valga para todos los índices, ni se resuelven los límites originales.

## 1. Amplificar el máximo de testigos por un entero

Escribir $t=r-1$ y $\gamma=1/(2t)$. Afirmamos que
$$
 p_b(n)\ge p_r(m)-O_r(n^{-2})\quad(m\le n\le am),\qquad
 p_b(n)\ge p_r(m)+c_{r,a,\eta}p_r(m)^3
 \quad(1+\eta\le n/m\le a-\eta,\ m\text{ grande}) .                           \tag{3}
$$
En la segunda comparación se toma $\eta>0$ fijo con $1+\eta\le a-\eta$. Sea G un óptimo para $F_r(m)$, de matriz A, densidad $p=p_r(m)$ y grados $d_v$. Si se da a cada vértice un número entero de posiciones entre uno y a, cada arista levantada tiene como testigos las posiciones de los testigos originales, siempre entre uno y $at=b-1$.

Para pesos reales en $[1,a]$ de suma n, la pérdida en $w^tAw$ al pasar a pesos enteros puede acotarse por $2(t+1)$. Primero ajustar por pares no adyacentes, como en el [redondeo de la primera comparación](espectro.md#4-redondeo-de-la-covarianza-y-del-orden), hasta que los pesos fraccionarios queden en una clique. Su tamaño es a lo sumo $t+2$. Para dos de esos pesos variar uno en z y el otro en $-z$, hasta alcanzar el entero más próximo en el sentido de variación escogido. Elegir el sentido de modo que la variación lineal no sea negativa y parar en el primer entero que alcance alguno de ellos. La pérdida cuadrática por paso es a lo sumo $2z^2\le2$. El caso de un solo peso fraccionario es imposible por la suma entera. Esto prueba la primera comparación con el peso constante.

Para la segunda, basta ganar $c p^3$ sobre $p(n/m)^2$ en $m^{-2}w^tAw$, con c positiva fija. La pérdida final es despreciable pues $mp^2\to\infty$ por la construcción ternaria de [espectro](espectro.md). Suponer en cambio que a lo largo de una sucesión $m\to\infty$ de órdenes en ese intervalo la máxima ganancia es $o(p^3)$.

## 2. El margen espectral sin unicidad de testigos

Sea $D=m^{-1}\sum_v|d_v/m-p|$. El argumento de los signos de la desviación de grados en el apartado 1 de [espectro](espectro.md) usa sólo la media de los pesos en un intervalo interior y da ganancia $\gg_\eta D^2/p$. Basta reducir $\eta$ a lo sumo $1/4$ en ese argumento. Por tanto $D=o(p^2)$.

Separar los vértices con $d_v>(1+\gamma/10)mp$ y llamar H al grafo sobre los M restantes. Los separados son a lo sumo $10mD/(\gamma p)$ y la suma de sus grados a lo sumo $(1+10/\gamma)m^2D$. Si B es la matriz de H, $q=2e(H)/M^2$, $s_v=d_H(v)/M$ y $D'=M^{-1}\sum_{v\in H}|s_v-q|$, se deduce
$$
    M/m=1-o(p),\qquad q=p+o(p^2),\qquad D'=o(p^2),\qquad
    \max_v s_v\le(1+\gamma/5)q .
$$
Las dos estimaciones de desviación siguen sumando los grados eliminados y el cambio de denominador, que en promedio cuesta $O_r(p(1-M/m))$.

Usar el producto escalar medio en H y poner $T=B/(Mq)$, $P=\mathbf1\mathbf1^t/M$, $K=T-P$, $Q=K^2$. El control inferior del espectro requiere aquí otro argumento. Para cualquier vector real z sobre G,
$$
 t\sum_{uv\in E(G)}(z_u+z_v)^2
 \ge\sum_{\triangle}\sum_{uv\in E(\triangle)}(z_u+z_v)^2
 \ge\sum_{\triangle}\sum_{v\in\triangle} z_v^2
 \ge\tfrac12\sum_v d_v z_v^2 .
$$
En cada triángulo sobró el cuadrado de la suma de las tres coordenadas y cada vértice está en al menos $d_v/2$ triángulos. Así $A\succeq-(1-\gamma)\operatorname{diag}(d_v)$. Restringir a H da $T\succeq-(1-\gamma/2)I$ para m grande, pues $(1-\gamma)(1+\gamma/10)mp/(Mq)\le1-\gamma/2$.

Como $\langle\mathbf1,K\mathbf1\rangle=0$ y $\|K\mathbf1\|^2\le D'/q=o(q)$, separar la componente constante de cualquier vector da $K\succeq-(1-\gamma/3)I$ para m grande. Se tiene $\|K\|_{\rm op}<3$ por las sumas de filas de T. Además, con la expansión del apartado 2 de [espectro](espectro.md),
$$
   \operatorname{tr}K^3\ge-1-o(1),\qquad M Q_{vv}\le 3/q,\qquad
   \mathbb E_{\rm arista}(M Q_{uv})^2\ge1-o(1).
$$
En el último paso cada arista de H tiene a lo sumo t testigos. Por ello la media de $M Q_{uv}$ sobre aristas orientadas es a lo sumo $-1+t/(Mq^2)$ y $Mq^2\to\infty$.

## 3. Signos en las dos ramas

Escribir $\mathcal A$ para el promedio sobre todos los pares ordenados, $\mathcal B$ para el promedio en aristas orientadas y $U=\operatorname{tr}K_+^3$. Como en [signos](signos.md), para una matriz R semidefinida positiva con diagonal a lo sumo uno, tomar signos gaussianos S tras completar en diagonal la matriz $\delta R$ hasta diagonal uno, donde $\delta=\gamma/100$. Entonces
$$
    \mathbb E\langle S,KS\rangle
       =(2/\pi)(\mathcal B-\mathcal A)(\arcsin(\delta R))+O(1/M)
$$
con arcoseno entrada a entrada. El error es $o(q^2)$.

Si $U\ge\gamma/100$, usar $R=(Mq/3)K_+^2$, con diagonal acotada por la de $(Mq/3)Q$. El término lineal de la diferencia de medias vale $\delta q U/3$. El error de linealizar es a lo sumo $\delta^2(1+1/q)q^2U/3$ por $|\arcsin z-z|\le z^2$ para $|z|\le1/4$ y la identidad
$$
             \mathcal A(R_{ij}^2)=q^2\operatorname{tr}K_+^4/9\le q^2U/3.
$$
Esto da ganancia $\gg_r q$. Centrar S cuesta a lo sumo $2D'/q=o(q)$.

Si $U<\gamma/100$, la suma de los cubos absolutos de los autovalores negativos es a lo sumo $1+\gamma/100+o(1)$. Cada positivo es menor que uno y cada negativo tiene módulo a lo sumo $1-\gamma/3$. Se sigue
$$
       \operatorname{tr} K^4
       \le\gamma/100+(1-\gamma/3)(1+\gamma/100+o(1))\le1-\gamma/4.
$$
Tomar $R_{ij}=q^2(M Q_{ij})^2/9$, matriz de Gram por producto tensorial, de diagonal a lo sumo uno. Ahora las entradas son no negativas, $\mathcal A(R_{ij})\le q^2(1-\gamma/4)/9$ y $\mathcal B(R_{ij})\ge q^2(1-o(1))/9$. Usar $z\le\arcsin z\le (1+\delta)z$ para $0\le z\le\delta$. La diferencia de medias de los arcoseno queda acotada inferiormente por
$$
            \frac{\delta q^2}{9}\big(1-o(1)-(1+\delta)(1-\gamma/4)\big)
                           \gg_r q^2.
$$
Además $\mathbb E\bar S^2=O(q^2)$ por la media sobre todos los pares y la corrección diagonal. Restar la media cuesta en esperanza $O(qD'/q)=o(q^2)$, usando Cauchy para $\mathbb E|\bar S S_i|$.

En ambas ramas existe un vector de media cero $z=(S-\bar S\mathbf1)/2$ con coordenadas de módulo a lo sumo uno y $\langle z,Kz\rangle\gg_r q^2$. Extenderlo por ceros fuera de H. Entre los dos pesos $w=(n/m)\mathbf1\pm\eta z$ uno tiene contribución lineal no negativa. El término cuadrático aporta en $m^{-2}w^tAw$ al menos una constante positiva por $(M/m)^2\eta^2 q^3$. Se contradice la hipótesis de ganancia $o(p^3)$. Esto termina (3).

## 4. Ventanas y selección del índice

Para (1) repetir la [integración con mínimos móviles en intervalos de razón fija](intervalos.md) con $f(x)=-\log p_r(j(x))$, $U(x)=\log(F_b(j(x))/F_r(j(x)))$ y $L=\log a-2h$, $l=L/2$. El mínimo se toma sobre $I_h(\lfloor e^x\rfloor)$ y se desempata por el menor entero. La primera desigualdad de (3) controla las dos longitudes con error $O_{r,a,h}(e^{-x})$, pues $p_r(m)\gg1/m$. Si el orden final supera am por el redondeo, usar a copias de todos los vértices y completar con aislados. Para el paso corto, en el conjunto donde la diferencia de logaritmos es al menos $l/2$, la razón está en un compacto interior de $(1,a)$ y se aplica la segunda desigualdad de (3). La única modificación en el control de medida es que el incremento logarítmico puede superar uno. Está acotado por $1+\log a$ para x grande, por lo que la medida del conjunto en un tramo de longitud T sigue siendo $\gg_{a,h}T-O_{a,h}(1)$ al integrar los incrementos, cuya integral es $lT+O_{a,h}(1)$. El muestreo de triángulos controla la oscilación de f sobre cada intervalo de longitud L por una constante dependiente de a. La integración con dos promedios da entonces (1) con coeficiente $L/2$.

Para (2) tomar $a=2,h=0,M=3$. El logaritmo en (1) dentro del mínimo es ahora $\sum_{i=r}^{2r-2}u_i(n)$. Si $n\notin S_i$, por muestreo en ambos umbrales
$$
                  u_i(n)\le(3c+d)/\log n+O_{c,d}(1/\log^2n).
$$
En efecto para $y\ge x\ge3$ la variación de $u_i$ es a lo sumo $\log(\binom y3/\binom x3)\le3(y-x)/(x-2)$ y en el j que falla se tiene $u_i(j)<d/\log j$. En $S_i$ se puede acotar $u_i$ por una constante $C_r$ mediante la [selección de triángulos separados](alternativa.md#1-de-los-centros-de-r-a-una-cota-para-la-densidad-del-primer-salto), pues $F_i\ge F_2$. De (1) resulta
$$
  C_r\sum_{i=r}^{2r-2}\sum_{\substack{n\le N\\n\in S_i}}\frac1n
   \ge\big(\tfrac12\log 2-(r-1)(3c+d)\big)\log\log N-O_{r,c,d}(1).
$$
Alguno de los $r-1$ índices tiene límite superior positivo en (2). Los bloques con $r=2^k$ son disjuntos, lo que da infinitos índices distintos.
