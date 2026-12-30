# Un separador de tres vértices entre altos

29 de diciembre de 2026. [Antecedentes](frontera.md).

**Teorema.** Sea G un grafo simple de $2k$ vértices con al menos k vértices de grado al menos k, llamados altos. Si un conjunto de a lo sumo tres vértices separa dos altos fuera de él, G contiene todos los árboles de k vértices. No se exige regularidad ni un umbral asintótico.

Un árbol más pequeño se amplía hasta k vértices. En orden impar $2k+1$ con $k+1$ vértices de grado al menos $k+1$, la misma conclusión vale cuando hay tal separación entre dos de ellos, borrando cualquier otro vértice.

## 1. Las dos mitades

Supongamos que falta un árbol T de k vértices. Sea $a\le b$ el tamaño de sus clases, y $\ell$ su número de hojas. Por [Liu, teorema 1.2](https://hexagonmath.org/2612.05424v1), ampliando en una hoja como en [órdenes](ordenes.md), se tiene
\[
 2\le\ell\le a-4,\qquad a\ge6.
\]
Los casos triviales de hasta dos vértices son inmediatos.

Escribimos $V(G)=L\sqcup S\sqcup R$ sin aristas entre L y R, con al menos un alto a cada lado. Como cada uno de éstos tiene grado al menos k, hay al menos $k+1-|S|$ vértices en cada lado y $|S|\ge2$. Podemos suponer $|S|=3$. Si antes eran dos, se agrega un punto de un lado manteniendo allí un alto. Intercambiando los nombres,
\[
 |L|=k-2,\qquad |R|=k-1.
\]
Todo alto de L ve todos los demás puntos de $L\cup S$. Todo alto de R se pierde a lo sumo un vecino entre los demás puntos de $R\cup S$. Escribamos l y r para los números respectivos de altos. Se tiene $l+r\ge k-3$.

Si $l\ge a$ se envía la clase menor a esos altos y la otra donde se quiera entre los restantes de $L\cup S$. Si $r\ge a$ se envía igualmente la menor a altos de R. Para cada vértice v de la mayor se permiten todos los demás puntos libres de $R\cup S$ adyacentes a los vecinos ya situados de v. Hay al menos $b+2-d_T(v)$ opciones. En cualquier conjunto de f vértices de la mayor, alguno cumple $d_T(v)\le1+(a-1)/f$, pues la suma de los grados menos uno de toda esa clase es $a-1$. Se cumple $f(b+1-f)\ge b\ge a-1$ para $1\le f\le b$. Así la unión de las opciones tiene al menos f puntos, y se completa por Hall.

Resta por tanto
\[
 k=2a+\epsilon,\qquad \epsilon\in\{0,1\},\qquad
 a-2+\epsilon\le l,r\le a-1.                                      \tag{1}
\]
En efecto $k-3\le l+r\le2a-2$. Se elige $s\in S$ que vea al menos $2r/3$ altos de R. Existe por promedio ya que cada alto de R ve al menos dos puntos de S. El mismo s ve todos los altos de L.

## 2. Una cubierta por rama

Elegimos un centroide z de T, es decir, todo componente de $T-z$ tiene a lo sumo $\lfloor k/2\rfloor=a$ vértices. Existe pasando al vecino de la única rama de más de la mitad mientras la haya, pues su tamaño decrece estrictamente. El número D de componentes es a lo sumo $\ell\le a-4$ por tener cada uno una hoja de T.

En cada componente de tamaño $m_i$ se distingue la raíz vecina de z. Se toma como cubierta de sus aristas la raíz junto con la clase menor de cada componente que queda al borrar esa raíz. Así toda arista tiene un extremo en la cubierta, cuyo tamaño $w_i$ satisface
\[
 1\le w_i\le(m_i+1)/2\le(a+1)/2.
\]
De aquí $2W=2\sum_i w_i\le k-1+D\le3a+\epsilon-5$. Se envía z a s. Distribuiremos ramas enteras entre L y R. Los puntos de cubierta, raíces incluidas, irán a altos del lado elegido.

Ordenar las ramas por $w_i$ no creciente. Si $u=W-l$ es positivo mandar a R el prefijo más corto de peso al menos u. En otro caso mandar sólo la primera rama. El resto va a L. Entonces $W_L\le l$. Denotemos por c el número de ramas de R y por m y w las sumas de tamaños y de pesos en R. Afirmamos
\[
 c\le 2r/3,\qquad w\le r-1,\qquad m\le k-3.                     \tag{2}
\]
Con una rama, se sigue de $a\ge6$, $m\le a$ y $(a+1)/2<a-2$ para $a>5$. Con dos o más, se tiene
\[
 c\le u\le(a-1-\epsilon)/2\le 2r/3,
 \qquad w\le2(u-1)\le a-3-\epsilon\le r-1.
\]
La última rama pesa a lo sumo lo que se había mandado antes, que no excede $u-1$. El peso que queda en L es al menos $W-2(u-1)=2l-W+2\ge(a+1+3\epsilon)/2\ge2$. Por ello $m\le k-3$. También quedan en L a lo sumo $k-2$ vértices por enviarse al menos una rama a R.

## 3. Realización

En L se sitúan primero todos los puntos de cubierta en altos y se completa arbitrariamente, dado que los demás son independientes y las raíces ven a s.

En R reservar para las c raíces altos distintos adyacentes a s. El subgrafo de T inducido por la cubierta de R es un bosque, y cada componente suyo contiene a lo sumo una raíz reservada. Puede por tanto crecerse primero por padres, enraizando cada componente que la tenga en esa raíz. Antes de cada nuevo punto de cubierta quedan al menos dos altos libres por $w\le r-1$, y el padre se pierde a lo sumo uno.

Los $j=m-w$ puntos restantes son independientes y se deben colocar entre $k-1-w$ plazas de R. Si $j=0$ hemos terminado. Para un conjunto de f de esos puntos, alguno tiene grado en su rama a lo sumo $1+(w-c)/f$, pues hay $m-c$ aristas y cada una es incidente a lo sumo a un punto restante. Los vecinos ya situados de ese punto le prohíben a lo sumo una plaza cada uno. Para aplicar Hall basta
\[
 f(k-2-w-f)\ge w-c,\qquad 1\le f\le j.                          \tag{3}
\]
Por concavidad bastan los extremos. En uno se requiere $2w\le k-3+c$, que se sigue de $w\le r-1\le a-2$. En j se tiene $j(k-2-m)\ge j\ge w-c$ por (2) y $2w\le m+c$. Esto completa la inserción.
