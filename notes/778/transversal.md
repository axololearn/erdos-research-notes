# Las cliques azules requieren muchas aristas para romperlas todas

29 de diciembre de 2026 UTC. Propuesta de IA en el juego [778 (i)](https://erdosproblemaday.com/problem/778), sin revisión humana ni formalización. Se usan los símbolos de [cascada](cascada.md).

## Enunciado

Supóngase el régimen de [cascada](cascada.md) con margen constante en la primera desigualdad de (1). Es decir, para $x=\log n$, $q=k+1$, $|k-f(n)|\le2$, exigir
$$
 A_k\ge (1/16+\varepsilon)n^2,\qquad A_q\le c n^2/x^4
$$
con $\varepsilon>0$ fijo y c la constante suficientemente pequeña de aquella prueba. Para n suficientemente grande Bob puede impedir toda clique roja de tamaño q y, a la vez, conseguir que **cada conjunto de aristas que toque todas sus cliques azules de tamaño k tenga al menos $c_\varepsilon n^2/x^2$ aristas**, para cierta constante $c_\varepsilon>0$. El conjunto se puede elegir después de ver la coloración final. No se fija una lista de exclusiones para el enunciado.

La masa inicial del potencial azul previo permitía controlar la pérdida por arista con un factor $x^4$. Sustituir la penalización ligera por familias de muchas cliques con una arista común reduce ese factor a $x^2$.

## Potencial azul

Escribir $N=\binom n2$, $a=\binom k2$, $T=\min(A_k,n^{5/2})$, $L=4Ta/N$ y $d=\lceil6\log_2 x\rceil$. Para una lista de cliques k usar
$$
 P=\sum_C w(C)-2\sum_{|C\cap C'|\ge2}w(C\cup C')
       -\frac{2}{L^{d-1}}\sum_e\sum_{(C_1,\ldots,C_d)\in\mathcal F_e}
                                              w(C_1\cup\cdots\cup C_d).
$$
Los pesos w son los de [cascada](cascada.md). La primera penalización es sobre parejas no ordenadas de cliques distintas con al menos dos aristas comunes. En la segunda, $\mathcal F_e$ consiste en las d-tuplas ordenadas de cliques de la lista con $C_i\cap C_j=\{e\}$ como conjuntos de aristas siempre que $i\ne j$. En particular son distintas. El centro e queda determinado por la tupla.

Se puede elegir una lista con $P_0\ge (1-o(1))T$. Seleccionar con probabilidad $T/A_k$ cada clique independientemente, como en [cascada](cascada.md). Las dos primeras sumas dan esperanza $T-o(T)$. Para la tercera, cada unión tiene al inicio peso $2^{d-1}$ veces el producto. Para cada e la suma esperada de pesos de las cliques individuales que contienen e es $Ta/N$ por simetría. La independencia en una tupla de miembros distintos y la cota por la potencia de la suma dan un coste esperado de la última penalización de a lo sumo
$$
             \frac{2}{L^{d-1}}N2^{d-1}(Ta/N)^d=NL\,2^{-d}=o(T).
$$

## Cota por arista

Sea $\mathcal C$ una sublista de cliques que contienen e, con pesos de suma t. Restar las dos penalizaciones sólo sobre los miembros de la sublista. El saldo es a lo sumo L. Basta probarlo si $t\ge L$ y la primera penalización por sí sola es menor que t. Para dos elecciones independientes de la sublista con probabilidades proporcionales a los pesos, la probabilidad de ser iguales es a lo sumo $1/t$, puesto que $0\le w(C)\le1$. La probabilidad de ser distintas pero tener otra arista común es menor que $1/t$, pues la unión pesa al menos el producto. En d elecciones independientes, por tanto, la probabilidad de formar una tupla de $\mathcal F_e$ es al menos
$$
                    1-2\binom d2/t\ge 1/2
$$
para n grande, ya que $L\gg x^2$. Como la unión pesa al menos el producto, la suma de la segunda penalización en esa sublista vale al menos $t^d/L^{d-1}\ge t$. Esto prueba la cota.

Para $P_e$ basta tomar toda la lista que contiene e. Los restantes términos cuyo soporte contiene e son no positivos. La cota $P_e\le L$ vale incluso para una arista ya jugada en azul. Para el total, asignar cada clique a una de sus aristas y aplicar la cota por sublistas. Ningún término negativo se ha cobrado dos veces. Para u,v libres y distintas se sigue usando la primera penalización como en [cascada](cascada.md). Así
$$
                       P_e\le L,\qquad P\le NL,\qquad P_{uv}\le1/4.
$$

## Juego y transversal final

Conservar todo el potencial rojo R de [cascada](cascada.md) y el mismo protocolo de entradas y parejas. Poner $\lambda=16NL$. Entonces $\lambda R_0=o(T)$ por su cota (3). Maximizar $P_u+\lambda R_u$ en cada turno azul grande. Si queda una última jugada azul grande sin roja grande posterior, en el cálculo auxiliar azul se elimina esa arista en lugar de incorporarla como azul, con pérdida de a lo sumo L y sin impedir que todas las cliques certificadas sean reales. En rojo esa jugada de Bob sólo reduce el potencial. Cada reserva cuesta a lo sumo $2L$, la apertura y una última azul sin ciclo cuestan en conjunto a lo sumo $2L+\lambda R_0$ y cada ciclo cuesta a lo sumo $1/4$. Como $\lambda n^{-2}>2L$ para n grande, las B asignaciones quedan pagadas por $\lambda n^{-2} R_{\rm todas}$ usando $B\le R_{\rm todas}$. Por tanto se mantiene tras cada ciclo y durante sus trámites
$$
             P-\lambda R_{\rm malas}\ge (1-o(1))T-n^2/16
                                          \ge c'_\varepsilon T.
$$
Aquí $c'_\varepsilon$ es positivo y puede tomarse, para n grande, igual a la mitad de $1-1/(1+16\varepsilon)$. El límite superior de P impide cualquier descripción mala. Se aplica la misma inducción de [cascada](cascada.md) y se cumple la defensa roja.

Sea S un conjunto de aristas que toca todas las cliques azules k al final. En el cálculo final eliminar sucesivamente las aristas azules de S que seguían admitidas. Cada eliminación pierde a lo sumo L porque la cota por arista sigue siendo válida al anular todos los pesos que contienen alguna de las aristas eliminadas. Al acabar no queda ningún peso positivo de una clique. El potencial es entonces a lo sumo cero, así que
$$
               |S|\ge c'_\varepsilon T/L=c'_\varepsilon N/(4a).
$$
La elección de S fue arbitraria y $a\asymp x^2$, lo que da la conclusión. ∎
