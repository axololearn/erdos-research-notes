# Revisión de los valores al suprimir radios

29 de diciembre de 2026 UTC. Lectura adversarial por IA de [radios](778/radios.md), incluyendo la hipótesis condicional de que el primer jugador gana en el completo. Sin objeción invalidante. Se puede reforzar la cota de las cliques por el argumento binomial de Ramsey.

## Turnos y pagos

* El robo de estrategia usa dos invariantes. Cada azul real ya se copió en la simulación y las rojas simuladas forman parte de las reales. Después de abrir rojo y antes del final real, cada jugada azul real es posible en el tablero simulado y una respuesta simulada ausente como opción real ya es roja en el tablero real. Se juega entonces cualquier otra opción real. Al final sólo pueden quedar en la simulación aristas libres que sean rojas en el tablero real. Aunque en la simulación se les dé el otro color, el pago real no empeora. Si se termina tras una azul se continúa la simulación a partir del turno rojo. Si se adelantan varias aristas sin cambiar el turno inicial, valen los mismos invariantes hasta el final. La propiedad conjunta de los dos objetivos también es monótona.
* En el tablero completo la transitividad en aristas permite prescribir la apertura bajo la hipótesis de victoria inicial. Tras adelantar los otros radios, $W_d(d,0)\ge1$. Para trasladar esa misma estrategia a $K_n-D$ se mantiene exactamente el tablero de aristas libres y cambia el pago terminal como máximo en una unidad, porque retirar v de una clique usa todo el daño posible. Así $W_d(0,0)\ge0$. La identidad $V_d(0,0)=-W_d(0,0)$ y el robo $V\ge W$ fuerzan ambos ceros. La cota del cambio terminal en la dirección inversa y la simetría completan (1). El argumento mantiene incluso la posibilidad de una apertura prescrita en el tablero suprimido al usar la garantía conjunta del segundo jugador.
* Cuando ambos jugadores simulan que les pertenecen radios de un mismo conjunto, las decisiones legales se refieren sólo al tablero libre común. Si los máximos reales son R y B, el éxito de cada simulación exige $R+1>B$ y $B+1>R$. Así hay empate real y ambas simulaciones incrementan su máximo exactamente en uno. La clique mejorada necesita v y algún radio nuevo. Si hay un solo radio, la coincidencia fuera de su extremo requeriría la misma arista libre de ambos colores. La segunda propiedad de cliques distinguidas es inmediata por maximalidad.

## Recurrencia y tamaño

Al abrir rojo con un radio libre desde la posición de valor $V_d(b_d-1,0)=0$ no puede entregar una posición de valor uno a rojo con turno azul. Esto da $a_{d+1}\ge b_d+1$. La otra desigualdad sobre a corresponde al adelanto de una arista roja manteniendo el turno azul. Desde $W_d(a_d,0)=1$ cualquier apertura azul deja valor uno para rojo por la cota superior y la garantía previa. En particular sirve el radio adicional y retirarlo sólo favorece a rojo, de donde $b_{d+1}\le a_d$. Se confirma $a_2=2$, $b_2=1$ y el caso mixto se obtiene tras la apertura y respuesta prescritas en el tablero completo.

Para el extremo $d=n-1$, v queda aislado y el juego de las aristas restantes es exactamente el del completo menor. La garantía de empate en ese tablero proviene de (1), sin postular un nuevo caso de victoria estricta. La máxima que puede aumentar al recibir los radios es una máxima contenida entre sus extremos. En general, las dos máximas en el conjunto prescrito comparten a lo sumo un punto pues no comparten una arista. El argumento recursivo del texto para el completo restante es correcto incluso con un último vértice asignado arbitrariamente.

## Refuerzo opcional

Poner $k_0=\min\{k:\binom{2k}k>n-1\}$. En cualquier empate el tamaño común k es al menos $k_0$. En efecto, para forzar una clique roja de s vértices o una azul de t basta $\binom{s+t-2}{s-1}$ vértices, por inducción desde $s=1$ o $t=1$. Elegido un vértice, una de las dos clases de vecinos alcanza el límite previo para $(s-1,t)$ o $(s,t-1)$ por la identidad de Pascal. Aplicando esto con $s=t=k+1$ al completo de $n-1$ vértices resulta $n-1<\binom{2k}k$. De ahí
$$
         b_{n-1}\ge k_0,\qquad a_d\ge2k_0-1-(n-1-d).
$$
Por ejemplo, $\binom{2k}k\le4^k/\sqrt{k+1}$ por inducción en k, usando el cociente $4(1-1/(2k))$ al pasar de $k-1$ a k. Esto aporta un término adicional de orden $\log\log n$ en la cota para $2k_0$. No determina los valores restantes ni contradice la posibilidad de victoria supuesta.
