# Perfil exacto de las prolongaciones con cortes verticales

29 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Este resultado usa [el criterio de prolongación](prolongaciones.md). Los conjuntos son finitos, sin tres puntos colineales y con abscisas distintas. Pueden quedar puntos interiores al polígono elegido.

## 1. Enunciado

Sean $2\le u,v\le m$. Consideramos un conjunto E con [cortes verticales recursivos](separados.md). Cada parte no trivial se divide en una parte A a la izquierda de otra B, con todas las pendientes entre ellas o bien mayores que todas las interiores o bien menores que todas las interiores. Se exige que

* las copas de E tengan a lo sumo u vértices y los arcos a lo sumo v,
* E carezca de un polígono convexo de $m+2$ vértices,
* para cada pareja e de E se tenga $O_e+W_e\le m$, donde los rangos son las longitudes máximas en **aristas** de una copa y un arco que empiezan por e y avanzan hacia la derecha.

**Teorema.** El máximo tamaño de E es
$$
 F(m,u,v)=
 \begin{cases}
 \binom{u+v-2}{u-1}, & u+v\le m+2,\\
 \displaystyle\sum_{i=m+1-v}^{u-1}\binom mi-(u+v-m-2), & u+v\ge m+2.
 \end{cases}                                                    \tag{1}
$$
Además se alcanza con una configuración E que admite a su izquierda una copa P de m puntos prolongada por **cada** punto de E, sin que $P\cup E$ contenga $m+2$ en posición convexa. Por tanto el máximo es el mismo si la condición de rangos se reemplaza por la existencia de esa copa. No se requieren cortes de la unión.

En particular, $F(m,m,m)=2^m-m$. Con cinco vértices se consiguen 27 prolongaciones. Una configuración con cinco vértices y 28 prolongaciones sin heptágono refutaría el problema 107. No se ha excluido esa posibilidad fuera de la clase de cortes. Obtener 28 puntos que sólo cumplan la condición de rangos tampoco bastaría sin demostrar la existencia de la copa.

## 2. Cota superior

Se demuestra por inducción en $u+v$, con m fijo. Se prueba simultáneamente que en el caso de igualdad, cuando $u+v\ge m+2$, existe una arista con $O_e+W_e=m$.

Si $u+v\le m+2$ vale la cota clásica de copas y arcos. Se deduce también de la división en A y B. Tras reflejar la ordenada si hace falta, el corte tiene pendientes superiores. El límite de copas en A baja a $u-1$ y el de arcos en B baja a $v-1$. Sumar las cotas da la identidad de Pascal, considerando que un límite uno da un solo punto.

En esta primera zona, en caso de igualdad hay una arista con rangos $u-1,v-1$. En efecto, ambos hijos alcanzan sus respectivas cotas. Si $u>2$, la arista de A con rangos $u-2,v-1$ permite prolongar la copa un paso hacia B. Esto es una inducción en $u+v$ dentro de la primera zona. Si $u=2$, todo E es un arco de v puntos, y sirve su primera arista. Lo mismo vale para $v=2$ por simetría. En particular la afirmación simultánea se cumple en $u+v=m+2$.

En adelante $u+v\ge m+3$. Por la simetría de (1) podemos de nuevo reflejar la ordenada y suponer que todas las pendientes entre A y B superan las interiores. La copa más larga de A se puede juntar con el arco más largo de B como polígono convexo, por [la fórmula del corte](separados.md). La suma de los dos máximos no excede m+1. Además éstos no exceden $u-1,v-1$ respectivamente. Por tanto pueden mayorarse por r y s tales que
$$
 r+s=m+1,\qquad m+2-v\le r\le u-1,\qquad m+2-u\le s\le v-1.
$$
Ambos son al menos dos. Aplicamos la inducción con el **mismo m** a A con límites $r,v$ y a B con límites $u,s$. Ambas sumas son al menos $m+2$. Cualquier copa de A admite un último punto en B. En consecuencia en A se cumple $O_e^A+W_e^A\le m-1$. La igualdad en el primer hijo es imposible por la afirmación simultánea. Así
$$
 |E|\le F(m,r,v)-1+F(m,u,s)=F(m,u,v).
$$
En efecto, los índices de la primera suma binomial terminan en $r-1$ y los de la segunda empiezan en $m+1-s=r$. Las dos correcciones más uno dan $u+v-m-2$. En caso de igualdad, B alcanza su cota y contiene una arista con suma de rangos m. Ésta sigue teniendo suma m en E, como se necesitaba.

## 3. Construcción y realización geométrica

Construimos con sólo cortes de pendientes superiores. A cada pareja e se asigna un nivel entero $a_e$ entre uno y $m-1$ con
$$
                       W_e\le a_e\le m-O_e.                         \tag{2}
