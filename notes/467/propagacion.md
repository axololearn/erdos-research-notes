# Convergencia del error en la masa armónica

30 de diciembre UTC. [Fuentes](frontera.md). Retenemos la hipótesis de [fijos §1](fijos.md), una partición fija con clases que pueden variar al cambiar X. En [record](record.md) se obtuvo la mitad de la masa con un error acotado. Ahora probaremos que dicho error converge y que hay control cuantitativo incluso en ventanas donde la partición depende de la ventana.

## 1. Resultado

Si una partición de los primos en dos colores R y Q sirve para los dos recubrimientos a todo tamaño entero suficientemente grande, existen constantes $c_R,c_Q$ tales que
$$
      \sum_{p\le X,\ p\in C}\frac1p
      =\tfrac12\log\log X+c_C
         +O\left(\left(\frac{(\log\log\log X)^2}{\log\log X}\right)^{1/7}\right)
                   \qquad (C=R,Q).                                \tag{1}
$$
En particular la hipótesis completa de equilibrio de [Davis](https://itsdavis.com/solved-conjectures/results/erdos-467-two-prime-covers/balanced-partitions/) se deduce en la sucesión de **todos** los tamaños. Por [tercio (4)](tercio.md) se requiere incluso
$$
              \liminf_{\ell\to\infty}D(\ell)\log\ell/\ell
                                      \ge 4/\pi.                   \tag{2}
$$
La longitud $\ell=\lfloor X^{2/3}/\log(\lfloor X^{2/3}\rfloor)\rfloor$ con el numerador también redondeado hacia abajo pasa por todo entero suficientemente grande, ya que la raíz fraccionaria tiene incrementos menores que uno y lo mismo ocurre al dividir H por $\log H$.

La hipótesis de colores fijos es más restrictiva que en el 467. Tampoco se usa como premisa la conjetura de Elliott.


## 2. Control de máximos futuros

En las coordenadas de [memoria](memoria.md) tomemos un intervalo $[S,U]$ con $S\ge1$ y $U$ finito o infinito. Suponer que ambos colores cubren en $Y=\lfloor x(t)\rfloor$ para todo $t\in[S,U]$, y que $H_R,H_Q\le M$ allí. Las constantes podrán depender de M. Trabajaremos con
$$
         B_C(t)=t/2+\log V_C(x(t)),\qquad
         B_R(t)+B_Q(t)=c_*+O(e^{-t}) .                            \tag{3}
$$
La segunda fórmula es [Mertens](https://www.shoup.net/ntb/ntb-b2.pdf#page=79) para los primos completos. También sale por sumación parcial de $\sum_{p\le z}\log p/p=\log z+O(1)$, pues el resto en la sumación parcial aporta una constante con error $O(1/\log z)$. Los términos de orden dos y superiores del logaritmo tienen cola $O(1/z)$.

Si $[v,v+l]\subset[S,U]$ y l es suficientemente grande, entonces
$$
   \sup_{v\le t\le U}B_C(t)\le
       \sup_{v\le t\le v+l}B_C(t)+O_M\big((1+l)^{1/4}e^{-l/8}\big).  \tag{4}
$$
Para $l\le v$ se puede sustituir el error por
$$
                         O_M((1+l)^{1/4}e^{-l/4}).                  \tag{5}
$$

En efecto extender la ventana inicial por tramos de longitud uno, con posible tramo final más corto. Si el supremo aumenta en el tramo j, $j\ge0$, elegir t en él a distancia vertical $\le\epsilon$ del nuevo supremo, con $\epsilon$ arbitrariamente pequeño. Entonces $t\ge v+l+j$ y memoria se aplica con $a=\min(t-v,t/2)\ge (l+j)/2$. Usar $h=1$ da la cota al subir el supremo, pues $t-1$ pertenece a la ventana anterior. Al hacer tender $\epsilon$ a cero se obtiene
$$
                  O_M((l+j)^{1/4}e^{-(l+j)/8}).
$$
En el caso $l\le v$ se tiene $a\ge l+j/2$ y se gana el factor adicional $e^{-l/8}$. Sumando los incrementos se obtienen (4) y (5). No hace falta que el supremo se alcance justo en el instante de un salto.

Denotar por $D_N$ la mayor oscilación de los dos B en $[S+N,U]$ para $0\le N\le U-S$. Por (3) y (4), $D_0\ll_M1$. Para verlo tomar l fijo grande y usar en la ventana inicial que la oscilación de B en longitud l es $O(l+1)$ por monotonía de $-\log V_C$ y Mertens. Después (4) acota todo máximo futuro por el inicial con error acotado y (3) da la cota inferior mediante el máximo del otro color. Para ventanas cortas basta el primer paso.

## 3. Un tramo con oscilación pequeña

Sea N suficientemente grande para M y $N\le U-S$. Poner
$$
       a=2\log N,\qquad A=(D_{N/2}+N^{-1})\log N/N .
$$
Partir el comienzo de $[S+N/2,S+N]$ en $m=\lfloor N/(2a)\rfloor$ tramos cerrados consecutivos de longitud a. Llamar $Z_i$ al supremo de $B_R$ en el tramo i. Para algún $i<m$ se cumple
$$
                      Z_i-Z_{i+1}\le D_{N/2}/(m-1).
$$
Esto se sigue sumando las diferencias. Elegir t en el tramo $i+1$ con $B_R(t)\ge Z_{i+1}-N^{-2}$. Los a momentos anteriores a t están dentro de estos dos tramos. Por ello memoria vale en t para R con
$$
       \epsilon=N^{-2}+D_{N/2}/(m-1),
       \qquad \tau\ll A .
$$

Tomar $l=\tfrac12\log((\log N)/A)$, que tiende a infinito uniformemente y satisface $l\le\log N$. Para $0\le h\le l$ se tiene $\tau e^h\ll\sqrt{A\log N}=o(1)$. Por memoria (1) en $[t-l,t]$ la oscilación de $B_R$ es $O_M((A\log N)^{1/8})$. La misma cota vale para $B_Q$ por (3), ya que $t-l\ge N/2$. Además $l\le t-l$, por lo que (5) acota todo aumento futuro de ambos máximos por
$$
   O_M\left((\log N)^{1/4}(A/\log N)^{1/8}\right)
                   =O_M((A\log N)^{1/8}).
$$
Nuevamente (3) limita por abajo cualquier valor posterior de cada función usando el máximo de la otra. Como $t\le S+N$, se concluye
$$
       D_N^8\ll_M (D_{N/2}+N^{-1})\frac{(\log N)^2}{N}.              \tag{6}
$$
Sea $b_N=((\log N)^2/N)^{1/7}$. Para N grande se tiene $b_{N/2}\le 2b_N$ y $1/N\le b_N$. Así (6) da $(D_N/b_N)^8\ll_M 1+D_{N/2}/b_{N/2}$. Empezando en un intervalo fijo $[N_0,2N_0]$ donde $D_N\ll_M1$ y duplicando se tiene por inducción
$$
                         D_N\ll_M b_N .                            \tag{7}
$$

## 4. Consecuencias

En la partición fija, por [fijos §4](fijos.md) se puede tomar $U=\infty$, S suficientemente grande y M absoluto. Entonces cada $B_C$ es de Cauchy en el infinito, con error $O(b_{t/2})$ desde t en cuanto $t\ge2S$. Los términos de orden superior en el producto de C tienen cola $O(1/X)$. Así resulta (1), y el cociente controlado de productos a que se refiere [tercio (2)](tercio.md) se cumple con exponente $1/2$. Esto prueba (2).

Para una partición que sólo sirve desde $x(s_0)$ hasta $x(U)$, entendiendo los extremos redondeados hacia abajo, fijar $\eta>0$ y suponer $s_0$ grande y
$$
            S=s_0+(2+\eta)\log s_0,\qquad U>S .
$$
Entonces [fijos (9)](fijos.md) da $H_C\ll_\eta1$ en $[S,U]$ para ambos colores, eligiendo $c>1/(2+\eta)$ menor que medio. Por tanto (7) vale uniformemente para todo $N\le U-S$ suficientemente grande en función de $\eta$. Así el equilibrio asintótico en franjas de potencias se cumple en cualquier sucesión de tiempos $t\in[S,U]$ con $t-S\to\infty$, sin escoger subsucesiones de máximos, incluso si los colores se fijan de nuevo para cada ventana. Las conclusiones no abarcan los repartos elegidos para un único tamaño sin condiciones de máximo.
