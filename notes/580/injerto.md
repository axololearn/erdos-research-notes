# Un injerto por el cuadrado de una clase

29 de diciembre de 2026. Cambio de las 22:30 UTC. [Frontera](frontera.md). Problema 580, subgrafos no necesariamente inducidos. Todas las cotas de esta nota son finitas.

## 1. Hipótesis y consecuencias

T tiene k vértices y clases A, B de tamaños $a\le b$. Se cuentan $\ell_A,\ell_B$ hojas de cada clase y $\ell=\ell_A+\ell_B$. Supondremos $k\ge3$. Se dan conjuntos disjuntos H, O en el huésped. Los puntos de H tienen grado total al menos k. No hay condición sobre las aristas entre los puntos de O. Para $d\in\{0,\ldots,k\}$ suponemos

\[
 \delta(H)\ge k-d,\qquad
 d_O(x)\ge d-1-\ell_B\quad(x\in H),\qquad
 d_H(y)\ge d-1-(b-a)\quad(y\in O).                    \tag{1}
\]

Aquí $\delta(H)$ es el grado mínimo dentro de H y se pide H no vacío. Si $d>b+1$, basta sustituir d por $b+1$ en los dos últimos requisitos.

**Afirmación.** En (1) cabe T. En particular, para todos los árboles de orden k basta con
\[
 \delta(H)\ge k-d,\quad d_O(x)\ge d-2,\quad d_H(y)\ge d-1.             \tag{2}
\]
En efecto, $\ell_B\ge b-a+1$ por suma de grados en B. Si en la reducción usual del 580 los k altos tienen grado interno h constante y los k ordinarios ven cada uno a $k-h$ altos, (2) vale con $d=k-h$. Se admite también variación.

## 2. Una porción conexa

Denotamos por N las no hojas del árbol y por $t(v)$ el número de hojas originalmente adyacentes a v. Si $d\le \ell+1$, se puede situar todo N en H por grado mínimo y añadir luego las hojas en cualquier orden por grado total. Supondremos $d>\ell+1$. Si $d>b+1$ se colocarán todas las no hojas de B en O. Estudiamos primero $d\le b+1$.

Sobre $B\cap N$ tomamos el grafo de distancias dos en T. Es conexo, pues el camino entre dos no hojas sólo pasa por no hojas. Construimos un conjunto S sobre un prefijo conexo no vacío de cualquier orden que añada un vecino del conjunto anterior. Paramos la primera vez que
\[
         f(S)=\sum_{v\in S}(1-t(v))=d-\ell-1.                        \tag{3}
\]
Es posible porque se parte de cero, cada paso incrementa a lo sumo en una unidad y el total es $b-\ell$. Se resta una hoja sólo si pertenece a A, así que
\[
 s=|S|\le d-1-\ell_B.
\]
El árbol inducido por S y todos sus vecinos es conexo. Contando aristas en él y luego el exceso de grado en B se obtiene
\[
 n=|N_T(S)|=s+1+\sum_{v\in S}(d_T(v)-2)
 \le s+1+a-b+\ell_B-1\le d-1-(b-a).                         \tag{4}
\]
En efecto las no hojas tienen exceso no negativo y el exceso total sobre las no hojas de B es $k-1-2b+\ell_B$.

## 3. Inserción

Colocar el árbol $T[S\cup N_T(S)]$ entre O y H respectivamente por crecimiento desde un vértice, usando $d_O(x)\ge s$ y $d_H(y)\ge n$. El punto inicial se elige en H. Las hojas que ya se han usado son las $\sum_{v\in S}t(v)$ que cuelgan de S. Poner las restantes no hojas en H. La parte ya situada es conexa y todas las aristas que aún se deben prolongar tienen extremo situado en H. Por (3) el total de lugares de H requeridos en esas dos fases es
\[
 m=k-\ell-f(S)=k-d+1.
\]
Antes de cada paso como mucho $m-2$ altos distintos del padre están ocupados, por lo que basta el grado interno mínimo $m-1$. Por último toda hoja pendiente tiene padre en H. Se coloca por grado total.

Si $d>b+1$ y $\ell+1<d$, se usa directamente $S=B\cap N$. En caso de ser vacío el árbol es estrella y basta un alto. De otro modo (4) y la cota para s valen con $b+1$ en lugar de d, por (3) con ese valor para el conjunto completo. Todas las no hojas están situadas al terminar el cruce, ya que toda no hoja de A tiene un vecino no hoja de B a menos que el árbol sea estrella. No se usa en este caso la cota interna.

## 4. Intercambiar el orden de los injertos

Cada una de las tres cuotas de grado admite una reserva independiente. En las dos direcciones del cruce se pueden tomar a la vez hojas de ese primer árbol, dejando al menos dos puntos conectados. Para la última fase se toman hojas de la parte de no hojas todavía pendiente, orientada desde lo ya colocado. Si no hubo cruce, se enraíza N arbitrariamente y se procede igual. Llamaremos hijos reservados a las hojas elegidas en cada paso, aunque en el árbol original puedan tener descendientes.

Para una dirección, escribimos g por la cuota exacta, igual a s o n para las dos direcciones del cruce y $m-1$ para la fase interior. Si se reservan p hijos en esta dirección, se exige únicamente que TODOS los padres posibles tengan al menos $g-p$ vecinos disponibles en su lista antes de iniciar la fase. Para cada padre posible x del huésped sea
\[
                  z(x)=\max(0,g-d_{\rm lista}(x)).
\]
Sean $u_1\ge u_2\ge\cdots$ las multiplicidades de hijos reservados por padre del árbol, completadas con ceros. La condición suficiente es, para $1\le j\le p$,
\[
        \sum_{i=1}^{|\{x:z(x)\ge j\}|} u_i\le p-j.                 \tag{5}
\]
Se usa la lista completa H u O correspondiente, sin descontar plazas ocupadas, tanto en el grado como en el cómputo de z.

Colocar primero la parte sin esos hijos. La cuota $g-p$ alcanza por el mismo recuento de §3. Al recolocar los p hijos, se intercambia su orden para que los mayores z de los padres situados se atiendan primero. Los padres ya tienen imágenes y son distintos salvo las multiplicidades registradas. Cada hijo de padre con $z=j>0$ ocupa por (5) como muy tarde el turno $p-j$. En el turno i bastan $g-p+i$ vecinos, contando que el padre no está en su propio vecindario si la lista es H y se crece por aristas interiores. Esto prueba la suficiencia. En el cruce se pueden atender las reservas de ambas direcciones en cualquier orden relativo, sin interferencias. La condición se aplica en cada fase a las cuotas exactas del S elegido, sin exigir adicionalmente (1). Al aplicar la regla sin cruce se toma $m=k-\ell$.

En particular con p padres distintos, si a lo sumo r puntos fallan por a lo sumo e unidades, basta $p\ge r+e$. El control de los tamaños exactos en (5) permite distribuciones con pérdidas de distinta magnitud y padres compartidos. Las familias de hojas dependen sólo del árbol, del prefijo y de la orientación elegida, nunca de una inserción previa.
