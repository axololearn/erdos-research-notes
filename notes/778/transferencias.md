# Una barrera en la transferencia de estrategias de grados

29 de diciembre de 2026 UTC. Parte (iii) de [Erdős 778](https://erdosproblemaday.com/problem/778). Hay transferencias conocidas por uno, dos y tres vértices. [AfwAllah](https://erdosproblemaday.com/submission/qpqjxx) da además la de cinco vértices desde orden impar al menos cinco, aprovechando una condición adicional sobre el máximo de la estrategia de partida. Examinamos el intento de trasladar este último criterio al orden par y el de cubrir el salto de cuatro. [Revisión adversarial de IA](../review-778-11.md), incluida la extensión al techo tres. Sin revisión humana ni formalización.

## Modelo

Trabajar en $K_{m+d}$ con puntuaciones roja menos azul, $m\ge 2d$. Alice mueve primero. Después de una jugada roja y antes de la azul, Bob intenta elegir un núcleo de m vértices donde no se haya jugado ninguna arista interna. Quiere empezar jugando azul en ese núcleo y, por separado, emparejar las aristas libres exteriores, es decir, las no internas al núcleo. Si su número es impar se deja una suelta roja. Se otorga a Bob libertad de escoger el momento, el núcleo y todas las parejas según la apertura.

Para d par agrupar los d vértices exteriores en pares. Para d impar agruparlos salvo un vértice solitario s. Pedir simultáneamente para **toda** orientación roja y azul de las parejas de aristas exteriores lo siguiente, contando también la apertura y la eventual suelta.

* Cada par de vértices exteriores tiene suma final no positiva.
* Si hay solitario, su puntuación final es a lo sumo dos.
* Si $x_i$ es la contribución exterior en cada vértice del núcleo, $x_i+x_j\le2$ para cualesquiera dos distintos.

La última condición basta para absorber un margen de dos en el núcleo. Si su suma de extremos era a lo sumo menos dos, tomar el máximo tras los ajustes y el mínimo original. Si coinciden en un solo vértice, elegir en vez del mínimo original otro vértice cualquiera para compararlo con aquél. En ambos casos se usa una pareja de puntuaciones internas que suma a lo sumo menos dos. Con d impar todos los ajustes son impares y, bajo las condiciones del modelo, a lo sumo uno, como se prueba abajo. Así un mínimo interno de menos tres o menor permite cubrir también el solitario.

**Proposición.** Alice impide lograr el criterio en cualquiera de los casos siguientes.

1. d par positivo.
2. m par y $d\equiv1\pmod4$, $d\ge5$.

La afirmación incluye los saltos cuatro y cinco desde orden par. No se deduce que tales transferencias sean falsas. El salto dos ya tiene una estrategia conocida que no queda excluida por este modelo de pares exteriores.

## Apertura y presupuesto

En las primeras d jugadas rojas elegir siempre dos vértices que no hayan aparecido en ninguna jugada anterior. Para comprobar que caben, suponer que tras j rojas y j azules con $j\le d-1$ se mantiene posible un núcleo sin aristas tomadas. En efecto un conjunto de d vértices que las cubra contiene a lo sumo d de los usados y deja fuera a lo sumo $2j\le2d-2$ extremos usados. Por tanto, mientras el núcleo sea posible y $j\le d-1$, se han usado a lo sumo $3d-2$ vértices y caben los dos nuevos. Si no es posible el núcleo, nunca volverá a serlo. Tras d rojas y d azules, si aún es posible un núcleo, los d exteriores han de ser un extremo de cada una de las d rojas disjuntas. Los $m-d\ge d\ge2$ vértices sin incidencia roja están en el núcleo y cualquier arista entre ellos está libre. Una roja entre dos de éstos completa $d+1$ rojas disjuntas y ya no es posible el núcleo.

Supongamos fijado un intento tras r rojas y $r-1$ azules. En lo que sigue basta la frescura de las rojas anteriores. Si hay u aristas sueltas, $u\in\{0,1\}$, la suma de todas las puntuaciones exteriores, contando también las contribuciones en el núcleo, es $2+2u$. Se sigue que
$$
 \sum_i x_i\ge
 \begin{cases}2+2u & d\text{ par},\\
               2u & d\text{ impar}.
 \end{cases}                                                    \tag{1}
$$

Para d par, los ajustes son pares. Si el mayor es al menos cuatro los demás cumplen $x_j\le 2-\max_i x_i$, lo que contradice (1). Así como máximo un ajuste vale dos y todos los demás son no positivos. Por (1) necesariamente $u=0$ y cada par de vértices exteriores suma exactamente cero en toda orientación. Su arista interna ya estaba tomada, pues si estuviera en una pareja de aristas libres sólo ella aportaría dos incidencias en la fila de ese par y la suma variaría al invertir la pareja. Pero la última arista roja tiene un extremo exterior completamente fresco y su única arista tomada es esa roja. Debería ser la interna del par y ambos extremos son frescos. La suma ya tomada en el par es dos, imposible porque el promedio sobre orientaciones es cero. Esto prueba el primer caso.

## El caso de un solitario

En el segundo caso el número total de aristas exteriores $md+\binom d2$ es par. Se habían tomado $2r-1$ de ellas, por lo que $u=1$. Como los ajustes son impares, el mayor no puede ser tres ni más. De lo contrario todos los demás serían a lo sumo $2-\max_i x_i$, en contradicción con (1).

Considerar como filas los m vértices individuales del núcleo C, los pares exteriores, cuya unión de vértices se designa P, y el solitario s. El vector de una arista exterior indica sus dos incidencias por filas, permitiendo un dos si es interna a un par. Por cada pareja de aristas libres la variación en una fila es el valor absoluto de la diferencia de sus incidencias. Al sumar estas variaciones en una fila obtenemos el exceso máximo sobre la puntuación ya tomada más la contribución fija de la suelta, pues las orientaciones son independientes. Los techos por fila son uno, cero y dos respectivamente. Por tanto la suma de todas las variaciones, es decir, la suma de las distancias en norma uno entre vectores emparejados, es a lo sumo
$$
                             m+2-4=m-2.                           \tag{2}
$$

Contar primero las aristas libres incluyendo la suelta. Sea t el número de aristas ya tomadas de s a C. Hay $m-t$ vectores que aparecen una sola vez de tipo s a C. Sea k el número de vectores de tipo un par exterior a un punto de C con multiplicidad libre impar. Cada vector de multiplicidad impar deja al menos una arista sin compañera idéntica, salvo una posible excepción por la suelta. Una pareja diferente aporta distancia al menos dos. Por (2),
$$
                         m-t+k-1\le m-2,\qquad t-k\ge1.           \tag{3}
$$

Escribir $R_{PC},B_{PC}$ para el número de aristas rojas y azules ya tomadas de P a C y análogamente con s. Poner
$$
 a=R_{PC}-B_{PC},\qquad c=R_{sC}-B_{sC},\qquad b=R_{sP}-B_{sP}.
$$
Por disjunción de las rojas, en cada tipo par a núcleo se ha tomado a lo sumo una roja entre sus dos aristas, de donde $k\ge a$. La puntuación ya tomada en P es $2-a-2c-b$. Es no positiva porque la suelta sólo suma y las demás contribuciones libres tienen media cero. Concluimos
$$
 t-k\le 2R_{sC}-c-a\le 2R_{sC}+c+b-2\le1,                        \tag{4}
$$
pues $R_{sC}\le1$ y $c+b\le1$.

## La igualdad obliga a cuartetos imposibles

La igualdad en todas partes exige una roja de s a C, ninguna azul en s, $c=1$, $b=0$ y $a=k=0$. La puntuación ya tomada en P vale cero. Cada par exterior tiene entonces puntuación tomada cero, la suelta evita P y las variaciones de sus filas son nulas. Todas las aristas internas a pares exteriores están tomadas. Entre dos pares el número de aristas tomadas es par, pues las libres deben emparejarse con idénticas incidencias en ambas filas. De cada par a cada punto del núcleo hay cero o dos aristas tomadas por $k=0$. Si hay dos son una roja y una azul, ya que dos rojas son imposibles y dos azules contradirían $a=0$.

En un par exterior con arista interna roja sus dos vértices agotan sus incidencias rojas. Necesitan dos azules. No salen al núcleo por lo anterior ni a s. Van juntas a otro par, cuya arista interna no puede ser azul porque ello exigiría cuatro incidencias rojas. En un par con arista interna azul se necesitan dos incidencias rojas y ya no caben azules porque cada vértice recibe a lo sumo una roja. Esas rojas tampoco pueden ir al núcleo ni a s. Van juntas a otro par, con arista interna azul por disjunción de las rojas.

Por tanto todos los pares se agrupan en cuartetos con dos aristas internas del mismo color y dos cruzadas del otro color. No se afirma que las azules sean disjuntas si son cruzadas. Para la contradicción sólo hace falta que cada azul del cuarteto toque la última de sus dos rojas. Si son cruzadas, ambas azules tocan los dos pares con arista interna roja. Si son internas, las dos rojas cruzadas son disjuntas y cada una toca ambas azules. Por frescura, las dos azules de cada cuarteto deben llegar después de la última roja de ese cuarteto.

La última roja de toda la apertura debe ser entonces la de s a C. Hay al menos un cuarteto porque $d\ge5$. Tras la última roja que participa en un cuarteto sólo queda un turno azul, insuficiente para las dos azules exigidas. Contradicción. $\square$

## Si se permite tres en el vértice solitario

El [salto de cinco de AfwAllah](https://erdosproblemaday.com/submission/qpqjxx) desde m impar permite **tres** en el solitario, compensado por un mínimo del núcleo a lo sumo menos cuatro antes de los ajustes. El siguiente resultado usa ese mismo techo y no cubre el salto cinco, donde el número de aristas exteriores es impar.

**Proposición adicional.** Si m es impar, $d\equiv3\pmod4$ y $d\ge7$, la misma apertura impide el criterio incluso permitiendo tres en el solitario. Con el techo de dos de la primera proposición basta $d\ge3$ en estas clases de residuos.

**Prueba.** Como hay un número par de aristas exteriores y el número de las tomadas es impar, sigue habiendo una suelta roja. Con el techo de dos la prueba inicial llega a una partición de P en cuartetos, imposible porque $d-1\equiv2\pmod4$. Con el techo de tres, la suma de los ajustes del núcleo es al menos uno. Los ajustes impares son de nuevo a lo sumo uno por su cota por parejas y el tamaño del núcleo. En (2) se permite ahora $m-1$ y por tanto en (3) se necesita $t-k\ge0$.

Poner $h=a+2c+b-2$, el opuesto de la puntuación ya tomada en P. Es no negativo y paga todas las variaciones en las filas de P más las incidencias de la suelta en P. Además $k-a$ es par no negativo. En efecto, en cada tipo par exterior a núcleo hay cero, una o dos aristas ya tomadas y como máximo una roja. La identidad
$$
              0\le t-k=2R_{sC}-2+c+b-h-(k-a)
$$
exige $R_{sC}=1$, $c+b\in\{0,1\}$, $h\le c+b$ y $k=a$. En los tipos par a núcleo puede haber una sola roja tomada o bien una roja y una azul o bien ninguna. Toda otra posibilidad contribuiría positivamente a $k-a$.

Si $c+b=0$, hay exactamente una azul en s y $h=0$. Cada fila de par exterior tiene variación cero y la suelta evita P. Si la azul de s fuera hacia P, quedaría una única arista libre entre s y el par correspondiente. No podría emparejarse sin variación en P con una arista de otro tipo salvo con una arista del mismo par **hacia el núcleo**. En este caso $c=1$, $b=-1$, $a=k=1$. Hay un único tipo par a núcleo con una sola roja tomada. En su punto del núcleo la puntuación tomada es uno, pues no puede haber otra roja allí ni ninguna azul, ya que una azul de P a ese punto exigiría otra roja en el mismo tipo. La única arista libre de ese tipo tiene que emparejarse con otra arista del mismo punto del núcleo para no variar su puntuación, y además con la misma fila de P, imposible. Si la azul de s va en cambio al núcleo, $c=b=0$ y $a=k=2$. Hay dos tipos con una sola roja tomada en sendos puntos distintos del núcleo. Al menos uno evita esa azul de s. Para él vale la misma contradicción.

Si $c+b=1$ se tiene $c=1,b=0$ y ninguna azul en s. Con $h=0$ volveríamos a la partición imposible en cuartetos. Queda $h=1$, con $a=k=1$. Sea x el punto del núcleo con la única roja en un tipo par a núcleo incompleto y J el par correspondiente. En x la puntuación tomada es uno, por las mismas razones que antes. La arista restante de ese tipo no puede ser la suelta y ha de emparejarse con otra arista incidente en x. Si ésta fuera de otro par se gastarían dos unidades en P. Debe ser sx, gastando la única unidad en J. Por tanto no hay más variaciones en P, la suelta evita P y todas las aristas internas de los pares están tomadas. En efecto, una interna libre produciría variación en su fila y no es ninguna de las dos aristas que ya gastaron esa unidad.

Los pares distintos de J tienen puntuación tomada cero. Los cruces entre pares se siguen tomando en números pares porque, salvo el emparejamiento ya fijado en x, las aristas restantes se emparejan sin variación en P. En cada par distinto de J vemos como antes dos rojas y dos azules contadas por incidencias. Si su interna es roja, sus dos azules salen juntas hacia otro par. Si es azul, sus dos rojas salen juntas hacia otro par, pues sólo J admite una roja aislada al núcleo y en este caso no quedan incidencias azules para completar un tipo al núcleo de dos colores.

La interna de J es azul porque ya hay una roja a x. En J hay una o dos incidencias rojas y exactamente una azul más que rojas, así que además de la azul interna y la roja a x sólo cabe añadir una roja y una azul. No pueden aparecer cruces hacia los otros pares, pues éstos enviaban sus aristas en parejas del mismo color. La eventual roja y azul adicionales de J van al mismo punto del núcleo, completando un tipo. Así los pares distintos de J forman cuartetos como antes.

Hay al menos un cuarteto porque $d\ge7$. Cada azul que toca J llega después de la última roja de J. Si sólo hay una roja allí, la azul interna la toca. Con dos rojas, la interna toca ambas y la azul adicional también, pues comparte un extremo del núcleo con una y un extremo de J con la otra. Considerar ahora la última roja en un cuarteto. Después de ella quedan como rojas sólo la de s si aún no apareció y las de J pendientes, digamos j. Quedan a lo sumo $1+j$ turnos azules, pues se corta tras una roja. Hacen falta dos para el cuarteto y al menos j para J, contradicción. $\square$
