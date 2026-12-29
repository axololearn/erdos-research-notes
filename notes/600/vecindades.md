# Intercambio de vecindades y una condición sobre los testigos únicos

29 de diciembre de 2026 UTC. Resultado parcial sobre la primera pregunta de [Erdős 600](https://erdosproblemaday.com/problem/600), para r fijo. Escribir $t=r-1\ge1$ y $F_r(n)$ para el número máximo de aristas en un grafo simple de n vértices en el que cada arista tiene entre uno y t triángulos. El umbral original es $1+F_r(n)$.

## Enunciado

Sea G uno de esos grafos, con m aristas, grado medio $a=2m/n$, grado máximo $\Delta$, y L aristas que están en **un único triángulo**. Cada una de esas L aristas se cuenta una sola vez, aunque su triángulo tenga otras aristas en la misma situación. Poner
$$
 C=\binom t2,\qquad \beta=\frac1{24(1+C)},\qquad \alpha=\frac{\beta}{100}.
$$

**Proposición.** Si $a\ge8(t+2)$ y $L\le\alpha n$, entonces
$$
       F_{r+1}(n)-m\ \ge\
       \min\left\{\frac a4,\
           \left\lfloor\frac{\alpha n}{16(2+C)\Delta}\right\rfloor\right\}.       \tag{1}
$$

Se sigue que en toda sucesión de órdenes que tienda a infinito y en que algún óptimo de $F_r$ tenga $L\le\alpha n$, la diferencia de los umbrales tiende a infinito. En particular, una subsucesión de diferencias acotadas exigiría en **todo** óptimo al menos $\alpha n$ aristas con un único testigo, además de las desigualdades locales de abajo. Para $r=2$ esta condición es automática y (1) no alcanza el caso principal.

Se usan aquí sólo las dos propiedades conocidas $F_r(n)/n\to\infty$ y $F_r(n)=o(n^2)$. La primera se deduce, por ejemplo, de la [construcción con progresiones evitadas](saturacion.md#paso-1-un-núcleo-denso-y-testigos-para-sus-parejas-entre-partes), o tomando los productos en s coordenadas de un triángulo con relación de adyacencia en cada coordenada. Estos últimos tienen $3^s$ vértices, grado $2^s$ y un triángulo por arista, y se completan con aislados hasta el siguiente orden. Para la segunda, por el [lema de remoción de triángulos](https://www.its.caltech.edu/~dconlon/RemSurvey.pdf#page=1) se pueden destruir todos los triángulos borrando $o(n^2)$ aristas pues hay como máximo $t\binom n2/3$. Se necesitan al menos $m/(3t)$ borrados porque hay al menos $m/3$ triángulos y cada arista mata a lo sumo t. Comprobaremos que en el caso no trivial de (1) vale $\Delta\le 2a$, de modo que entonces también $\Delta=o(n)$.

## Qué cuesta suprimir y clonar

Para cada arista e de G sea $W(e)$ el conjunto de sus testigos, los vecinos comunes de ambos extremos. Definir
$$
       s(x)=\#\{e:W(e)=\{x\}\},\qquad
       b(x,y)=\#\{e:W(e)=\{x,y\}\}.
$$
En particular $\sum_x s(x)=L$. El coste de suprimir x y retener sólo aristas con algún testigo es exactamente $d(x)+s(x)$. Las aristas suprimidas en el segundo paso no causan más pérdidas porque no participan en ningún triángulo superviviente. La pérdida de grado que sufre otro vértice y es cero si no es vecino de x. Si es vecino de x, pierde la propia arista a x y a lo sumo t más, pues para cada arista a z perdida por quedarse sin testigo, z es testigo de $xy$.

Se puede emplear la posición liberada para un clon de y que se une a todos los vecinos de y en el grafo restante y no se une a y. En las aristas nuevas se mantiene el número de testigos que tenía la arista de origen tras la supresión. En las demás se añade a lo sumo uno. Así con $g=F_{r+1}(n)-m$ para todos $x\ne y$,
$$
           g\ge d(y)-d(x)-s(x)-(t+1){\bf1}_{xy\in E(G)}.                            \tag{2}
$$
Tomando un y de grado máximo, la desigualdad trivial para $x=y$ y sumando en x,
$$
                     (n-t-1)\Delta\le n(a+g)+L.                                     \tag{3}
$$
Si $g<a/4$ y se cumplen las hipótesis de (1), se sigue $\Delta\le2a$ ya que $n\ge a+1$.

Para el paso simultáneo definir un grafo auxiliar J sobre los mismos vértices. Sus aristas son las de G y todas las parejas de vértices distintos que pertenecen juntas a algún $W(e)$. Hay a lo sumo $td(x)/2$ aristas e con $x\in W(e)$ pues dentro de su vecindad cada vértice tiene grado a lo sumo t. El grado de x en J es por tanto a lo sumo $(1+C)d(x)$ y su vecindad cerrada en J tiene tamaño a lo sumo $B=(2+C)\Delta$.

Más generalmente, sea X el conjunto que se suprime y H el resultado de quitar X y las aristas sin testigos que queden. Sea Y un conjunto de $|X|$ vértices de H, sin dos en un mismo $W(e)$. Duplicar cada y en Y en una pareja de copias independientes y sustituir cada arista de H por la bipartita completa de sus copias. Así, incluso en aristas con ambos extremos duplicados, el número de testigos se mantiene o se incrementa en uno, ya que se suma sobre los testigos de la arista de origen. Denotar por $e_G(X)$ las aristas inducidas y por $o(X)$ las aristas de $G-X$ que quedaron sin testigo. Se gana exactamente
$$
      \sum_{y\in Y}d_H(y)+e_H(Y)-\sum_{x\in X}d_G(x)+e_G(X)-o(X).                     \tag{4}
$$
En particular sirve como cota inferior de g. Si X e Y están separados en J, los grados de Y no disminuyen. Si los distintos grupos de X están separados entre sí en J, toda arista contada en $o(X)$ tiene todos sus testigos en un solo grupo.

## Grupos que ahorran aristas

Hay al menos $\beta m$ grupos candidatos de un mismo tipo de los dos siguientes. Cada vértice figura en a lo sumo $\Delta$ de esos grupos.

* Una pareja adyacente x,y con $b(x,y)=0$.
* Una clique de cuatro en la que cada una de sus seis aristas tiene exactamente dos testigos en G.

Para verlo, sea R el número de aristas e que no tienen exactamente dos testigos adyacentes. Entonces
$$
                \sum_{xy\in E(G)} b(x,y)=m-R .
$$
Como los sumandos son enteros no negativos, hay al menos R candidatos del primer tipo. Si $R\ge\beta m$ esto basta. En caso contrario cada una de las restantes $m-R$ aristas pertenece a una única clique de cuatro, completada por sus testigos. Para que esa clique no sea del segundo tipo ha de contener una arista f con número de testigos diferente de dos. Tal f cuenta en R y está en a lo sumo C cliques de cuatro, pues los otros dos vértices se eligen entre sus testigos. Así al menos $m-(1+6C)R>m/2$ aristas pertenecen a cliques del segundo tipo. Esas cliques son disjuntas en aristas, luego hay más de $m/12$ y ninguna posición aparece en más de $\Delta/3$.

En cada tipo, tras excluir los vértices con $s(x)>0$, suprimir un grupo aislado no deja aristas sin testigos. Para una pareja es la definición de b. En la clique de cuatro, una arista exterior con dos testigos del grupo tendría sus extremos como testigos comunes exteriores de una arista de la clique, imposible porque sus dos testigos están ya dentro de ella. La misma conclusión vale para la unión de grupos mutuamente separados en J.

## Selección de las posiciones

Supongamos $g<a/4$. Tomar como posibles donantes Y inicialmente los $\lfloor\alpha n\rfloor$ vértices de mayor grado, resolviendo empates de cualquier manera. Descartar de la lista de grupos todos los que tocan estos donantes o un vértice con $s(x)>0$. Son a lo sumo
$$
                  2\alpha n\Delta\le 8\alpha m
$$
grupos descartados. Permanecen más de $\beta m/2$.

Poner $h=\lfloor\alpha n/(16B)\rfloor$. Si es cero (1) es inmediata. En otro caso seleccionar h grupos de la lista de modo que estén mutuamente separados en J. Cada elección excluye a lo sumo $4B\Delta$ grupos, contando los que tocan las vecindades cerradas de sus posiciones. Así se agota como máximo
$$
                 4h B\Delta\le \alpha n\Delta/4\le\alpha m
$$
y se puede completar la selección. Tomar X igual a la unión. Escoger ahora $|X|\le4h$ donantes de la lista inicial para Y, separados entre sí y de X en J. Las vecindades cerradas de X y de todos los ya tomados excluyen a lo sumo $8h B\le\alpha n/2$ donantes y la lista inicial es mayor, pues $h\ge1$. En (4) los grados de Y son los originales, su suma domina la de los grados de X por la elección de la lista, y $o(X)=0$. Queda la ganancia de al menos una arista por grupo dada por $e_G(X)\ge h$. Esto demuestra (1). ∎
