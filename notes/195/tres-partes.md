# Un conjunto final finito en un orden auxiliar para Erdős 195

Investigación del 29 de diciembre de 2026 UTC. Estas afirmaciones tratan órdenes auxiliares. No se ha obtenido una biyección unilateral que evite todas las progresiones de cuatro términos. Se usa la convención de la [pregunta 195](https://erdosproblemaday.com/problem/195), con ambos signos del paso. Partimos de las comparaciones forzadas del [criterio de prefijos](https://github.com/1337isnot1337/solved-conjectures/blob/675654f67f240d08a3d9f348ec715cf3192c9b31/research/erdos-195-signed-monotone-progressions/PREFIX-STRUCTURE.md) y contrastamos con las [dos semirrectas con preferencias opuestas de Davis](https://github.com/1337isnot1337/solved-conjectures/blob/675654f67f240d08a3d9f348ec715cf3192c9b31/research/erdos-195-signed-monotone-progressions/SPLIT-TAILS.md).

## Un test exacto en un nodo

Fijar una palabra finita P de enteros distintos. Llamar futuros a los enteros que no aparecen en P. Una de las paridades se llama X y la otra Y. Estudiamos el orden consistente en P, una parte U de los X futuros, todos los Y futuros y la parte restante V de los X futuros. Las partes pueden ser vacías e infinitas. Por ahora sólo pedimos evitar progresiones ordenadas de paso impar. Los órdenes internos de U, Y y V son libres.

1. Para cada pareja a,b de P en ese orden y de paridades distintas calcular $c=2b-a$ y $d=3b-2a$. Si c aparece en P después de b y d no aparece antes de c, rechazar. Si c y d son futuros y b pertenece a X, añadir d a una lista F. Si ambos son futuros y b pertenece a Y, añadir c a una lista B.
2. Ampliar B por la regla siguiente hasta estabilización. Para $d\in B$ y cada a de P de paridad Y, si $b=(d+2a)/3$ es un entero futuro y $c=2b-a$ también es futuro, incluir b en B.
3. Aceptar exactamente cuando no hubo rechazo en el primer paso y $B\cap F=\varnothing$.

**Proposición.** El test decide la existencia de un orden de la forma indicada sin progresiones ordenadas de paso impar. En caso afirmativo se puede tomar $V=B$. Es el menor V por inclusión, incluso cuando se permiten partes infinitas.

**Demostración.** Una progresión de paso impar alterna paridades. Si sus cuatro términos son futuros, una X entre dos Y impide el orden. Si los dos primeros ya están puestos y los otros dos son futuros, se requiere d antes que c. Esto impone $F\subseteq U$ y $B\subseteq V$ para las listas iniciales. Los casos con tres o cuatro términos ya puestos los cubre el rechazo inicial. Los términos puestos de una progresión que se dé en orden siempre forman un segmento inicial.

Si sólo a está puesto y es X, los tres términos futuros tienen patrón Y,X,Y, imposible. Para a de paridad Y el patrón futuro X,Y,X es peligroso exactamente si $b\in U$ y $d\in V$. Despejando b obtenemos la regla de clausura. Su paridad es X, puesto que $3b=d+2a$. Es una obligación para cualquier V. Cada b añadido está entre d y a en el orden numérico. Por tanto B permanece en el intervalo finito delimitado por los extremos de P y de la lista B inicial, con el caso de lista vacía inmediato. El procedimiento termina y, al elegir $V=B$, las comprobaciones cubren todas las progresiones. Esto también vale en cualquier clase módulo $2^j$ tras la transformación afín que la identifica con los enteros. ∎

## Ejemplo que no admite ningún corte en dos semirrectas

Para $P=(0,1,5,6)$ las parejas de paridades distintas fuerzan

$$
3\prec 2,\quad 15\prec 10,\quad16\prec11,\quad8\prec7 .
$$

Si X es la clase par, 8 y 16 deben ir en U, mientras que 2 y 10 deben ir en V. Si X es impar, 3 y 15 deben ir en U, y 7 y 11 en V. En ambos casos U y V no se pueden separar por un punto de la recta. En el modelo con un corte en dos semirrectas, una semirrecta entera antes de la otra y preferencias binarias opuestas, la raíz siempre produce precisamente una de esas dos formas con U y V separadas por el corte. El ejemplo excluye cualquier posición del corte, ambos órdenes de las semirrectas y ambas preferencias de raíz.

En cambio el test con X par produce $V=\{2,4,10\}$. La ampliación añade 4 a partir de $d=10$ y $a=1$. No añade ningún otro futuro. Más aún, el prefijo admite una prolongación auxiliar que evita progresiones de **todos** los pasos. Colocar después de P todos los valores salvo P y V en orden binario T, y al final V en orden binario inverso. En T los pares preceden a los impares. En el nodo par preferir 2 módulo 4, y en la clase 1 módulo 4 preferir 5 módulo 8. En los restantes nodos la preferencia es libre. Un orden binario compara por el bit de menor peso que difiere, con preferencia fija en cada nodo de residuos.

Para pasos impares ya se probó la afirmación. En la clase impar los dos términos puestos son 1 y 5 y la obligación $13\prec9$ se cumple. Tres términos futuros impares no pueden darse en progresión ordenada, pues el primer bit que cambia alterna en tres términos. En la clase par, completamente fuera de P, las progresiones se excluyen por el mismo argumento si tres términos están en T o en su inverso. Si hay dos en cada parte, el primer par y el último requieren la misma comparación en T, de modo que el último par queda invertido. Con dos elementos de P la exigencia $18\prec12$ se cumple. Con uno solo de P y último término en V se necesitaría $d=3b-2a\equiv0\pmod3$, ya que $a\in\{0,6\}$. V no contiene múltiplos de tres. Con uno solo de P y tres futuros fuera de V se aplica de nuevo la alternancia. ∎

[Programa de comprobación](../../experiments/three_parts195.py). Requiere [order195.py](../../experiments/order195.py). Contrasta el algoritmo con enumeración directa en 170 problemas finitos y recupera el ejemplo. El argumento de terminación y los cálculos del ejemplo son independientes de la búsqueda. El orden auxiliar contiene términos con infinitos predecesores. Para responder la pregunta original hace falta una cadena de prefijos exhaustiva con control de las progresiones en cada ampliación.
