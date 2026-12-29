# Tres aristas por encima del doble de la paleta

29 de diciembre de 2026. En [Strong edge colorings from clique weights and center deletions](https://itsdavis.com/solved-conjectures/results/erdos-nesetril/proof/), Davis y Codex prueban el umbral $2k+2$ para d par. Usamos sus lemas de cliques, el [teorema 4 de Peng y Wu](https://doi.org/10.5281/zenodo.25143307) y el teorema de Gallai para grafos críticos.

**Proposición.** Sea d par, $d\ge6$, $k=5d^2/4$. Un grafo simple finito G de grado máximo a lo sumo d se puede colorear fuertemente con k colores si cada componente tiene a lo sumo $2k+3$ aristas. Basta incluso que cada subgrafo inducido mínimo de $H=L(G)^2$ con número cromático mayor que k tenga a lo sumo $2k+3$ vértices.

Así se pasa de 92 a 93 para d igual a seis. En particular se cubren todos los grafos de grado seis de hasta 31 vértices. El resultado no es una prueba para órdenes arbitrarios.

## 1. Herramientas

Para un grafo J de orden n escribimos $a_x=n-1-d_J(x)$ y definimos
$$
          b(J)=2\chi(J)-n,\qquad
          M_h(J)=\max_{Q\ {\rm clique}}\sum_{x\in Q}\frac{1}{h+a_x}.
$$
Utilizamos los siguientes hechos en la forma de la nota de Davis y Codex.

* Para $h\ge2$ se tiene $M_h(J)\ge\min(1,b(J)/h)$.
* Al borrar un vértice se puede pasar de h a $h+1$ y al borrar un conjunto independiente maximal de tamaño r a $h+r-1$ sin que crezca M. En el segundo caso b aumenta al menos $r-2$, en el primero aumenta uno si no se pierde número cromático.
* Si J es crítico por vértices, las partes inducidas por las componentes del complemento son críticas por vértices, b y M se suman, y cada parte cumple $b_i\le1$ por Gallai. En particular al menos b partes tienen $b_i=1$.

Recordemos que una parte de orden mayor que uno con $b_i=1$ tiene $M_h\ge 2/(h+2)$. En efecto, si tiene una terna independiente ampliar a un conjunto independiente maximal y usar los dos primeros hechos. Si no, los no vecinos de cada vértice forman una clique y la clique máxima da al menos $\omega/(h+\omega)$ con $\omega\ge2$.

## 2. Dos refinamientos

**Lema A.** Si $b(J)\ge1$ y $|J|\ge11$, entonces $M_3(J)\ge1/2$.

Suponer lo contrario. El primer hecho obliga a $b=1$. Borrar un vértice sin perder número cromático daría $b=2,h=4$, imposible. También es imposible borrar una parte independiente maximal de tamaño $r\ge4$ pues $(r-1)/(r+2)\ge1/2$. Si la independencia es a lo sumo dos, la clique máxima tiene tamaño al menos tres por $R(3,3)\le6$ y da la estimación anterior. Por tanto hay una terna independiente maximal. Al borrarla queda un grafo L de orden al menos ocho con $b(L)\ge2$ y $M_5(L)<1/2$.

De nuevo $b(L)=2$ y L es crítico, pues un borrado sin pérdida daría $3/6$. Hay exactamente dos partes con $b_i=1$ y las demás tienen $b_i=0$. Una parte con $b_i=0$ da al menos $1/7$ al borrar una terna independiente maximal si la hay. En ausencia de terna da al menos $1/6$ por la clique máxima. Tal parte es imposible junto a las dos contribuciones de al menos $1/5$. Si las dos partes positivas son no triviales se alcanza $4/7$. Queda una parte puntual y otra P de orden al menos siete con $M_5(P)<3/10$.

Si P no tiene terna independiente se llega a $3/8$ por la clique máxima. Borrar una terna, necesariamente maximal, dejaría un grafo Z de orden al menos cuatro con $b(Z)\ge2$ y $M_7(Z)<3/10$. Es crítico y $b(Z)=2$, por $3/8>3/10$. Dos partes positivas, una no trivial, ya dan $1/7+2/9$. Si ambas son puntuales queda alguna parte con $b_i=0$, que como antes da al menos $1/9$. En los dos casos hay contradicción.

**Lema B.** Sea J crítico de número cromático $k-2$, grado máximo a lo sumo $B-3$, donde $B=2d(d-1)$, y $b=b(J)\ge2$. Si $M_{b+1}(J)<1$, entonces J es una clique de tamaño $k-2$ o el join de una clique de tamaño $k-5$ y un ciclo de cinco.

Poner $h=b+1$. Para $b=2$ el orden de J es $2k-6$ y cada componente del complemento tiene al menos $2k-6-(B-3)\ge27$ vértices. Dos veces el lema A basta. Para $b\ge3$, si ninguna parte positiva es puntual se obtiene $2b/(b+3)\ge1$. Así hay un vértice universal y
$$
           b\ge 2k-2-B,\qquad h\ge29,\qquad h\ge 2k/5.
$$
Como cada parte positiva aporta al menos $1/h$, hay exactamente b de ellas y las demás dan $b_i=0$. Para una parte positiva no trivial o una parte con $b_i=0$, su número cromático p satisface $p\le k-2-(b-1)=k-h\le 3h/2$. Por criticidad los no grados internos son a lo sumo $p-1$ cuando $b_i=1$ y p cuando $b_i=0$.

Descartar primero una parte con $b_i=0$. Si admite un conjunto independiente maximal de tamaño al menos cuatro, el primer hecho da al menos $2/(h+3)>1/h$ tras borrarlo. Si no, da al menos $2/(h+p)$ para $p\le h$ por cualquier arista. Para $p>h$ contiene un triángulo por $R(3,4)\le10$ y da $3/(h+p)>1/h$. Todo ello contradice $M_h<1$.

Cada parte positiva aporta al menos $1/h$ y una no puntual aporta $2/(h+2)$. Dos no puntuales son imposibles pues $4/(h+2)\ge3/h$. Si hay una sola, su contribución es estrictamente menor que $2/h$. Un conjunto independiente maximal de al menos cuatro daría $3/(h+3)\ge2/h$. Con independencia a lo sumo tres, si tiene una clique de cinco se llega a $5/(h+p-1)\ge2/h$. En otro caso $2p-1<R(4,5)\le35$, luego $p\le17$. Para $h\ge32$ un triángulo ya da $3/(h+p-1)\ge2/h$. Para $29\le h\le31$, una clique de cuatro da la cota, y si no la hay $2p-1<R(4,4)\le20$, luego $p\le10$ y de nuevo un triángulo basta.

Así la parte es libre de triángulos, de independencia a lo sumo tres. Cada grado está entre $p-1$ y tres, luego $p\le4$. Para $p=4$ sería 3-regular en siete vértices, imposible. Para $p=2$ el único crítico es una arista, que no da $b_i=1$. Para $p=3$ un crítico por vértices es un ciclo impar sin cuerdas, aquí de orden cinco. Se deduce el lema. Las únicas cotas de Ramsey usadas se siguen de la recurrencia elemental por un vértice.

## 3. Tres triángulos en el complemento

Supongamos la existencia de un subgrafo inducido mínimo F de H con $\chi(F)>k$ y orden a lo sumo $2k+3$. Entonces $\chi(F)=k+1$, $k\le d_F(x)\le B$. Por [Peng y Wu, teorema 4](https://doi.org/10.5281/zenodo.25143307) se cumple
$$
       p_x=2k-1-d_F(x)>0,\qquad
       \mu(Q):=\sum_{x\in Q}\frac1{p_x}<1                        \tag{1}
$$
para toda clique de F. La igualdad sólo sería posible en un componente completo de conflictos de orden k, que F no puede contener por conexidad y criticidad. Usaremos $\mu$ para todo subconjunto. Como $p_x\le k-1$ se tiene $\omega(F)\le k-2$.

Por el resultado de Davis basta considerar $|F|=2k+3$. F no tiene cuatro independientes, pues suprimir un independiente maximal de tamaño al menos cuatro deja a lo sumo $2(k-1)+1$ vértices y mantiene la desigualdad estricta a $2k-1$ en vez de $2k$. Se aplica la misma regla de retirada de Davis con presupuesto $k-1$ y una unidad de margen. Sea K el complemento de F. Por tanto K no tiene $K_4$.

Primero supongamos que K contiene tres triángulos disjuntos $T_1,T_2,T_3$. Cada uno es un independiente maximal de F. El resto tiene número cromático al menos $k-2$, o F sería k-coloreable. Tomar allí un subgrafo inducido J crítico de número cromático exactamente $k-2$. Su orden n es a lo sumo $2k-6$ y pierde al menos tres vecinos por vértice respecto de F. De (1) resulta
$$
 M_{2k-3-n}(J)<1,\qquad 2k-3-n=b(J)+1 .
$$
El lema B deja las dos posibilidades siguientes. En ambas devolveremos dos de los tres triángulos como colores nuevos al final.

### Una clique C de tamaño $r=k-2$

Sean Y los otros $r-2$ vértices fuera de C y de los tres triángulos. Cada $c\in C$ tiene grado $k+x_c$ en F, al menos un vecino por triángulo y $3+x_c$ vecinos externos. Por (1) y Cauchy,
$$
         r^2<\sum_{c\in C}(r+1-x_c),\qquad \sum x_c\le r-1.
$$
Elegir el triángulo T con menos aristas de F a C. Hay a lo sumo $r+(r-1)/3$. Agrupar los dos vértices de T con menos vecinos en C, dejando el tercero solo. El grupo de dos toca a lo sumo $8r/9\le r-2$ colores de C. Cada vértice de Y forma su propio grupo. Hay r grupos independientes y cada uno admite al menos un color de C porque $\omega(F)=r$. Colorear C con r colores distintos.

Intentar asignar biyectivamente los grupos a colores permitidos. Si s colores tienen menos de s grupos disponibles en su unión, cada uno de esos colores está impedido para al menos $r+1-s$ grupos. Luego $x_c\ge r-s$ para todos esos colores y $s(r-s)\le r-1$. El caso $s=1$ es imposible por $x_c\le B-k<r-1$ y $s=r$ por la disponibilidad individual. Queda $s=r-1$. Todos esos $r-1$ colores tienen $x_c=1$ y el último cero. Hay dos grupos impedidos para todos ellos. Ambos son puntuales por el límite del grupo doble. Sus vértices no son adyacentes en F, pues con los $r-1$ de C darían una clique de tamaño $r+1$.

Fundir los dos grupos puntuales. Tienen el mismo único color disponible. Los $r-1$ grupos resultantes se pueden asignar inyectivamente. En efecto, si un subconjunto de ellos de tamaño z admite menos de z colores en conjunto, los $s=r-z+1$ colores restantes que se elijan ven los z grupos como impedidos. En los grupos originales impedían al menos esos z grupos. Por lo anterior sólo es posible $s=r-1$ con la misma selección de colores y $z=2$. Pero esos colores sólo impedían dos grupos originalmente, ya que cada uno tenía $x_c=1$ y las otras dos ternas consumían dos vecinos. Los grupos se han fundido en uno. Esto prueba la condición de Hall.

### Una clique C de tamaño $s=k-5$ unida a un pentágono P

Aquí Y tiene tamaño $s-1$. Los miembros de C tienen al menos $k+2$ vecinos en F y los de P al menos k. Llamar exceso al número de vecinos por encima de estos mínimos. En ambas partes cuenta las incidencias hacia Y más las que exceden de una por cada triángulo. En la clique C más cualquier arista de P, al poner todos los excesos en cero, el peso queda a distancia
$$
            1-\frac{s}{k-3}-\frac2{k-1}
             =\frac4{(k-3)(k-1)}
$$
de uno. Cada unidad de exceso en C cuesta al menos $1/(k-3)^2$ y en P al menos $1/(k-1)^2$. Por (1) C tiene a lo sumo tres unidades de exceso en total y cada vértice de P a lo sumo cuatro. En particular algún vértice de Y no ve a P, pues hay a lo sumo veinte incidencias hacia allí.

Colorear C por s colores y P por otros tres. Queda libre la elección del vértice de P cuyo color es único. Tomar T con menos aristas hacia C entre las tres ternas. T tiene a lo sumo $s+1$ incidencias hacia C. Si un vértice de T ve a todo C, no puede ver a todo P, pues la clique C con una arista de P y ese vértice tendría peso al menos $s/(k-3)+3/(k-1)>1$. Elegir como color único de P el de un no vecino, compartirlo con ese vértice de T y agrupar los otros dos de T. Estos últimos tocan a lo sumo un color de C. En caso contrario dar a un miembro de Y que no ve a P un color de P. Agrupar los dos de T con menos incidencias hacia C y dejar el tercero solo.

De ambos modos quedan s grupos, con cada miembro restante de Y por separado. Todos admiten un color de C, pues cada miembro de Y ve a lo sumo tres de C y el grupo de dos toca a lo sumo $2(s+1)/3<s$. Si j colores tienen menos de j grupos disponibles, cada uno tiene exceso al menos $s-j$, de donde $j(s-j)\le3$. Imposible para $1\le j<s$, y para $j=s$ contradice la disponibilidad de cada grupo. Hall termina el caso.

## 4. Menos de tres triángulos

El complemento K tiene al menos dos triángulos disjuntos. De lo contrario, si no tiene ninguno, se aplica directamente el criterio de Davis para independencia a lo sumo dos. Si tiene sólo uno en una familia disjunta máxima, retirarlo deja independencia a lo sumo dos y desigualdad estricta con parámetro $2k-1$, que basta para $k-1$ colores.

Tomar dos triángulos disjuntos A y B' y sea L el grafo de K sobre los $m=2k-3$ vértices restantes. L es libre de triángulos. Para $x\in L$ sean $a_x$ su grado en L y $e_x$ el número de sus vecinos en los dos triángulos, ambos en K. Se tiene $p_x=a_x+e_x-3$. Toda vecindad abierta en L es una clique de F, luego sumando (1)
$$
                   \sum_{x\in L} a_x/p_x<m,\qquad
                   3\mu(L)<\sum_{x\in L} e_x/p_x .               \tag{2}
$$
En particular ningún subgrafo inducido sin triángulos de K sobre un conjunto no vacío U puede tener para cada vértice a lo sumo tres vecinos fuera de U. La misma suma daría $p_x\le d_{K[U]}(x)$ y una contradicción.

Para cada triángulo, digamos A, considerar las tres vecindades en L de sus vértices. Si todas son independientes en L, su suma de pesos es menor que tres y su suma de tamaños a lo sumo $3(k-2)$. Si una de ellas, la de i, contiene una arista, las de los otros dos no pueden tener intersección. En efecto, un punto común no ve a i por la ausencia de $K_4$. Daría un triángulo con esos otros dos, disjunto del formado por i y la arista, y del triángulo B'.

No puede haber exactamente una vecindad con arista. En ese caso añadir a L los otros dos vértices de A deja un subgrafo sin triángulos. Cada vértice ve fuera de él como máximo a i y a dos de B', contradiciendo la observación tras (2). Si dos o más vecindades contienen aristas, los puntos que ven a dos miembros de A sólo pueden ver a la misma pareja, pues el miembro opuesto no admite una arista en su vecindad de L. Estos puntos forman un conjunto independiente en K, de nuevo por la ausencia de $K_4$. Por tanto las tres vecindades suman menos de $\mu(L)+1$ en peso y a lo sumo $m+k-2$ en tamaño.

Como $a_x\le k-2$, se sigue
$$
  \sum_{x\in L}p_x \le m(k-2)+2(m+k-2)-3m=m(k-2)-1.
$$
Por Cauchy $\mu(L)>m/(k-2)>2$. Entonces (2) implica $3\mu(L)<2(\mu(L)+1)$, imposible. Así se concluye el caso restante.
