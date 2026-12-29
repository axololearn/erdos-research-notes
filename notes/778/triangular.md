# Prueba de la respuesta que cierra un triángulo

29 de diciembre de 2026 UTC. Para [Erdős 778(iii)](https://erdosproblemaday.com/problem/778) se estudia la jugada exigida en [retrospectiva](retrospectiva.md). Usar las funciones V y W de [intervalos](intervalos.md), con turno inicial rojo y azul respectivamente y pago $F(x)=\max x+\min x$. Los vértices aislados permanecen en el pago.

## Una equivalencia

Sea D un triángulo de $K_m$, $m\ge3$, con vértices u,v,z. Poner $G=K_m-D$. Son equivalentes estas dos condiciones.

1. En el completo, tras las jugadas roja zu, azul uv, roja vz, el rojo puede asegurar victoria estricta.
2. Para todo vector real y con $\max y-\min y\le2$ tal que se alcance tanto un máximo como un mínimo en los tres vértices distinguidos, se cumple
$$
                         V_G(y)=W_G(y)=F(y).
$$

En efecto, después del triángulo la puntuación es $2\delta_z$ y sigue azul. Las puntuaciones finales tienen la paridad común $m-1$, luego la primera condición dice $W_G(2\delta_z)\ge2$. Por simetría vale para cualquier vértice distinguido, y por oposición de colores $V_G(-2\delta_u)\le-2$ para todo u distinguido.

Escribir $a=\min y$, $b=\max y$ y elegir z,u distinguidos que alcancen b,a respectivamente. Al sumar a a todas las coordenadas en la primera desigualdad y disminuir después la coordenada z en $2-b+a$, se obtiene
$$
                 W_G(y)\ge W_G(a\mathbf1+(b-a)\delta_z)
                       \ge2+2a-(2-b+a)=a+b .
$$
Se usó la monotonía y que reducir una sola coordenada en t reduce el pago a lo sumo en t. La oposición de colores aplicada a $-y$ da $V_G(y)\le a+b$. Como $W_G\le V_G$ se obtiene la igualdad. Recíprocamente, tomar $y=2\delta_z$ en la segunda condición basta. Esta equivalencia es local. Si además el rojo tiene estrategia ganadora en el completo, la primera condición le permite elegir esa respuesta ante cualquier primera azul adyacente a la apertura.

## Una condición en dos vértices destacados de un tablero menor

Para $m\ge4$ jugar en $K_{m-2}-uv$ con turno inicial rojo. Sea x la puntuación de las aristas de ese tablero al terminar, sin incluir ninguna bonificación. Dar a rojo el pago
$$
       \max_{\sigma\in\{-1,1\}} F\big(x+\sigma(\delta_u-\delta_v)\big).
$$
Si en el juego original es ganadora la respuesta triangular, el valor de este juego menor también es positivo.

En efecto, en caso contrario azul, al recibir el triángulo, juega $zs$ con s nuevo. La suma de las puntuaciones en z y s es ahora cero. Emparejar $zi$ con $si$ para cada i fuera del cuarteto y $su$ con $sv$. En las demás aristas seguir la defensa del juego menor. Como en [la reducción con una ficha](ficha.md), una pareja que llegue a tener dos azules sólo disminuye puntuaciones. Las parejas ordinarias preservan o reducen la suma en z y s. La pareja especial también y, fuera de esos dos vértices, su efecto es uno de los dos ajustes permitidos o es menor coordenada a coordenada. El máximo de la pareja z,s se compensa con el compañero, y el máximo de los restantes se compensa con el mínimo de los restantes. La defensa impide la victoria estricta, como se quería.

No se ha probado que el valor del juego reducido sea no positivo en general. Es crucial que el signo pueda elegirse al final. Una defensa para cada signo conocido de antemano puede depender de ese signo.
