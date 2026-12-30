# Máximos aproximados con historia limitada

30 de diciembre UTC. [Fuentes](frontera.md).

## 1. Enunciado

Utilizar $x(t)=\exp(e^t)$, $Y=\lfloor x(t)\rfloor$, $T=e^t$ y
$$
   B_P(t)=t/2+\log V_P(x(t)),\qquad
   V_P(z)=\prod_{p\le z,\ p\in P}(1-1/p).
$$
Sea $H_P$ la integral de [fijos §2](fijos.md) con el otro color dado por el complemento Q. Suponer que P cubre Y mediante una clase por primo de P hasta Y y que para ciertos $0\le a\le t/2$, $M\ge1$ y $\epsilon\ge0$ se tiene
$$
  H_P(v)\le M,\qquad B_P(v)\le B_P(t)+\epsilon
                          \quad(t-a\le v\le t).
$$
Poner $\tau=100(\epsilon+a e^{-a})$. Probaremos, para a suficientemente grande y $\tau$ suficientemente pequeño,
$$
              -\epsilon\le B_P(t)-B_P(t-h)
              \ll_M (\tau e^h)^{1/4}                              \tag{1}
$$
cuando $h\ge0$ y $\tau e^h$ es suficientemente pequeño según M. En particular $h\le a$. Basta tener definidos los colores para primos hasta Y.

## 2. La escala disponible

Poner
$$
 L=Te^{-a},\quad H=10a,\quad D=T e^{2\epsilon},\qquad
                  \lambda=(T-HL)/D\in[1-\tau/4,1].
$$
Se cumplen $L\ge H^2$ y $D\le e^L$. La paleta R de primos de P entre $e^L$ exclusivo e Y inclusive cumple
$$
         W_p^2\log p\le D
$$
por la desigualdad del máximo aplicada al tiempo $(\log\log p)^-$, usando $W_p$ de [perfil](perfil.md). Los primos restantes de P forman el conjunto inicial. La condición E es evitar sus clases.

Se aplicará [mixta §2](mixta.md) con $\sigma=1$, sólo para E. Todo el argumento sigue idéntico usando una sola unión en la aplicación de Ford, sin realizar la segunda resta. Recogemos las cotas obtenidas allí para la proporción g normalizada por ambos productos. Si un intervalo de Z enteros satisface $\log(Z+1)\ge HL+sD'$ y la paleta actual tiene escala $D'\le D$ y la misma condición E, entonces
$$
 \begin{array}{ll}
   g\le F(s)+O(e^{-H}/\sqrt s) & (0<s\le H),\\
   g\ge f(s)-O(e^{-H})         & (1\le s\le H),\\
   g=1+O(e^{-5H})              & (s\ge H).
 \end{array}                                                       \tag{2}
$$
En la segunda línea usamos la acotación de la función B de colas desde uno. Las clases de E se interpretan en los índices de cada progresión. Se puede usar cualquier s que satisfaga la desigualdad.

## 3. Saturación con margen perdido

Retirar de R los primos mayores hasta alcanzar producto recíproco $\sqrt{2H}$ o agotar R. El producto W retirado es a lo sumo $2\sqrt{2H}$. La proporción normalizada inicial antes de reponerlos es $W(1+O(e^{-5H}))$ pues $\lambda W^2\ge H$ o sólo queda E.

Para los retirados p, $I_p=(v_p,W_p]$ con $v_p=(1-1/p)W_p$. Poner G en cada intervalo igual al número de primeros impactos en p dividido por $(Y/p)V_P(Y)W_p$, y uno después de W. Esto incorpora **exactamente** el redondeo de la progresión. Como hay cobertura,
$$
         0=1-\int_1^\infty(G(v)-1)dv+O(e^{-4H}).
$$
Afirmamos
$$
             \int_1^\infty |G(v)-F(v^2-1)|dv\ll_M\sqrt\tau .          \tag{3}
$$

Primero tratar $v\le1+\tau$. Los p que llegan ahí tienen $W_p\le1+2\tau$ por $p>e^L$ y su masa recíproca es $O(\tau)$. La criba superior en la progresión de p da el mayorante para su integral
$$
     \ll \sum_p \frac{V_P(\min(p-1,Y/p))}{p V_P(Y)}.
