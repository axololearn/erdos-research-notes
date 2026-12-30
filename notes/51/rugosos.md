# Primos en progresión con cofactor sin factores pequeños ni prohibidos

30 de diciembre de 2026 UTC. Esto da el insumo de [la progresión de portadores](progresion.md). El tamaño del mayor factor aquí es mayor que el obtenido en [la ventana alta](altos.md). Permite imponer un conjunto arbitrario de exclusiones de masa recíproca fija pequeña y una cota inferior fija en la escala logarítmica para **todos** los factores del cofactor. El punto es contar con un primo marcado a un lado y quitar su condición en el otro lado al estimar la pérdida.

## 1. Enunciado y notación

Hay constantes absolutas $0<\delta<10^{-5}$ y $0<\xi<1$ tales que, para y suficientemente grande, $L=\log y$, $z=y^\delta$, $S=y^{0.492}$, $j=\lceil1/\delta\rceil+1$ y cualquier conjunto E de primos de $(z,S]$ con $\sum_{p\in E}1/p\le\xi$, se cumple lo siguiente.

Para $1\le b\le z$ entero, salvo $O(B/L^4)$ excepciones en cada intervalo diádico $[B,2B)$, hay más de $y^{0.7}$ primos distintos q de $(y,2y]$ tales que
$$
 q-1=An,\qquad A=2^j b,\qquad p\mid n\ \Longrightarrow\
                               z<p\le S,\quad p\notin E ,                \tag{1}
$$
donde p denota un primo. Las excepciones pueden depender de E. Llamar rugoso a un entero positivo sin factores primos hasta z. Llamarlo permitido si además no tiene factores en E. Los factores de un permitido podrían superar S, posibilidad que se excluirá por tamaños.

Fijar
$$
   M=y^{0.49},\qquad H=y/(AM),\qquad
   J=\pi(2y)-\pi(y),\qquad
   V_A=\prod_{p\le z}\left(1-\frac{\varphi(A)}{\varphi(Ap)}\right).
$$
Se tiene $V_A\gg1/\log z$, pues A es par y para los demás primos el término restado es a lo sumo $1/(p-1)$. La escala de comparación será
$$
                      Z_b=\frac{J V_A}{\varphi(A)\log z}.
$$

En toda la prueba se toman primero constantes absolutas en los lemas siguientes para $\delta$ suficientemente pequeño. Luego se fijan $\delta,\xi$ suficientemente pequeños y por último se hace tender y a infinito. Los umbrales para y y las cotas de restos sí pueden depender de las constantes ya fijadas.

## 2. Dos estimaciones elementales

Para $y^{0.45}\le X\le y^{0.50}$ usar un intervalo $I=[cX,CX]$ con $(c,C)=(1,17/16)$ o $(15/16,2)$. Para y grande
$$
 \sum_{s\in I\ {\rm rugoso}}\frac1s \gg \frac1{\log z},\qquad
 \sum_{\substack{s\in I\ {\rm rugoso}\\s\ {\rm no\ permitido}}}
                \frac1{\varphi(s)}
                      \ll\frac{\xi+\delta}{\log z}.                       \tag{2}
$$
La primera es la criba lineal inferior sobre enteros a nivel $y^{0.1}$, con densidades $1/p$, restos individuales acotados y Mertens. Se puede tomar una constante absoluta para todo $\delta$ suficientemente pequeño, por ejemplo usando sólo el nivel $z^4$. Para la segunda, $s/\varphi(s)\le2$ para y grande ya que hay a lo sumo $1/\delta$ factores superiores a z, contando repeticiones. Escribir $s=pl$ con $p\in E$. Si $CX/p\ge z$, hay $O(CX/(p\log z))$ posibilidades rugosas l. En efecto para $U\ge z$ basta cribar hasta $z^{1/10}$ a nivel $z^{1/2}$ los enteros hasta U. Si $CX/p<z$ se requiere $l=1$, luego esta parte cuesta $O(1/L)$ por el teorema de los números primos en I. Sumar da (2), con constantes independientes de $\delta$ y $\xi$.

## 3. Cribar el factor libre

