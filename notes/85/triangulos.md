# Proporción mínima de aristas que pertenecen a triángulos

30 de diciembre de 2026 UTC. [Frontera](frontera.md). Sea q par y G un grafo simple q-regular sin cuadrados de orden $n=q^2$. Llamar $t_x$ a la fracción de las q aristas incidentes a x que pertenecen a un triángulo y poner $s_x=1-t_x$. Cada arista pertenece a lo sumo a un triángulo. Vamos a probar que la proporción global de aristas en triángulos satisface
$$
 \frac1n\sum_x t_x
 \ge \frac12-(\sqrt5-2)(5/2-\sqrt5)-O(q^{-1/6})
 =0.4376941\ldots-O(q^{-1/6}).                                \tag{1}
$$
La constante del error es absoluta. No se exige simetría ni que q sea potencia de dos. A diferencia de una cota superior extremal para el número de triángulos, el enunciado impone una carga mínima sin presuponer que las parejas sin vecino común formen un grafo desconectado.

## 1. Transferencia a lo largo de un triángulo

Para x fijo hay $q(q-1)$ destinos distintos de caminos de longitud dos que comienzan en x, pues una repetición daría un cuadrado. Quedan $q-1$ puntos distintos de x sin vecino común con él. De éstos, $q s_x$ son vecinos. Así
$$
 D_x=V\setminus(\{x\}\cup N(x)\cup\bigcup_{u\in N(x)}N(u))
 \quad\text{tiene tamaño }q t_x-1.
$$
En particular $qt_x$ es positivo, y es par pues se cuentan aristas de dos en dos en cada triángulo.

Si xyz es un triángulo,
$$
                 t_x+t_y\ge1+2/q.                             \tag{2}
$$
En efecto cada vecino r de y cuya arista yr no está en triángulo está a distancia dos de x. Entre sus $q-1$ vecinos distintos de y ninguno puede estar en $N(x)$, pues se formaría un cuadrado con x e y. Tampoco pueden ser x ni compartir y o z como vecino con x. Para y esto se debe a la ausencia de triángulo sobre yr. Para z se formaría un cuadrado con el camino r,y,z. Para cada uno de los $q-2$ posibles vecinos restantes de x sólo un vecino de r lo puede ver. Por tanto se requiere al menos un vecino de r en $D_x$. Éstos son distintos para los $qs_y$ valores de r, pues comparten y. Se deduce $qs_y\le qt_x-1$, y la paridad da (2).

## 2. Dos umbrales opuestos

Escribir $e(X,Y)=\sum_{x\in X}|N(x)\cap Y|$, contando ambas orientaciones si procede. Por la identidad de [red](red.md) $A^2=J+L$ con L laplaciana de un grafo de grado $q-1$, la norma de la adyacencia fuera de las constantes es a lo sumo $\sqrt{2q-2}$. Por tanto
$$
 \big|e(X,Y)-q|X||Y|/n\big|\le\sqrt{2q |X||Y|}.
$$

Sea K el conjunto de los $k=\lceil q^{4/3}\rceil$ vértices con menores $s_x$, rompiendo empates de forma arbitraria. Poner $m=\max_{x\in K}s_x$. El número de x con $t_x<m$ es $O(q^{11/6})$. En efecto cada uno participa en un triángulo cuyos otros dos vértices tienen $s<m$ por (2) y por ello pertenecen a K. Cada arista en K sirve a lo sumo para un x. La cota sigue de $e(K,K)\le k^2/q+\sqrt{2q}k$.

Para $0\le a\le1/2$ tomar
$$
 Y=\{x:t_x<a\},\quad Z=\{x:s_x<a\},\quad
 \alpha=|Y|/n,\qquad \beta=|Z|/n .
$$
Son conjuntos disjuntos. Por cada y de K, los vecinos que tiene en Y, salvo a lo sumo $mq$ excepciones, se emparejan en triángulos a través de y con vecinos suyos en Z por (2). No se repite pareja, ni siquiera si K corta Y o Z. De aquí $e(K,Y)\le e(K,Z)+kqm$, y comparando los términos principales
$$
                    \alpha-\beta\le m+O(q^{-1/6}).               \tag{3}
$$
Por otra parte los triángulos que pasan por algún punto de Y usan una arista en Z cada uno. Por unicidad de triángulo por arista,
$$
 m(\alpha-O(q^{-1/6}))
 \le \frac1n\sum_{x\in Y}t_x\le\frac{e(Z,Z)}{nq}
 \le\beta^2+O(q^{-1/2}).                                       \tag{4}
$$

