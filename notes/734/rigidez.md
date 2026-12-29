# Rigidez de los soportes con dos opciones

29 de diciembre de 2026 UTC. Este argumento refuerza la [primera cota logarítmica](dos-opciones.md). No se supone que el grupo sea abeliano. Es una obstrucción para una clase de construcciones. No da una respuesta general a [Erdős 734](https://erdosproblemaday.com/problem/734).

## Teorema

Sea $G$ un grupo de orden $q$ y sean $f_1,\ldots,f_m:G\to\{0,1\}$, con $m\asymp q$. Supóngase que hay elementos $t_{ij}=t_{ji}$ para $i\ne j$ tales que

$$
 f_i(h)f_j(h)+f_i(t_{ij}h)f_j(t_{ij}h)=1 \quad (h\in G). \tag{1}
$$

Para cada $i$, cada traslación se repite a lo sumo $L$ veces entre los $t_{ij}$, con $L$ fijo. Entonces, cuando $q\to\infty$, al menos $q/2-O(1)$ columnas son completas, es decir, tienen $f_i(h)=1$ para todo $i$. El error depende sólo de $L$ y de las constantes de comparación entre $m$ y $q$.

Para aplicar el resultado a [diseños desarrollados](dos-opciones.md), usar un grupo de etiquetas $D$ de orden $q/2$ y los bloques indexados por $(h,z)\in G\times D$ con los puntos $(i,a_i(h)z)$ de filas activas $f_i(h)=1$. Para cada $i\ne j$ y **todo $h\in G$**, exigir que la fibra de $p_{ij}(h)=a_i(h)a_j(h)^{-1}$ en ese valor sea exactamente $\{h,t_{ij}h\}$ con dos elementos. Esto implica $t_{ij}^2=1$ en la aplicación. La cobertura única de cada par entre filas, contando los índices, da (1), pues para el par de etiquetas $x,y$ se necesita $p_{ij}(h)=xy^{-1}$ y $z=a_i(h)^{-1}x$. Con $n=mq/2$, el tamaño $m$ tiene multiplicidad $\Omega(n)$. La cobertura única impide duplicados entre bloques de al menos dos puntos. No se infiere (1) para un diseño general.

## Primer paso. Las filas se aproximan a una misma mitad

Todas las medias son uniformes y se usan parejas ordenadas de índices distintos. Escribimos $T_i=1-f_i$, usando también $T_i$ para su conjunto de unos, $v=\mathbb E_i f_i$ y $\tau=1-v$. El producto $f_if_j$ tiene media $1/2$ para $i\ne j$. Por ello $\mathbb E_h v^2=1/2+O(1/m)$ y $\mathbb E_h f_i\ge1/2$ para cada $i$.

La matriz de Gram de los $f_i$ con el producto escalar de media es $J/2+\operatorname{diag}(\mathbb E_h f_i-1/2)$. Al centrar las filas, los $r_i=T_i-\tau$ tienen Gram de norma de operador a lo sumo uno. En particular, para toda función vectorial $b(h)$ de norma puntual a lo sumo uno,
$$
 \sum_i\left\|\mathbb E_h r_i(h)b(h)\right\|^2\le1. \tag{2}
$$
Se aplica la cota escalar del operador a cada componente y se suma.

Para cada $i$ definimos
$$
 g_i(h)=\frac1{m-1}\sum_{j\ne i} T_i(t_{ij}h).
$$
Si $T_i(h)=1$, la ecuación (1) obliga a $g_i(h)=0$. Si $f_i(h)=f_j(h)=1$, en el lugar trasladado al menos una de las dos filas tiene un cero. Así, para $S=\{i:f_i(h)=1,\ g_i(h)\le u\}$ se tiene $\binom{|S|}2\le |S|(m-1)u$, de modo que $|S|/m\le 2u+1/m$.

Fijado un entero $d\ge2$, sea $a_i(h)=(1-g_i(h))^d$. Para cada $h$, separando $u=d^{-1/2}$, se sigue que
$$
 \mathbb E_i|a_i(h)-T_i(h)|\le 2d^{-1/2}+1/m+e^{-\sqrt d}=:\epsilon_{d,m}. \tag{3}
$$
También para $a=\mathbb E_i a_i$ vale $|a-\tau|\le\epsilon_{d,m}$.

La función $1-g_i(sh)$, con variables $s,h$, es el producto escalar del vector de probabilidades de $t_{ij}s$ para $j\ne i$ uniforme con el vector $(f_i(xh))_{x\in G}$. Sus normas respectivas se acotan por $\sqrt{L/(m-1)}$ y $\sqrt q$. Tomando potencias tensoriales y reescalando se obtiene
$$
 a_i(sh)=\langle A_i(s),B_i(h)\rangle,\qquad
 \|B_i(h)\|\le1,\quad \|A_i(s)\|\le K_d=(Lq/(m-1))^{d/2}.
$$
La misma factorización con las mismas cotas vale para $a$ por suma directa con pesos $1/\sqrt m$.

Por (1) se cumple $T_i(h)T_j(t_{ij}h)=0$. En su media sobre $i\ne j,h$ podemos sustituir $T_i(h)$ por $\tau(h)$ con error a lo sumo $\epsilon_{d,m}+K_d/\sqrt{m-1}$. Para el término de error con $r_i$ se aproxima $T_j(t_{ij}h)$ por $a_j(t_{ij}h)$, usando (3) y la biyectividad de la traslación. Luego se aplica (2) con $j$ fijo y $b=B_j$, seguido de Cauchy–Schwarz sobre $i\ne j$. En la media que queda se puede sustituir $T_j(t_{ij}h)$ por $\tau(t_{ij}h)$ con la misma cota de error, cambiando variable a $z=t_{ij}h$ y aproximando $\tau(t_{ij}^{-1}z)$ por $a(t_{ij}^{-1}z)$. Primero tomando $m\to\infty$ y después $d\to\infty$, resulta

$$
 \mathbb E_{i\ne j,h}(1-v(h))(1-v(t_{ij}h))=o(1). \tag{4}
$$

Si $x=v(h)$ e $y=v(t_{ij}h)$, entonces $1-\max(x,y)\le\sqrt{(1-x)(1-y)}$. Por (4) la media de $\max(x,y)^2$ tiende a uno. La media de $x^2+y^2$ también tiende a uno, luego la media de $\min(x,y)^2$ tiende a cero. Se deduce $\mathbb E_h v=1/2+o(1)$.

Sea $\delta_i=\mathbb E_h f_i-1/2\ge0$. Su media es $o(1)$, así que todos salvo $o(m)$ índices son buenos, con $\delta_i=o(1)$ uniformemente, usando como umbral la raíz cuadrada de la media. Además
$$
 |T_i\triangle T_j|/q=\delta_i+\delta_j\quad(i\ne j).
$$

## Segundo paso. Una mitad común exacta

Fijar una fila buena $i_0$ y poner $T=T_{i_0}$. Sea $D=\{t_{i_0j}:j\ne i_0\}$. Se tiene $|D|\ge(m-1)/L\gg q$, y para $s\in D$ los conjuntos $sT$ y $T$ son disjuntos por (1). Como $|T|=q/2-o(q)$, todas las traslaciones de $D^{-1}D$ conservan $T$ con error $o(q)$ en diferencia simétrica.

Sea $H=\langle D^{-1}D\rangle$. El índice de $H$ es acotado y el diámetro de su grafo de Cayley con este conjunto generador también lo es. En efecto, en una geodésica los vértices tomados de tres en tres tienen bolas de radio uno disjuntas, de tamaño al menos $|D|$. Por la desigualdad triangular, $|sT\triangle T|=o(q)$ uniformemente en $s\in H$. Al promediar en $H$ se ve que $T$ dista $o(q)$ de una unión $U$ de órbitas $Hh$ de la acción izquierda. En una órbita de densidad $p$ de $T$, la discrepancia media relativa es $2p(1-p)\ge\min(p,1-p)$, así que se redondea por mayoría.

Todas las filas buenas satisfacen $|T_i\triangle U|=o(q)$ uniformemente. Para cualquier $t=t_{ij}$ con $i$ bueno, $tT_i$ es disjunto de $T_i$ por (1). De ahí $|tU\cap U|=o(q)$. Ahora bien, $U$ y todas sus trasladas son uniones de órbitas del núcleo normal de $H$, subgrupo de índice a lo sumo $[G:H]!$ por la acción en las clases laterales. En consecuencia $tU\cap U$ es vacío. Por la misma discreción, $|U|=q/2$ pues $|U|=q/2+o(q)$. Así, cada $t_{ij}$ con al menos un índice bueno intercambia exactamente $U$ y su complemento $V$.

Para $i$ bueno vale incluso $T_i\subseteq U$. De existir $h\in T_i\cap V$, para todo $j\ne i$ se tendría $t_{ij}h\in U\setminus T_i$. Habría al menos $(m-1)/L$ puntos de ese tipo, contradiciendo $|U\setminus T_i|=o(q)$. Por (1), en cada $h\in U$ a lo sumo una fila buena tiene $f_i(h)=1$, ya que todas las buenas están completas en $V$.

## Tercer paso. Las filas restantes

Sea $b=m-o(m)$ el número de filas buenas. Para cada fila mala $j$, sea $s_j=|T_j\cap V|$. Para cada $u\in T_j\cap V$ y cada fila buena $i$ se cumple $t_{ij}u\in U$ y $f_i(t_{ij}u)=1$ por (1). Todas esas $bs_j$ imágenes son distintas para $j$ fijo, pues entre índices buenos distintos los lugares posibles son disjuntos, y con $i$ fijo la traslación es inyectiva. Por ello $s_j\le q/(2b)=O(1)$.

Para acabar, si $s_j>0$ e $i$ es bueno, fijar $u\in T_j\cap V$. También se cumple $f_j(t_{ij}u)=1$. Al variar $i$ se obtienen al menos $b/L\gg q$ lugares distintos en $U$ con $f_j=1$. Dos filas malas distintas $j,k$ comparten a lo sumo $s_j+s_k=O(1)$ unos en $U$, pues comparten al menos $q/2-s_j-s_k$ en $V$ y exactamente $q/2$ en total. Por inclusión y exclusión de dos términos, sólo hay $O(1)$ filas malas con $s_j>0$. En efecto, tomar un número fijo de ellas mayor que $qL/(2b)$ con margen fijo agotaría más de $q/2$ lugares para $q$ grande. En total se pierden a lo sumo $O(1)$ columnas completas en $V$. Esto demuestra el teorema.