Usamos la criba lineal como en [umbral §3](umbral.md) y el [teorema 1.1 de Maynard](https://arxiv.org/abs/2006.06572) como en [altos §1](altos.md). Para un h rugoso cuyo producto con A esté en los rangos especificados a continuación, contar primos q de $(y,2y]$ con $Ah\mid q-1$ y $(q-1)/(Ah)$ rugoso. El nivel de la criba es $D=y^{0.001}$. Las densidades para $p\le z$ son $\varphi(A)/\varphi(Ap)$ porque h es rugoso. En p igual a dos la densidad es $1/2$ y la condición de dimensión uno vale uniformemente. Para $D\ge z^{4}$ se obtienen cotas inferior y superior por múltiplos positivos absolutos de
$$
                        \frac{J V_A}{\varphi(Ah)}
$$
con error aditivo a cada lado acotado por
$$
 \mathcal R_b(h)=
  \sum_{d\le D}\left|
    \pi(2y;Ahd,1)-\pi(y;Ahd,1)-\frac{J}{\varphi(Ahd)}
                \right| .                                                \tag{3}
$$
En los dos usos basta sumar estos errores sobre los parámetros, **incluido b**. Por la cota trivial $O(y/\varphi(k))$ de los errores por módulo k y Cauchy–Schwarz, cualquiera de los promedios de distribución con ahorro de cualquier potencia de L permite multiplicidad acotada por una potencia fija de $\tau(k)$. Se usa $\sum_{k\le y}\tau(k)^a/\varphi(k)\ll_a L^{O_a(1)}$ por producto de Euler. Para Bombieri–Vinogradov se puede usar J en lugar de la diferencia de integrales por el teorema de los números primos con error que ahorra cualquier potencia de L.

* **Primer uso.** $h=ts$ con $y^{0.03}<t\le y^{0.04}$ primo y $H/t\le s\le17H/(16t)$ rugoso. Aplicar Maynard con los dos factores $(Atd,s)$. Dividir t en intervalos diádicos de extremo inferior $y^u$ con $0.03\le u\le0.04$, truncando el último. Para y grande $A\le y^{0.0001}$. Tomar $Q_1=2y^{u+0.0011}$ y $Q_2=2y^{0.51-u}$. Los tres exponentes antes de absorber constantes son
$$
  1.0211-u,\qquad 3.5832+5u,\qquad 9.712+u .
$$
Están separados de 1, 4 y 10 por márgenes absolutos. Los productos de módulos admiten a lo sumo $\tau(k)^4$ elecciones de $b,t,d,s$ para $k=Atds$. Así al sumar (3) en este uso el coste total es $O(y/L^{30})$.
* **Segundo uso.** $h=m$ rugoso con $15M/16\le m\le2M$. Los módulos $Amd$ no superan $y^{0.492}$ para y grande. Por Bombieri–Vinogradov la suma de errores cuesta también $O(y/L^{30})$.

Por tanto, salvo las excepciones admisibles, la suma de los errores de ambos usos a b fijo es $\le Z_b/L$. En efecto en el intervalo $[B,2B)$ se tiene $Z_b/L\gg_{\delta} y/(B L^4)$.

## 4. Justificar la sustracción

Fijar b no excepcional. En el primer uso contar las tuplas $(q,t,s)$ con t fuera de E, s permitido y $m=(q-1)/(Ats)$ rugoso. Por posiciones de los intervalos $15M/16\le(1-1/y)16M/17\le m\le2M$ para y grande. El factor $1-1/y$ permite y real. Tenemos $y^{0.45}\le H/t\le y^{0.50}$. Por Mertens
$$
 \sum_{\substack{y^{0.03}<t\le y^{0.04}\\t\ {\rm primo},\ t\notin E}}
                   \frac1t\ge\log(4/3)-\xi+o(1).
$$
Por (2) y para $\xi+\delta$ suficientemente pequeño la suma sobre s permitidos de $1/s$ es $\gg1/\log z$ para cada t. Como $\varphi(Ats)\le\varphi(A)ts$, la cota inferior de §3 da al menos $c_1 Z_b-Z_b/L$ tuplas con $c_1>0$ absoluto.

Para las que tengan m no permitido contar primero los pares $(q,m)$ del segundo uso con $v=(q-1)/(Am)$ rugoso. Esto relaja la restricción en $v=ts$. Cada par se cuenta a lo sumo 34 veces en las tuplas, ya que $v\le y$ y cada divisor primo marcado t supera $y^{0.03}$. Los primos de A son todos a lo sumo z, así que $\varphi(Am)=\varphi(A)\varphi(m)$. Por la cota superior de §3 y (2) aplicada a M, la pérdida de tuplas es a lo sumo
$$
                  34\big(C_1(\xi+\delta)Z_b + Z_b/L\big)
$$
con $C_1$ absoluto. Fijar las constantes de forma que $34 C_1(\xi+\delta)<c_1/2$. Para y grande quedan $\gg Z_b$ tuplas. Cada una da (1), pues $s\le17y^{0.48}/16$, $m\le2y^{0.49}$ y $t\le y^{0.04}$ son menores que S, y n es su producto. Para q fijo hay a lo sumo $\tau(q-1)^2=y^{o(1)}$ tuplas, y $Z_b\gg y^{0.999}/L^3$. Esto demuestra el lema.

## 5. Uniformidad sobre los módulos para la transferencia

Con las mismas constantes se puede escoger un único conjunto $\mathcal B$ de enteros b excepcionales con el tamaño señalado en §1, **independiente de E**. En §3 se suman los errores absolutos sobre todos los parámetros de ambos usos antes de imponer la exclusión de E. En §4 sólo se usa la suma recíproca acotada por $\xi$ y todas las minoraciones valen para cada E. Por tanto bastan los b para los que la suma de ambos errores excede $Z_b/L$ como conjunto excepcional. En particular
$$
                  \sum_{b\in\mathcal B}1/b\ll L^{-3}.
$$
Es crucial que la excepcionalidad se mida para el parámetro b **completo**, antes de escoger sus factores, al [transferir la parte pequeña de cada predecesor](traspaso.md).

De hecho para todo T fijo puede asegurarse $\sum_{b\in\mathcal B}1/b\ll_T L^{-T}$. En ambos usos de §3 pedir $O_T(y/L^{T+10})$ para la suma de (3) en lugar de $O(y/L^{30})$. Es posible por Maynard y Bombieri–Vinogradov con ahorros arbitrarios, sin variar los exponentes de los niveles, que tienen holgura fija. El mismo umbral $Z_b/L$ da $O_{\delta,T}(B/L^{T+6})$ excepciones por intervalo diádico y la cota requerida tras sumar.
