# Pocas proyecciones uniformes ya obstruyen la cobertura

30 de diciembre UTC. [Antecedentes](frontera.md). Sea K fijo y $0<\theta<1$ fijo en el rango donde [uniforme](uniforme.md) o [retardo](retardo.md) aseguran supervivencia positiva al cortar en $y=N^\theta$ con coste K. Esto incluye $\theta=1/2$. El propósito es sustituir la independencia total de las clases por información de bajo orden sobre los primos que superan y.

## 1. Afirmación

Hay constantes $0<\sigma<\theta$, $c>0$ y $a>0$ para las que basta que las clases en **cada** colección de hasta $\lfloor N^\sigma\rfloor$ primos de $(y,N]$ sean uniformes independientes para que, salvo probabilidad a lo sumo
$$
                           \exp(-c N^\sigma),
$$
queden al menos $aN$ posiciones sin cubrir, simultáneamente para toda elección adversaria de los primos hasta y con coste K y sus clases. Se asigna una clase a cada primo mayor que y, sin coste ni restricción para retirarlas. Se puede además cambiar después las clases de coste a lo sumo $a/4$ entre esos primos y conservar $aN/2$ posiciones libres. Las constantes pueden depender de K y de $\theta$.

## 2. Una prueba sobre k posiciones

Fijar T de tamaño al menos $zN$ con z positivo fijo. Sea Z la cantidad de puntos de T que evitan las clases de los primos en $(y,N]$. Para la ley completamente independiente, con probabilidad $1-O(\exp(-c_1 y\log N))$,
$$
                            Z\ge (\theta/4)|T|.
$$
En efecto la esperanza relativa tiende a $\theta$ por Mertens y el cambio al variar un símbolo es a lo sumo $4N/p$. Sumar los cuadrados da $O(N^2/(y\log N))$ y se aplica [Davis, argumento de diferencias acotadas](https://itsdavis.com/solved-conjectures/docs/research-results/erdos-ruzsa-prime-covers/random-residues/).

Tomar k posiciones fijas, permitiendo repeticiones. Para toda ley de orden de independencia $d\ge Ck$ con C suficientemente grande en función de $\theta$, la probabilidad de que estén todas cubiertas difiere de la del modelo completamente independiente en a lo sumo $e^{-k}$ para N grande. En efecto, para cualquier sublista considerar el suceso de no recibir ningún acierto. Un primo p tiene probabilidad $w_p\le k/p$ de tocar la sublista y estos sucesos son independientes hasta orden d. Las dos sumas de Bonferroni consecutivas de órdenes $d-1,d$ acotan ambas probabilidades, con diferencia a lo sumo
$$
     \frac{(\sum_{p>y}w_p)^d}{d!}\le
              \left(\frac{e k (1+\log(1/\theta))}d\right)^d .
$$
Las sumas se restringen a primos hasta N. Aplicar ahora inclusión y exclusión en las posiciones que quedan libres. Se paga a lo sumo un factor $2^k$, absorbible por la elección de C.

Promediar las posiciones tomándolas independientes y uniformes en T, al margen de la ley de asignación. La probabilidad calculada en la nueva ley es
$$
 \mathbb E(1-Z/|T|)^k\le e^{-k}+ e^{-k\theta/4}
                                 + O(\exp(-c_1 y\log N)).
$$
Con $d=\lfloor N^\sigma\rfloor$, $k=\lfloor d/C\rfloor$, se obtiene por Markov que $Z\le(\theta/16)|T|$ tiene probabilidad $\le\exp(-c_2 N^\sigma)$, usando $1-\theta/16\ge e^{-\theta/8}$.

## 3. El adversario posterior y las traslaciones

Sea z positivo tal que siempre sobreviven al menos $zN$ posiciones hasta y a coste K. Elegir primero $0<\sigma'<\theta$ con $\log(\theta/\sigma')<z\theta/64$, y después cualquier $\sigma\in(\sigma',\theta)$. El número de conjuntos T que pueden quedar a coste K con clases hasta $N^{\sigma'}$ es a lo sumo
$$
                 \prod_{p\le N^{\sigma'}}(p+1)
                           =\exp(O(N^{\sigma'})).
$$
Todos tienen la talla requerida, así que se puede unir el control de §2 para todos ellos. La franja omitida $(N^{\sigma'},y]$ cubre a lo sumo $(\log(\theta/\sigma')+o(1))N$ posiciones por Mertens y el conteo con un error por primo. Así vale la afirmación con $a=z\theta/32$. Los cambios posteriores cuestan a lo sumo $2N$ por su coste recíproco.

Por ejemplo, fijar una asignación arbitraria $b_p$ de clases para los primos mayores que y y trasladarlas todas a $b_p+h$ módulo p. En **cualquier** intervalo de H valores de h con
$$
                  H\ge N^{3\lfloor N^\sigma\rfloor}
$$
la fracción de h que infringe la conclusión es $\le\exp(-c' N^\sigma)$ para cierta $c'>0$. En efecto para la ley uniforme de h en ese intervalo cada vector de hasta d símbolos tiene distancia de variación total $\le N^d/H$ a la ley producto, por el teorema chino y el error de uno en cada residuo del módulo producto. En §2 las dos sumas de Bonferroni tienen cada una a lo sumo $(d+1)N^d$ términos, luego se paga como mucho $2^k(d+1)N^{2d}/H$ adicional, menor que $e^{-k}$. El resto de la prueba no cambia. El intervalo de traslaciones puede ser mucho más corto que el período completo. Esta cota relativa no alcanza a descartar una sola traslación elegida excepcionalmente.
