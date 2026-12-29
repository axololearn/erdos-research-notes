# Decidir si basta reservar un conjunto final finito

29 de diciembre de 2026 UTC. Ampliación de la [prueba en la raíz](tres-partes.md). Se tratan simultáneamente todos los pasos. El problema [195](https://erdosproblemaday.com/problem/195) exige además un orden de tipo ω. El test de esta nota por sí solo no lo da.

## Teorema

Sea P una palabra finita de enteros distintos, también usada para su soporte, y T un orden binario sobre los enteros. T compara en el primer bit distinto desde las unidades, con una preferencia por cada nodo de residuos módulo una potencia de dos. Para un conjunto V de enteros fuera de P, colocar

1. P en su orden dado,
2. los términos restantes fuera de V en T,
3. V en el orden inverso de T.

Existe una elección de V que evita todas las progresiones de cuatro términos en orden si y sólo si pasa el procedimiento siguiente. Para cada T fijo que pase el procedimiento existe un menor V por inclusión, que además es finito. Incluso la existencia conjunta de T y V es decidible.

## Procedimiento

Para cada pareja a,b colocada en ese orden en P, calcular $c=2b-a$, $d=3b-2a$.

* Si c está puesto después de b y d no se encuentra antes de c, rechazar.
* Si c y d están fuera de P y $d<_T c$, declarar que d no puede pertenecer a V.
* Si c y d están fuera de P y $c<_T d$, exigir $c\in V$.

Partir del conjunto de todas las inclusiones exigidas. Para cada d ya incluido y cada $a\in P$, si $b=(d+2a)/3$ es entero y tanto b como $c=2b-a$ están fuera de P, entonces exigir $b\in V$ cuando $b<_T c$. Repetir hasta estabilizar y rechazar si se exigió un elemento prohibido. En cualquier otro caso devolver el conjunto alcanzado.

## Prueba

En una progresión aritmética de paso h no nulo, todos los términos coinciden módulo $2^j$ para $j$ la valuación de h en dos y los bits de posición j alternan. Si toda la progresión está fuera de P, tres términos consecutivos en una parte binaria son imposibles. Para dos en cada parte las comparaciones de la primera y la última pareja son iguales en T y una se invierte. Es el argumento de [Ho, lema 1](https://arxiv.org/pdf/2609.12780) con los dos bloques intercambiados y sin exigir que sean finitos.

Con tres o cuatro términos puestos en el orden requerido se aplica la primera regla. Con exactamente dos se exige d antes de c. Para dos términos futuros, el que es menor en T precede al otro exactamente si ese menor está fuera de V. Si el menor está en V, todo término del otro bloque lo precede y los demás de V lo preceden por el orden inverso. Esto prueba las otras dos reglas iniciales.

Con un único término a puesto, se necesita impedir $b\prec c\prec d$. Cuando $c<_T b$ se tiene también $c<_T d$. En ese caso c precede a ambos o sigue a ambos, por la regla de comparación anterior. Cuando $b<_T c$, también $d<_T c$. Entonces $b\prec c\prec d$ sucede exactamente si b está fuera de V y d pertenece a V. Ésta es la regla de clausura, independientemente de dónde esté c. Los términos ya puestos siempre deben ser un segmento inicial de la progresión en el sentido considerado. Así se han comprobado todos los casos.

Cada inclusión es necesaria. Si $M=\max(\{0\}\cup\{|a|:a\in P\})$, las inclusiones iniciales tienen módulo a lo sumo $3M$. Las posteriores permanecen en ese intervalo porque b está entre a y d. El proceso termina y, sin conflicto, su resultado cumple todas las condiciones. Todas las comparaciones consultadas se realizan con enteros en $[-5M,5M]$. Hay sólo un número finito de nodos binarios que separan parejas en ese intervalo. Se puede enumerar sus preferencias y extenderlas arbitrariamente en el resto del árbol. ∎

## Alcance

En el ejemplo $(0,1,5,6)$ de la nota previa el test permite $V=\{2,4,10\}$, pese a que no hay un corte en dos semirrectas que funcione con preferencias opuestas. La parte central sigue siendo infinita. La cuestión decisiva es si existe una cadena exhaustiva de palabras iniciales que admita estas prolongaciones auxiliares, o cómo explotar sus obstrucciones si la clase es demasiado pequeña.

## Minimalidad y comprobación

La [lectura adversarial](../review-195-2.md) señaló que la minimalidad se perdería si se pudiese cambiar T al comparar dos conjuntos finales. Por ejemplo para P=(0,1,4), elegir la clase 4 módulo 8 antes que 0 módulo 8 y preferir en la raíz pares o impares produce, respectivamente, los conjuntos mínimos {2} y {5,7}. Son disjuntos y el vacío es imposible porque 0,1 exige 3 antes de 2 y 1,4 exige 10 antes de 7. Estas dos comparaciones obligan a preferencias de raíz opuestas si V está vacío.

El [programa](../../experiments/finite_end195.py) contrasta 120 instancias de prefijos y preferencias con 61440 elecciones explícitas de conjunto final. Verifica también la restricción del ejemplo de cuatro elementos a [−400,400]. El test matemático es independiente de estas comprobaciones finitas.
