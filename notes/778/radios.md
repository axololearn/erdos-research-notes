# Valores al suprimir radios en el juego de cliques

29 de diciembre de 2026 UTC. Condiciones necesarias para una victoria estricta del primer jugador en la parte (i) de [Erdős 778](https://erdosproblemaday.com/problem/778).

## Hipótesis y notación

En $K_n$, $n\ge3$, cada jugador toma una arista libre por turno hasta agotar el tablero. Rojo maximiza el pago $\omega_R-\omega_B$, donde $\omega$ es el tamaño de una clique máxima del color indicado. Azul minimiza. Fijar un vértice v y d de sus radios, $1\le d\le n-1$, que forman D. En D hay i aristas ya rojas, j ya azules y las restantes están ausentes, sin color y fuera del juego. Todas las aristas de $K_n-D$ quedan disponibles. Sean $V_d(i,j),W_d(i,j)$ los valores cuando empieza rojo y cuando empieza azul, respectivamente. Por simetría sólo importan d, i y j.

En toda la nota se supone que **Alice gana estrictamente en el completo de orden n**. No se deduce una victoria de Alice en ningún orden.

## Robo de estrategia

Los valores son no decrecientes si un conjunto de aristas ausentes recibe color rojo, y no crecientes si recibe color azul. También se tiene $V_d(i,j)\ge W_d(i,j)$ y $V_d(i,j)=-W_d(j,i)$.

Para la primera comparación del turno, rojo abre con cualquier arista y simula su estrategia de segundo. Toda jugada azul real puede copiarse en la simulación, y si la respuesta roja simulada ya estaba tomada por rojo, éste toma otra arista libre. Al acabar en la partida real, todas las aristas aún libres en la simulada ya son de rojo en la real. Se completa la simulación de modo legal siguiendo la estrategia y el resultado real es al menos tan bueno para rojo. Este razonamiento vale igualmente si al principio de su simulación como segundo se le han concedido varias aristas inicialmente libres, todas rojas, y se mantiene el turno inicial azul. La misma concesión funciona con rojo inicial, sin cambiar el turno. Los enunciados simétricos valen para azul. Se puede utilizar el mismo argumento para un objetivo terminal monótono a favor del color que roba.

## Un empate con dos cliques distinguidas

Para toda d,
$$
 V_d(0,0)=W_d(0,0)=0,\qquad V_d(d,0)=W_d(d,0)=1,\qquad
 V_d(0,d)=W_d(0,d)=-1.                                      \tag{1}
$$

En efecto, por simetría Alice puede abrir con cualquier arista de D. Concederle de antemano las demás, manteniendo el turno azul, conserva la victoria estricta. Así $W_d(d,0)\ge1$. Suprimir las d aristas sólo puede costar una unidad a rojo, pues todas pasan por v. Por ello $W_d(0,0)\ge0$. La simetría y el robo fuerzan el empate. A la inversa, dar a rojo todo D en el tablero suprimido sólo puede aumentar su máximo en uno. Esto prueba (1) y acota todos los valores entre $-1$ y 1.

Más precisamente, en $K_n-D$ cualquiera de los jugadores como segundo puede asegurar simultáneamente al menos empate y ventaja estricta si se le restituye D en su color. También puede exigirlo como primero abriendo con cualquier arista libre, porque ambas condiciones son monótonas. Por ello puede jugarse una partida en $K_n-D$ con cualquier apertura prescrita que termine en empate de tamaño k y donde cada color tenga estas dos propiedades, con $X=\{x:vx\in D\}$.

* Alguna de sus cliques de tamaño k evita v, corta X y está contenida en la unión de X con los vecinos de v de ese color.
* Ninguna de sus cliques de tamaño k está contenida sólo en los vecinos de v de ese color.

En efecto, enfrentar las dos garantías da el empate. Al restituir D, la clique que llega a $k+1$ usa v y alguna arista restituida. La segunda propiedad se cumple por maximalidad. Para un único radio $vx$ las dos cliques distinguidas tienen exactamente un vértice común, x. Otro punto común sería vecino de v en ambos colores.

## Umbrales de concesión

Definir
$$
 a_d=\min\{i:W_d(i,0)=1\},\qquad b_d=\min\{i:V_d(i,0)=1\}.
$$
Se tiene $1\le b_d\le a_d\le d$ y para $d<n-1$,
$$
 b_d+1\le a_{d+1}\le a_d+1,\qquad b_{d+1}\le a_d.          \tag{2}
$$
En efecto, con $b_d-1$ radios rojos y d retirados el valor V es cero. Abrir con otro radio rojo no puede dejar $W_{d+1}(b_d,0)=1$. Para la segunda cota dar un radio rojo adicional a quien tenía la garantía de segundo con $a_d$ rojos. Para la última cota, en esa misma posición azul puede abrir con otro radio. Queda $V_{d+1}(a_d,1)=1$ y suprimir el radio azul no reduce V.

En particular $a_2=2$ y $b_2=1$. Junto con (1), esto determina los valores con dos radios salvo el caso con uno de cada color. La hipótesis sobre Alice en el completo da entonces
$$
                   V_2(1,1)=1,\qquad W_2(1,1)=-1.
$$
Basta tomar el radio rojo como apertura de Alice y el azul como respuesta. Se usa después la simetría.

Para $d=n-1$ el tablero pendiente es un completo de orden $n-1$ más v aislado. Si $b_d$ radios dados bastan para forzar ventaja estricta, enfrentarse a la garantía azul de empate como segundo en el completo menor, que se sigue de (1). Sin contar los radios concedidos, el resultado debe entonces ser un empate y todos los puntos de alguna clique roja máxima deben estar entre los $b_d$ extremos concedidos. En particular se requiere
$$
          b_{n-1}\ge \tfrac12\log_2(n-1).
$$
En efecto, en cualquier bicoloración de un completo de orden m se puede escoger un vértice y conservar al menos la mitad de los restantes en un color común desde él. Repetir mientras haya vértices y asignar al último un color arbitrario. Si se hicieron l selecciones, $m\le2^l-1$ por la recurrencia, y al menos la mitad de los seleccionados tienen el mismo color asignado y forman una clique.

Estas restricciones no determinan los umbrales intermedios. En particular no hay contradicción numérica entre el crecimiento que permite (2) y la cota inferior final.

### Dos máximas en un conjunto prefijado

Para $a_d$ se obtiene además
$$
              a_d\ge \log_2 n-1-(n-1-d).                        \tag{3}
$$
En efecto, elegir un mismo conjunto A de $a_d$ extremos en X para los dos colores. Jugar realmente con D ausente, simulando cada participante que los radios de A le pertenecen. Por la definición de $a_d$ y robo para quien abre, ambos pueden obtener ventaja estricta en su simulación. El resultado real debe ser empate de tamaño k, pues cada ventaja ficticia puede aumentar el pago propio a lo sumo en uno. Por tanto hay una máxima de cada color dentro de la unión de A con los puntos distintos de v y exteriores a X. Comparten a lo sumo un vértice, por lo que $2k-1\le a_d+n-1-d$. El completo sobre los $n-1$ puntos distintos de v fuerza $2k\ge\log_2 n$ por el argumento anterior. En particular $a_{n-1}\ge\log_2 n-1$.

La holgura de (3) puede reducirse si se conoce por otra vía un mínimo mayor para el tamaño de las dos máximas en una partida de empate. La prueba usa la existencia simultánea de ambas en el mismo conjunto de vértices.

### Afinar las cotas por Ramsey

El revisor señaló que en ambas cotas se puede utilizar
$$
 k_0=\min\{j\ge1:\binom{2j}{j}>n-1\}.
$$
En efecto, $\binom{s+t}{s}$ vértices bastan para una clique roja de tamaño $s+1$ o una azul de tamaño $t+1$. Para $st=0$ es inmediato. En otro caso elegir un vértice y aplicar la recurrencia de Pascal. O tiene al menos $\binom{s+t-1}{s-1}$ vecinos rojos o tiene al menos $\binom{s+t-1}s$ vecinos azules. Se concluye por inducción. Tomando $s=t=k_0-1$ se obtiene $k\ge k_0$, y por ello
$$
 b_{n-1}\ge k_0,\qquad a_d\ge 2k_0-1-(n-1-d).
$$
