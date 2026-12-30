# Distancia a un orden binario por el número de ternas

29 de diciembre de 2026 UTC. Propuesta parcial para [Erdős 195](https://erdosproblemaday.com/problem/195). Se parte del argumento de separación cualitativa de [Montero Canete, §§2, 3 y 9](https://github.com/mocca95/erdos-195-inversions/blob/ee68391795c063966c165ba618d3b8928da4c310/centre.tex), que emplea el argumento de paridad de Sharma. Aquí interesa una desigualdad **lineal en el número de ternas**, con todos los niveles a la vez. Los órdenes iniciales pueden ser arbitrarios. No se presupone que eviten las progresiones de cuatro términos.

## 1. Enunciado

Sea $\prec$ un orden total de $[0,12N]\cap\mathbb Z$, con N entero positivo. Llamamos terna a un conjunto $\{x,x+h,x+2h\}$, $h>0$, cuyos términos están en ese orden o en el inverso para $\prec$. Sea $A_j(M)$ el número de ternas en $[0,M]$ con $\nu_2(h)=j$, y $A(M)=\sum_j A_j(M)$.

Un orden binario T fija, en cada clase módulo $2^j$, cuál de sus dos hijos módulo $2^{j+1}$ va primero. Se comparan dos etiquetas por el primer nodo donde se separan. Sea $D_j(N,T)$ el número de parejas de $[0,N]$ cuyo orden difiere entre $\prec$ y T y cuya diferencia tiene valoración j. Escribir $D(N)$ para la distancia de Kendall mínima a un orden binario, contando parejas y sin normalizar.

**Teorema.** Existe una constante absoluta C tal que se puede elegir un único T que satisface para todo j
$$
            D_j(N,T)\le C\left(A_j(12N)+A_{j+1}(12N)+A_{j+2}(12N)\right).       \tag{1}
$$
Por consiguiente
$$
                    A(N)/2\le D(N)\le 3C A(12N).                             \tag{2}
$$
Para la primera desigualdad basta observar que los tres términos de una terna alternan entre dos hijos, por lo que una de sus dos comparaciones consecutivas se aparta de T. Una pareja sólo puede ser consecutiva en dos ternas aritméticas.

## 2. La separación cualitativa que se usa

Recogemos la prueba de [Montero Canete](https://github.com/mocca95/erdos-195-inversions/blob/ee68391795c063966c165ba618d3b8928da4c310/centre.tex) con intervalos de un solo lado para precisar el alcance. Para una sucesión de órdenes de $[0,2m]$ con $m\to\infty$, si el número de ternas con $4\nmid h$ es $o(m^2)$, se pueden separar las paridades en $[0,m]$ suprimiendo $o(m)$ etiquetas. Separar significa que tras las supresiones una paridad precede íntegramente a la otra. La preferencia puede depender del orden. No se necesita que los órdenes de distintos intervalos sean compatibles.

Primero, en un intervalo de índices consecutivos sin ternas de paso impar ni de paso dos, las comparaciones de vecinos alternan. Toda pareja a distancia impar sigue la misma preferencia de paridad si se puede reflejar uno de los dos índices por el otro dentro del intervalo. En efecto, en cada triple $z-d,z,z+d$ con d impar los dos extremos están del mismo lado de z para el orden. Si fallase la preferencia de los vecinos, tomar el menor d que falla. Es al menos tres y todos los puntos interiores de la paridad de los extremos quedan del otro lado de z. Las comparaciones de los extremos con sus vecinos interiores a distancia dos tienen entonces sentidos opuestos al leer de izquierda a derecha. Pero son la primera y la última de d comparaciones alternadas, imposibilidad por ser d impar. En $[0,m]$ siempre cabe reflejar el índice menor por el mayor dentro de $[0,2m]$. Esto ya prueba la separación sin supresiones si no hay tales ternas.

Para la afirmación asintótica, si en una subsucesión se necesitaran al menos $\eta m$ supresiones para algún $\eta\in(0,1/5)$, tomar las primeras y últimas $\lceil\eta m/4\rceil$ etiquetas de cada paridad en $[0,m]$. Cada primer grupo precede a todo el último grupo de la paridad opuesta. De lo contrario, un corte justo antes del último miembro del primer grupo que falla separaría las paridades en el sentido opuesto con menos de $\eta m$ supresiones.

Fijar Y grande y $Q=\lfloor m/Y\rfloor$. Usar módulos $Q\le q<2Q$ sin factores primos menores que Y. Hay $\gg Q^2Y^{-1/3}$ pares de módulo admitido y clase residual v para m suficientemente grande según Y. En efecto, inclusión y exclusión da $Q\prod_{p<Y}(1-1/p)+O(2^Y)$ módulos, con producto sobre primos. Aparte de dos y tres, la suma de los recíprocos se acota por la de los enteros mayores que uno coprimos con seis, a lo sumo $(\ln Y)/3+O(1)$. La cota del producto se sigue tomando logaritmos y usando que la suma de cuadrados de recíprocos converge.

Para cualquiera de los cuatro grupos D, escribir $D(q,v)$ para su población en v. La estimación de muestreo es
$$
      \sum_{q}\sum_{v\bmod q}\left(D(q,v)-|D|/q\right)^2
                           \ll (Q+m/Y)|D| .                                  \tag{3}
$$
En efecto, con $G(t)=\sum_{n\in D}\exp(2\pi i nt)$ la suma es $\sum_q q^{-1}\sum_{i=1}^{q-1}|G(i/q)|^2$. Cada fracción reducida tiene denominador $l\ge Y$ y peso a lo sumo $3/l$. Para $V\le l<2V$ las fracciones distan al menos $1/(4V^2)$ en el círculo. Usando arcos disjuntos de esa longitud centrados en ellas, cada valor central de $|G|^2$ se acota por el promedio en el arco más la integral del valor absoluto de la derivada. Por Parseval y Cauchy, la suma sin pesos es a lo sumo $(4V^2+4\pi m)|D|$. Multiplicar por $3/V$ y sumar para $V=2^iY\le2Q$ da (3).

Perder uno de los cuatro grupos en una clase cuesta al menos $(|D|/(2Q))^2$ en (3). Entre todos se pierden $O_\eta(Q^2/Y)$ clases, menos de la mitad del total si Y es suficientemente grande. Quitar también toda clase cuya progresión en $[0,2m]$ contiene una terna de paso q por un impar o de paso $2q$. Los módulos son impares y cada terna perjudica a $O_Y(1)$ clases, pues $h/q$ es un entero acotado en términos de Y y q fija el residuo. Se quitan así $o_Y(m^2)$ clases. En una de las restantes, las comparaciones de paridades de los índices de la progresión cumplen la preferencia ya probada para todas las parejas de paridad opuesta dentro de $[0,m]$. Como q es impar, esto separa las dos paridades originales. Pero la clase encuentra a los cuatro grupos, que exigían las dos preferencias contrarias. Queda probada la separación.

## 3. Del control cualitativo a la desigualdad lineal

Probaremos para la raíz de $[0,m]$ la cota
$$
                \min_T D_0(m,T)\le C\sum_{i=0}^{2}A_i(12m).                  \tag{4}
$$
Si fallase para toda C, habría una sucesión con el lado izquierdo mayor que un múltiplo tendiente a infinito de la suma $a=\sum_{i=0}^{2}A_i(12m)$. Por el caso exacto de §2, en esa sucesión $a\ge1$, por lo que $m\to\infty$ y $a=o(m^2)$.

Aplicar §2 a $[0,6m]$ y por separado a cada una de sus dos paridades, en índices consecutivos de paso dos. Para la paridad impar los índices son de cero a $3m-1$ y el doble del último índice todavía se proyecta dentro de $[0,12m]$. El paso de una terna de índices se multiplica por dos, de modo que bastan las valoraciones cero, uno y dos en las coordenadas originales. Hay preferencias para los tres nodos de los dos primeros niveles y un conjunto excepcional E de $o(m)$ etiquetas en $[0,6m]$ que deja todas esas comparaciones correctas fuera de E.

Para una etiqueta u de $[0,2m]$, contar en ese mismo intervalo las parejas incorrectas que la contienen, separando los dos niveles. Es incorrecta una pareja si contradice la preferencia fijada en su nodo. Se llama pesada a u cuando alguno de los dos recuentos es al menos $m/16$. Afirmamos que hay $O(a/m)$ etiquetas pesadas.

En efecto, fijar u y uno de sus niveles pesados. Por cada vecino v de una pareja incorrecta en ese nivel poner $x=\min(u,v)$, $y=\max(u,v)$, $z=2y-x$, $w=3y-2x$. Estas cuatro etiquetas están en $[0,6m]$ y alternan entre los mismos dos hijos. Si $x,y,z$ es terna, ya hay una terna con u. De lo contrario la comparación y,z también es incorrecta, porque las dos comparaciones reales alternan igual que las preferencias prescritas.

* Si $u=x$, la pareja y,z es ajena a u. Para que sea incorrecta, y o z pertenece a E. Al variar $v>u$, cada una de esas expresiones es inyectiva.
* Si $u=y$, se obtiene una terna con u cuando $y,z,w$ es terna. En otro caso z,w es incorrecta y ajena a u. Al variar $v<u$, tanto z como w son inyectivas, así que de nuevo se pierde a lo sumo $2|E|$ valores de v.

Por tanto, para cada u pesada hay al menos $m/16-4|E|$ vecinos que dan una terna con u y v, o la terna $y,z,w$ que contiene u y recupera v mediante $v=2y-z$. Una terna dada puede venir de como máximo dos valores de v en las dos formas que usan $x,y,z$ y de uno en la forma que usa $y,z,w$. Sumando en u cada terna se cuenta con a lo sumo tres etiquetas u. Esto prueba la afirmación.

Finalmente, tomar en $[0,m]$ una pareja incorrecta $x<y$ de paridades opuestas y poner $z=2y-x$. Si hay terna, cargarle la pareja, que se recupera de los dos primeros términos numéricos. En otro caso y,z es también incorrecta. Afirmamos que alguno de $x,y,z$ es pesado. De lo contrario, x y z están en hijos distintos módulo cuatro de su propia paridad, pues $y-x$ es impar. Si la paridad de x se prefiere a la de y, entonces y precede realmente a ambos. Sea u el de x,z cuyo hijo módulo cuatro va primero dentro de esa paridad. Todos salvo menos de $m/16$ de los miembros del otro hijo en $[0,2m]$ siguen a u. Cada uno de ellos da una pareja incorrecta con y en la raíz, haciendo pesada a y, pues el hijo tiene al menos $\lfloor(2m+1)/4\rfloor$ etiquetas. Si la paridad de y es la preferida, y sigue a x y z. Usar ahora el último hijo de la paridad de x,z y los miembros del primero que preceden a su representante. Se da la misma contradicción.

Cada etiqueta pesada interviene en $O(m)$ elecciones de $x,y$ en cualquiera de los tres puestos. Luego la preferencia elegida en la raíz deja $O(a)$ parejas incorrectas, contradicción. Esto prueba (4).

## 4. Suma por niveles y aplicación a una semirrecta

En cada nodo módulo $q=2^j$ que contenga al menos dos etiquetas de $[0,N]$, escribir sus etiquetas como $r+qk$ con $0\le r<q$ y $0\le k\le m=\lfloor(N-r)/q\rfloor$. Para aplicar (4) basta llegar hasta $r+12qm\le12N$. Las preferencias se eligen independientemente. En un nivel fijo, las ternas cargadas por distintos nodos se encuentran en clases disjuntas, y sus pasos tienen valoración j, $j+1$ o $j+2$. Así se obtiene (1) al sumar sobre nodos. La suma sobre niveles cuenta una misma terna a lo sumo tres veces y da (2).

**Corolario.** En una enumeración unilateral de una semirrecta, supóngase que los índices de cero a m han aparecido en los primeros s turnos, con $m\ge1$. Para todo $N\ge4s$ hay $\gg mN$ ternas dentro de $[0,12N]$ con paso no divisible por ocho. En efecto, sea cual sea la preferencia en la raíz, ya han aparecido al menos $m/2$ miembros de la paridad tardía y faltan al menos $N/2-s\ge N/4$ de la paridad temprana. Aplicar (1) para $j=0$. Se puede contar s también en una enumeración completa de los enteros al restringirla a cualquiera de las semirrectas, o a los índices de una progresión aritmética unilateral.

Esta cota sólo fuerza ternas. Cuando los primeros m índices tardan mucho en aparecer, $mN$ puede ser mucho menor que $N^2$. La desigualdad de Kendall no implica por sí sola que una de esas ternas se prolongue en orden a cuatro términos.
