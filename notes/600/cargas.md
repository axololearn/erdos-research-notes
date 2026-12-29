# Borrados compartidos y testigos de carga pequeña

29 de diciembre de 2026 UTC. Resultado estructural para [Erdős 600](https://erdosproblemaday.com/problem/600). No supone que los testigos sean únicos. Fijar $r\ge2$ y un grafo simple G de orden n con entre uno y $r-1$ testigos por arista, donde un testigo es un vecino común de los extremos. Poner
$$
       g=1+F_{r+1}(n)-e(G),\qquad W(x,u)=N_G(x)\cap N_G(u).
$$
Se busca qué impondría una diferencia acotada entre los máximos consecutivos. El punto de partida es [la restricción a las vecindades](mitad.md). Se obtienen dos conclusiones. Para grupos grandes en una vecindad se pueden exigir cantidades de testigos de orden casi lineal en n en algunas de las parejas **entre** grupos. Para familias arbitrarias de parejas con pocos testigos se obtiene una restricción en la repetición de las aristas que conducen a esos testigos.

## 1. Precios de una modificación simultánea

Fijar $U\subseteq V(G)$ con $|U|=d\ge3$. Sea J cualquier grafo simple sobre U. Para cada $z\notin U$ poner $S_z=N_G(z)\cap U$. Elegir $D_z\subseteq S_z$ y retirar todas las aristas internas de U, así como las aristas desde cada z hacia $D_z$. Se dejan por ahora las aristas que han quedado sin testigo. Poner
$$
       B=e_G(U)+\sum_{z\notin U}|D_z|,\qquad b=g+(2r-1) B.
$$
Llamar $R(x,u)$ al conjunto de z para los que $x,u\in S_z\setminus D_z$. En este punto son los testigos que sobreviven para la pareja $xu$. Sean $J_0$ y $J_1$ los subgrafos de J donde respectivamente $|R|=0$ y $1\le |R|\le r$.

1. Si $T_0$ es el número de triángulos de $J_0$, entonces
$$
                        T_0\le \binom d3 b/F_2(d).                     \tag{1}
$$
2. Si para cada x y z sobreviven a lo sumo m aristas $xu$ de $J_1$ con $z\in R(x,u)$, con $m\ge1$, entonces
$$
                         e(J_1)\le 4r m b.                            \tag{2}
$$

Para ambas operaciones, una vez hechas las inserciones quitar las aristas antiguas que sigan sin testigo. El coste conjunto con los B borrados iniciales es a lo sumo $(2r-1)B$ por los triángulos destruidos, como en [testigos](testigos.md#1-un-principio-de-modificación). Las últimas supresiones no destruyen ningún triángulo. Así una inserción que respete el tope de r testigos y cubra de triángulos todas las aristas nuevas tiene tamaño menor que b.

Para (1) se puede insertar dentro de $J_0$ cualquier subgrafo en el que cada arista pertenezca a un único triángulo. No hay triángulos mixtos pues U quedó independiente y los extremos no tienen testigos exteriores supervivientes. Permutar al azar un óptimo de $F_2(d)$ sobre U y conservar sólo los triángulos que caigan en $J_0$ da en esperanza $F_2(d)T_0/\binom d3$ aristas, ya que sus triángulos son disjuntos en aristas y cada subcolección conserva la unicidad.

Para (2) tomar una arista de $J_1$ y descartar todas las que usen alguna de sus aristas supervivientes hacia testigos, incluida ella misma. Cada paso descarta a lo sumo $2rm$ por la hipótesis. Repetir hasta agotar y de las elegidas mantener por un corte aleatorio al menos la mitad en un subgrafo bipartito. Se pueden insertar todas las mantenidas. Cada una tiene justamente sus testigos supervivientes y no hay triángulos dentro de U. Cada arista antigua recibe a lo sumo un nuevo testigo por la selección disjunta de aristas de soporte. Esto prueba (2).

## 2. Particiones de una vecindad en grupos grandes

Tomar tres conjuntos A, C, E disjuntos de s vértices cada uno, $U=A\cup C\cup E$. Escribir
$$
   M=\sum_{\substack{\{x,u\}\subset U\\ x,u\ \mathrm{en\ grupos\ distintos}}}
                                     |W(x,u)|.
$$
Entonces
$$
       g+(2r-1)\left(e_G(U)+\sqrt{2nM}\right)
                    \ \ge\ \frac{s^3}{\binom{3s}3}\, F_2(3s).          \tag{3}
$$
En efecto tomar como J el grafo tripartito completo de esas clases. Para cada z exterior dejar sus aristas a uno de los grupos con más vecinos y borrar las de los otros dos. Si sus tres grados en orden no creciente son $a_z,b_z,c_z$, el coste es $b_z+c_z$ y
$$
   (b_z+c_z)^2\le 2(b_z^2+c_z^2)\le 2 a_z(b_z+c_z).
$$
La suma de $a_z(b_z+c_z)$ sobre z es a lo sumo M por conteo de testigos, de modo que el coste total exterior no supera $\sqrt{2nM}$ por Cauchy. Todo J es ahora $J_0$ y hay $s^3$ triángulos, lo que demuestra (3).

En particular si U está contenido en una vecindad, $e_G(U)\le3s(r-1)/2$. Usar la [cota de Behrend y Ruzsa–Szemerédi](saturacion.md#paso-1-un-núcleo-denso-y-testigos-para-sus-parejas-entre-partes) $F_2(3s)\ge s^2\exp(-O(\sqrt{\log s}))$. Si $g=o(F_2(3s))$ y $s\to\infty$, se deduce
$$
                     M\gg_r\frac{s^4}n\exp(-O(\sqrt{\log s})).         \tag{4}
$$
Cuando $s=n^{1-o(1)}$ esto da una media $n^{1-o(1)}$ sobre las parejas entre grupos. Aun después de apartar todos los testigos comunes a **los tres grupos completos**, esto es, vértices z adyacentes a todo U, la conclusión se conserva si su número es $o(F_2(3s)/s)$, pagándolos directamente en (3) a coste $2s$ por vértice.

De hecho se puede eliminar una lista arbitraria de $o(F_2(3s)/s)$ vértices en la cuenta de testigos, sean o no comunes, por el mismo coste. También se fuerza una conclusión sobre el **número** de parejas. Si $s=n^{1-o(1)}$ y se fija $\eta>0$, las parejas entre clases con a lo sumo $n^{1-\eta}$ testigos aportan a M como máximo $3s^2 n^{1-\eta}=o(M)$ por (4). Cada una de las demás aporta a lo sumo n, por lo que son $n^{2-o(1)}$ parejas de este último tipo. Esto sigue sin dar una proporción positiva de las parejas entre clases.

## 3. Separar los testigos según su carga

Fijar $\xi>0$ y considerar $d\to\infty$ con $g+e_G(U)\le d^{2-\xi}$. Esto incluye todas las vecindades de tamaño creciente cuando g es acotado. Tomar cualquier J sobre U en que
$$
                    |W(x,u)|\le K\quad(xu\in E(J)),
      \qquad 1\le K=o(\log d).
$$
Sólo se usan aquí los testigos z exteriores a U. Para $x\in S_z$ escribir
$$
     \ell(x,z)=d_{J[S_z]}(x),\qquad
     W_m(x,u)=\{z\in W(x,u)\setminus U:
                        \max(\ell(x,z),\ell(u,z))\le m\}.
$$
La carga $\ell(x,z)$ es el número de parejas de J que podrían perder ese testigo al borrar la arista $xz$. Se calculan todas las cargas antes de hacer borrado alguno. Poner
$$
   a=\left\lceil \exp(C\sqrt{\log d})\right\rceil,\qquad
   b_*=\left\lceil
       \exp\big(\sqrt{(K+\sqrt{\log d})\log d}\big)\right\rceil ,
$$
con C absoluto suficientemente grande. Entonces

* las aristas de J con $|W_a|\ge1$ y $|W_{b_*}|\le r$ son $o(d^2)$,
* el grafo de las aristas de J con $|W_{b_*}|\le r$ tiene $o(d^3)$ triángulos y a lo sumo $d^2/4+o(d^2)$ aristas.

Para verlo, para cada m tomar $D_z=\{x\in S_z:\ell(x,z)>m\}$. Se tiene $R(x,u)=W_m(x,u)$. Escribir $B_m=\sum_z|D_z|$. Las potencias de dos m entre a y $b_*$ son en cantidad
$$
                J_* \gg \sqrt{(K+\sqrt{\log d})\log d},
                       \qquad K/J_*\to0 .
$$
Por la suma de una serie geométrica para cada carga y un cambio de orden,
$$
     \sum_m m B_m\le2\sum_{x,z}\ell(x,z)
                   =4\sum_{xu\in E(J)}|W(x,u)\setminus U|
                   \le 2Kd^2 .
$$
Hay así un m con $mB_m\le 2Kd^2/J_*=o(d^2)$. Como $b_*=d^{o(1)}$, también $m(g+e_G(U))=o(d^2)$. Aplicar (2) de la sección 1 con ese m, ya que ninguna arista de soporte superviviente tiene carga mayor que m. Hay $o(d^2)$ aristas con $1\le |W_m|\le r$, lo que prueba el primer punto por monotonía.

Además $B_m=o(d^2/a)=o(F_2(d))$ por la elección de C y la cota de Behrend. Aplicar (1) y reincorporar las $o(d^2)$ aristas de $J_1$, cada una en menos de d triángulos, da el segundo punto para la cuenta de triángulos. Si un grafo con d vértices, e aristas y T triángulos cumple $T=o(d^3)$, entonces
$$
                 3T\ge\sum_x d_x^2-de\ge4e^2/d-de,
$$
contando los vecinos comunes de cada arista, y por tanto $e\le d^2/4+o(d^2)$.

Para J consistente en todas las parejas con a lo sumo K testigos en una vecindad, el propio centro de la vecindad suele tener carga grande y no se contabiliza en $W_{b_*}$. La conclusión obliga a que al menos la mitad salvo $o(1)$ de todas las parejas de la vecindad tengan más de K testigos en total o bien $r+1$ testigos exteriores de carga $d^{o(1)}$ o menor en J. No se descarta que estos últimos existan en gran número.

**Precisión posterior.** En el ejemplo de todas las vecindades de §3 se toma $0<\xi<1$. La [revisión 35](../review-600-35.md) señala que allí basta la hipótesis $\sum_{xu\in E(J)}|W(x,u)\setminus U|\le Kd^2/2$ sin control puntual de K. También se puede elegir $b_*=d^\eta$ con $0<\eta<\xi$ fijo, dando $O_{r,\eta}((K/\log d+d^{\eta-\xi})d^2)$ para la cantidad de aristas de la primera conclusión del apartado, pues ahora hay orden $\log d$ escalas y $m\le d^\eta$.