## 3. Integrar la asimetría

Escribir $\gamma=\sqrt5-2$, de modo que para $b=(1-\gamma)/2$ se cumple $b^2=\gamma(1-b)$. Si $m\ge\gamma$ y $\alpha-\beta>\gamma$, la disjunción implica $\beta\le b$. Así por (4)
$$
 \gamma(\alpha-\beta)\le\beta(\beta-\gamma)+O(q^{-1/6})
 \le\gamma^2+O(q^{-1/6}),
$$
usando la convexidad y los extremos $0,b$. Combinando con (3) se tiene en todo caso
$$
             \alpha-\beta\le\min(m,\gamma)+O(q^{-1/6}).
$$
Hasta $a=m$ se tiene simplemente $\alpha=O(q^{-1/6})$. Integrando,
$$
 \frac12-\frac1n\sum_x t_x
 =\int_0^{1/2}(\alpha-\beta)\,da
 \le (1/2-m)_+\min(m,\gamma)+O(q^{-1/6}).
$$
El máximo del término principal se da en $\gamma$, pues $\gamma<1/4$. Esto prueba (1). No se afirma que la constante sea alcanzable.

Cuando q es potencia de dos no todas las aristas pueden estar en triángulos, porque $3\nmid q^3/2$. Las sobrantes forman un grafo de grados pares. La cota deja abierto si puede existir una tal configuración.

## 4. Mejora del resto a la escala de la mezcla

Podemos reemplazar el término $O(q^{-1/6})$ de (1) por $O(q^{-1/2})$. Definir
$$
 \delta=\max_{0\le a\le1/2}(\alpha(a)-\beta(a)).
$$
El máximo existe porque sólo hay finitos valores. Para $\delta<1/10$ basta integrar la cota constante $\delta$ en todo el intervalo. Suponer $\delta\ge 1/10$ y fijar un a que dé el máximo.

Para cada $0<r<\delta$ usar en la prueba de (3) el conjunto K de vértices con $s_x<\delta-r$. Se obtiene, si no es vacío,
$$
 \delta\le\delta-r+2\sqrt{2n/(q|K|)},\qquad
                    |K|/n\le 8/(qr^2).                            \tag{5}
$$
Cada vértice con $t_x<\delta-r$ carga $qt_x/2$ aristas distintas a K. Para $r=\delta/2$ se tiene $|K|=O(q)$ y $e(K,K)=O(q^{3/2})$. Como todo vértice carga al menos una arista, los vértices con $t_x<\delta/2$ forman una fracción $O(q^{-1/2})$.

Para $\delta/2\le t_x<\delta-r$ se cargan al menos $q/40$ aristas por vértice. Su fracción es por (5) a lo sumo
$$
      \min\left(1,O((qr^2)^{-2}+q^{-1/2}(qr^2)^{-1})\right).
$$
La integral en r de esta cota es $O(q^{-1/2})$ al partir en $q^{-1/2}$. Concluimos
$$
       \int_0^\delta\alpha(a)\,da
          =\frac1n\sum_x(\delta-t_x)_+\ll q^{-1/2}.               \tag{6}
$$

Aquí se prolonga $\alpha(a)=|\{t_x<a\}|/n$ a todo $a\in[0,1]$ si hiciera falta. La cuenta por aristas opuestas a x sigue siendo inyectiva aunque los dos conjuntos se corten.

Para el umbral donde se alcanza el máximo, (6) y la prueba de (4) dan
$\delta\alpha\le\beta^2+O(q^{-1/2})$. Como $\alpha=\delta+\beta$ y $\beta\le(1-\delta)/2$, el argumento convexo de §3 da $\delta\le\gamma+O(q^{-1/2})$. En efecto si $\delta>\gamma$ sustituimos sólo el factor izquierdo por $\gamma$. Luego la integral de la asimetría es a lo sumo
$$
   \delta(1/2-\delta)+O(q^{-1/2})\le\gamma(1/2-\gamma)+O(q^{-1/2}).
$$
Se ha usado que para q suficientemente grande ya se tiene $\delta<1/4$.

## 5. Único perfil posible en el límite inferior

Poner $\ell=(1+\gamma)/2$ y $b=1-\ell$. Si la proporción global de aristas en triángulos tiende al lado derecho principal de (1), para $q\to\infty$, entonces los vértices se reparten en dos partes de fracciones $\ell+o(1)$ y $b+o(1)$, respectivamente de cargas $t_x=\gamma+o(1)$ y $t_x=1-\gamma+o(1)$ salvo $o(n)$ vértices. Casi todo triángulo tiene un punto en la primera y dos en la segunda. Casi toda arista de la segunda parte pertenece a un triángulo. «Casi» permite aquí $o(nq)$ excepciones.

