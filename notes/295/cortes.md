# Un solo corte para todas las representaciones mínimas de un mismo inicio

29 de diciembre de 2026. Candidata para el [295](frontera.md), primer cambio de estrategia. El presupuesto de modificaciones y la comparación racional de sumas truncadas están motivados por [Branch](https://erdosproblemaday.com/submission/6pv6gh), [Chen](https://github.com/chenyaso12/erdos-295-exceptional-sets) y [Davis y Codex](https://itsdavis.com/solved-conjectures/results/erdos-295-unit-fraction-length/). Se pregunta por la **unión** de las escalas de todas las listas más cortas para un mismo N. El número de listas no entra en la constante. No se ha revalidado el texto íntegro de todos los antecedentes.

## 1. Enunciado

Sea N grande, $b$ el primer entero para el que $H_b-H_{N-1}\ge1$, $h=b-N+1$, $k=k(N)$ y $d=k-h$. Sean
$$
D=d+1,\quad L_0=100\sqrt{ND}\log(2N),\quad L_j=8^j L_0.
$$
Suponer $0\le d\le\log N$. Una lista es un conjunto de k enteros distintos al menos N con suma de recíprocos uno. Hay una lista por definición. Entre los intervalos
$$
                  [\exp(L_j),\exp(8L_j)),\qquad j=0,1,\dots,
$$
**a lo sumo $12D+2$ contienen algún denominador de alguna lista**. De hecho, fuera de a lo sumo $12D+2$ índices, el número y la suma de recíprocos de los denominadores menores que $\exp(L_j)$ son comunes a todas las listas y la banda está vacía en todas.

Como consecuencia, si $d=o(\log N)$ y $1/2<\alpha<\beta<1$, existen cortes con $N^\alpha<L_j<N^\beta/8$ simultáneos para todas las listas y con cola no vacía. Se puede incluso elegir una sucesión de bandas consecutivas así, de longitud que tiende a infinito. Para tal corte el conjunto de listas se descompone como producto cartesiano de los prefijos y las colas admisibles. En particular, hasta el factor D todas las listas tienen el mismo primer denominador de la cola. Esta conclusión no demuestra que d tienda a infinito.

## 2. Tamaño inicial

Fijar una lista S. Llamemos I al intervalo entero $[N,b]$. Por el primer cruce y la diferencia de cardinalidades,
$$
\sum_{t\in I\setminus S}(b/t-1)
 +\sum_{t\in S\setminus I}(1-b/t)
 =d+b(H_b-H_{N-1}-1)<D.                                          \tag{1}
$$
Si faltan m términos de I, el primer sumando es al menos $m(m-1)/(2b)$. Se tiene $b<3N$ para N grande, por comparación integral, y $m\le1+\sqrt{6ND}$. Se añadieron $m+d$ denominadores. Entre los mayores que $2b$ hay menos de $2D$, y al menos $\exp(L_0)$ hay a lo sumo D, pues $(D+1)(1-b\exp(-L_0))>D$. Esta última afirmación usa $D\le1+\log N$.

El logaritmo del producto de los denominadores en la diferencia simétrica entre I y la parte de S de denominadores inferiores a $\exp(L_0)$ podría exceder $L_0$ si varios tienen logaritmos cercanos a $L_0$. Para evitarlo **no** se absorben esos términos en la cota de las modificaciones pequeñas. El producto de los omitidos y los añadidos menores o iguales a $2b$ tiene logaritmo a lo sumo $(2m+d)\log(2b)<L_0$. Definir $a_0(S)$ como uno más la suma de los logaritmos de los demás añadidos menores que $\exp(L_0)$ dividida por $L_0$. Se tiene $a_0(S)\le1+2D$.

Para $j\ge0$, sea $w_j(S)$ el número de términos en la banda j y
$$
                 a_{j+1}(S)=a_j(S)/8+w_j(S).
$$
Así el prefijo inferior a $\exp(L_j)$, una vez restada la suma sobre I, es racional con denominador a lo sumo $\exp(a_j(S)L_j)$. Los términos de la banda j aportan como máximo $w_j(S)L_{j+1}$ al logaritmo que se arrastra.

## 3. Comparación y empalme

Una banda es buena para S si $a_j(S)\le2$ y $w_j(S)=0$. Si es buena para dos listas, sus sumas prefijas son iguales. En caso contrario, al restar la misma suma sobre I, la diferencia es al menos $\exp(-4L_j)$ en valor absoluto. Pero es la diferencia entre las sumas de las colas, ambas entre cero y $k\exp(-8L_j)$, menor que esa separación. Si sus números de términos en el prefijo fueran distintos, empalmar el más corto con la cola de la otra lista daría una representación con menos de k términos. La separación de tamaños evita toda colisión. Por tanto también los números de términos son iguales.

Fijar una lista de referencia R. Para cada S marcar las bandas malas para al menos una de R y S. Son finitas, ya que después del último término los a se dividen por ocho. Para cada intervalo maximal de marcas $[l,t]$ vale
$$
 t-l+1\le a_l(R)+a_l(S)+2\sum_{j=l}^{t}\left(w_j(R)+w_j(S)\right).       \tag{2}
$$
En efecto, $a_j+2w_j-a_{j+1}=7a_j/8+w_j$ es no negativo y al menos uno en cada banda mala de la lista. Sumar las dos cuentas y telescopar.

Si $l>0$, la banda $l-1$ fue buena para ambas listas. Se tiene $a_l(R)+a_l(S)\le1/2$. Las bandas $l-1$ y $t+1$ dan, por empalme, igualdad de los números de denominadores de R y S en $[l,t]$. Por integralidad, (2) implica
$$
             t-l+1\le4\sum_{j=l}^t w_j(R).                             \tag{3}
$$
Si $l=0$, para cada lista $a_0+2\sum_j w_j\le 1+4D$. La cota burda para $a_0$ daría $8D+2$ en (2), insuficiente para la constante del enunciado. Se usa en cambio (1). Si hay v añadidos mayores que $2b$ antes de $\exp(L_0)$ y w a partir de ese punto,
$$
            v/2+w(1-b\exp(-L_0))<D.
$$
Como $v+2w$ es entero y $2wb\exp(-L_0)<1$, se obtiene $v+2w\le2D$. Así $a_0+2\sum w_j\le1+2D$ y la unión de todos los intervalos iniciales tiene a lo sumo $4D+2$ índices.

## 4. Sumar sin pagar por el número de listas

Para los intervalos con $l>0$ aplicar (3). Todos caen a distancia a lo sumo $4D$ de alguna banda ocupada por R. La unión es finita, aun sin usar finitud del conjunto de listas. Escoger una subfamilia mínima por inclusión que cubra la unión. Ningún entero pertenece a tres intervalos elegidos. De lo contrario, entre tres que pasan por ese entero, los de extremo izquierdo mínimo y derecho máximo cubren al tercero, o uno contiene a los otros dos. Así (3) da a lo sumo $8\sum_j w_j(R)\le8D$ índices. Con los iniciales esto demuestra el teorema.

## 5. Por qué queda una cola

Por el teorema de los números primos, los primos en $(b/2,b]$ tienen suma de logaritmos $(1/2+o(1))b$. Para N grande están en I. Los omitidos cuestan a lo sumo $m\log b=o(b)$. Cada primo restante debe dividir otro denominador de S, pues de lo contrario al multiplicar por el mínimo común múltiplo habría un único sumando no divisible por ese primo. En I no hay otro múltiplo suyo. El producto de los $m+d$ añadidos hasta $2b$ tiene logaritmo $o(b)$. Si la cola a partir de $\exp(L_j)$ fuese vacía con $L_j<N^\beta$, los menos de $2D$ añadidos mayores que $2b$ sólo contribuirían $2D N^\beta=o(b)$. Contradicción.

El intervalo de índices de §1 tiene longitud $(\beta-\alpha)\log N/\log8+O(1)$ y se retiran $o(\log N)$ marcas. El tramo restante más largo tiende a infinito. Para un corte bueno común, si la cola tiene suma r y mínimo q, se cumple $1/r\le q\le D/r$ en cada lista. El empalme de cualquier prefijo con cualquier cola da de nuevo una lista de k términos, lo que demuestra la afirmación de producto.

## 6. Complemento sobre las comprobaciones

La [lectura adversarial](../review-295-cortes.md) se refiere a la cota de $12D+2$. Allí se propone además $9D$ ajustando el pago de cada marca. La [verificación formal parcial](lean.md) conserva la versión de $12D+2$. El [programa de prueba](../../experiments/295/cortes.py) contrasta ambas reglas de pago sobre perfiles pequeños y enumera empalmes de representaciones mínimas mediante fracciones exactas. No prueba la conclusión asintótica.
