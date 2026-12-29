# Valores del juego de grados al retirar aristas

29 de diciembre de 2026 UTC. Condiciones necesarias para una victoria de Alice en la parte (iii) de [Erdős 778](https://erdosproblemaday.com/problem/778). No deciden por sí solas el juego.

## Dos valores

Sea G un grafo simple de aristas pendientes sobre un conjunto fijo de al menos dos vértices y s un vector de puntuaciones iniciales reales. Cada jugador toma una arista por turno hasta agotarlas. Rojo suma uno en sus dos extremos y azul resta uno en los suyos. Escribimos también e para el vector de incidencias de la arista e. Si x es el vector final se paga a rojo
$$
 F(x)=\max_i x_i+\min_i x_i.
$$
En el grafo completo con puntuaciones iniciales nulas este valor es el doble de la diferencia entre los grados máximos rojo y azul. Sean V y W los valores óptimos del pago cuando empieza rojo y cuando empieza azul, respectivamente. Se conserva el conjunto de vértices al retirar aristas y los aislados cuentan para el pago.

Se tiene $W_G(s)=-V_G(-s)$. Ambos valores son no decrecientes en cada coordenada, aumentan en $2c$ al sumar c a todas ellas y varían a lo sumo en $|t|$ al sumar t a una sola coordenada. Esta última afirmación vale para F porque al variar una sola coordenada el máximo y el mínimo tienen pendientes cero o uno, con los intervalos de pendiente uno disjuntos salvo, posiblemente, en un extremo. Todas las propiedades pasan al mínimo y al máximo de las alternativas.

Para toda arista disponible e,
$$
 W_G(s)\le W_{G-e}(s+e)\le V_G(s),\qquad
 W_G(s)\le V_{G-e}(s-e)\le V_G(s).                           \tag{1}
$$
Las desigualdades interiores a la definición de cada óptimo son inmediatas. Para la primera de la izquierda, rojo juega e y simula que le toca a azul en G sin aristas tomadas y que él mismo juega segundo. Toda jugada azul real está libre en la simulación. Si la respuesta roja de la simulación ya era suya, rojo toma otra arista libre. Se conserva una arista roja adicional respecto a la partida simulada. Si se agota el tablero, en la simulación queda una sola arista, que se adjudica al jugador a quien toque. El pago real es al menos el simulado. La desigualdad simétrica se obtiene intercambiando colores.

En particular $W\le V$, y si $W=V$ cualquier primera arista de cualquiera de los dos colores da el mismo valor con juego óptimo posterior.

## Separación de los valores

Siempre se cumple
$$
                           V_G(s)-W_G(s)\le4.                   \tag{2}
$$
En efecto, sean e una primera jugada óptima roja y f una primera jugada óptima azul. Si son distintas, en $G-e-f$ con puntuaciones $s+e-f$ el nuevo V es al menos el antiguo V, pues azul podía responder f a rojo. El nuevo W es a lo sumo el antiguo W por la razón simétrica. Continuar hasta que no queden aristas o se elija la misma primera jugada e para ambos. En el primer caso el intervalo final tiene ancho cero. En el segundo
$$
 V_G(s)=W_{G-e}(s+e),\qquad W_G(s)=V_{G-e}(s-e).
$$
La cota resulta de $W\le V$ en el grafo menor y la variación a lo sumo cuatro al pasar de $s-e$ a $s+e$.

Así, si Alice gana estrictamente en $K_n$, entonces $V=2$ y $W=-2$ por simetría, paridad y (2). Elegir en esta posición dos primeras jugadas óptimas distintas, una de cada color, deja otra posición con los mismos dos valores. Esto se puede repetir mientras haya primeras jugadas óptimas distintas.

## Rigidez al retirar una arista común

Supongamos $V_G(s)=2$, $W_G(s)=-2$ y que $e=uv$ es una primera arista óptima para ambos colores. Poner $H=G-e$. Entonces
$$
  V_H(s+t)=W_H(s+t)=t_u+t_v
  \quad\text{si}\quad
  |t_i-t_u|, |t_i-t_v|\le1\quad(i\notin\{u,v\}).               \tag{3}
$$
En efecto, $W_H(s+e)=2$ y $V_H(s-e)=-2$. Restar uno a todas las coordenadas en la primera igualdad da $W_H(s+e-\mathbf1)=0$. Sumar uno a todas en la segunda da $V_H(s-e+\mathbf1)=0$. Por monotonía y $W\le V$ se obtiene (3) cuando ambas coordenadas distinguidas valen cero. Para el caso general, restar primero $\min(t_u,t_v)$ a todas las coordenadas. Las no distinguidas quedan a lo sumo en uno y la mayor distinguida vale $|t_u-t_v|$. Por la variación en una sola coordenada se obtiene la cota superior para V. Restar en cambio $\max(t_u,t_v)$ deja las no distinguidas en al menos menos uno y da la cota inferior para W.

En un grafo completo inicialmente vacío todas las primeras jugadas son equivalentes. Por tanto, si Alice gana, (3) se aplica a cualquier arista.

## Consecuencias necesarias en el mismo orden

En adelante suponer que Alice gana en $K_n$. Escribir $G_D=K_n-D$ para un conjunto D de aristas y omitir el subíndice en V y W al quedar claro el grafo.

1. Para **cualquier emparejamiento no vacío M**, en $G_M$ se tiene
$$
 V(t)=W(t)=0
 \quad\text{si }t_i=0\text{ en los vértices cubiertos y }|t_i|\le1\text{ en los demás}.
$$
El caso de una arista es (3). Para añadir una arista f disjunta de las anteriores, aplicar la hipótesis a $t-f$ y a $t+f$ antes de retirarla. En ambos casos (1) es una cadena de igualdades. Abrir con f roja en el primer caso y azul en el segundo da los dos valores exigidos.

2. Para D formado por las dos aristas $uv,vw$, asignar la puntuación $a$ a los extremos $u,w$ y $b$ a todos los demás. Si $|a-b|\le1$, en $G_D$ se tiene
$$
                        V=a+b+1,\qquad W=a+b-1.                \tag{4}
$$
En $G_{\{uv\}}$ variar la puntuación de los dos extremos de $vw$ en una unidad, ambas hacia arriba o ambas hacia abajo. En ambos casos se cumple (3) para uv. Restituir las puntuaciones pedidas abriendo con $vw$ azul o roja, respectivamente. Por (1) esas aperturas son óptimas y dan (4).

3. Si D es un triángulo y z uno cualquiera de sus vértices, para $\delta_z$ el vector unitario de z se cumple
$$
                         V_{G_D}(2\delta_z)\ge2.                \tag{5}
$$
Escribir u,v para los otros dos vértices. En el grafo sin zu poner a cero las puntuaciones de z,u y a menos uno todas las demás. El valor es cero para ambos jugadores por (3). Rojo abre con zv, permitido por (1), y considerar la respuesta azul uv. El pago óptimo a partir de esa respuesta es al menos cero. Las puntuaciones resultantes son $2\delta_z-\mathbf1$, lo que da (5).

Las tres condiciones exigen valores concretos o desigualdades en grafos incompletos, incluso para ajustes de puntuación que no provendrían de una partida sobre el completo. La primera no basta por sí sola en el caso de emparejamiento perfecto, pues intercambiar los extremos de todas sus aristas ya empareja las restantes sin puntos fijos y permite empatar como segundo jugador. Para refutar una victoria de Alice bastaría, por ejemplo, demostrar que Bob puede mantener el pago por debajo de dos en la posición de (5).
