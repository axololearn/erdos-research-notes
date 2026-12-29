# Crecimiento forzado en la segunda semirrecta

Resultado parcial para [Erdős 195](https://erdosproblemaday.com/problem/195), 29 de diciembre de 2026 UTC. Usamos las [dos colas binarias opuestas de Davis](https://github.com/1337isnot1337/solved-conjectures/blob/675654f67f240d08a3d9f348ec715cf3192c9b31/research/erdos-195-signed-monotone-progressions/SPLIT-TAILS.md). La [obstrucción de la primera semirrecta](umbral.md) estudia el caso en que sólo se han puesto elementos de la primera. Aquí intercambiamos el lado del prefijo, manteniendo el orden de las colas.

**Actualización.** El [descenso](descenso.md) y la [revisión del umbral](../review-195-10.md) descartan el caso de cobertura arbitraria. El cálculo de los grupos de reflexión queda como paso hacia esa obstrucción.

## Modelo y resultado

Un prefijo finito P va seguido de los enteros libres no negativos en un orden binario T y luego de los enteros libres negativos en el orden inverso de T. Un orden binario elige en cada clase módulo $2^j$ cuál de sus dos hijos módulo $2^{j+1}$ va primero. Se compara en el primer nivel de separación. Suponemos que el orden completo no contiene una progresión aritmética de cuatro términos en orden, para ningún paso no nulo.

Supongamos primero que P sólo contiene negativos. Escribir $S=\{s\ge0:-1-s\in P\}$. Si $[0,m-1]\cap\mathbb Z\subseteq S$ y $m\ge10$, poner $Q=2^D$ la mayor potencia de dos tal que $10Q\le m$. Escribir $F_0=0,F_1=1,F_{i+2}=F_{i+1}+F_i$ y $\phi=(1+\sqrt5)/2$. Entonces
$$
 \max S\ge (m-2Q)Q,\qquad |S|\ge F_{2D+2}.
$$
En particular el radio es $\gg m^2$ y el número de términos es $\gg m^{\log_2(\phi^2)}$, con exponente mayor que 1.388. Para todo real fijo $p\ge0$ se tiene además
$$
 \sum_{s\in S}(1+s)^p \gg_p m^{p+\log_2(1+2^p\phi)}.                 \tag{1}
$$
No se exige un orden binario dentro del prefijo ni se acota la longitud de sus huecos.

## Una reflexión obligatoria

Usar en las coordenadas s el árbol que ordena la cola negativa. El cambio $s\mapsto-1-s$ transporta cada nodo binario a otro nodo y conserva la separación por niveles. En un nodo llamemos E al primer hijo y B al segundo en ese árbol. Sea y el **máximo numérico** de $S\cap B$ si existe. Para cualquier $x\in S\cap E$ tal que $2x<y$ resulta
$$
                            2y-x\in S\cap E .                         \tag{2}
$$

En efecto, si la etiqueta de y precede a la de x, los índices
$$
                         y,\ x,\ 2x-y,\ 3x-2y
$$
dan una progresión ordenada. Los dos últimos índices son negativos, es decir, sus etiquetas son no negativas y están libres. Sus ramas son B y E y en esa primera cola B precede a E. Por tanto la etiqueta de x precede a la de y en P. En la progresión $x,y,2y-x,3y-2x$ el último índice está en B y supera a y, así que está libre. Si el tercero también estuviera libre, en la cola negativa E precedería a B, otra contradicción. De hecho el tercero se tuvo que poner antes que y. Esto prueba (2).

## Propagación en un camino

En el árbol hasta el módulo Q, cada hoja contiene un elemento de $[0,Q-1]$ y uno de $[m-Q,m-1]$ en S. Fijar una hoja y recorrer el camino desde la raíz. Numerar sólo las ocasiones en que se entra por E, empezando en uno. Si hay h ocasiones, denotar por $Y_i$ el máximo en B del nodo justo antes de la ocasión i. Entonces $Y_1\ge m-Q$ si existe, y
$$
                         Y_{i+1}\ge 2Y_i-Q .                         \tag{3}
$$
En efecto, al entrar por E se puede reflejar un $x\in[0,Q-1]$ hacia **cualquier** hoja r dentro de E. Basta tomar $x\equiv 2Y_i-r\pmod Q$ en ese intervalo. Dicho x cae en E, porque en el módulo del hijo $2Y_i-r\equiv r$. Se cumple $2x<Y_i$ por la cota de partida, válida en todos los nodos. La reflexión pertenece a S por (2). Tomar r en el B de la siguiente ocasión, que está dentro del E actual aunque se hayan interpuesto pasos por B. Se obtiene (3). En particular $Y_i\ge Q+2^{i-1}(m-2Q)$. El mismo reflejo en el último paso hacia la propia hoja da un índice al menos $Q+2^h(m-2Q)$ si $h\ge1$. Para $h=0$ basta el índice del intervalo final original. El camino que siempre entra por E prueba la cota del radio.

## Cuántas copias caben

Comenzamos con un elemento de $[3Q,4Q-1]$ en cada hoja. Se le llama grupo inicial. En la ocasión i del camino, cada hoja dentro del E elegido recibe por reflexión el grupo inicial y los grupos creados en **todas** las ocasiones anteriores hasta $i-2$ inclusive. Para $i=1,2$ sólo se usa el inicial.

Justificamos por inducción esta regla de recuento simultáneo, que usa los elementos ya existentes en S. El mapa $r\mapsto 2Y_i-r\bmod Q$ permuta las hojas en E. Dos hojas de ese E tienen el mismo camino hasta ese paso. Todos los grupos anteriores que hay que reflejar existen por tanto en la hoja de origen, con los mismos máximos $Y_j$. Los elementos iniciales cumplen $2x<8Q<Y_i$. Los otros índices a reflejar están entre $3Q$ y $2Y_{i-2}-3Q$ pues cada grupo anterior se creó reflejando índices al menos $3Q$. Por (3),
$$
             2x\le4Y_{i-2}-6Q<4Y_{i-2}-3Q\le Y_i .
$$
Así todos pueden reflejarse. La reflexión es inyectiva. Cada índice nuevo está entre $3Y_i/2$ y $2Y_i-3Q$, con desigualdad estricta por abajo. Supera el grupo inicial y, para $i\ge2$, supera incluso $2Y_{i-1}$ por (3) y $Y_{i-1}\ge9Q$. Ningún elemento se vuelve a contar en una hoja.

El número de elementos nuevos por hoja en la ocasión i es por tanto $F_i$ si se toma exactamente la cantidad indicada, ya que $1+\sum_{j=1}^{i-2}F_j=F_i$ para $i\ge2$. La hoja contiene al menos $F_{h+2}$ elementos. Hay exactamente $\binom{D}{h}$ hojas con h elecciones de E aunque las preferencias dependan del nodo. La suma de estas cotas es $F_{2D+2}$, por la identidad $\sum_h\binom{D}{h}F_{h+k}=F_{2D+k}$ que se demuestra por inducción con la regla de Pascal.

Para $h>0$, los $F_h\gg\phi^h$ elementos del último grupo son de tamaño $\gg 2^h m$. Para $h=0$ usar el grupo inicial y $Q>m/20$. Por el binomio, el miembro izquierdo de (1) es al menos una constante dependiente sólo de p por
$$
                        m^p(1+2^p\phi)^D .
$$
Esto da (1). ∎

## Aplicación a prefijos mixtos

Si P cubre $[-B,-1]$ y tiene a términos no negativos, tomar q la menor potencia de dos mayor o igual a $2(a+1)$. En al menos $q/2$ clases módulo q no se ha usado ningún no negativo. En cada una sustituir $r+qj$ por j con $0\le r<q$. Se conserva el modelo y se cubren al menos $m=\lfloor B/q\rfloor$ etiquetas negativas iniciales. Si $B\ge10q$, aplicando los resultados anteriores en esas clases y sumando el recuento se deduce
$$
 \max_{v\in P}|v|\gg B^2/(a+1),\qquad
 |P|\gg B\,(B/(a+1))^{\log_2(\phi^2)-1}.
$$
Para la magnitud, un índice local s da la etiqueta $r-q(1+s)$ de valor absoluto al menos $qs$. Se ha usado $2(a+1)\le q<4(a+1)$. En particular, para la [condición de empalme](empalme.md) con el lado no negativo acotado independientemente de B no bastaría una longitud lineal en B. Esta cota no impide longitudes mayores ni decide la existencia general de la enumeración.

Un [programa independiente](../../experiments/195/second.py) comprueba sustituciones, separación y recuentos en árboles finitos. Los árboles de ese control simulan las reflexiones obligatorias. No se afirma que procedan de prefijos admisibles.
