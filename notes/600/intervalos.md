# Ganancias uniformes en intervalos de razón fija inferior a dos

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 600](https://erdosproblemaday.com/problem/600). Empleamos las dos comparaciones de [signos](signos.md), basadas en la [prueba espectral](espectro.md). Se refuerza la [versión para ventanas cortas](ventanas.md) y se alcanza una longitud proporcional al orden.

Escribir $F_r(n)$ para el máximo de aristas de un grafo simple sobre n vértices con entre uno y $r-1$ triángulos por arista. Para enteros $n\ge3$ poner
$$
 p(n)=2F_2(n)/n^2,\qquad g(n)=F_3(n)-F_2(n),\qquad
 u(n)=\log(F_3(n)/F_2(n)).
$$
El umbral original vale $1+F_r(n)$, por lo que g es la diferencia preguntada en el primer salto. Los logaritmos son naturales.

**Teorema.** Fijar $0\le h<(\log 2)/2$ y definir
$$
 I_h(n)=\{j\in\mathbb Z:\ j\ge3,\ e^{-h}n\le j\le e^h n\},
 \quad u_h(n)=\min_{j\in I_h(n)}u(j),\quad \kappa_h=\tfrac12\log 2-h .
$$
Uniformemente en los enteros $N\ge M\ge3$,
$$
       \sum_{n=M}^N\frac{u_h(n)}n
       \ge \kappa_h\log\big(1+p(M)^2\log(N/M)\big)-O_h(1).                   \tag{1}
$$
En particular la suma desde 3 es al menos $\kappa_h\log\log N-O_h(1)$. Para cada $0<d<\kappa_h$, el conjunto S de centros n donde
$$
             g(j)\ge d F_2(j)/\log j \qquad\text{para todo }j\in I_h(n)
$$
cumple
$$
               \sum_{\substack{n\le N\\ n\in S}}\frac1n
           \ge \frac{\kappa_h-d}{\log(23/12)}\log\log N-O_{h,d}(1).           \tag{2}
$$

El [envío de Juanfran Alcántara del 20 de diciembre](https://erdosproblemaday.com/submission/grz42y) trata todos los r fijos. Para $r=2$ da, para cada $\epsilon>0$, radio $n/(\log n)^{1+\epsilon}$, ganancia relativa $1/(\log j)^{1+\epsilon}$ y suma divergente de recíprocos de los centros. En este primer salto obtenemos cualquier razón fija $e^{2h}<2$ de los extremos, exponente uno en la ganancia y un orden inferior explícito para la masa de centros. No se deduce divergencia de la diferencia en todos los órdenes ni que el cociente tienda a uno.

## 1. Mínimos en ventanas solapadas

Usar la variable real t y elegir $j(t)$ como el menor entero que realiza el mínimo en $I_h(\lfloor e^t\rfloor)$. Para t suficientemente grande, $j(t)$ es no decreciente. Si el nuevo elegido fuese menor que el anterior, ambos estarían en ambas ventanas, pues sus dos extremos son no decrecientes. Esto contradice la regla de elección. Poner
$$
 v(t)=\log j(t),\qquad f(t)=-\log p(j(t)),\qquad U(t)=u(j(t)).
$$
Se tiene $t-h-O(e^{-t})\le v(t)\le t+h$. En particular los órdenes considerados para dos parámetros a distancia acotada son comparables. Para $b\ge a\ge3$,
$$
         1\le F_r(b)/F_r(a)\le\binom b3/\binom a3.                         \tag{3}
$$
Basta añadir aislados para la primera desigualdad y elegir a vértices al azar en un óptimo de orden b para la segunda. Conservar allí las aristas de todos los triángulos supervivientes. Cada arista sobrevive si lo hace un triángulo prefijado que la contiene. De (3) se sigue que f oscila en $O(1)$ en cada intervalo de longitud uno, uniformemente en su posición.

Escribir $L=\log 2-2h>0$ y $l=L/2$. Tanto para $s=L$ como para $s=l$ se cumple
$$
    1\le j(t)/j(t-s)\le \exp(s+2h+O(e^{-t}))\le 2+O(e^{-t}).
$$
Por la primera desigualdad de [signos](signos.md), para t grande
$$
               U(t)\ge f(t)-f(t-s)-C e^{-t}.                              \tag{4}
$$
En efecto, con $m=j(t-s)$ y $n=j(t)$, si $n\le2m$ la pérdida relativa por redondeo es a lo sumo $2/(3n^2p(m))\ll1/n$, pues $F_2(m)\gg m$ por triángulos disjuntos. Si $n>2m$, duplicar todos los vértices y completar con aislados da $2F_3(n)/n^2\ge p(m)(2m/n)^2$. En ambos casos se pasa a logaritmos sin aumentar el orden de la pérdida.

Definir
$$
       Z=\{t:\ v(t)-v(t-l)\ge l/2\}.
$$
Para $t\in Z$, el cociente $j(t)/j(t-l)$ está en un compacto interior de $(1,2)$ pues $l+2h=\log2-l$. La segunda comparación de signos da una ganancia relativa al menos $c_h p(j(t-l))^2$. Disminuyendo $c_h>0$ para pasar a logaritmos,
$$
       U(t)\ge f(t)-f(t-l)+c_h\mathbf1_Z(t)e^{-2 f(t-l)}-C e^{-t}.           \tag{5}
$$
Las ventanas pueden solaparse y tener el mismo minimizador. Aun así, con $B\ge A$ grandes y $T=B-A$,
$$
 \int_A^B (v(t)-v(t-l))\,dt
       =\int_{B-l}^B v(t)\,dt-\int_{A-l}^A v(t)\,dt
       =l T+O_h(1).
$$
Se usó $v(t)=t+O(1)$. El integrando es a lo sumo uno para t grande y fuera de Z es menor que $l/2$. Por tanto
$$
                  |Z\cap[A,B]|\ge lT/2-O_h(1).                            \tag{6}
$$

## 2. Dos promedios y un factor exponencial

Para $s=L,l$ escribir $R_s(t)=\int_{t-s}^t f(x)\,dx$. Estas funciones son localmente absolutamente continuas, con derivada $f(t)-f(t-s)$ casi por doquier. Denotar por
$$
             W(t)=U(t)+C e^{-t},\qquad J(t)=\int_A^t W(x)\,dx.
$$
Tomar C que sirva en (4) y (5). Por (4), $R_L(t)\le R_L(A)+J(t)$ para $t\ge A$. Como $R_s(t)/s=f(t)+O(1)$ por (3), la función $H(t)=\exp(2R_l(t)/l)$ satisface
$$
                 H(t)\le C_h \exp(2f(A)+2J(t)/L).
$$
Por (5), casi por doquier
$$
                  H'(t)\le(2/l)W(t)H(t)-c'_h\mathbf1_Z(t),                 \tag{7}
$$
pues $H(t)e^{-2f(t-l)}$ está acotado inferiormente por una constante positiva. Integrando (7) y usando (6), $H(B)\ge0$ y $J'=W\ge0$, se deduce
$$
 \begin{aligned}
 c''_h T-O_h(1)
   &\le H(A)+(2/l)\int_A^B W(t)H(t)\,dt\\
   &\le C_h e^{2f(A)}
      \left(1+\int_A^B W(t)e^{2J(t)/L}\,dt\right)
    \le C'_h e^{2f(A)+2J(B)/L}.
 \end{aligned}
$$
Aquí la integral del último paréntesis es $(L/2)(e^{2J(B)/L}-1)$. Como $f(A),J(B)\ge0$, queda
$$
            J(B)\ge(L/2)\log(1+T e^{-2 f(A)})-O_h(1).
$$
Tomar $A=\log M$, $B=\log N$ para M suficientemente grande. Por (3), $e^{-2f(A)}\asymp p(M)^2$. La integral de $C e^{-t}$ es acotada. La de U no excede la suma en (1) ya que $\log(1+1/n)\le 1/n$ y $u_h(n)\ge0$. Para los M restantes se empieza en un orden fijo suficientemente grande, absorbiendo el cambio en la constante. Esto prueba (1).

## 3. Conjunto de centros

Fuera de S algún j de la ventana satisface $u(j)\le g(j)/F_2(j)<d/\log j$. Por tanto $u_h(n)\le d/\log n+O_{h,d}(1/\log^2 n)$ para n grande fuera de S. La contribución de esos n en (1) desde 3 es a lo sumo $d\log\log N+O_{h,d}(1)$. En S se tiene $u_h(n)\le u(n)\le\log(23/12)$ para $n\ge3000$ por [la comparación de máximos](dobles.md). Restar y dividir da (2). Si se quiere usar sólo [la extracción de la mitad](cociente.md), se puede reemplazar el denominador por $\log 2$.
