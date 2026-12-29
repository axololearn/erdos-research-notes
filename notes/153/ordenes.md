# Adyacencias entre los órdenes de sumas de dos modelos

29 de diciembre de 2026 UTC. Cierre de la vía de compresión. Comparar dos Sidon con marcas $0=a_0<\cdots<a_{n-1}=D$ y $0=b_0<\cdots<b_{n-1}=E$, $E\le Cn^2$, $C\ge1$. Cada uno ordena las mismas parejas no ordenadas de índices con repetición según su suma. Sean T las adyacencias en el primer orden que dejan de ser adyacencias en el segundo, admitiendo la inversión. Para $L>0$ sea $r=|A\cap[0,L)|$. Entonces
$$
 W=|\{b_i:i<r\}+\{0,\ldots,n-1\}|\le
 16CL+4(T+1)+\frac{8E+128CD}n.
$$

En efecto, $W=n+w_{r-1}$ con $w_i=\sum_{j<i}\min(n,b_{j+1}-b_j)$. Poner 0 en X y recorrer los índices del prefijo, aceptando i si $w_i-16Ca_i$ ha ganado al menos n desde el último aceptado. Cada ganancia es a lo sumo $2n$ y al final sobra menos de n. Así $W\le16CL+2n|X|$. Para $i<k$ en X se tiene $b_k-b_i\ge16C(a_k-a_i)+n$.

Recorrer ahora los n índices. Si desde j existe $l>j$ con $16C(a_l-a_j)<b_l-b_j+n(l-j)$, saltar a l omitiendo $[j,l)$. En caso contrario aceptar j en Y y avanzar una posición. Los huecos omitidos tienen longitudes distintas y suma a lo sumo $(E+n^2)/(16C)\le n^2/8$. Así $|Y|\ge n/2$.

Dos parejas distintas de $X\times Y$ dan puntos $(s,t)=(a_i+a_j,b_i+b_j)$ y $(s',t')$ con
$$
                       16C|s-s'|+|t-t'|\ge n.
$$
Si el primer índice coincide basta la separación de las marcas de Y. Si pasa de i a $k>i$ hay ganancia al menos n en $b-16Ca$ en X. Si el segundo índice disminuye, también se gana en $b-16Ca$ en Y. Si crece o se mantiene, basta el aumento de b. Esto excluye parejas invertidas, luego por Sidon se leen puntos distintos en la lista de sumas de A. Pagar los recorridos que los unen, truncando los saltos de t en n, conserva el coste mínimo n entre dos puntos. Las adyacencias conservadas entre las listas pagan a lo sumo $2E$ en la segunda coordenada, porque cada hueco se usa a lo sumo una vez. Resulta
$$
 n(|X||Y|-1)\le32CD+2E+nT.
$$
Sustituyendo en la cota de W se obtiene la afirmación.

Por consiguiente, si $Q(A)$ está acotado y todo prefijo de B cumple $W\ge c nr$ para algún c fijo positivo, se requiere $T\gg n^2$. De lo contrario el error de la cota de W es $o(n^2)$ a lo largo de una subsucesión. Las bandas diádicas por encima de ese error dan costes uniformemente positivos una vez normalizados, como en [cambios §2](cambios.md). Esta condición de B admite que algunas ventanas de longitud n contengan muchas marcas. No se exige estructura de dígitos ni cota de coste de B.

[P153Spread](../../lean/Erdos/P153Spread.lean) verifica sólo los barridos en una variante. En X se acepta si $b_i-16Ca_i$ ha ganado n respecto de todos los anteriores aceptados. La cota para W se conserva porque para un omitido hay un aceptado anterior que testimonia el fallo y el incremento de w entre ellos es a lo sumo el de b. Se mantiene inductivamente $2n+w_i\le16Ca_i+2n|X|$ para los aceptados y $n+w_i\le16Ca_i+2n|X|$ para todos. La cuenta de recorridos y la comparación de listas quedan escritas.
