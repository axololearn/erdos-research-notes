# Saltos de los inicios en los cortes de una partición

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). [Revisión de IA](../review-711-11.md) sin objeción invalidante. Sin revisión humana ni formalización. Las cifras se leen desde la de mayor peso. Las restricciones se imponen por intervalos de pasos consecutivos, sin suponer que los inicios respeten congruencias.

## Resultado

Sea $\mathcal D$ un conjunto de M enteros distintos $n/2<q\le n$ con $M>0$ y para cada q tomar un inicio entero $0\le b_q<q$. Escribir
$$
                 U_i=\{b_q+i q:q\in\mathcal D\}.
$$
Suponer que los pasos están parametrizados por enteros distintos $u_q$ en un intervalo de N enteros consecutivos, con $q=q_*+h u_q$ y $h>0$ fijos. Siempre se puede tomar $u_q=q$ y $h=1$. Subdividir el intervalo en un árbol finito de intervalos de enteros consecutivos, cada uno particionado por sus hijos, hasta que cada hoja contenga a lo sumo un parámetro. Pedir que cada hijo tenga longitud al menos $1/B$ veces la del padre, con $B\ge2$. La longitud se mide contando enteros. La hipótesis sobre los inicios es
$$
 |b_q-b_r|\le C h W\quad\text{si }u_q,u_r\text{ están en un nodo de longitud } W,  \tag{1}
$$
con $C\ge1$. Tanto B como C pueden variar con n.

**Teorema.** Elegir $A=\lfloor2BC\rfloor+1$. Para cualquier lista de índices enteros $i_0,\ldots,i_t$ con $i_0\ge A$ e $i_{j+1}\ge 2i_j+A$ se tiene
$$
           \sum_{j=0}^t j(M-|U_{i_j}|)\le M\log_2 N .                    \tag{2}
$$
En particular, si la unión de $U_i$ para $0\le i<L$ tiene a lo sumo M elementos, entonces, con logaritmos naturales,
$$
       \log L\le \log A+\sqrt{2(\log 2)\log N}+4\log2.                  \tag{3}
$$
Es válido para pasos dispersos y compuestos. La [construcción por símbolos](simbolos.md) alcanza el orden de $\sqrt{\log N}$ para el logaritmo del índice mayor si sólo se consideran índices geométricos. No se ha mostrado que alcance esa escala para una sucesión completa de índices.

## De una repetición a una frontera

Para cada i de la lista agrupar los pasos por el valor de $b_q+i q$. Ordenar cada grupo por $u_q$ y tomar sus parejas consecutivas. Se obtienen exactamente $M-|U_i|$ parejas. Para cada una de ellas, digamos $q,r$, elegir el nodo mínimo que contiene a ambos parámetros, de longitud W. Si $s=|u_q-u_r|$, por (1)
$$
                     i s= |b_q-b_r|/h\le CW.
$$
Luego los dos parámetros caen en hijos contiguos. De haber otro hijo entre ellos, se tendría $s\ge W/B$, imposible. Sea c el centro del hueco de longitud uno entre los enteros extremos de esos dos hijos. Asignar la pareja al parámetro más alejado de c, tomando el menor en caso de empate. Si fue $u_q$, se tiene
$$
                  1/2\le a=|u_q-c|\le s\le 2a .                       \tag{4}
$$

Para un parámetro dado y una frontera dada se asigna **a lo sumo una pareja en toda la lista**. En efecto, la frontera se crea en una sola partición y el otro parámetro está en el hijo del lado opuesto. En el mismo índice i esto deja como máximo una pareja consecutiva. Si dos índices $i<i'$ tuvieran sendas parejas asignadas al mismo parámetro y frontera, sean $u_r,u_{r'}$ sus respectivos compañeros. Ambos están del lado opuesto a distancia a lo sumo a de c. Hay un nodo de ese lado de longitud a lo sumo $2Ba$ que contiene ambos si son distintos. Para verlo, partir del hijo adyacente a c y bajar siempre por el descendiente inmediato pegado a c hasta el último nodo de esa cadena que contenga a ambos. Su hijo pegado a c tiene longitud a lo sumo $a+1/2\le2a$ por no contener a alguno, y el nodo mide a lo sumo B veces eso. El último nodo no puede ser hoja porque hay dos parámetros. Así por (1), también trivialmente si $r=r'$,
$$
     |b_r-b_{r'}|/h\le2BCa .
$$
Usando (4) se deduce
$$
              i'a\le |b_q-b_{r'}|/h\le 2ia+2BCa ,
$$
contrario a $i'\ge 2i+A$.

## Longitud disponible en una rama

Fijar el parámetro al que se asignan parejas. Los nodos respectivos están en su rama. Si una frontera se creó en un nodo de longitud W y otra en el mismo nodo o en un descendiente de longitud $W'$, su separación es al menos $W'/B$. En el primer caso se interpone un hijo entero. En el segundo, la frontera interior dista al menos la longitud de un hijo de cada extremo del intervalo descendiente, entendiendo los extremos en los semienteros exteriores. Si la primera asignación corresponde a i y la segunda a $i'$, se obtiene
$$
                W'/B\le CW/i + CW'/i' .
$$
Como $i,i'\ge A>2BC$, queda $W'<2BCW/i<W$. En particular los nodos asignados son distintos. Si i es $i_j$, la razón $W/W'$ supera $i_j/(2BC)\ge2^j$. Para el último nodo asignado, $W\ge i_j/C$ porque $s\ge1$. Multiplicar las razones en el orden de la rama, incluida la última longitud, da
$$
                  \sum_{j\text{ asignados a ese parámetro}}j\le\log_2 N .
$$
Los índices se cuentan con multiplicidad si un parámetro recibe varias parejas a ese índice en fronteras distintas. Sumando sobre los M parámetros se obtiene (2).

## Todas las capas

Si $L>A$, elegir $i_j=A(2^{j+1}-1)$ hasta el último índice $i_t<L$. Las capas correspondientes son disjuntas, pues $U_i\subset (in/2,(i+1)n)$ para $i>0$ y la separación cumple $i_{j+1}\ge2i_j+2$. De la hipótesis de unión se obtiene $\sum j|U_{i_j}|\le t M$. Por (2),
$$
                     t(t-1)/2\le\log_2 N .
$$
Ahora $L\le i_{t+1}<A2^{t+2}$ y $t\le1+\sqrt{2\log_2 N}$, más que suficiente para (3). Si $L\le A$ la cota es directa. ∎

Por ejemplo, con N potencia de una base fija B, si los primeros j dígitos del parámetro determinan los primeros j dígitos de un inicio de igual longitud en esa base, (1) vale con $C=1,h=1$. Se permiten asignaciones diferentes en cada prefijo. La misma observación vale con el factor h para inicios escalados o trasladados. El teorema permite además que dos inicios del mismo bloque estén en bloques de salida distintos, siempre que la oscilación quede acotada. El problema general no garantiza ninguna de estas condiciones.
