# Cuánta información de un intervalo exige el siguiente en Erdős 195

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 195](https://erdosproblemaday.com/problem/195). Se permiten los dos signos del paso. Se estudia el caso en que un intervalo entero aparece antes que un intervalo adyacente de la misma longitud. No se supone que sean bloques consecutivos de la lista. No sabemos forzar esta situación con longitudes crecientes en toda enumeración.

## El umbral y sus consecuencias

Sean $L=[-n,-1]\cap\mathbb Z$ y $R=[0,n-1]\cap\mathbb Z$. Fijemos un orden Q de R sin progresiones aritméticas de cuatro términos en el orden dado. Diremos que el par $a<b$ de L queda **determinado por Q** si
$$
 c=2b-a,\qquad d=3b-2a,\qquad 0\le c<d<n,\qquad c\prec_Q d .
$$
En cualquier orden que ponga L antes que R, respete Q y evite las progresiones ordenadas, tiene que aparecer b antes que a.

**Teorema.**

1. Para $n\ge20$ hay al menos un par determinado. Para $n\ge26$ hay al menos un par determinado con $b-a$ impar. Los dos umbrales son exactos.
2. Si $H=\lfloor n/26\rfloor$, hay al menos $\lceil H/2\rceil^2/13$ pares determinados de paso impar. Además, para cada potencia de dos $q\le H$ y cada clase módulo q hay un par determinado de esa clase con $(b-a)/q$ impar.
3. Supongamos que el orden de L es binario. Se compara por el primer bit diferente desde las unidades, con una preferencia elegida en cada nodo de residuos. Entonces Q, si es compatible, determina **todas** esas preferencias en los nodos módulo $q\le H$. Si $H\ge1$ y $2^k\le H<2^{k+1}$, cualquier colección de órdenes a la derecha que permita prolongar cada orden binario a la izquierda sin progresiones de cuatro términos debe contener al menos
$$
 2^{2^{k+1}-1}
$$
órdenes distintos. Cada orden binario de la izquierda admite de hecho alguna prolongación.

El conteo de pares vale también en sentido opuesto, invirtiendo el orden total y reflejando la recta por $x\mapsto-1-x$. Se puede aplicar en cualquier copia afín con paso entero no nulo, interpretando el enunciado en sus propias coordenadas.

## Dos verificaciones finitas

Si no hay par determinado en la clase de pasos considerada, invertir Q para obtener un orden S. Para todos los $0\le t<u<n$ hay que cumplir
$$
 u>2t,\quad 2u-3t\le n
 \quad\Longrightarrow\quad t\prec_S u.                         \tag{1}
$$
En la versión impar exigimos (1) sólo para $u-t$ impar. En efecto, si $c=t,d=u$, los puntos anteriores son $a=3t-2u,b=2t-u$. Las dos desigualdades del antecedente dicen exactamente que a y b pertenecen a L. Si $t\prec_Q u$ ese par quedaría determinado. Invertir un orden conserva la ausencia de progresiones de cuatro términos porque se admiten pasos de ambos signos.

El [programa de comprobación](../../experiments/boundary195.py) descarta la existencia de S para $n=20$ y para $n=26$ con la condición impar. No emplea bibliotecas externas. Comienza por (1) y conserva una relación estricta transitiva. Para cada progresión $(x_0,x_1,x_2,x_3)$ en R exige al menos una de las tres comparaciones $x_{i+1}\prec_S x_i$. Incluye tanto la progresión como su inversa. Si falta una sola posibilidad la añade. Si no queda ninguna, cierra la rama. Cuando dejan de aparecer consecuencias inmediatas elige una pareja incomparable de una condición pendiente y ramifica en las dos direcciones. Añadir $i\prec_S j$ consiste en relacionar cada predecesor de i, incluido i, con cada sucesor de j, incluido j. Ésta es la clausura transitiva porque i y j eran incomparables. Una rama que satisfaga ya todas las condiciones sería extensible a un orden lineal y provoca un fallo del programa.

La primera verificación termina con dos hojas de contradicción y la segunda con cinco. El cálculo se reproduce desde la raíz del proyecto.

~~~sh
python3 -E -s -B experiments/boundary195.py
~~~

Para 19, el siguiente S no contiene progresiones ordenadas de cuatro términos y cumple (1).

~~~
0 2 1 6 3 8 7 5 4 14 15 17 16 11 18 12 10 13 9
~~~

Para 25 funciona con la restricción a los pasos impares el siguiente S.

~~~
0 3 1 10 8 4 2 9 11 24 6 7 5 18 19 21 22 15 13 17 12 20 23 16 14
~~~

El programa invierte estos testigos y verifica por enumeración directa las condiciones originales para Q. Basta restringirlos para longitudes menores, pues se reducen ambos intervalos. También comprueba que en estos dos ejemplos no hay una terna ordenada en Q que pueda ser precedida por un punto de L para formar una progresión de cuatro. Con 19, cualquier orden de L sin progresiones ordenadas de tres términos puede ir seguido del mismo Q. Con 25, el testigo sólo acredita la ausencia de pares determinados de paso impar.

## Multiplicidad y niveles binarios

Para cada entero $1\le h\le H$ y cada $0\le r<h$, aplicar el umbral 26 al orden de la derecha en la copia $x\mapsto hx+r$ de $[-26,25]\cap\mathbb Z$. La parte negativa cae en L y la no negativa en R. Aparece un par determinado con $b-a=h j$ para algún j impar entre 1 y 25, y con $a\equiv b\equiv r\bmod h$. Si h es una potencia de dos, esto prueba la afirmación sobre los nodos.

Tomando sólo h impares obtenemos $\sum_{h\le H,\ h\ \mathrm{impar}}h=\lceil H/2\rceil^2$ elecciones. Un mismo par se cuenta a lo sumo 13 veces, pues para cada j posible la diferencia fija h y la clase de a fija r. Todos estos pares tienen paso impar.

Si el orden de L es binario, un par del nodo $r\bmod q$ cuya diferencia es q por un impar fija la preferencia en ese nodo, dado que b debe preceder a a. Si dos exigencias se contradicen no existe tal orden. Las elecciones hasta ese nivel son libres al construir el orden de L y todas se distinguen sobre L porque cada nodo contiene representantes de sus dos hijos. Hay $1+2+\cdots+2^k=2^{k+1}-1$ nodos en total. Dos elecciones diferentes no pueden compartir una misma prolongación Q. Por otro lado, extender el árbol a todos los enteros y usar en R el orden inverso de ese árbol funciona. Ninguna de las dos partes admite una terna ordenada, por alternancia de las dos ramas en el primer bit que cambia. En un reparto dos y dos, el primer par y el último tienen la misma orientación en el árbol, por lo que quedan comparados en sentidos opuestos entre las dos partes. Concluye la prueba.

## Procedencia y límites

Las [comparaciones forzadas de Thompson y Davis](https://github.com/1337isnot1337/solved-conjectures/blob/675654f67f240d08a3d9f348ec715cf3192c9b31/research/erdos-195-signed-monotone-progressions/PREFIX-STRUCTURE.md) explican la dirección de las obligaciones entre pares. El [trabajo de Roma-Shem, §5](https://github.com/Roma-Shem/erdos-195-partial-results/blob/main/notes/t2_analysis.md) excluye en la semirrecta el cociente dos entre una entrada anterior y otra posterior, con un término aditivo fijo permitido. En (1) aparece el mismo cociente, pero la restricción se trunca en $2u-3t\le n$ y también se estudia sólo en los pasos impares. Los [dos cortes de Montero Canete](https://github.com/mocca95/erdos-195-inversions/blob/main/nested.tex) motivan estudiar intervalos en la enumeración. La [estimación de López Sanz](https://github.com/llopez-s/erdos-195-finite-cuts/blob/117e86e34bdf0d7450e4880d80aade58e8456172/note.md) trata ternas en la cola o progresiones que cruzan un prefijo arbitrario. Aquí basta una separación de dos intervalos adyacentes. Ninguna parte de la prueba deduce la existencia de esa separación en toda enumeración ni descarta una elección de Q adaptada a cada L.
