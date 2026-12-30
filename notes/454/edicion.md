# Cambiar una parte muy pequeña de la sucesión de primos

30 de diciembre de 2026 UTC. [Pregunta y fuentes](frontera.md). Tomamos las marcas de [modelo](modelo.md) con otra escala y otro llenado. Esta vez se mantienen los primos verdaderos, con sus índices originales, fuera de muy pocas zonas. Esto da una limitación para una prueba por estimaciones con excepciones. No da una sucesión de primos que refute el 454.

## 1. Resultado

Escribir
$$
     U(x)=(\log x)^{3/5}(\log\log x)^{-1/5}
$$
para x grande. Existe una constante $b>0$ y una sucesión estrictamente creciente de enteros positivos $a_n$ para la que

1. Se cumple $\#\{n\le N:a_n\ne p_n\}\ll N\exp(-bU(N))$.
2. Para todo $\alpha<1/2$ ningún primo hasta $(\log n)^\alpha$ divide $a_n$ si n es bastante grande.
3. En la notación de [modelo](modelo.md), $\limsup H(n)=2$. Además, para todo n suficientemente grande con $H(n)>0$,
$$
                H(n,i)\ge .1\log n\quad (1\le i\le \exp(bU(n))).
$$

Los cálculos emplean el [teorema de los números primos con resto de Vinogradov y Korobov](https://teorth.github.io/expdb/blueprint/chap-prime_counting_function.html) y la [cota de Iwaniec para Jacobsthal](https://doi.org/10.1515/dema-1978-0121). No se supone RH.

## 2. Escalas

Usar F de modelo y tomar $w(x)=cU(x)$ con c absoluto positivo suficientemente pequeño para que
$$
                 p_n=F(n)+o(D(n)),\qquad D(x)=x e^{-8w(x)}.
$$
En efecto la estimación $\pi(x)=\operatorname{li}(x)+O(x e^{-aU(x)})$ con $a>10c$ da esto por inversión, pues $\log\log n=o(U(n))$ y $p_n\sim n\log n$.

Fijar un entero inicial m grande como centro. Para obtener el centro siguiente aumentar m en $\lceil W(m)\rceil$, donde
$$
                   W(x)=\sqrt{xD(x)}/10=x e^{-4w(x)}/10.
$$
En cada banda $[N,2N]$, $w(x)=w(N)+o(1)$ pues $x w'(x)=o(1)$. En cualquier intervalo $x=m+O(W(m))$ se cumple $D(x)\sim D(m)$ y $W(x)\sim W(m)$ uniformemente.

Cerca de cada m poner $D=D(m)$, $L=\log m$, $P=\prod_{p\le\sqrt L}p$ y $R=\lfloor e^{2w(m)}\rfloor$. Elegir A impar, congruente con dos módulo todo primo impar que divide P, a distancia $\le P$ de $F(m)-D$. Tomar $s\in[R,100PR]$ múltiplo de R y B múltiplo de P con $|sF'(m)-B|\le.01$, por Dirichlet como en modelo. Poner r la primera potencia de dos con $4r\ge .55D$, de modo que $4r<1.10D$.

La zona de cambios está limitada por
$$
                  l=m-2rs,\qquad h=m+(1+2r)s.
$$
Se cumple $h-l=O(Ds)\le m e^{-5w(m)}$ para m grande porque $\log P\ll\sqrt L=o(w(m))$. Esto es $o(W(m))$ y las zonas quedan separadas. En $[N,2N]$ afectan a lo sumo $O(e^{4w(N)})$ zonas de longitud $O(N e^{-5w(N)})$. Sumando hasta N se obtiene la primera cota con $b=c/2$, pues hasta $\sqrt N$ basta contar todos los índices y $w(\sqrt N)>(1/2)w(N)$ para N grande.

## 3. Construcción y pegado

Conservar $a_j=p_j$ fuera de los interiores de las zonas, incluidos l y h. Marcar en cada zona

$$
 a_m=A,\quad a_{m+s}=A+B,\qquad
 a_{m-ts}=A-tB+4t-2,\quad a_{m+(1+t)s}=A+(1+t)B+4t-2
$$
para cada potencia de dos $1\le t\le r$. Igual que antes los primos hasta $\sqrt L$ no dividen ningún valor marcado. En la zona el resto de linealizar F en m vale $O((Ds)^2/m)=o(D)$. Para $d_z=F(z)-a_z$, las marcas centrales tienen $d_z=(1+o(1))D$ y en las otras dos filas
$$
                  |d_z-D+4t-2|\le .01(1+t)+o(D).
$$
En particular todas tienen $-.12D\le d_z\le 1.02D$ y las dos marcas extremas, las de $t=r$, tienen $d_z\le .46D$.

Considerar los segmentos entre marcas consecutivas, incluyendo los dos extremos l y h como extremos adicionales de la interpolación. Sus pendientes son $(1+o(1))L$. Entre marcas esto sigue directamente de las fórmulas pues las pendientes valen $B/s+O(1/s)$. En los dos últimos segmentos la longitud es $rs\gg Ds$ y las correcciones de los extremos sobre F son $O(D)$, lo que basta. Las pendientes son no decrecientes si nos limitamos al intervalo entre las dos marcas extremas. En el lado izquierdo valen $B/s-4/s$ salvo en el tramo de longitud s junto a m, donde valen $B/s-2/s$. El tramo de los centros tiene pendiente $B/s$ y a la derecha se suman las correcciones en el orden inverso.

En cada segmento de recta g elegir para cada índice interior j un entero $a_j$ sin divisores primos hasta $Y=\sqrt L/\log L$ y
$$
                       .1L\le a_j-g(j)\le .15L.
$$
Es posible por Iwaniec con $k=\pi(Y)$, porque $k^2\log^2(2k)=o(L)$. Las pendientes garantizan crecimiento estricto incluso en los empalmes con los extremos, y se obtiene la segunda propiedad de §1. Como F se desvía de cada cuerda a lo sumo $o(D)$ en esta zona, para todo índice grande j, dentro o fuera de tales zonas,
$$
                           a_j\le F(j)+.14D(j).                       \tag{1}
$$

## 4. Todos los índices

Para todo índice grande n distinguimos lo siguiente.

* Si n es interior de un segmento, usar el salto hasta su extremo más próximo. La posición reflejada queda en el segmento, así que la diferencia simétrica es a lo sumo $.15L-2(.1L)<0$. Es irrelevante qué pendiente tenga el siguiente segmento.
* En un centro o una marca con $t<r$ se obtiene dos con salto s o $ts$, igual que en [modelo §4](modelo.md). En una marca de parámetro r el salto $rs$ une su centro con uno de los índices l o h. El coste es a lo sumo $(2\cdot .46-1+o(1))D<0$ pues el error de F en la zona es $o(D)$ y el extremo conserva su primo.
* Si n conserva su primo por estar fuera de los interiores, existe un centro m con $0<|n-m|\le 2 W(n)$. Tomar ese salto hacia m. El otro extremo cumple (1). El coste de F es a lo sumo
$$
               \frac{2}{n}(2W(n))^2=.08D(n)
$$
por la cota de la segunda derivada. El coste total es a lo sumo $(.08+.14-1+o(1))D(n)<0$. Este caso incluye l y h.

Así $H(n)\le 2$ eventualmente. Si es positivo, sólo puede ser en los dos centros o en las marcas no extremas. Para $i\le e^{bU(n)}$ se tiene $i<s$. Los dos vecinos están en interiores de los dos segmentos adyacentes, con pendientes no decrecientes. Esto da $H(n,i)\ge .2L\ge .1\log n$.

Finalmente $a_j/j\to\infty$ pues también $a_j\ge F(j)-O(D(j))$. Para cada pendiente irracional positiva el mínimo de $a_j-\lambda j$ se alcanza en un único n. Cuando $\lambda$ crece ese índice tiende a infinito, comparando cualquier prefijo con el término que lo sigue. Sumando las dos desigualdades estrictas se tiene $H(n)>0$. Todos los términos son impares salvo el primer primo dos. El salto $i=n-1$ tiene diferencia $\gg n$ para n grande, ya que $D(n)=o(n)$ y la segunda derivada de F es $\gg1/n$ en $[n/2,3n/2]$, siendo positiva fuera. Por tanto $H(n)=2$ para todos esos n grandes y se concluye.