En efecto debe ser $\delta\to\gamma$ y $\alpha(a)-\beta(a)\to\gamma$ en integral de valor absoluto sobre $(\gamma,1/2)$ por la pérdida no negativa en §4. Para todo a en ese intervalo,
$$
    \delta\alpha(a)\le\beta(a)^2+O(q^{-1/2}),\qquad
    \alpha(a)+\beta(a)\le1.
$$

Al tender la diferencia a $\gamma$, la única pareja límite compatible es $(\ell,b)$ porque $\beta(\beta-\gamma)$ alcanza $\gamma^2$ bajo $0\le\beta\le b$ sólo en b. Por compacidad se sigue convergencia en medida de ambas funciones y por monotonía convergencia puntual en el interior del intervalo. Las colas que exceden $1-\gamma$ o caen por debajo de $\gamma$ en una cantidad fija desaparecen por (5) y (6). Esto prueba la descripción por cargas separando en $1/2$ y haciendo tender a cero las tolerancias.

No puede haber dos puntos con $t_x\le1/2$ en un triángulo. Por consiguiente los triángulos que pasan por la primera parte son $(\gamma\ell+o(1))nq/2$. Las aristas de la segunda son $(b^2+o(1))nq/2$ por mezcla, y $b^2=\gamma\ell$. Se agotan salvo una fracción que tiende a cero. Quedan a lo sumo $o(nq)$ triángulos enteramente dentro de la segunda parte. La interpretación en dos niveles de la posible igualdad fue sugerida también por la [revisión de órdenes](../review-85-carga.md).

## 6. Expansión obligatoria en ese perfil

En las hipótesis de §5, sea R el grafo de las aristas de G que no están en triángulos. Para toda parte S con $|S|\le n/2$, uniformemente,
$$
 |E_R(S,V\setminus S)|\ge 2\gamma b\,q|S|-o(nq).                    \tag{7}
$$
Así el grafo B de parejas sin vecino común, que contiene R, ha de tener una componente de tamaño $n-o(n)$. El término de error en (7) deja sin control los cortes pequeños.

Llamar L y H a las partes de §5, separadas por $t_x\le1/2$ y $t_x>1/2$. Poner $a=|L\cap S|/n$, $s=|S|/n$. Cada arista de G dentro de L pertenece a R. Por mezcla dan al corte $(a(\ell-a)+o(1))nq$ aristas. Los puntos de $H\cap S$ tienen en total grado $(\gamma(s-a)+o(1))nq$ en R. Los contactos dentro de H cuestan en total $o(nq)$ por §5. Los que llegan a $L\cap S$ son a lo sumo $(a(s-a)+o(1))nq$ por mezcla. Así se obtiene en unidades nq la cota inferior
$$
           a(\ell-a)+(\gamma-a)_+(s-a)-o(1).
$$
Este cálculo vale también con los papeles de S y su complemento intercambiados.

Elegir el lado con menor cantidad de puntos en L para este cálculo, aunque sea el de mayor cardinalidad. Con a y s tomados para ese lado, $a\le\ell/2+o(1)$. Si $a\ge\gamma$, basta el primer término. Por concavidad y $\ell-\gamma=b$, da al menos $\gamma b-o(1)$. Si $a\le\gamma$, la suma es $\gamma s+(b-s)a$ antes del error y al menos $\gamma\min(s,b)$. En ambos casos se obtiene $2\gamma b\min(s,1-s)-o(1)$.

Si toda componente de B tiene tamaño a lo sumo $n/2$, acumular componentes hasta llegar por primera vez a $n/4$ deja al menos $n/4$ fuera, imposible por (7). Si la mayor supera la mitad, su complemento es de tamaño $o(n)$ por la misma fórmula.

## 7. También en los cortes pequeños de B

En B, a diferencia de R, se controla la expansión incluso para cortes pequeños del mismo perfil. Hay una constante absoluta $c>0$ tal que para toda parte no vacía S de tamaño $s\le n/2$ se tiene
$$
                       e_B(S,V\setminus S)\ge c q s              \tag{8}
$$
para q suficientemente grande en la sucesión de §5. En particular B es conexo. Aquí s cuenta vértices.

En efecto sea w el tamaño del corte en B. La identidad de [cortes](cortes.md) o directamente $A^2=J+L_B$ da
$$
        \sum_x\left(|N(x)\cap S|-s/q\right)^2=w .
