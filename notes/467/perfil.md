# Equilibrio uniforme de arriba abajo

30 de diciembre de 2026 UTC. [Fuentes](frontera.md). Usamos las notaciones y el resultado de [potencia](potencia.md), incluidas las hipótesis de su §5, por tanto una sola paleta P cubre Y con $T=\log(Y+1)$ y $W_p^2\log p\le T$. El conjunto P puede variar con Y. En [record](record.md) este criterio se da en los nuevos máximos para un conjunto fijo.

## 1. Enunciado

Para $1\le r\le T$ se tiene, con constantes absolutas y **uniformemente**,
$$
 W(r):=\prod_{p\in P,\ \log p>r}(1-1/p)^{-1}
    =\sqrt{T/r}\left(1+O(r^{-1/4})\right).                          \tag{1}
$$
En particular $V_P\asymp T^{-1/2}$ y los productos de densidad de ambos colores hasta $e^r$ son comparables a $1/\sqrt r$ si Q es el complemento de P en los primos hasta Y. La masa recíproca de P hasta Y se determina hasta $O(1)$ sin hipótesis en otros tamaños.

Usamos los intervalos $\mathcal I_p$ de potencia §4 en la coordenada v. La función G cuenta los primeros impactos en p, en proporción relativa al producto de los primos anteriores dentro de su progresión, extendida por unos al final. De la prueba de potencia §5,
$$
 \int_1^\infty |G(v)-F(v^2-1)|dv\ll T^{-1/2}.                       \tag{2}
$$

## 2. Defecto en una escala

Basta tratar r grande. Sea $A=\sqrt{T/r}$, entonces $W(r)\le A$ por hipótesis. Definir
$$
 \delta=\min(1-W(r)/A,1/4),\quad
 I=[(1-\delta/2)A,(1-\delta/4)A].
$$
Suponer $\delta>0$. El intervalo I está después de $W(r)$, por tanto a cada $w\in I$ le corresponde o bien la extensión final o un primo q con $\log q\le r$. Se cumple
$$
 1-rw^2/T\ge \delta/4 .                                             \tag{3}
$$
Si $A\le5$, en I podemos usar el primer impacto con parámetro $u=w^2-1+\delta/4$ porque $\log(Y_q+1)\ge T-r\ge uT/W_q^2$, donde $Y_q$ es la longitud de la progresión. Si $W_q\le 10$ la escala nueva es $\ge T/100$. La cota (2) de potencia da $G(w)\le F(u)+O(T^{-\alpha}\Phi(u))$. Como $u\ge w^2-1$ y $w\ge1+\delta/2$, la integral del error es $O(T^{-1/2})$ para $\delta\ge1/T$. Para $W_q>10$ usar $u'=W_q^2-1$ y $T/W_q^2$ en potencia, con coste $O(T^{-\alpha})$ por el decaimiento exponencial y $F(u')\le F(u)$. En la extensión se usa $1<F(u)$. La derivada por tramos de F es negativa separada de cero en $(0,26]$, por [colas §2](colas.md). Así (2) fuerza $\delta^2\ll T^{-1/2}$, también trivial si $\delta<1/T$.

## 3. Escalas profundas

Sea $A>5$. Usar la banda
$$
 7\le A^2(1-v^{-2})\le8,\quad
 B=\sqrt{2/(1-v^{-2})}.
$$
Mide $\asymp A^{-2}$ y $A/2\le B\le\sqrt{2/7}A$. En la banda
$$
       F(v^2-1)=(B/v)F(2)\asymp A .                                \tag{4}
$$
Afirmamos para alguna constante absoluta $c>0$ que
$$
     G(v)\le (B/v)\left(F(2)-c\delta^2+O(r^{-\alpha})\right).
                                                                         \tag{5}
