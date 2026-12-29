# Más de la mitad de las parejas de cada vecindad tienen muchos testigos

29 de diciembre de 2026 UTC. Resultado parcial de estabilidad para [Erdős 600](https://erdosproblemaday.com/problem/600). Sea $r\ge2$ fijo, $t=r-1$, y sea G un grafo simple de n vértices en que cada arista tiene entre uno y t testigos, es decir vecinos comunes. Poner $F_i(n)$ igual al máximo número de aristas para un límite superior de $i-1$ testigos por arista. En esta nota
$$
                 g=1+F_{r+1}(n)-e(G).
$$
Es el parámetro $g_*$ de la [nota sobre testigos](testigos.md).

**Teorema.** Existen $c_r,C_r>0$ tales que para cada y y cada $U\subseteq N_G(y)$ de tamaño $d\ge3$ que induce un grafo sin aislados, la proporción de parejas distintas de U con al menos $r+2$ testigos en G es como mínimo
$$
               \frac12+c_r e^{-C_rg}-C_r\frac{gd}{F_2(d)}.                   \tag{1}
$$
Se puede tomar toda la vecindad y se puede restringir, por ejemplo, a los extremos de cualquier emparejamiento en ella. Para *cualquier* U dentro de la vecindad, con o sin aislados, vale la cota sin el término exponencial.

En particular, si hay una sucesión de órdenes con $F_{r+1}(n)-F_r(n)$ acotado, en todos los óptimos de $F_r(n)$, y en cualquier vecindad de tamaño creciente, el límite inferior de la proporción es **estrictamente mayor que un medio**. También se obtiene uniformidad en todas las vecindades de tales óptimos. En efecto, la [desigualdad de clonado](vecindades.md) da $d_G(x)+s(x)\ge\Delta(G)-O_r(g)$ para todo x, donde $s(x)$ cuenta las aristas cuyo único testigo es x. Cada arista contada está dentro de $N_G(x)$, de grado interno máximo t, de modo que $s(x)\le td_G(x)/2$. Se tiene $\Delta(G)\ge2F_r(n)/n$ y $F_r(n)\ge F_2(n)\gg n^2\exp(-C\sqrt{\log n})$ por la [construcción de Behrend y Ruzsa–Szemerédi](saturacion.md#paso-1-un-núcleo-denso-y-testigos-para-sus-parejas-entre-partes), completada con aislados si hace falta. También basta el producto de triángulos, que da $F_2(n)\gg n^{1+\log_3 2}$ para todo n grande.

El primer paso usa los soportes de testigos para insertar un grafo entero. El segundo obtiene una partición en caso de aproximación a la mitad. El último excluye esa partición mediante un argumento de parejas de conjuntos.

## 1. Los grafos de parejas sobre U

Escribir $W(x,z)=N_G(x)\cap N_G(z)$, $L=G[U]$. Su grado máximo es t. Sobre U formar otro grafo R con las parejas que **no** son aristas de G y tienen exactamente $r+1$ testigos. Para todo $x\in U$ poner
$$
             D_x=\bigcup_{z\in N_R(x)}(W(x,z)\setminus\{y\}).
$$
Por la [cota lineal del suelo](testigos.md#3-una-condición-de-grado-en-cada-vecindad) con $P=\{y\}$ y por la segunda afirmación de la proposición de ese apartado, hay una constante $B_r\ge1$ tal que
$$
             |D_x|\le b,\qquad e_L(N_R(x))\le b,\qquad b=B_rg.             \tag{2}
$$
Se aplican allí las dos cotas a toda la vecindad, y luego se restringen. Además
$$
  |D_x\cap D_z|\ge r\quad(xz\in E(R)),\qquad
  |D_x\cap D_z|\le r-2\quad(xz\in E(L)),                                     \tag{3}
$$
pues en el primer caso ambos contienen los r testigos distintos de y y en el segundo cada uno sólo contiene vecinos del extremo correspondiente distintos de y.

Las no aristas con entre uno y r testigos tienen una cubierta por a lo sumo $2(r+1)g$ vértices en el grafo entero. Para verlo tomar un emparejamiento maximal de estas no aristas. Al unir los dos extremos de cada una, todo triángulo nuevo usa sólo una arista nueva porque se trata de un emparejamiento. Hay conflicto si dos uniones crean testigos sobre una misma arista antigua. Cada vértice del emparejamiento participa en una sola unión y una unión sólo puede entrar en conflicto con otra que tenga por extremo uno de sus a lo sumo r testigos. Así, en el grafo de conflictos se puede elegir una parte independiente de tamaño al menos la fracción $1/(r+1)$ del total. Todas esas uniones simultáneas son válidas y su número no supera $g-1$. Los extremos del emparejamiento maximal dan la cubierta. No hay parejas de cero testigos en U, pues se comparte y. Por ello, para contar parejas con menos de $r+2$ testigos en U basta sumar $O_r(gd)$ a $e(R)$, incluidas las aristas de L.

## 2. Los triángulos de R

Retirar de G las aristas de L y todas las aristas desde cada x de U hacia $D_x\cup\{y\}$. Se han borrado a lo sumo $(b+1+t)d$ aristas. Como en el [principio de modificación](testigos.md#1-un-principio-de-modificación), se pueden quitar las aristas antiguas que queden sin testigos con coste total incluido en $O_r(gd)$, ya que cada triángulo destruido contiene una de las primeras aristas borradas.

Ahora U es independiente y los extremos de toda arista de R no tienen testigos en lo que queda. Se puede insertar en R cualquier subgrafo en que cada arista tenga exactamente un triángulo. No se forman triángulos mixtos, pues uno de éstos requeriría dos aristas antiguas hacia un mismo punto exterior desde una pareja de R. Por la definición de g el subgrafo insertado tiene a lo sumo $O_r(gd)$ aristas.

Elegir una biyección aleatoria uniforme de un óptimo de $F_2(d)$ hacia U y conservar únicamente sus triángulos que caen íntegros en R. Las aristas de ese óptimo se particionan en sus triángulos y cualquier subcolección sigue siendo válida por unicidad. Si T es el número de triángulos de R, la esperanza de aristas insertadas es $F_2(d)T/\binom d3$. Por tanto, poniendo $\zeta=gd/F_2(d)$,
$$
                  T=O_r(\zeta d^3).                                          \tag{4}
$$

## 3. Partición si la densidad se acerca a la mitad

Sea $m=e(R)$, $\varepsilon=1/4-m/d^2$, $\gamma=\max(0,\varepsilon)+\zeta$. Si $m<d^2/8$ ya se tiene (1), rebajando $c_r$ y aumentando $C_r$ si hace falta. Suponer en adelante $m\ge d^2/8$. En esta sección $N$ y $d_x$ se refieren a R. Para una arista uv de R aleatoria uniforme, la identidad de conteo por grados y Cauchy dan
$$
 0\le\mathbb E[d-|N(u)\cup N(v)|]
    =d-\frac{\sum_x d_x^2}{m}+\frac{3T}{m}
    \le 4\varepsilon d +O_r(\zeta d).
$$
En particular $\varepsilon\ge -O_r(\zeta)$, lo que da ya la versión sin término exponencial, pues $g/d=O(\zeta)$. También
$$
       \mathbb E[e_R(N(u))+e_R(N(v))]
       =\frac1m\sum_x d_x e_R(N(x))\le\frac{3dT}m=O_r(\zeta d^2).
$$
Elegir uv donde la suma de la primera variable multiplicada por d y la segunda sea $O_r(\gamma d^2)$. Para $A=N(u)$, $B=U\setminus A$, sólo los puntos de B fuera de $N(v)$ pueden contribuir aristas interiores de B que no se hayan contado en $e_R(N(v))$. Se sigue
$$
 e_R(A)+e_R(B)=O_r(\gamma d^2),\qquad
 D=|A||B|-e_R(A,B)=O_r(\gamma d^2).                                        \tag{5}
$$
Para la última cota se usa $|A||B|\le d^2/4$. Si $\gamma$ es suficientemente pequeño en función de r, se tienen $|A|,|B|\ge d/8$, porque de lo contrario $|A||B|\le7d^2/64$ y $m\ge d^2/8$ obligaría a muchas aristas interiores.

## 4. Las aristas antiguas y los testigos compartidos

Suponer desde ahora que L no tiene aislados, de modo que $e(L)\ge d/2$. Basta tratar el caso de $\gamma$ suficientemente pequeño. Por (2),
$$
        \sum_{xx'\in E(L)}|N(x)\cap N(x')|
                 =\sum_{z\in U}e_L(N(z))\le bd .
$$
En cada arista de L interna de A, el número de vecinos comunes en B en el grafo R es al menos $|B|$ menos el número de parejas ausentes de R desde sus dos extremos a B. Hay una cota análoga al invertir las partes. Las parejas ausentes se cobran a lo sumo t veces por extremo. En consecuencia
$$
 \frac d8(e_L(A)+e_L(B))\le bd+2tD.
$$
Por (5) y $b/d=O_r(\zeta)$ quedan al menos $d/4$ aristas de L entre A y B.

Orientar cada una de estas M aristas desde A hacia B. Colorear todos los puntos de los conjuntos $D_x$ independientemente de rojo o azul, con probabilidades iguales. Para la arista orientada $(x,z)$ marcarla si todo $D_x$ es rojo y todo $D_z\setminus D_x$ es azul. La probabilidad es al menos $p=2^{-2b}$. Aclarar las marcas con monedas adicionales de modo que cada arista tenga probabilidad exactamente p de quedar marcada.

Si $(x,z)$ y $(x',z')$ están marcadas, todo punto de $D_x\cap D_{z'}$ debe estar en $D_{x'}\cap D_{z'}$, pues en caso contrario sería rojo y azul. La última intersección tiene tamaño a lo sumo $r-2$ por (3). Por tanto la pareja $(x,z')$ falta en R. Esto vale incluso para una arista emparejada consigo misma. Cada pareja ausente se produce por a lo sumo $t^2$ pares ordenados de aristas antiguas. Si X es el número de marcas finales, cada par ordenado de marcas tiene probabilidad a lo sumo p, por lo que
$$
             p^2 M^2=(\mathbb E X)^2\le\mathbb E X^2\le p t^2 D .
$$
Así $D\ge p d^2/(16t^2)$. Por (5) se obtiene $\gamma\ge c'_r p$. Esto último vale también en el caso descartado de $\gamma$ grande ajustando $c'_r$. Como $\varepsilon\ge-O_r(\zeta)$, resulta $\varepsilon\ge c'_r p-O_r(\zeta)$. Reincorporar las $O_r(gd)$ parejas apartadas en la sección 1 y pasar de $d^2/2$ a $\binom d2$ cuesta $O_r(\zeta)$ en proporción. Esto demuestra (1).

La conclusión sólo obliga a muchos testigos en una fracción de las parejas. En los [ejemplos con gran mínimo de testigos](regular.md) todas las parejas no adyacentes satisfacen incluso una condición más fuerte. No se demuestra que tales grafos puedan ser óptimos.