$$
Por Cauchy,
$$
       |L|s/q-\sqrt{nw}\le e_G(S,L).
$$
Por (2) cada vértice y tiene a lo sumo $(q+q s_y)/2$ vecinos en L, pues en cada triángulo que pasa por y como mucho uno de los otros puntos está en L. Al sumar $q s_y$ sobre S las aristas de R internas se acotan por los contactos internos en G y las que salen por w. Por mezcla,
$$
        e_G(S,L)\le\big(qs+qs^2/n+\sqrt{2q}s+w\big)/2 .
$$
Si $q/2\le s\le\gamma n/2$, comparar las dos desigualdades y dividir por qs da, para q grande y $z=w/(qs)$,
$$
              \gamma/8\le\sqrt{2z}+z/2 .
$$
Esto separa z de cero. Si $s<q/2$, el grado de B basta ya que cada punto en S tiene a lo sumo $s-1$ vecinos dentro. Si $s>\gamma n/2$, se usa (7) absorbiendo el error. Así queda (8). No obliga a expansión si la proporción de triángulos se mantiene muy por encima de (1).

## 8. Criterio sin igualdad asintótica

De hecho (8) vale bajo una condición más amplia. Fijar $\eta>0$ y considerar
$$
                U=\{x:t_x\le1/2-\eta\}.
$$
Si $|U|/n\ge1/2+\eta$, entonces (8) se cumple con $c=c(\eta)>0$ para q suficientemente grande según $\eta$. Esta condición vale en §5 al tomar por ejemplo $\eta=1/20$.

En efecto mantener las notaciones s y w de §7 y escribir $j=|U\cap S|$. Las aristas de R que parten de $U\cap S$ suman en orientaciones al menos $(1/2+\eta)qj$. Las que salen de S cuestan a lo sumo w. Por mezcla,
$$
           (1/2+\eta)qj\le qs j/n+\sqrt{2qs j}+w.
$$
Por otro lado cada punto de S ve a lo sumo $q/2$ vecinos de U por aristas en triángulos. El resto de los contactos de S con U son internos en R, a lo sumo qj, o salen por el corte en B. Así
$$
          (1/2+\eta)qs-\sqrt{nw}\le e_G(S,U)\le qs/2+qj+w.
$$
Para $s\ge q/2$ y $z=w/(qs)$ se deduce
$$
            \eta j/s\le\sqrt{2/q}+z,\qquad
            \eta\le\sqrt{2z}+j/s+z.
$$
Basta combinar y tomar q grande. Para $s<q/2$ se concluye por el grado como antes.

## 9. Otra constante si no hay expansión

Si q tiende a infinito y el mínimo de $w/(qs)$ para B tiende a cero, entonces
$$
       \liminf\frac1n\sum_x t_x\ge\frac12-d(1/2-d),
                 \qquad d=(3-\sqrt5)/4 .                         \tag{9}
$$
Es un límite de aproximadamente 0.44098 y vale en particular si B es desconectado.

En efecto de §8 se deduce que para cada a fijo menor que $1/2$ se tiene $\alpha(a)\le1/2+o(1)$ en sentido de límite superior. En una subsucesión con $\delta\to v$ basta tratar $\delta\ge1/10$ como en §4. Para cada a fijo se deduce de (6) que
$$
          \delta\alpha(a)\le\beta(a)^2+O(q^{-1/2}).
$$
Por convexidad de $x-\sqrt{v x}$ en $[0,1/2]$, el límite superior de $\alpha(a)-\beta(a)$ es como máximo $\min(v,1/2-\sqrt{v/2})$. Para $a<v$ es además a lo sumo cero por (6). Integrando estas cotas puntuales por Fatou para funciones acotadas, el defecto medio sobre $1/2$ es a lo sumo
$$
         (1/2-v)\min(v,1/2-\sqrt{v/2}).
$$
Se tiene $v\le\gamma<1/4$ y las dos opciones cambian de orden en d. El producto aumenta hasta d y decrece después. Esto prueba (9).

## Control local

En el [control de orden 16](../../experiments/85/carga.py), ejecutado con Python 3 y -O, el ejemplo de [mínimo](../../experiments/85/minimo.py) tiene ocho vértices con dos aristas en triángulos y ocho con cuatro. De las 48 orientaciones en triángulos se llega a la igualdad de (2) en 32. Comprobé los conjuntos de testigos de §1 sin tener que romper empates para construir la inyección. En este tamaño el conjunto con carga estrictamente menor que la mitad está vacío, por lo que no se contrasta la optimización asintótica con un caso de pérdida.
