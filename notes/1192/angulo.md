# Una traslación angular en el orden tres

29 de diciembre de 2026 UTC. Segundo cambio. [Comparación](frontera.md). El [teorema 4 de Hong](https://hexagonmath.org/pdf/2612.07887v1) da $K>60.01$ incluso con densidad superior de omisiones a lo sumo $10^{-7}$. Se usan aquí sus promedios de Abel y se cambia la comparación de dos escalas por una traslación en el ángulo a radio fijo.

## 1. Resultado

Sea $A\subseteq\mathbb Z_{\ge0}$, r el número de representaciones ordenadas por tres elementos de A con repeticiones, y
$$
 K=\limsup_{X\to\infty}\frac1X\sum_{n\le X}r(n)^2 .
$$
Si $K<\infty$ y la densidad superior de los enteros sin representación es $\rho<1$, entonces, con $m_0=6(1-\rho)$,
$$
              K\ge m_0^2+\left(4+\frac{25}{663}\right)m_0.           \tag{1}
$$
Para una base asintótica da $K\ge60+50/221>60.226$. No se afirma divergencia.

## 2. Normalización y arco central

Para $0<x<1$ que tiende a uno, escribir $\epsilon=1-x^2$,
$$
 F(\theta)=\sum_{j\in A}x^j e^{ij\theta},\quad
 S=\sum_{j\in A}x^{2j},\quad m=\epsilon S^3,\quad X(\theta)=F(\theta)/\sqrt S .
$$
Las integrales usan medida de probabilidad $d\theta/(2\pi)$. Las series son absolutamente convergentes para cada x. Por sumación de Abel y Parseval,
$$
 \epsilon\sum_n r(n)^2x^{2n}\le K+o(1),\qquad
 m=\epsilon\sum_n r(n)x^{2n}\le\sqrt{K+o(1)} .
$$
En la primera desigualdad se promedian las medias hasta j, con denominador $j+1$, mediante los pesos $\epsilon^2(j+1)x^{2j}$. Así la masa de Abel de las omisiones es a lo sumo $\rho+o(1)$. Los enteros con alguna representación de entradas repetidas tienen masa a lo sumo $3\epsilon S\sum_{j\in A}x^{4j}=o(1)$ ya que $S=O(\epsilon^{-1/3})$. En el resto de los representados $r(n)\ge6$. Por tanto $m\ge m_0-o(1)$, $S\to\infty$ y
$$
 M_2:=\int |X|^2=1,\qquad
 M_6:=\int |X|^6\le K/m+o(1).
$$

Sea I el arco de distancia a cero a lo sumo $\sqrt\epsilon$ y sea $P(\theta)=(1-xe^{i\theta})^{-1}$. Se tiene $\int|P|^2=1/\epsilon$ y $\int_{I^c}|P|^2=O(\epsilon^{-1/2})$, usando $|1-xe^{i\theta}|^2=(1-x)^2+2x(1-\cos\theta)$. Por ortogonalidad,
$$
              \int X^3\overline P = S^{3/2}=\sqrt{m/\epsilon}.
$$
La contribución de $I^c$ es $O(\epsilon^{-1/4})$ por Cauchy y la cota de $M_6$. Aplicando Cauchy en I queda
$$
                         \int_I |X|^6\ge m-o(1).                     \tag{2}
$$
Los momentos de órdenes dos y cuatro en cualquier conjunto de medida $o(1)$ son $o(1)$ por Hölder.

## 3. Traslación y recuento de pares

Poner $p_j=x^{2j}/S$ para $j\in A$ y $R(t)=\sum p_j e^{ijt}$. Elegir $t$ con
$$
                  |R(t)|=u=34/39 .
$$
Se puede porque $R(0)=1$ y $\int|R|^2=\sum p_j^2\le1/S=o(1)$. Elegir $|\lambda|=1$ con $\lambda R(t)=u$ y poner $Y(\theta)=\lambda X(\theta+t)$. La fase garantiza $\int|X-Y|^2=2(1-u)$.

Escribir $M_4=\int|X|^4=2-\sum p_j^2+e$, donde $e\ge0$ es el peso de las soluciones $a+b=c+d$ que no identifican los dos multiconjuntos, con peso $\sqrt{p_a p_b p_c p_d}$. En particular
$$
                       \int|X-Y|^4\le 8(1-u)^2+16e .               \tag{3}
$$
En efecto las soluciones que identifican los multiconjuntos aportan como máximo dos veces el cuadrado del segundo momento. Las demás tienen sus cuatro factores multiplicados por números $1-\lambda e^{ijt}$ o sus conjugados, de módulo a lo sumo dos.

Por otro lado, las diferencias con igual frecuencia tienen coeficientes no negativos en $|X|^2$. Así
$$
\begin{aligned}
 \int (|X|^2-|Y|^2)^2
 &=\sum_h |1-e^{iht}|^2\left(\sum_{a-b=h}\sqrt{p_a p_b}\right)^2\\
 &\ge\sum_{a,b}p_a p_b|1-e^{i(a-b)t}|^2=2(1-u^2).                 \tag{4}
\end{aligned}
$$
En (4) podemos restringir la integral a $J=I^c\cap\{\theta:\theta+t\notin I\}$ con pérdida $o(1)$, por la última observación de §2. No se requiere una cota inferior de t.

## 4. Desigualdad puntual

Para $a,b\ge0$, poniendo $C=17/10$,
$$
 (a^2-b^2)^2\le C(a-b)^4+
      2C\left(a^2(a^2-2)^2+b^2(b^2-2)^2\right).                   \tag{5}
$$
Si $a+b>0$, poner $v=(a+b)^2$ y $z=(a-b)^2/v$. La derecha menos la izquierda, dividida por $Cv$, es
$$
 \frac{1+15z+15z^2+z^3}{16}v^2
 -\left(1+\frac{112}{17}z\right)v+4(1+z).
$$
Su discriminante cambiado de signo es
$$
 z\left(\frac{48}{17}-\frac{3874}{289}z+16z^2+z^3\right).
$$
El trinomio hasta el término cuadrático es positivo pues $3874^2<64\cdot48\cdot 17^3$. Para $a+b=0$ ambos son cero.

## 5. Suma de las cotas

En J, por (2) y las cotas de momentos inferiores,
$$
 \int_J |X|^2(|X|^2-2)^2\le M_6-m-4-4e+o(1).
$$
Lo mismo vale para Y porque J excluye también su arco central. Aplicamos (5) con $a=|X|$ y $b=|Y|$, y $|a-b|\le |X-Y|$. Usando (3) y (4),
$$
 2(1-u^2)\le C\big(8(1-u)^2+16e\big)+4C(M_6-m-4-4e)+o(1).
$$
Se cancelan exactamente los términos en e. El valor elegido $u=4C/(1+4C)$ maximiza $2(1-u^2)-8C(1-u)^2$ y da
$$
               M_6-m-4\ge\frac1{2C(1+4C)}-o(1)=\frac{25}{663}-o(1).
$$
Multiplicando por m y usando §2 se obtiene (1).
