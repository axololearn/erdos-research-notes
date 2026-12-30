# Diferencias con anclas separadas y sumas monocromas

## 1. Enunciado

Sea $A\subseteq\mathbb N$ con $A(X)\ge c\sqrt X$ para todo $X$ grande, $c>0$, y a lo sumo $g$ representaciones ordenadas de cada suma, contando diagonales. Fijemos enteros $k,L\ge2$ y dos paletas finitas. Coloreamos $A$ con la primera y $A+A$ con la segunda de manera arbitraria.

Hay constantes $\delta,\eta>0$ y $M$ entero según los datos, independientes de las coloraciones, tales que para todo entero $H$ suficientemente grande hay al menos $\eta H$ valores distintos $\delta H\le d\le H$ con las siguientes propiedades. Cada uno lleva anclas $x_1<\cdots<x_k$ a distancias mutuas al menos $LH$, tales que

* $x_i,x_i+d$ están todos en $A\cap[LH,MH]$ y comparten un color.
* Todas las sumas $s_{ij}=x_i+x_j+d$, $i<j$, comparten otro color dentro de su paleta. Podemos hacer que los dos colores elegidos sean los mismos para todos los $d$ de la lista, sin prescribirlos antes ni entre horizontes.
* Los conjuntos de sumas obtenidos para diferentes $d$ son mutuamente disjuntos.

Para el problema 158 tomamos $g=4$. Cada $s_{ij}$ tiene entonces precisamente las dos representaciones exhibidas. En particular, cualquier sumando que contribuya a una de ellas pertenece al color señalado. Las sumas $s_{ij}$ son distintas dentro de cada lista y las anclas tienen todas sus sumas distintas hasta el orden, incluidas diagonales. En efecto una colisión entre dos pares de índices necesariamente disjuntos produciría, al sumar $d$, al menos tres representaciones sin orden, ya que a lo sumo un par es diagonal.

## 2. Celdas ocupadas

Sea $U$ una parte de $A$ con $m$ elementos. Escribamos $D_U(d)=|U\cap(U-d)|$. La misma energía cuenta igualdades de sumas y de diferencias. Por tanto
$$m^2+2\sum_{d>0}D_U(d)^2\le g m^2.$$
En particular, para $m\ge2$ la suma sobre $d>0$ es a lo sumo $C\binom m2$, donde $C=2(g-1)$. Esto también vale para $m<2$ pues el lado izquierdo restringido a $d>0$ se anula.

Tomemos bloques disjuntos $I=[jH,(j+1)H)$, una parte $U_I\subseteq A\cap I$ en cada uno y
$$E=\sum_I\binom{|U_I|}2,\quad D(d)=\sum_I D_{U_I}(d),\quad w(d)=\#\{I:D_{U_I}(d)>0\}.$$
Para $d=1,\ldots,H$ se tiene $\sum_d D(d)=E$. Cauchy dentro de cada columna da
$$\sum_{d:w(d)>0}D(d)^2/w(d)\le CE.$$
Así los $d$ con $w(d)<K$ reúnen a lo sumo $\sqrt{K H CE}$ pares, para cualquier entero positivo $K$. Si $E\ge4KHC$ quedan al menos $E/2$ pares con $w(d)\ge K$. En particular si hay $B$ bloques, $\sum D(d)^2\le BCE$ y al menos $E/(4BC)$ valores distintos de $d$ satisfacen esa condición.

## 3. Producción y selección

Sean $b,b'$ los tamaños de las dos paletas y $K=b(L+1)R_{b'}(k)$, usando el número de Ramsey para aristas. Escojamos $R>L$ entero suficientemente grande para que cada corona $[R^{i-1}H,R^iH)$, $i\ge2$, contenga al menos $(c/2)\sqrt{R^iH}$ elementos de $A$. En efecto $A(X)\le\sqrt{g(2X+1)}$ por recuento de sumas. Dentro de cada bloque de longitud $H$ de la corona tomemos por $U_I$ una clase más numerosa de la primera paleta. La suma de sus cuadrados de tamaños es al menos $c^2 H/(4b^2)$ por Cauchy. Para cada $i$ fijo la suma de sus tamaños es $O_{i,R,g}(\sqrt H)$. Así la corona aporta a $E$ al menos $c^2H/(16b^2)$ para todo $H$ suficientemente grande. Tomemos tantas coronas consecutivas como haga falta para $E\ge4KHC$, fijándolas antes de hacer crecer $H$, y llamemos $M$ a la potencia de $R$ del último extremo.

Quedan $\gg H$ diferencias con al menos $K$ bloques ocupados. Podemos descartar $d<\delta H$ para $\delta$ suficientemente pequeño. Para cada $d$ restante escojamos un par por bloque, conservemos el color más frecuente seguido de la clase más frecuente de $j\bmod (L+1)$, y coloreemos los pares de anclas por $s_{ij}$. La selección de Ramsey da la lista deseada. Una nueva selección por frecuencia hace constantes ambos colores.

Una suma de la lista determina a lo sumo $g^2$ candidatos a $d$, pues éste es una diferencia entre dos sumandos de sendas representaciones de dicha suma. Al elegir una lista y descartar todas las que tengan alguna suma común se consumen a lo sumo $g^2\binom k2$ listas por paso. El procedimiento deja $\gg H$ listas, lo que concluye la prueba. No pedimos que sus anclas sean disjuntas.

## 4. Alcance

En particular el conjunto de diferencias buenas con $x_i\ge Ld$, distancias al menos $Ld$ y $x_k+d\le(M/\delta)d$ tiene densidad inferior positiva. Lo mismo vale para la unión de objetivos de esas listas, aplicando §1 a $H=\lfloor X/(2M)\rfloor$. Por el teorema de Szemerédi para cada longitud fija se puede pedir una progresión de diferencias buenas con listas de objetivos disjuntos y colores comunes dentro de cada horizonte suficientemente grande. No se concluye que sus anclas sigan una progresión ni que haya una tercera representación de una suma.

La aportación de la cuenta local es hacer robusta la exigencia de múltiples posiciones separadas a escala del paso, incluso tras elegir mayorías de color bloque por bloque. [Antecedentes y limitaciones](frontera.md).