$$
En efecto cribar en sus índices por los anteriores hasta $Y/p$ a una potencia fija suficientemente pequeña, con [Ford 3.6(a)](https://ford126.web.illinois.edu/sieve2023.pdf#page=38), y recuperar el producto hasta el mínimo por Mertens. Para $Y/p$ acotado basta el conteo de una progresión.

Para $p\le Y^{1-\tau}$ el cociente cuesta $O(1/\sqrt\tau)$, por $W_p\le1+2\tau$ y la condición de máximo a la altura $\log\log(Y/p)$ cuando éste determina el mínimo. Para los mayores aplicar (2) de fijos con desplazamiento $h_0=\log(1/\tau)$. La demostración por grupos allí es uniforme porque $h_0\le a$, $\tau T\ge L$ y sólo se gastan O(1) unidades al aproximar las alturas de los extremos. Además
$$
 \Delta_Q(t-h_0,t)\ge h_0/2-\epsilon-O(1)
$$
por Mertens y la condición de máximo. Así el coste es $O_M(\sqrt\tau)$, como también para F en ese tramo.

Para $1+\tau<v\le W$ usar la progresión de p con longitud $Y_p$ y los primos anteriores. Su escala es $D_p=D/W_p^2$ y
$$
       \log(Y_p+1)\ge T-\log p\ge HL+(\lambda v^2-1)D_p .
$$
Al aplicar (2) con $u=\lambda v^2-1\gg\tau$, reemplazar el denominador $Y_p$ por $Y/p$ produce error adicional $O(e^{-HL}T)$ en G, pues el error relativo es $\le p/Y$ y $1/V_P(Y)\ll T$. En consecuencia
$$
               G(v)\le F(\lambda v^2-1)+O(e^{-H}/\sqrt\tau).
$$
El mayorante se mantiene para $v>W$ sin error.

La diferencia entre este nuevo término principal y $F(v^2-1)$ es no negativa e integra $O(\sqrt\tau)$ en $v>1+\tau$, usando $F-1$ en el cambio de variable $v\mapsto\sqrt\lambda v$ y el comportamiento de F en cero. El error sobre $[1+\tau,W]$ cuesta $O(\sqrt H e^{-H}/\sqrt\tau)$. Ya está controlada la parte positiva de $G-F$ y por $f(1)=0$ también la negativa, lo que da (3).

## 4. Detección del defecto

Sea $r=T e^{-h}$ y poner
$$
 A=\sqrt{D/r},\quad W(r)=V_P(e^r)/V_P(Y),\quad
 \delta=\min(1-W(r)/A,1/4),\quad
 I=[(1-\delta/2)A,(1-\delta/4)A].
$$
Por hipótesis $W(r)\le A$, y $W(r)\ge1$. Basta probar $\delta^2\ll_M A\sqrt\tau$ cuando $A\sqrt\tau$ es suficientemente pequeño. En efecto, en ese caso $\delta<1/4$ y $B_P(t)-B_P(t-h)=\log(A/W(r))-\epsilon$. Podemos suponer $\delta>100\tau$. Cada $w\in I$ corresponde a un primo q de R con $\log q\le r$ o cae más allá de todos los intervalos de R, y $1-rw^2/D\ge\delta/4$.

Si $A\le5$, (2) en la progresión inicial de q permite reemplazar $F(w^2-1)$ por $F(w^2-1+\delta/8)$ en la mayoración de G sobre I. En efecto
$$
 \lambda w^2-rw^2/D\ge w^2-1+\delta/8
$$
y $D_q\le D/w^2$.

Para a grande en ese caso $W\ge5$ salvo si se agotó R, y en la extensión el mismo reemplazo vale por $F>1$. Como en [perfil §2](perfil.md), la ganancia es $\gg\delta^2$, y los errores de (2) y de redondeo son $O(\sqrt\tau)$ o menores. Esto basta.

Para $A>5$, tomar los v con
$$
    7\le A^2(\lambda-v^{-2})\le 8,\qquad B=\sqrt{2/(\lambda-v^{-2})}.
$$
Estos v están entre $1+\tau$ y $1.3$, su intervalo tiene longitud $\asymp A^{-2}$ y $A/2\le B\le A\sqrt{2/7}$. Se tiene
$$
                  F(\lambda v^2-1)=(B/v)F(2).
$$
Probaremos con alguna constante absoluta $c>0$
$$
                  G(v)\le (B/v)(F(2)-c\delta^2+O(e^{-H})).          \tag{4}
$$
La extensión por unos lo cumple. En otro caso, en la progresión de p contar sólo E y los primos anteriores quitando de éstos los mayores hasta alcanzar producto recíproco total B, contando en éste los ya quitados en el primer impacto (peso $W_p\le1.31<B$). Si no se llega a B, (2) para E sola da $G(v)\le(B/v)(1+O(e^{-H}))$, lo que basta. Si se llega, el peso alcanzado es $B'\in[B,B(1+2e^{-L})]$ y la escala restante $D'=D/(B')^2$. Por elección de B se tiene $\log(Y_p+1)\ge HL+2D'$.


Usar la identidad (3) de mixta a parámetro dos, con $\sigma=1$. Las nuevas coordenadas son $w/B'$ desde $w=B'$. Todo I se ve en la segunda recursión, porque $w/B'\in[7/5,2]$ allí y se retira hasta $\sqrt{H/2}$ o se agota R. En el segundo caso la extensión por unos se mantiene. El argumento ordinario $u=2(w/B')^2-1$ admite un aumento de $\delta/4$ pues en la clase de q
$$
        \log(Y_{p,q}+1)\ge HL+2D'-r\ge HL+(u+\delta/4)D/W_q^2.
$$
Así el minorante de (2) en I da una ganancia $\gg\delta$ por la derivada de f en $[2,8]$. El error $O(e^{-H})$ integrado en todo el paso cuesta a lo sumo $O(\sqrt H e^{-H})$, que se puede escribir $O(e^{-H})$ usando la cota más precisa $O(e^{-2H})$ de la contracción de mixta. Más allá de H en los argumentos basta $g=1+O(e^{-5H})$. La banda I mide $\gg\delta$ tras dividir por $B'$. Por ello la cota para la criba reducida es $F(2)-c\delta^2+O(e^{-H})$, y multiplicar por $B'/W_p$ y redondear da (4).

Integrando (4) frente a $F(\lambda v^2-1)$ y usando (3) y la comparación de integrales al final de §3 se obtiene $\delta^2/A\ll_M\sqrt\tau+e^{-H}/A$. Esto termina la prueba de (1).
