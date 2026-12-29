# Revisión del tiempo hasta coincidir las jugadas de la estrella

29 de diciembre de 2026 UTC. Leí [coincidencia](778/coincidencia.md) y contrasté el uso de la desigualdad para uniones e intersecciones de cliques máximas. No encontré objeción invalidante. La desigualdad acota por abajo el tiempo de parada, no asegura que dos estrategias que avanzan desde la posición inicial coincidan rápidamente.

## Evolución de las estrategias

La definición de conflicto compara los órdenes de juego partiendo de una misma posición. En el orden x,y, la garantía de rojo tras x admite cualquier respuesta legal, incluida y. En el orden y,x ocurre lo mismo para azul. La posición de coloración alcanzada es la misma y deja de nuevo una garantía estricta para cada elección del color al que le tocase continuar. Las garantías dependen sólo de la posición y del turno porque el juego es finito y el resultado se mide por la coloración. No hace falta conservar el historial simulado de cada ronda. Con cero puntos libres el conflicto es imposible y con uno solo se tendría ya la coincidencia. Así el algoritmo no puede agotar el tablero mediante parejas distintas.

Para la primera restricción la máxima azul en la simulación necesariamente evita todos los puntos rojos anteriores. Por ello, si x no estuviese en ninguna máxima azul aún realizable, tampoco aparecería en la máxima garantizada por la simulación. Cada movimiento rojo posterior a x puede copiarse porque las peticiones azules simuladas fuera de x se incluyen en las azules reales. Al agotarse el tablero real se puede completar la simulación con posiciones entre x y las ya azules reales. Se alcanza pues una máxima azul real, incompatible con victoria roja estricta. La condición es local en el momento de la toma de x. No exige que la máxima siga realizable a la parada.

Para la segunda restricción, con w tomado de azul, bloquear toda máxima roja que evite w es una consecuencia de la garantía estricta y es monótono en las tomas azules sobre las posiciones restantes. Tras tomar w de rojo, azul puede ignorar su primera jugada extra en la simulación, reemplazar peticiones azules satisfechas y copiar los puntos rojos. Por eso puede abrir arbitrariamente para bloquear también las máximas realizables que usan w si comparten otro punto libre. Si la familia fuese vacía no necesita tal jugada, incluido el caso de que no haya puntos libres. Al quitar w de la intersección quedan sólo puntos ya propios. Esto justifica $a,b\le t$.

## Contabilidad de las cliques

La desigualdad de Hajnal se aplica a las familias de máximas originales aunque no se incluyan todas las máximas del núcleo. Las uniones de las familias que contienen w se cortan sólo en w. De aquí sale $m\ge4k-3-a-b+h$. Los puntos x en X y los y en Y son distintos entre sí y de w. En la máxima azul $B_x$ no aparece ningún otro miembro de $U_R$, incluido w. Al retirar x y sus $|H\cap B_x|$ puntos de H, y añadir w y los $d_x$ ausentes de Y, queda una clique azul de tamaño $k-|H\cap B_x|+d_x$. Su cota k justifica (3) y el cálculo para rojo intercambia a y b.

Para cada pareja $x,y$ como máximo hay una pertenencia cruzada. Si ocurre, $B_x$ y $R_y$ ya se cortan fuera de H y sus partes en H son disjuntas. Sin pertenencia cruzada pueden compartir a lo sumo un punto de H. Con $D=\sum_x d_x$ y $E=\sum_y e_y$, las dos sumas de incidencias cruzadas son $ab-D$ y $ab-E$. Al sumar las cotas queda $bD+aE\le ab(h+1)-2ab+D+E$. Por tanto
$$
 ab(h-1)\ge (b-1)D+(a-1)E\ge (\min(a,b)-1)(D+E)\ge (\min(a,b)-1)ab.
$$
Para ese cálculo se exige $ab>0$. Si uno de los conjuntos es vacío, la conclusión $h\ge\min(a,b)$ es inmediata. El caso $a=b=1$ también fuerza $h\ge1$. Como comprobación aritmética adicional, para $1\le a,b\le15$, $0\le h<\min(a,b)$, recorrí los 599040 posibles registros agregados $0\le D\le ah$, $0\le E\le bh$, $D+E\ge ab$. Ninguno satisface la primera desigualdad. El cálculo comprueba signos y límites y no sustituye al argumento universal.

De $h\ge\min(a,b)$ resulta $m\ge4k-3-\max(a,b)\ge4k-3-t$. Con $m=4k-5$ excluye la parada tras cero o una ronda, pero no prueba por sí mismo que ese tamaño sea imposible.
