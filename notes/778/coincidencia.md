# Cuándo pueden coincidir dos jugadas ganadoras de la estrella

29 de diciembre de 2026 UTC. Seguimiento de [la última estrella](ultima.md) y de [las cuatro cliques testigo](doble-estrella.md) para [Erdős 778, parte (i)](https://erdosproblemaday.com/problem/778).

## Dos órdenes de juego en la misma posición

En el núcleo C de m puntos ya coloreado, la mayor clique de cada color tiene tamaño k, con $k\ge2$. Quedan los radios desde un vértice exterior. Reclamar un radio equivale a tomar el punto correspondiente de C. La victoria estricta requiere tomar todos los puntos de alguna máxima propia e impedir que el adversario tome todos los de una máxima suya.

Diremos que hay conflicto si cada color, de corresponderle la siguiente jugada, puede forzar victoria estricta. Empezar con conflicto y con todos los radios libres. Si hay una jugada ganadora común a los dos colores, detenerse. De lo contrario, elegir una jugada ganadora x para rojo y otra y para azul. Reclamar ambas en sus colores. Persiste el conflicto porque en el orden x,y el siguiente turno rojo conserva la garantía de x y en el orden y,x el siguiente turno azul conserva la de y. Repetir. Debe llegarse a una jugada ganadora común w, ya que el conflicto no puede persistir sin radios libres.

**Proposición.** Si al detenerse han pasado t rondas de dos jugadas, entonces
$$
                            m\ge4k-3-t.                              \tag{1}
$$
En particular si se alcanza el extremo $4k-5$ de [la cota incondicional](doble-estrella.md), ninguna pareja inicial de aperturas ganadoras puede dejar una jugada ganadora común. La proposición trata de acotar desde abajo el primer instante de coincidencia, sin afirmar que ese extremo sea alcanzable.

## Dos restricciones de las estrategias

1. Cada punto rojo reclamado en las t rondas pertenece a alguna máxima **azul** del núcleo. En efecto, justo antes de la toma de x, si ninguna máxima azul todavía realizable usa x, al responder a x azul puede seguir su estrategia de primero para conseguir una máxima propia. La simula ignorando la toma roja de x. Si se le pide x o un punto ya tomado por azul en la partida real, juega cualquier punto libre. Las jugadas rojas reales posteriores se copian en la simulación, pues cada petición azul simulada salvo x es ya azul real. Al terminar se completa la partida simulada, donde sólo pueden quedar x y puntos azules reales. La máxima asegurada en ella no usa x, así que es real. Esto contradice la garantía estricta de x. Lo mismo se cumple intercambiando los colores.

2. En la posición de parada, antes de jugar w, sea $\mathcal R$ la familia de máximas rojas que contienen w y no contienen puntos ya tomados por azul. No es vacía y ningún otro punto libre pertenece a todas ellas. Para verlo, tras la toma roja de w, azul puede impedir que rojo complete cualquier máxima que evite w. Lo garantiza como segundo en el tablero restante con w imaginado azul, por la apertura ganadora azul w. Como ahora es primero en ese tablero, puede abrir arbitrariamente y conservar la garantía monótona por robo de estrategia. En efecto ignora su jugada extra, reemplaza cualquier petición propia ya atendida por otra jugada libre y al final completa la simulación con puntos que ya son azules en la realidad. Si no quedan puntos, la garantía se aplica directamente. De ser vacía $\mathcal R$, o de existir otro punto libre común a toda ella que azul pueda tomar en su apertura arbitraria, azul impediría también las máximas por w. Se contradice la garantía estricta roja. El argumento vale igualmente para la familia azul $\mathcal B$.

## El coste de los puntos que quedan fuera

Escribir $U_R,U_B$ para las uniones de las dos familias y $X,Y$ para sus respectivas intersecciones quitando w. Los puntos de X se reclamaron de rojo y los de Y de azul por la segunda restricción. Sean $a=|X|$, $b=|Y|$, ambos a lo sumo t. Las uniones se cortan exactamente en w, porque los demás puntos son vecinos de w en colores distintos. Sea $H=C\setminus(U_R\cup U_B)$ y $h=|H|$. La [desigualdad de Hajnal](doble-estrella.md#la-cota-exacta-con-apertura-común-sin-limitar-el-número-de-máximas) para cada familia de cliques máximas da
$$
 |U_R|\ge 2k-1-a,\qquad |U_B|\ge2k-1-b,
 \qquad m\ge4k-3-a-b+h.                                         \tag{2}
$$

Afirmamos que $h\ge\min(a,b)$. Suponer a y b positivos, pues de lo contrario es inmediato. Para cada $x\in X$ elegir una máxima azul $B_x$ por x, y para cada $y\in Y$ una máxima roja $R_y$ por y, según la primera restricción. No tienen por qué ser realizables ahora. Poner
$$
 d_x=|Y\setminus B_x|,\qquad e_y=|X\setminus R_y|.
$$
Como x está unido de rojo a todo $U_R\setminus\{x\}$, el resto de $B_x$ está en $U_B\cup H$. Al quitar x y los puntos de H de $B_x$, queda una clique azul en $U_B$ a la que podemos agregar w y todo $Y\setminus B_x$. En efecto, cada punto de la intersección de las máximas azules está unido de azul a todos los demás puntos de su unión. Como no se puede superar k, se deduce
$$
                    d_x\le |H\cap B_x|,\qquad
                    e_y\le |H\cap R_y|                                  \tag{3}
$$
por el mismo argumento en el otro color.

Para cada x,y como arriba, las cliques $B_x,R_y$ tienen a lo sumo un punto común. En particular no pueden ocurrir las dos pertenencias $x\in R_y$ e $y\in B_x$. Por tanto
$$
                     \sum_x d_x+\sum_y e_y\ge ab.                       \tag{4}
$$
A su vez, los puntos comunes fuera de H reducen la intersección disponible dentro de H. Por (3),
$$
 d_x+e_y\le h+1-{\bf1}_{x\in R_y}-{\bf1}_{y\in B_x}.
$$
Sumando sobre las ab parejas y pasando a la izquierda los dos términos de pertenencia se obtiene
$$
           (b-1)\sum_x d_x+(a-1)\sum_y e_y\le ab(h-1).
$$
Por (4) el lado izquierdo es al menos $(\min(a,b)-1)ab$. Resulta $h\ge\min(a,b)$ como se afirmó. Ahora (2) da la versión más precisa
$$
                   m\ge4k-3-\max(a,b)\ge4k-3-t.\qquad\square
$$

El argumento no exige que las parejas de jugadas se elijan siguiendo una estrategia fija de principio a fin. Permite volver a escoger dos estrategias ganadoras en cada posición de conflicto. Lo que falta para excluir una brecha de uno o dos puntos es controlar cuánto tiempo pueden seguirse usando jugadas distintas antes de la coincidencia.
