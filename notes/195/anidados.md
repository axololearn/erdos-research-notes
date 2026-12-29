# Prefijos anidados que obligan a una cadena descendente en la cola

29 de diciembre de 2026 UTC. Cambio 3 para [Erdős 195](https://erdosproblemaday.com/problem/195). La [revisión de la construcción módulo 13](../review-195-ciclos.md) sugirió utilizar diferencias de valoraciones sucesivas y prescribir los residuos deseados. La plantilla siguiente cambia el orden de los anclajes para poder añadirlos al final y usa sólo siete clases.

**Teorema.** Fijar enteros $x_0,x_1,\ldots$ con
$$
                   x_{i+1}-x_i=7^i q_i,\qquad 7\nmid q_i.
$$
Escribir
$$
                 a_i=3x_i-2x_{i+1},\qquad b_i=2x_i-x_{i+1}.
$$
Para cada n sea $P_n=(a_0,b_0,\ldots,a_{n-1},b_{n-1})$. Estas palabras no tienen repeticiones y no contienen ninguna etiqueta $x_i$. Hay un mismo orden auxiliar T de los enteros tal que cada $P_n$, seguido por el resto según T, evita todas las progresiones ordenadas de cuatro términos. En cambio, **cualquier** prolongación de $P_n$ que evite cuatro está obligada a colocar
$$
                       x_n\prec x_{n-1}\prec\cdots\prec x_0.
$$
En efecto, una vez colocadas $a_i,b_i$, dejar los dos últimos términos de $(a_i,b_i,x_i,x_{i+1})$ en el sentido escrito completaría una cuaterna.

Por ejemplo, con $x_0=0$ y $q_i=1$ se obtiene $x_i=(7^i-1)/6$, y los signos negativos de las anclas en las primeras etapas no interfieren en los dígitos. Los primeros pares de anclas son $(-2,-1),(-13,-6),(-90,-41)$. Se fuerza $57\prec8\prec1\prec0$ tras el tercer par. En este ejemplo la cadena alterna paridades porque cada salto es impar.

## La plantilla

En $\mathbb Z/7\mathbb Z$ usar para el prefijo y para la cola respectivamente
$$
                    \mathcal A=(0,1,3),\qquad
                    \mathcal B=(3,2,6,4,0,5,1).
$$
La primera lista no contiene terna aritmética ordenada. Los pares de la primera exigen, por orden, los pares $(3,2),(2,6),(0,5)$ en la segunda. Se cumplen también estas dos propiedades para cada paso distinto de cero módulo siete.

* No hay cuaterna en orden en la segunda lista.
* Si a es de la primera lista, $a+q,a+2q,a+3q$ no aparecen en ese orden en la segunda.

Basta inspeccionar los 42 pares de inicio y paso. Se puede usar el [programa de comprobación](../../experiments/195/anidados.py). La plantilla admite cualquier cambio afín invertible de residuos.

## Un orden para todas las alturas

En el nivel i se alcanza la clase de $x_i$ módulo $7^i$. Escribir cada etiqueta de ella en la forma $x_i+7^i z$. Para decidir entre las siete subclases usar el dígito d determinado por
$$
                       z\equiv(d-2)q_i\pmod7.
$$
Hay un único d entre cero y seis. Comparar los dígitos en el orden $\mathcal B$. Dentro del dígito 3 seguir al nivel siguiente, pues coincide con la clase de $x_{i+1}$ módulo $7^{i+1}$. En las otras seis subclases usar internamente un orden binario sin ternas en sus coordenadas propias.

Esto define T. Dos etiquetas distintas acaban separándose porque ninguna diferencia no nula es divisible por todas las potencias de siete. La transitividad se obtiene comparando los tres dígitos en el primer nivel donde no todos coinciden, o aplicando el orden binario si los tres entran en una clase terminal. En la rama que sigue siempre por 3 puede quedar a lo sumo un entero.

Al nivel i las dos anclas nuevas tienen dígitos 0 y 1. Todas las anclas posteriores están en 3. En ese mismo nivel $x_i$ está en 2 y todos los $x_j$ posteriores en 3. Esto prueba las disjunciones, así como el orden $\mathcal A$ para todas las etiquetas de los prefijos que se separan en el nivel i.

Para aplicar la [regla de prolongación](ciclos.md#1-regla-para-prolongar) considerar el primer nivel donde se separen los términos de una progresión. Si se llegó antes a una clase terminal, la ausencia de ternas en T dentro de ella basta y allí figura a lo sumo un ancla. Si se separan en un nivel de la plantilla, el paso se vuelve no nulo módulo siete y los dígitos son una progresión. La lista $\mathcal A$ excluye una terna colocada en el prefijo. La lista $\mathcal B$ excluye una cuaterna en la cola, la terna que seguiría a una sola ancla y el sentido prohibido del segundo par tras dos anclas. En este último caso el primer nivel de separación de la pareja es también el de la progresión. Esto prueba el teorema simultáneamente para todo n.

## Consecuencias y límite topológico

Para $m\ge1$ coprimo con siete se puede elegir cualquier sucesión de residuos $x_i\bmod m$. En cada paso resolver para $q_i$ la congruencia módulo m que fija el siguiente residuo y la condición $q_i\equiv1\bmod7$. Así se obliga a una palabra arbitraria de longitud $n+1$ de residuos módulo m, leída en el orden inverso de los índices, con $2n$ etiquetas de prefijo. Esto incluye forzar bloques de paridad alternantes.

En el espacio de órdenes con la topología de comparaciones, sea $K_n$ el cerrado de órdenes que evitan cuatro y empiezan por $P_n$. El teorema prueba que cada uno es no vacío y están anidados. La intersección contiene el orden que comienza por la sucesión completa de anclas y continúa por el resto según T. Cada cuaterna se verifica por una etapa finita que ya contiene todas sus anclas. Por otro lado, todo orden de la intersección contiene la cadena descendente infinita de las $x_i$. En particular, si se añade el requisito cerrado de que $x_0$ tenga a lo sumo M predecesores, ya $K_n$ es incompatible con él para $3n>M$. En efecto, tiene los $2n$ anclajes y las n etiquetas forzadas como predecesores distintos.

Este ejemplo muestra una limitación de la compacidad con prefijos cada vez más largos. No demuestra que todo árbol de prefijos prolongables tenga una obstrucción de este tipo. Las palabras $P_n$ no llegan a cubrir $x_0$ y no se resuelve el problema de construir o descartar una cadena exhaustiva.

Véanse la [lectura independiente](../review-195-anidados.md) y el [refuerzo módulo nueve](pasado.md), en el que se obtiene además el mínimo exacto de predecesores.

En cualquier enumeración sin cuaternas, incluso sin imponer todo el prefijo, alguna de las comparaciones $a_i\prec b_i\prec x_i$ debe fallar para un índice a lo sumo el tiempo de $x_0$, contando desde cero. De mantenerse todas, los tiempos de los $x_i$ descenderían estrictamente durante más pasos que el tiempo inicial. La observación de la revisión está verificada como `breaks` en [P195Nested](../../lean/Erdos/P195Nested.lean).
