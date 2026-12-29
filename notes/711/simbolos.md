# Una obstrucción infinita si sólo se miran índices geométricos

29 de diciembre de 2026 UTC. Ejemplo parcial para [Erdős 711](fuentes.md), con [dictamen de IA](../review-711-12.md) sin objeción invalidante. Sin revisión humana ni formalización. Muestra el alcance de la desigualdad de [oscilaciones](oscilacion.md). El modelo con índices geométricos omite las demás capas, imprescindibles para la pregunta de Erdős.

## Enunciado

Para enteros T arbitrariamente grandes hay n, un conjunto de M primos $n/2<q\le n$ e inicios $0\le b_q<q$ tales que
$$
    \left|\{b_q+i_j q : q\text{ de la familia},\ 0\le j<T\}\right|< M,
                  \qquad i_j=8\cdot 4^j.                                 \tag{1}
$$
Se cumple $\log n=\Theta(T^2)$. Los inicios satisfacen (1) de la nota de [oscilación](oscilacion.md#resultado) con $B=2$, $C=1$ y $h=1$ en un intervalo de N enteros con $n=6N$. Por tanto el orden de la raíz del logaritmo en la limitación del número de índices separados de esa nota no se puede mejorar si sólo se mira dicha lista. Se tiene $\log i_{T-1}=\Theta(\sqrt{\log n})$.

## Símbolos y posiciones

Poner $J=8\cdot 4^{T-1}$ y $P=4J$, potencia de dos. Cada símbolo especifica dos cifras en base P, una del parámetro u y otra del inicio b, según la tabla.

| Símbolo | Cifra de u | Cifra de b |
|---|---|---|
| Neutro | $P/2-1$ | $J$ |
| j, para $0\le j<T$ | $P/2-1+J/i_j$ | 0 |

Los $J/i_j$ son enteros positivos distintos a lo sumo $J/8$. Para una palabra de longitud $5T$ leer en paralelo los dos enteros $u,b$ con esas cifras. Son menores que $N=P^{5T}$. Tomar todas las palabras en que cada j aparece cuatro veces y el neutro T veces. Denotar su cantidad por $M_0$. Sus parámetros u son distintos y b es una función de u.

La regla respeta prefijos binarios de cualquier longitud. En un grupo de $\log_2 P$ bits, el bit superior del parámetro distingue el neutro de todos los demás símbolos y decide la cifra completa del inicio. Los grupos de bits ya leídos determinan sus propias cifras del inicio. Así, en cada bloque de la partición binaria usual de $[0,N)$, la oscilación de b no supera la longitud del bloque.

Para cada j, en la combinación $b+i_j u$ el neutro y el símbolo j dan exactamente la misma contribución en cualquier posición. Al fijar las posiciones de todos los demás símbolos quedan $T+4$ posiciones de los dos indistinguibles, con $\binom{T+4}{4}$ maneras de asignarlas. No se necesita independencia de acarreos, pues la identidad de las contribuciones es entera. Por ello
$$
             |\{b+i_j u\}|\le M_0/\binom{T+4}{4} .                      \tag{2}
$$

## Paso a primos

Usamos la idea de traslación común de [Davis](https://itsdavis.com/solved-conjectures/results/erdos-711-distinct-multiples/transfer/). Elegir s uniformemente entre $3N+1$ y $5N$, ambos inclusive, y poner $q=s+u$. Para cualquier u fijo el intervalo de posibles q contiene todos los enteros de $[4N,5N]$. Por el teorema de los números primos la probabilidad de primalidad es al menos una constante por $1/\log N$. Por promedio existe un s que da al menos $M\gg M_0/\log N$ pasos primos. Conservar sólo ellos con los inicios originales. Todos cumplen $3N<q<6N$ y $b<N<q$. Trasladar cada capa en $i_j s$ y restringir los pasos no aumenta la cota de (2). Por tanto la unión en (1) tiene tamaño relativo a M de orden a lo sumo
$$
                        \frac{T\log N}{\binom{T+4}{4}}=O(1/T),
$$
porque $\log N=5T\log(4J)=\Theta(T^2)$. Esto prueba (1) para T suficientemente grande. ∎

Como los pasos son primos distintos, las posiciones de inicio se pueden imponer simultáneamente mediante una traslación del intervalo por el teorema chino de los restos. En cambio la escasez en (1) se refiere sólo a las apariciones numeradas $i_j$. Para exigirla en toda una ventana habría que incluir las demás apariciones de cada primo.

## Por qué el procedimiento no cubre todos los índices

De hecho, en esta construcción el índice $i=1$ ya da $M_0$ valores distintos antes de recortar a primos. Las contribuciones por cifra son $P/2-1+J$ para el neutro y $P/2-1+J/i_j$ para los demás. Son distintas y todas quedan entre cero y $P-1$, sin acarreos. Por ello tras la traslación y el recorte la capa 1 sola tiene tamaño M y no hay fallo de Hall para estos pasos en una ventana que la contenga entera. También la recodificación ingenua con un símbolo diferente para cada índice de 1 a L obligaría a tomar J múltiplo de todos ellos. Su logaritmo sería al menos la suma de los logaritmos de los primos hasta L, asintótica a L. No puede producirse así una longitud polinómica en el tamaño de los pasos.
