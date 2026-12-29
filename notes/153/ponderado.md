# Una cota de pendiente casi unitaria en las dos puntas

29 de diciembre de 2026 UTC. Refinamiento de [cambios §2](cambios.md) a partir de la [sugerencia de la revisión de graphs600](../review-153-cambios.md) de sumar con peso logarítmico. Se usan todas las diferencias de órdenes cortos dentro de las rachas de saltos, se elige la pendiente para cada x y se suma en ambas puntas. Demostración escrita, sin formalización de este refinamiento.

Con la misma notación, $n\ge2$ y T el número de cambios de suma de rangos, resulta
$$
                   Q\ge8\log\frac{n^2}{n+T}-190.
$$
El logaritmo es natural. El interés está en el término creciente, no en la constante absoluta.

## Selección de pendientes

Sean $0<\epsilon\le1$, $c=1+\epsilon$, $b=1+2\epsilon$. En el barrido de [cambios §2](cambios.md), sustituir el 4 por c. Si un índice j no admite ningún salto a $l>j$ con $c(a_l-a_j)<n(l-j)$ se le pone en Y. El último índice pertenece a Y. Entre dos índices de Y la pendiente es al menos $n/c$.

Fundir los saltos consecutivos hasta llegar al próximo índice aceptado. Así quedan $y=|Y|$ tramos de $k_i$ huecos cada uno, admitiendo tramos de cero huecos, todos terminados en un índice de Y. Se tiene $\sum k_i=n-y$ y la suma de las longitudes espaciales de los tramos es a lo sumo $n(n-y)/c$. Tomar $R=\lceil2/\epsilon\rceil$. Para cada $1\le h\le R$ tomar todas las diferencias de marcas cuyos índices distan h dentro de cada tramo, incluyendo sus extremos. Hay $\sum_i(k_i+1-h)_+\ge n-hy$ de ese orden. Su suma es a lo sumo h veces la longitud conjunta de los tramos, porque cada hueco interviene a lo sumo h veces. Las N diferencias tomadas entre todos los órdenes son enteras positivas distintas. Por ello
$$
 Rn-\frac{R(R+1)y}2\le N,\qquad
 N^2\le R(R+1)n^2/c.
$$
Como $\sqrt{(1+1/R)/c}\le\sqrt{1-\epsilon/4}\le1-\epsilon/8$ y $R+1\le4/\epsilon$, se sigue $y\ge\epsilon^2n/16$.

Para $F(x)=|A\cap[0,x]|$, los récords de $ni-ba_i$ sobre esas marcas dan $nF(x)\le bx+n|X|$. En el rectángulo $X\times Y$, dos parejas distintas de igual suma de rangos tienen sumas a distancia al menos $n(1/c-1/b)=n\epsilon/(bc)$. Se puede aplicar la cuenta de tramos de [cambios](cambios.md). Con $A_0=n+T+D/n$,
$$
 n F(x)\le bx+\frac{16}{\epsilon^2}
 \left(T+1+\frac{2bcD}{n\epsilon}\right)
 \le bx+\frac{192 A_0}{\epsilon^3}
 \qquad (x\ge0).                                           \tag{1}
$$
La reflexión $D-A$ tiene los mismos D y T, al invertir el orden y restar cada suma de rangos de $2(n-1)$.

## Peso adaptativo

Poner $L=2^{24}A_0$. Dado $x\ge L$, tomar $\epsilon=(L/x)^{1/4}/16$. Entonces $192A_0\le x\epsilon^4$ y $n\le\epsilon x$. Aplicar (1) con ese mismo valor a todo $0\le u\le x$. Así $nF(u)\le bu+\epsilon x$. Por Sidon, para $N(x)=|S\cap[0,x]|$,
$$
 2N(x)=\sum_{a\in A,\ a\le x} F(x-a)+F(x/2)
 \le \frac b n\int_0^x F(u)\,du+\frac{\epsilon x}{n} F(x)+F(x/2).
$$
Aquí $\int_0^x F(u)du=\sum_{a\le x}(x-a)$. Usando $F(x/2)\le F(x)$ se obtiene
$$
 \frac{n^2 N(x)}{x^2}\le b^2/4+b\epsilon/2+\epsilon(b+\epsilon)
  =1/4+(5/2)\epsilon+5\epsilon^2\le 1/4+3\epsilon .
$$

Si $D>L$, sea $H=\log(D/L)$, y $q_-$ la suma de cuadrados de las longitudes de los huecos de S recortados al intervalo $[L,D]$. En cada recorte la integral de $1/x$ está acotada por la longitud del recorte dividida por el máximo de L y el extremo izquierdo original. Cauchy da
$$
 H^2\le q_-\left(\frac{N(D)}{D^2}+2\int_L^D\frac{N(x)}{x^3}\,dx\right)
 \le\frac{q_-}{n^2}\left(H/2+31/16\right).
$$
En efecto, el peso de cada suma $s\le D$ dentro del paréntesis inicial es $1/\max(s,L)^2$, y $\int_L^D (L/x)^{1/4}dx/x\le4$. En la otra punta se obtiene lo mismo para $q_+$ en $[D,2D-L]$. Los dos recortes de un mismo hueco, si los hay, acumulan a lo sumo el coste original. Dividiendo por $t=n(n+1)/2$ resulta
$$
 Q\ge\frac{8}{1+1/n}\frac{H^2}{H+31/8}\ge8H-39,
$$
porque $H\le\log n\le n$. Esta última cota sigue siendo trivial si $D\le L$ y se define H por la misma expresión. Como $D\ge n(n-1)/2\ge n^2/4$ por diferencias distintas, se tiene $A_0/D\le5(n+T)/n^2$. Basta usar $39+8\log(5\cdot 2^{24})<190$.

No hay cota universal creciente mientras T pueda ser del orden de $n^2$.
