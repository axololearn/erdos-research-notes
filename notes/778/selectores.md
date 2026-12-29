# Dos partidas con ramas opuestas en el juego de grados

29 de diciembre de 2026 UTC. Parte (iii) de [Erdős 778](https://google-deepmind.github.io/formal-conjectures/src/FormalConjectures/ErdosProblems/%C2%AB778%C2%BB/). Los casos de dos y tres vértices los gana Alice directamente. La comparación general sigue abierta aquí. Se usa el pago de [intervalos](intervalos.md), pero se conserva la identidad de las dos ramas de una misma estrategia. Sin formalización ni revisión humana.

## Elección de un extremo

En $K_n$, $n\ge3$, Alice abre en rojo con $uv$. Poner $H=E(K_n)\setminus\{uv\}$. Cada jugador colorea una arista pendiente por turno hasta terminar. Elegir libremente, para cada posible entero $d\ge1$, uno de $u,v$, que llamaremos $a(d)$, y escribir $b(d)$ para el otro.

**Proposición.** Bob tiene una estrategia tal que, si aún gana Alice, necesariamente existe un $d\equiv n-2\pmod 2$, $1\le d\le n-2$, con todo lo siguiente.

* $a(d)$ es el único máximo rojo y tiene grado $(n+d)/2$.
* $b(d)$ alcanza el máximo azul y tiene grado azul $(n+d-2)/2$. Puede haber otros vértices que también lo alcancen.
* En $H$ las puntuaciones, grados rojos menos grados azules, son $d,-d$ respectivamente en $a(d),b(d)$ y pertenecen a $[1-d,d-1]$ en los otros vértices.

Cuando $|H|$ es impar hay además una arista azul $h$ interior a los otros vértices. Sus dos extremos tienen puntuaciones en $[1-d,d-3]$ en $H$. Por tanto $d\ge2$ en ese caso. La selección se fija antes de las respuestas. No se afirma que Bob pueda elegir a la vez d.

## Acoplamiento

Después de cualquier prefijo terminado en una jugada roja, poner $E$ igual a las aristas pendientes, $l=\lfloor|E|/2\rfloor$. Una estrategia determinista S de Alice para la continuación asigna una respuesta roja a cada jugada azul, salvo la última si el número de aristas es impar. Por rama se entiende la sucesión completa de jugadas de una partida en que se sigue S.

**Lema.** Dadas dos estrategias S y T de Alice en esta posición, hay una rama de cada una cuyos conjuntos de aristas rojas nuevas A y B son disjuntos. Ambos tienen l aristas. Si $E\ne\varnothing$, la primera azul en la rama de S puede prescribirse arbitrariamente. Si $l>0$, la primera azul en T es la primera respuesta roja en S.

**Prueba.** Dar a S una primera azul arbitraria r. Tras cada respuesta roja de S alimentar con ella como azul a T. Devolver como azul a S la respuesta roja de T si es nueva. Siempre hay exactamente una azul extra en S respecto de las rojas de T después de cada jugada azul en S. Si T responde con esa extra, al terminar su respuesta ambas ramas han usado el mismo conjunto y con colores opuestos. Se elige entonces una azul libre cualquiera para S, si queda alguna. Así cada roja de S siempre está libre en T, las rojas de T son azules en S, y las rojas de S son azules en T. Con $2l$ aristas se termina justo cuando T consume la extra por última vez. Con $2l+1$ aristas la última azul en S deja en T una única libre, la extra vigente, y se juega azul también en T. Esto incluye $l=0$. $\square$

Este es el uso de la arista adicional del robo de estrategia con una elección libre en cada coincidencia. Por ejemplo, si se fijan de antemano las estrategias y al escoger una nueva extra se quiere siempre una incidente en u, cada vez que sea posible se puede exigirlo.

## Por qué se fijan los extremos

Aplicar el lema a $E=H$. Sea x la puntuación en H en la rama de S y denotemos por la misma letra a una arista y a su vector de incidencias. En la rama de T la puntuación es $-x-2h$, con $h=0$ si $|H|$ es par. Poner $e=uv$, $F(y)=\max y+\min y$. En el completo, ganar en rojo es tener $F\ge2$, por paridad. Si ambas ramas dan victoria roja,
$$
 2\le F(x+e),\qquad F(x-e+2h)\le-2.
$$
Cada coordenada aumenta F a lo sumo lo que aumenta ella misma. Por monotonía,
$$
 4\le F(x+e)-F(x-e+2h)\le F(x+e)-F(x-e)\le4.
$$
De ahí $F(x+e)=2$, $F(x-e)=-2$. El máximo y el mínimo de $x+e$ son, cada uno, los de $x-e$ aumentados en dos. Para que esto pase, ya en $x-e$ hay un máximo en $\{u,v\}$ y todavía en $x+e$ hay un mínimo en $\{u,v\}$. Si $d=\max(x_u,x_v)$, resulta $\min(x_u,x_v)=-d$ y los demás valores de x están en $[1-d,d-1]$. Hay al menos otro vértice, luego $d\ge1$. La misma cuenta en la rama de T fija allí las puntuaciones extremas en los dos extremos de e. Si h fuera incidente en un extremo de e, al pasar de $x-e$ a $x+e$ después de añadir $2h$ al primero, sólo una de las coordenadas podría aumentar, en dos, insuficiente para el incremento de cuatro. Así h es interior y el d en ambas ramas es el mismo. Intersectando los dos intervalos exigidos para $x_i$ y $-x_i-2$ se obtiene la mejora en los extremos de h.

Tomar ahora $S=T$. Si S garantiza victoria estricta, en una de las dos ramas su máximo rojo es $a(d)$, pues los signos en los dos extremos se intercambian. Si S permite una rama sin victoria, esa rama ya cumple la disyunción buscada por Bob. Toda estrategia S admite así alguna réplica adecuada. La determinación por inducción hacia atrás del juego finito con la disyunción como objetivo de Bob da una estrategia de Bob que funciona contra toda S. Esto prueba la proposición.

## Selecciones por ramas enteras

De hecho, en los subconjuntos A de H de tamaño l que dan victoria roja, unir dos subconjuntos si son disjuntos. Bob puede forzar que toda victoria roja esté en **cualquier** conjunto de vértices que corte cada arista de este grafo. La prueba con $S=T$ es la misma. Las aristas sólo unen ramas de la forma anterior con las orientaciones opuestas. Para $|H|$ par son parejas de complementarios. Para $|H|$ impar cada pareja deja un hueco azul común y una rama puede pertenecer a varias parejas.

Con una primera respuesta azul r prefijada y suponiendo que Alice dispone de victoria en el juego original, Bob todavía puede exigir todas las condiciones de la proposición salvo la orientación. En efecto, tomar cualquier S tras r y emparejarla con una T ganadora en toda H. Si S gana la rama emparejada, ambas ganan, lo cual basta para exigir las condiciones sin orientación y aplicar determinación. No basta este argumento para imponer también $a(d)$ tras r, pues la rama con el extremo deseado puede comenzar en T con una azul distinta de r.

Hay una restricción adicional, también señalada en la [revisión 33](../review-778-33.md). Para un selector fijado, llamar R al conjunto de primeras azules después de las cuales Bob no puede imponerlo. Toda estrategia de Alice que lo refuta tras $r\in R$ debe contestar fuera de R. Si contestase en $f\in R$, acoplarla con otra estrategia que lo refuta tras f. Por el lema ambas ramas refutarían el selector con orientaciones opuestas y el mismo grado máximo, imposible. Por simetría R es unión de órbitas de las permutaciones que fijan u y v individualmente.

## Extensión a prefijos de puntuación dos concentrada

Tras cualquier prefijo terminado en roja que deje puntuación $2\delta_z$ en un vértice z y cero en todos los demás, Bob puede elegir entre dos restricciones sobre las victorias que aún permita a Alice. Para $n\ge3$, en una de ellas z debe ser máximo rojo **con ventaja de al menos dos grados rojos sobre cualquier otro vértice**. En la otra z debe alcanzar el máximo azul. En ambos casos Alice sólo puede ganar por un grado. En órdenes $n\equiv3\pmod4$ hay que permitir también en ambas restricciones la puntuación final $2\delta_z$.

En efecto, para dos ramas ganadoras repetir la cadena anterior con $e=2\delta_z$. Si $h$ contiene z, el aumento posible es a lo sumo dos en lugar de cuatro. Como variar z entre $x_z-2$ y $x_z+2$ aumenta F exactamente en cuatro, todo este intervalo está por encima del máximo de las demás coordenadas o por debajo de su mínimo, salvo el caso en que todas las demás coincidan. En ese caso la igualdad $F(x)=0$ implica que su valor común es $-x_z$. La puntuación final en z tiene la misma paridad que la del resto. Si $|x_z|\ge1$ se vuelve a uno de los dos intervalos anteriores. Si $x_z=0$ necesariamente $h=0$ por la suma de puntuaciones nuevas, y z pasa de cero a dos, ventaja de un solo grado rojo.

Por tanto el enunciado de ventaja dos exige excluir esta excepción. Si $x=0$ y $h=0$, todos los grados pendientes son pares, $n$ es impar y el número de aristas pendientes es par. Como se partió de un número impar de aristas tomadas, esto exige $n\equiv3\pmod4$. **En esa clase se permite como alternativa adicional en ambas selecciones la puntuación final $2\delta_z$**, con ventaja de un grado rojo en z. En los demás casos, aplicando el mismo razonamiento en la otra rama y observando que el valor de z antes de añadir dos es el opuesto y no es cero, el acoplamiento invierte la posición de z, de modo que una rama lo deja como máximo rojo con ventaja de al menos dos grados y la otra lo deja entre los máximos azules. La determinación da la restricción elegida.

Este último prefijo ocurre, por ejemplo, con las rojas zu y zv frente a la azul uv. La excepción efectivamente ocurre en $K_3$.
