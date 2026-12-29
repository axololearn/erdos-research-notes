# Intercambio por componentes de emparejamientos incompatibles

Sea $G$ un grafo simple sobre n vértices con exactamente un triángulo por arista. Sea $o$ un vértice y $U=N(o)$. La vecindad induce un emparejamiento perfecto, cuyas parejas llamaremos i. Escribimos $p(x)$ para el compañero de $x\in U$. Para $i=\{x,p(x)\}$ definamos

$$
 S_i=(N(x)\cup N(p(x)))\setminus(U\cup\{o\}).
$$

Cada punto de $S_i$ toca exactamente uno de sus dos centros, pues el triángulo sobre la pareja ya tiene tercer vértice o. En cada uno de los lados de $S_i$ vuelve a haber un emparejamiento inducido, por la misma propiedad en la vecindad del centro y porque o ya está emparejado con el otro centro. Al contraer estas aristas se obtiene un grafo bipartito de incompatibilidades. Una arista entre dos posiciones impide poner ambas en el emparejamiento inducido del mismo centro. Conservamos las componentes de $G[S_i]$, equivalentes a las del grafo contraído.

## 1. Fórmula de cláusulas

Para cada componente C de cada pareja i tomamos un bit $b_{i,C}$. Si vale uno, cambiamos a todos los puntos de C de centro dentro de i. Todos estos cambios se hacen simultáneamente, incluso si $S_i$ y $S_j$ se cortan.

**Proposición.** El nuevo grafo $G'$ conserva el número de aristas y tiene un triángulo por arista. Para un emparejamiento D de no aristas de $G[U]$, fórmese para cada $xy\in D$ entre parejas i,j una cláusula por cada $u\in S_i\cap S_j$. La cláusula prohíbe la única combinación de los dos bits de las componentes de u que deja a u vecino de x e y. Si hay una asignación que falla a lo sumo una cláusula **por cada arista de D**, entonces

$$F_3(n)\ge e(G)+|D|.$$

*Prueba.* Las aristas dentro y fuera de U no cambian y se conserva el número de incidencias exteriores con cada pareja. Un triángulo con dos centros de U necesariamente tiene a o como tercer vértice y se conserva. Para cualquier arista exterior $uv$ con $u,v\ne o$, si ambos tocan la misma pareja i, pertenecen a una misma componente. Por ello se conserva la igualdad o desigualdad de sus centros en i. Esto conserva el número de triángulos por arista exterior. Para una incidencia de u con un centro en i, la lista de terceros vértices exteriores se conserva al transportar la incidencia. No hay terceros vértices en U si $u\ne o$, y las incidencias con o se conservan con su único triángulo.

Ahora se añade D a $G'$. Cada arista nueva tiene como testigos a o y a lo sumo un exterior más, exactamente los fallos de su lista. No puede tener testigos en U porque $G'[U]$ era un emparejamiento. Ningún triángulo contiene dos aristas nuevas. Una arista vieja con un solo extremo en U recibe a lo sumo un triángulo por la condición de emparejamiento en D. Una arista vieja con dos extremos en U no recibe ninguno, pues dentro de U un triángulo con una sola arista nueva requeriría dos aristas del emparejamiento inicial. Esto prueba la proposición.

**Corolario.** Hágase un grafo auxiliar sobre las parejas de U, admitiendo ij si alguna elección de $x\in i,y\in j$ permite satisfacer la fórmula de $xy$ tras omitir a lo sumo una cláusula. Su número de emparejamiento es a lo sumo $F_3(n)-e(G)$. En efecto, fórmulas de un emparejamiento usan variables disjuntas. Así, salvo a lo sumo $2(F_3(n)-e(G))$ parejas, todas las fórmulas entre parejas distintas siguen siendo insatisfacibles tras omitir cualquier cláusula o ninguna. Para cada fórmula individual basta probar satisfacibilidad de 2-CNF después de cada omisión posible.

## 2. Condición de asignación y obstrucción necesaria

Supóngase que D usa a lo sumo un centro de cada pareja. Si para cada $xy\in D$ todas las cláusulas salvo a lo sumo una se pueden asignar inyectivamente a componentes incidentes, se aplica la proposición. Basta fijar el bit de cada componente usada para que el punto asignado deje de tocar al centro elegido en su pareja. Cada componente sirve a lo sumo una vez porque no repetimos parejas.

Por tanto, para toda ij que no sea arista del auxiliar existe $Z\subseteq S_i\cap S_j$ tal que

$$
 |Z|\ge c_i(Z)+c_j(Z)+2,
$$

donde $c_i(Z)$ cuenta las componentes de $G[S_i]$ que intersecan Z. En efecto, a las dos listas de componentes se agrega una única posición ficticia común, utilizable por la cláusula omitida. Si no existiera Z, el teorema de Hall daría la asignación.

El criterio puede perder información sobre los signos. Si una componente admite muchas cláusulas con una misma exigencia sobre su bit, puede satisfacerlas todas a la vez. Para un par ij, se pueden retirar iterativamente todas las cláusulas que usen una variable con un solo signo en la fórmula restante, satisfaciéndolas con ella. La misma desigualdad para algún Z del resto sigue siendo necesaria si ij no es arista. Los signos en una variable se intercambian al cambiar el extremo elegido dentro de la pareja, de modo que la aptitud de ij no depende de cuál de las cuatro elecciones se haga.

## 3. Verificación y límite

El [registro de Lean](lean.md) precisa los resultados formalizados, desde la noción de máximo hasta la proposición y la condición suficiente de asignación. El criterio no garantiza todavía un emparejamiento creciente para un óptimo de $F_2$.