$$
Los niveles no decrecen al pasar de un corte descendiente a uno ancestro del árbol. Todas las parejas introducidas por un mismo corte reciben el mismo nivel.

Si $u+v\le m+2$, tomar el [bloque clásico](dos.md) de parámetros u y v. Su tamaño es el primer valor de (1), y todo conjunto convexo tiene a lo sumo $u+v-2\le m$ vértices. Usar nivel constante $v-1$.

Si $u+v\ge m+3$, poner $r=m+2-v$ y $s=v-1$. Tomar las construcciones recursivas
$$
        A:(m-1,r,\min(v,m-1)),\qquad B:(m,u,s).
$$
En ambas llamadas se cumplen los límites y disminuye m o, sin cambiar m, disminuye la suma de parámetros restantes. Si $v<m$, el primer hijo tiene parámetros de copa y arco con suma $(m-1)+3$, luego su tamaño es
$$
       \binom{m-1}{r-2}+\binom{m-1}{r-1}-1=\binom m{r-1}-1.
$$
Si $v=m$, entonces $r=2$ y se obtienen $m-1$ puntos, el mismo resultado. Por tanto $|A|=F(m,r,v)-1$ y la suma con B da exactamente el tamaño deseado.

Al hacer el corte, toda copa mixta usa sólo un punto de B y todo arco mixto sólo uno de A, con tamaños a lo sumo $r+1\le u$ y $s+1=v$. Un polígono mixto tiene tamaño a lo sumo $r+s=m+1$. Los tamaños internos ya estaban acotados. Los rangos de las parejas internas de A sólo cambian aumentando en uno el rango de copa, de modo que se pueden conservar sus niveles en (2). Los de B no cambian. Para una pareja mixta el rango de copa es uno y el de arco a lo sumo s, basta nivel $m-1$.

Finalmente se pueden realizar todos estos cortes con pendientes crecientes según nivel. Asignar a cada nodo interno una pendiente ideal ordenando por nivel creciente y, en caso de empate, descendientes antes que ancestros. Reservar intervalos abiertos disjuntos en ese orden. Una vez construidos ambos hijos, reducirlos por homotecias positivas y trasladarlos cerca de dos centros de abscisas crecientes unidos con la pendiente ideal. Por continuidad todas las pendientes del corte quedan en el intervalo asignado, sin cambiar las interiores. Esto da posición general y todos los cortes requeridos. Si $O_e+W_f>m$, (2) exige $a_e<a_f$, luego la pendiente de e es menor que la de f. El [corolario de inserción](prolongaciones.md) proporciona la copa P.

La prueba es en papel y no requiere un oráculo de realizabilidad ni una decisión SAT.

## 4. Permitir abscisas entrelazadas

La misma fórmula sigue siendo exacta si se permiten cortes más generales en E. En cada partición pedir que A esté por debajo de toda recta por dos puntos de B, y B por encima de toda recta por dos puntos de A, en el sentido de [Baek y Balko](frontera.md). Pedir además que el primero y el último por abscisa pertenezcan a partes distintas. Permitir luego abscisas entrelazadas en cualquier orden. Cada parte debe ser un punto o admitir tal partición recursivamente.

Tras reflejar la ordenada si hace falta y nombrar de nuevo las partes, el primero está en A y el último en B. Toda copa de A se prolonga por el último de B, y todo arco de B admite anteponer el primero de A. Así se conserva tanto la reducción de los límites como la unidad adicional en el rango de copa de cada arista de A. La reunión de una copa de A y un arco de B sigue siendo convexa. Cada par consecutivo de la copa da una recta de soporte por abajo, y cada par consecutivo del arco da una recta de soporte por arriba. Si una parte de la selección consta de un solo punto, éste es extremo por quedar estrictamente al otro lado de una recta de soporte de la otra cadena, salvo el caso trivial de dos puntos. Éstas son todas las propiedades del corte usadas en §2. La construcción de §3 sigue siendo válida porque ya usaba cortes verticales. Falta estudiar cortes en que los dos extremos por abscisa estén en una misma parte.

[Control Lean](lean.md) del caso m igual a cinco para el sistema numérico de cortes.

Precisión sobre §3. Se pueden prescribir **exactamente** los niveles de todas las parejas. Al llevar la vertical suficientemente a la izquierda las alturas de las rectas quedan en orden inverso al de las pendientes. Para la altura del punto t exigir que quede sobre las rectas de nivel al menos t y bajo las de nivel menor que t. Los intervalos abiertos resultantes están ordenados y admiten una elección estrictamente decreciente aun si faltan niveles. La misma perturbación del [corolario](prolongaciones.md) conserva todas las desigualdades. Esto se usa para la [construcción con dos orejas](lado.md).
