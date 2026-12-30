# Reparación de blancos prescritos con ahorro logarítmico

29 de diciembre de 2026. **Antecedente localizado en la segunda ronda bibliográfica.** El [teorema 1 de Hong sobre bases pequeñas](https://hexagonmath.org/pdf/2612.07915v1) ya da el resultado ordinario de esta nota, con mejor dependencia para m pequeño. La transferencia entera sigue de combinarlo con su trabajo previo y con MacKenzie. Se conserva esta demostración independiente por diferencias acotadas porque la reutiliza [la variante con restricciones](restringidas.md).

Orden entero $r\ge2$ fijo. Un blanco es una suma que se desea conseguir. En un grupo abeliano finito $G$ de orden $N=n^r$ (con $n$ real) escribimos $L=\log n$ y usamos sumas ordenadas con repeticiones. Para una función no negativa $f$ ponemos
$$
 E(f)=\sum_{x\in G}|f^{*r}(x)|^2
 =\frac1N\sum_\chi|\widehat f(\chi)|^{2r},\qquad
 \widehat f(\chi)=\sum_{x\in G}f(x)\chi(x).
$$
Para conjuntos y listas tomamos la función de multiplicidad. La energía es monótona por comparación término a término en la convolución, y $E^{1/(2r)}$ es subaditiva por Minkowski en Fourier. En los enteros vale lo mismo para funciones de soporte finito, integrando en el círculo.

## 1. Resultado y alcance

Para todo $T\subseteq G$ de tamaño $1\le m\le nL$, con $n$ suficientemente grande en función de $r$, existe $A\subseteq G$ tal que
$$
 T\subseteq rA,\qquad |A|\ll_r W,\qquad E(A)\ll_r W^r,\qquad
 W=\frac nL+\frac mL\left(1+\log\frac{nL}m\right).
 \tag{1}
$$
En particular $O(n\log n)$ blancos arbitrarios se reparan con energía $O(N)$, partiendo en un número acotado de lotes si hace falta. Para $o(n\log n)$ blancos el coste es $o(N)$ pues $x\log(1/x)\to0$ cuando $x\to0^+$. Al unir a un conjunto de energía $O(N)$, el incremento en este último caso sigue siendo $o(N)$.

El [teorema 6 de C. M. Hong](https://hexagonmath.org/pdf/2612.07887v1) da $E(A)\ll_r m^r+m^{2r}/N$, que conviene usar para $m$ muy pequeño. Su posterior teorema 1 ya amplía el umbral suficiente para coste lineal de $O(n)$ a $O(n\log n)$. La parte pendiente del 1192 es conseguir por ejemplo bases cíclicas de energía lineal salvo ese número de omisiones. La [construcción de MacKenzie](https://doi.org/10.5281/zenodo.25510616) logra cobertura total con pérdida $\log\log N$ en energía.

## 2. Muestreo de listas

Para una ley $\mu$ y una lista $F$ de $D\ge1$ muestras independientes de esa ley se tiene
$$
 \mathbb E E(F)\ll_r D^r+D^{2r}E(\mu).
 \tag{2}
$$
En cada carácter centramos las $D$ variables y desarrollamos el momento absoluto de orden $2r$ de su suma. Se anula cada término con algún índice que aparezca una sola vez. Quedan $O_r(D^r)$ términos de módulo a lo sumo $2^{2r}$. Al volver a sumar la media $D\widehat\mu(\chi)$ usamos $|a+b|^{2r}\le 2^{2r-1}(|a|^{2r}+|b|^{2r})$ y promediamos en los caracteres. Para la ley uniforme $E(\mu)=1/N$. No se requiere ninguna hipótesis de torsión.

Si $m\le n/L$, tomamos para cada blanco una tupla independiente uniforme entre las de suma prescrita. Cada una de las $r$ columnas por separado es una lista de $m$ muestras uniformes independientes. Por (2) y subaditividad hay una elección con energía de la unión $O_r(m^r)$. Esto reproduce la reparación de Hong en ese rango.

## 3. Un paso que elimina al menos la mitad

Trabajamos ahora con $n/L<m\le nL$. Tomamos el único entero $h$ con
$$
 2^{-h}nL < m\le 2^{1-h}nL,\qquad
 d=\lfloor n2^{-h}\rfloor,\quad
 k=\lfloor L/(200rh)\rfloor,\quad u=\lfloor d/k\rfloor .
$$
Así $1\le h\le1+2\log_2 L$, $k\to\infty$ y $u\gg_r n/L^3$ uniformemente. Todas las estimaciones de probabilidad que siguen son uniformes en este rango y en $T$.

Elegimos $r-2$ listas de $d$ muestras uniformes independientes y sea $P$ el conjunto de sumas tomando una entrada de cada una. Para $r=2$ ponemos $P=\{0\}$. Escribimos $B=T-P$. Con probabilidad $1-o(1)$,
$$
 |B|\ge md^{r-2}/2,\qquad |P|\ge d^{r-2}/2.
 \tag{3}
$$
En efecto, en la lista de $md^{r-2}$ diferencias entre blancos y sumas de entradas, dos términos distintos con los mismos índices de las listas no chocan. Si difieren en algún índice, una variable uniforme con coeficiente $\pm1$ aparece sólo en uno y la probabilidad de choque es $1/N$. El número esperado de choques es a lo sumo $(md^{r-2})^2/N=o(md^{r-2})$ pues $md^{r-2}/N\le L/n$. Se aplica Markov, y $|B|\le m|P|$.

Condicionados en las listas anteriores con (3), sorteamos $ku$ elementos uniformes independientes $c_{j,l}$ en $k$ grupos de $u$ entradas. Sean
$$
 H_j=\bigcup_{l=1}^u(B-c_{j,l}),\qquad
 H=\bigcap_{j=1}^k H_j,\qquad H_{-j}=\bigcap_{i\ne j}H_i .
$$
Usaremos como centros puntos de $H$. Para cada $x\in G$,
$$
 \Pr(x\in H_j)=\rho=1-(1-|B|/N)^u,\quad
 \lambda=md^{r-2}u/N,\quad
 \tfrac14\min(1,\lambda)\le \rho\le\min(1,\lambda).
$$
En efecto $1-e^{-\lambda/2}\ge\min(1,\lambda)/4$. Como $d\ge n2^{-h-1}$, $u\ge d/(2k)$ y $L\ge k$, se obtiene $\lambda\ge 2^{-rh-r}$, luego $\rho\ge 2^{-rh-r-2}$ y
$$
 \rho^k\ge n^{-1/20}.
 \tag{4}
$$

### Densidad y energía de los centros

Cambiar una de las $ku\le n$ entradas altera el indicador de $H$ en a lo sumo $2|B|$ puntos. Lo mismo vale para $H_{-j}$. Aplicamos diferencias acotadas de McDiarmid a las partes real e imaginaria de $N^{-1}\sum_{x\in H}\chi(x)$ para todos los caracteres y a las densidades de los $H_{-j}$. Cada cambio cuesta a lo sumo $2L/n$. Las desviaciones de la media exceden $n^{-1/3}$ con probabilidad a lo sumo $2\exp(-n^{1/3}/(2L^2))$ por variable observada. Por unión sobre $2N+k$ variables, con probabilidad $1-o(1)$ se tiene
$$
 |H|/N=\rho^k+O(n^{-1/3}),\qquad
 |H_{-j}|/N=\rho^{k-1}+O(n^{-1/3}),\qquad
 N^{-1}\left|\sum_{x\in H}\chi(x)\right|\le 2n^{-1/3}\quad(\chi\ne1).
 \tag{5}
$$
Usamos la independencia de grupos y la ortogonalidad para calcular las medias. Para $\mu$ uniforme en $H$ resulta por Parseval y (4)
$$
 \sum_{\chi\ne1}|\widehat\mu(\chi)|^{2r}
 \le (4n^{-1/3+1/20})^{2r-2}\,\frac N{|H|}=o(1).
$$
En particular $E(\mu)\le 2/N$.

### Probabilidad de cubrir un blanco

Fijados $t\in T$ y $j$, condicionamos en todos los grupos salvo $j$. La cantidad
$$
 \frac1{u|P|}\sum_{l=1}^u\sum_{p\in P}1_{H_{-j}}(t-p-c_{j,l})
$$
es el promedio de $u$ variables independientes en $[0,1]$ con media $|H_{-j}|/N$. Por Hoeffding, la probabilidad de apartarse más de $n^{-1/3}$ es a lo sumo $2\exp(-2u n^{-2/3})$. La cota vale al descondicionar, y se puede sumar sobre los $mk$ pares. Junto con (4) y (5), con probabilidad $1-o(1)$, para todo $t$ al menos $ku|P|\rho^{k-1}/2$ ternas $(j,l,p)$ dan $t-p-c_{j,l}\in H$, pues la pertenencia a $H_j$ es automática.

Para contar centros distintos basta controlar una sola lista $p+c_{j,l}$, independiente del blanco en el sentido de que trasladarla y cambiarle el signo conserva todas las colisiones. Las parejas con la misma posición $(j,l)$ y distinto $p$ no chocan, las demás chocan con probabilidad $1/N$. Como $ku|P|/N\le1/n$, por Markov con probabilidad $1-o(1)$ el número de parejas en colisión no excede $ku|P|n^{-1/4}$. En consecuencia cada blanco admite al menos $ku|P|\rho^{k-1}/3$ centros distintos. Bajo $\mu$ la probabilidad de cubrirlo usando un centro y una entrada de cada lista es al menos
$$
 \frac{ku|P|}{6N\rho}\ \ge\ \frac{k}{12m}.
 \tag{6}
$$
Aquí usamos $|H|\le 2N\rho^k$, (3) y $\rho\le\lambda$.

### Elección simultánea

Por (2) para muestras uniformes, con probabilidad al menos $9/10$ todas las $r-2$ listas iniciales y la lista conjunta de los $ku$ elementos tienen energía $O_r(d^r)$, escogiendo suficientemente grande la constante de Markov. Las condiciones (3)–(6) fallan con probabilidad $o(1)$ en el experimento completo. Fijamos una realización que cumpla todo.

Sorteamos ahora $D=\lceil60m/k\rceil$ centros independientes de ley $\mu$. Por (6), el número esperado de blancos que faltan es a lo sumo $e^{-5}m$. Por (2) la energía esperada de esta lista es $O_r(D^r+D^{2r}/N)=O_r(D^r)$, pues $D\ll_r nh2^{-h}$. Por Markov hay una elección de energía $O_r(D^r)$ que deja a lo sumo $m/2$ blancos. La unión de las listas y centros tiene tamaño $O_r(nh2^{-h})$ y su energía elevada a $1/(2r)$ es $O_r(\sqrt{nh2^{-h}})$.

## 4. Iteración

Si quedan más de $n/L$ blancos se repite sólo para ellos. El parámetro $h$ aumenta al menos en uno en cada paso. Si $h_0$ es el inicial,
$$
 \sum_{h\ge h_0}\sqrt{nh2^{-h}}\ll\sqrt{nh_0 2^{-h_0}}
 \ll\sqrt{(m/L)(1+\log(nL/m))}.
$$
La cola de a lo sumo $n/L$ se repara como en §2. Sumando los costes de tamaño y de energía elevada a $1/(2r)$ obtenemos (1).

## 5. Consecuencia para enteros

Si $S$ es un conjunto de enteros positivos y $|S\cap[1,X]|=O(X^{1/r}\log X)$, existe $R$ de enteros positivos tal que $rR$ contiene todo $S$ suficientemente grande y $E(R\cap[1,X])=O(X)$. Con $o$ en la hipótesis se obtiene $o$ en la conclusión.

En cada bloque diádico $[Y,2Y)$ grande, fijamos $M=\lfloor Y/(4r)\rfloor$. Aplicamos §1 a los residuos de los blancos del bloque módulo $M$. Tomamos los representantes de $A$ en $[0,M)$ y añadimos a $R$ todos sus trasladados por $jM$ para $1\le j\le \lfloor2Y/M\rfloor$. Para cada blanco del bloque, la suma de los representantes elegidos es congruente y menor que $rM$. La diferencia hasta el blanco es un múltiplo de $M$ entre $rM$ y $2Y$, suma de $r$ desplazamientos permitidos. Cada trasladado cuesta a lo sumo la energía modular pues una igualdad entera implica la congruencia. Hay $O_r(1)$ trasladados. Sólo contribuyen a $[1,X]$ bloques con $Y=O_r(X)$ porque todos los desplazamientos son al menos $M$. La suma geométrica de los costes elevados a $1/(2r)$ da la afirmación, también para $o$ separando un número fijo de bloques iniciales.

En particular el [corolario 7 de Hong](https://hexagonmath.org/pdf/2612.07887v1) se extiende a omisiones $O(X^{1/r}\log X)$, y para $o(X^{1/r}\log X)$ se conserva el límite superior del segundo momento medio si era finito. En efecto, para una base parcial $B$ con segundo momento lineal se tiene $E(B\cap[1,X])=O(X)$ por contar hasta $rX$. En las sumas hasta $X$, las representaciones adicionales tras añadir $R$ están dominadas por las convoluciones mixtas de las dos restricciones con al menos un factor de $R$. Su norma $\ell^2$ conjunta se acota por
$$
 \sum_{j=1}^r\binom rj
 E(R\cap[1,X])^{j/(2r)} E(B\cap[1,X])^{(r-j)/(2r)}
$$
por Parseval y Hölder. Esto es $O(\sqrt X)$ o $o(\sqrt X)$ respectivamente. En el último caso el cambio del segundo momento hasta $X$ es $o(X)$.