$$
Si G proviene de una progresión en p, su logaritmo de longitud más uno es al menos $T(1-v^{-2})=2T/B^2\ge7r$. Así la progresión está bien definida. Si $W_p>B$, el parámetro $W_p^2-1$ en la escala $T/W_p^2$ da $G(v)\le F(2)+O(T^{-\alpha})$ como en §2. Esto basta por $B/v\ge2$, y también basta si G vale uno por extensión.

Sea ahora $W_p\le B$. Si no hay masa para llegar a B, acotar G por $1/(V_PW_p)\le B/v$ y usar $F(2)>1$. Si la masa llega, tomar el primo h cuyo intervalo cumple $v_h<B\le W_h$ (si $W_p=B$, se puede usar $h=p$ directamente, sin la alternativa de h pequeño). Si $h<p$ y $h\le r^2$, al conservar sólo los primos hasta h el coste multiplicativo es $v_h/W_p\le B/v$, y por Ford 3.6(a) como en potencia §3 la proporción normalizada tras la criba es $1+o(1)$ por $7r/\log(r^2)\to\infty$.

En los demás casos borrar todos los primos desde h en adelante. El producto retirado en la progresión es $B'/W_p$ con $B'=W_h\in[B,(1+2/r^2)B]$. Para los restantes usar escala $D'=T/(B')^2\asymp r$ y parámetro dos. En la identidad (5) de potencia para esta nueva criba, las nuevas coordenadas son $w/B'$ para las antiguas w a partir de $B'$. Se usan los minorantes (2) de potencia en las progresiones y por (3) allí la pérdida total es $O(r^{-\alpha})$ como en su §4.

Para las coordenadas con $w\in I$ el parámetro ordinario es $u=2(w/B')^2-1$. Está en $[3,8]$ para r grande y admite un aumento de $\delta/4$. En efecto la escala nieta en q es $T/W_q^2$ y la longitud nieta más uno tiene logaritmo al menos
$$
 2T/(B')^2-r\ge (u+\delta/4)T/w^2
$$
por (3). Como el nuevo argumento se elige para cada w, podemos mantener el mismo error que para el ordinario de extremo derecho $2(W_q/B')^2-1$ si éste era mayor que el mejorado, usando entonces ese extremo. Si no, el coste de error baja por monotonía de $T\Phi$ (operador de potencia). En la extensión final se usa $1>f(u+\delta/4)$. La función f tiene derivada positiva separada de cero en $[3,9]$. Se gana $\gg\delta$ en cada punto de una banda de longitud $\gg\delta$ en la nueva coordenada. Por tanto la criba reducida da a lo sumo $F(2)-c'\delta^2+O(r^{-\alpha})$. Multiplicar por $B'/W_p$ da (5).

Por (2), (4) y (5), $\delta^2/A\ll T^{-1/2}+r^{-\alpha}/A$. Luego $\delta\ll r^{-1/4}$, de modo que para r suficientemente grande no se activó la restricción a $1/4$. Esto concluye (1) y tomando un r suficientemente grande fijo da las comparabilidades de §1 por Mertens.

## 4. Tamaños próximos al extremo

Como observa la [segunda lectura](../review-467-potencia.md), si $1<A\le1.1$, la ganancia por unidad de aumento del argumento en §2 se puede multiplicar por $(A-1)^{-3/2}$, pues $\delta\le1-1/A$, $u\ll A-1$ y $F(u)=b/\sqrt u$. Así
$$
 \delta\ll T^{-1}+(A-1)^{3/4}T^{-1/4}.
$$
Para $0<h<T/10$, $r=T-h$, obtenemos
$$
 W(T-h)=1+\frac{h/2+O(1+h^{3/4}+h^2/T)}T .                         \tag{6}
$$
En particular P aporta primos a distancia multiplicativa acotada de Y. Más generalmente, si h es suficientemente grande y $h\le T^{2/3}$, los primos de P con $T-2h<\log p\le T-h$ tienen masa recíproca $\asymp h/T$, y todos sus intervalos $\mathcal I_p$ están en $1+\Theta(h/T)$ por (6).
