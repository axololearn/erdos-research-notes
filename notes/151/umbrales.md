# Verificación de los umbrales pequeños

> **Atribución corregida.** El [trabajo previo sobre 53](https://erdosproblemaday.com/submission/5jroao) y [la extensión hasta 66](https://erdosproblemaday.com/submission/jnk52w) ya cubrían este alcance. Esta nota conserva otra demostración para comparación. Véase la [rectificación](frontera.md).

Esta vía alternativa permite leer [el caso de doce](doce.md) sin asumir la exactitud de las implementaciones de Porto o Palomar. Los casos pequeños del problema ya son conocidos. La reducción por trazas viene del [trabajo de twinkevangelism](https://github.com/twinkevangelism/erdos-research/blob/main/problem151/order50/PROOF.md) y la estrella proviene de [Palomar](https://github.com/SanskarX10/palomar-erdos151). Se usan los [valores clásicos de Ramsey](https://www.ramseygraphs.org/numbers) y los dos censos del [caso sin cuatro-cliques](cincuenta-tres.md).

Sea $\beta(G)\le b$. Para los siguientes parámetros, G tiene un subgrafo generador sin triángulos con una arista en cada clique maximal no trivial. El orden n ha de ser al menos el de la segunda fila.

| b | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 |
|---|---|---|---|---|---|---|---|---|---|---|
| n mínimo usado | 3 | 6 | 9 | 14 | 18 | 23 | 28 | 31 | 39 | 47 |

Proceder por inducción sobre b. Como condición auxiliar para $0\le b\le7$ se obtiene $U_b=0,2,5,8,13,17,22,27$ como cotas superiores para el orden con $\beta\le b$. El caso cero es inmediato porque un solo vértice es libre. Para los demás, una vez demostrada la cobertura, al alcanzar $R(3,b+1)$ habría un independiente de tamaño $b+1$ del subgrafo sin triángulos, libre en G. Esto justifica la condición auxiliar para la etapa siguiente.

Pasar al subgrafo mínimo en aristas de [núcleo §1](nucleo.md). Para devolver la cobertura a G basta que toda clique maximal no trivial antigua contenga una posterior, consecuencia de la propiedad de levantamiento de libres. En el grafo reducido el grado máximo es a lo sumo b. Una clique máxima de tamaño $4\le q\le b+1$ impondría
$$
 n\le U_{b-q+1}+(q-1)(b-q+1)-q+2.
$$
El máximo de la derecha para $b=3,\ldots,10$ es respectivamente $-2,3,9,15,23,30,38,46$. En cada caso queda por debajo del umbral correspondiente.

Sin cuatro-cliques, una bicoloración de las aristas sin triángulo monocromático da la cobertura al conservar un color y todas las aristas que no estén en ningún triángulo. Si no existe, usar el núcleo de Ramsey de [cincuenta y tres §1](cincuenta-tres.md). Sus vértices tienen al menos ocho vecinos en él por el censo de los enlaces de orden hasta siete. Esto concluye los casos con $b\le7$.

Para $8\le b\le10$ fijar un enlace L como en esa nota. Su grado mínimo es al menos dos, no es bipartito y para alguna asignación de colores a sus aristas no se pueden colorear sus vértices sin que alguna arista tenga ambos extremos de su color. Por el censo, entre independientes I de L con una terna $T\subseteq I$,
$$
 \max \left( |I|+\sum_{u\in T} w(\deg_L(u))\right)\ge5.
$$
En los dos programas [census.py](../../experiments/151/census.py) y [check_alt.py](../../experiments/151/check_alt.py) se añadió una aserción explícita de ese mínimo tras el corte superior en siete. Un enlace descartado por superar siete satisface automáticamente la cota. Este paso del censo usa sólo las condiciones de L anteriores.

La estrella de [cincuenta y tres §2](cincuenta-tres.md), cobrando b por grado en lugar de once, retira a lo sumo
$$
 4+b-|I|+3(b-1)-12-\sum_{u\in T}w(\deg_L(u))\le4b-16.
$$
Así quedan al menos $15,19,23$ vértices respectivamente, suficientes para obtener $b-3$ libres por las cotas auxiliares anteriores. La estrella añade cuatro, imposible. Queda probada la tabla.

Para usar la tabla en el problema original, si $H(n)=b+1\le11$, su umbral $R(3,b+1)$ es al menos el orden indicado. Una violación implicaría $\beta(G)\le b$ y la cobertura proveería un libre de tamaño $b+1$. Para $H(n)\le1$ el resultado es inmediato. Se obtiene asimismo $U_8=35$ como cota con $R(3,9)=36$.
