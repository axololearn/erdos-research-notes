# Dos caminos cuyos extremos difieren en dos unidades

29 de diciembre de 2026 UTC. Tercer cambio del 475. [Comparación con antecedentes](frontera.md), [reducción por intervalos](dilatacion.md) y [verificador](../../experiments/475/onda.py).

## 1. Resultado

Sea $p=2m+1$ impar, incluso compuesto. Se pueden multiplicar las etiquetas por una unidad antes de comprobar las hipótesis. Representarlas en $[-m,m]$. Sea A un conjunto de etiquetas no nulas de suma **entera** cero. Supóngase que para algún $5\le d<m$ se cumple lo siguiente.

* Se usan las dos etiquetas $\pm m$.
* Entre las etiquetas de magnitud a lo sumo d se usan todas salvo $d$ y $2-d$.
* Listar en orden decreciente las magnitudes estrictamente entre m y d que aparecen en A. Una magnitud es doble si aparecen ambos signos y simple si aparece sólo uno. Toda racha maximal de magnitudes simples en esa lista tiene longitud par y, al partirla en parejas consecutivas, las dos etiquetas de cada pareja tienen signos opuestos. Se omiten de la lista las magnitudes ausentes por completo.

Entonces A se puede ordenar con todas las sumas de prefijos de longitud positiva distintas.

Por ejemplo, para seis omisiones sin parejas de opuestos, se puede quitar
$$
              d,\quad 2-d,\quad a,\quad -a-1,\quad b,\quad -b-1
$$
si $5\le d<a<a+1<b<b+1<m$. Esto permite dos parejas con la misma suma y una tercera con el doble de esa suma y de signo contrario, con la restricción indicada sobre las magnitudes después de escalar. También se pueden quitar más parejas de magnitudes consecutivas superiores, cada una con signos opuestos y con suma total cero entre todas las parejas adicionales. La proposición no cubre seis omisiones arbitrarias.

## 2. Construcción en las magnitudes grandes

El núcleo de §3 da dos caminos U y V en $[0,d]$ partiendo de cero, simples y con pasos tales que U y el negativo de V aportan juntos exactamente las etiquetas exigidas hasta d. En particular V acaba dos unidades por encima de U.

Comenzar dos caminos X e Y en cero. Leer de mayor a menor las magnitudes estrictamente entre m y d de la lista. En cada camino se usan signos alternados empezando en positivo. Para una magnitud doble se da un paso de esa magnitud en ambos caminos, con el mismo signo. Si hay una sola etiqueta e de esa magnitud se usa e en X o bien $-e$ en Y. Cuando los signos que tocarían en X e Y coinciden, exactamente una de estas dos opciones mantiene la alternancia.  Al empezar cada pareja el signo esperado es común. Una vez situado el primer paso, se coloca el segundo en el mismo camino, recuperando la coincidencia.

Cada camino alternado de magnitudes estrictamente decrecientes queda en $[0,m-1]$, con cada vértice nuevo estrictamente entre los dos anteriores desde el segundo paso. Desde su posición final le queda un intervalo libre de longitud al menos d en el sentido del siguiente paso, pues el último paso tenía magnitud mayor que d. Si no dio pasos dispone de $[0,m-1]$. El signo esperado vuelve a coincidir en ambos. Si es positivo prolongar X e Y por U y V respectivamente. Si es negativo prolongarlos por $-V$ y $-U$. Son extensiones simples y los pasos de X junto con los opuestos de los de Y cubren todo A salvo $\pm m$. Por la hipótesis de suma entera cero, X e Y tienen el mismo punto final. Luego
$$
                        X,\quad m,\quad -\operatorname{rev}(Y),\quad -m
$$
recorre un ciclo simple con las etiquetas de A. Las posiciones de la segunda mitad son las de Y trasladadas en m y recorridas al revés, disjuntas de las de X. El último paso vuelve al cero inicial.

## 3. Una pareja pequeña de magnitudes a distancia dos

Para $d\ge6$ usar en V las magnitudes $d,d-1,d-3,d-4,\ldots,1$ con signos alternados desde positivo. Es un camino simple en $[0,d]$ por el argumento anterior. En U se piden los mismos pasos sustituyendo el primero, d, por $d-2$. Hay que cambiar también el orden para conservar la simplicidad. Para $d=5$ usar directamente $U=(3,2,-4,1)$ y $V=(5,-4,2,1)$.

Para $6\le d\le17$ valen las filas siguientes, que se verifican sumando.

~~~
 d    U
 6    4 -2 3 1 -5
 7    5 -3 2 -1 4 -6
 8    6 -2 3 -4 5 -7 1
 9    7 -1 2 -5 6 -8 4 -3
10    8 -6 7 1 -9 5 -2 3 -4
11    8 2 -5 4 -7 9 -10 6 -3 -1
12    10 -8 9 -6 7 -11 5 3 -2 -4 1
13    11 -9 10 -5 6 -12 8 -3 4 -7 2 -1
14    12 -10 11 -6 7 -13 9 -2 3 -8 1 5 -4
15    13 -11 12 -7 8 -14 10 -5 4 2 -9 6 -1 -3
16    14 -12 13 -10 11 -15 7 5 -4 -2 3 1 -8 9 -6
17    15 -13 14 -11 12 -16 10 -7 8 -9 6 4 -5 2 -3 -1
~~~

## 4. Las ocho progresiones

Escribir $d=r+8t$ con $18\le r\le25$. En la tabla siguiente se da el tipo y la cola de U, en pasos literales con signo.

~~~
 r    tipo  cola
18     A    5 3 -2 1 -4 7 -6
19     A    8 -5 6 -3 -1 2 4 -7
20     B    7 -2 1 3 -6 5 -4
21     B    8 -3 2 -1 4 -7 6 -5
22     A    11 -8 7 -2 1 -4 9 -10 3 5 -6
23     C    6 4 -9 10 -7 8 -5 2 -1 -3
24     B    11 -6 7 -8 9 -10 5 1 -2 3 -4
25     B    12 -7 8 -9 10 -11 6 -1 2 -3 4 -5
~~~

U comienza por el bloque inicial de su tipo y sigue con t copias del bloque periódico. Las filas de esta segunda tabla dan **índices**. Un índice i del bloque inicial representa magnitud $d-i$, y del bloque periódico de número $j=0,\ldots,t-1$ representa $d-8j-i$. Cada bloque alterna signos empezando en positivo.

~~~
     inicial                      periódico
 A   3 8 9 6 2 1 7 10 5 4         13 18 15 16 17 14 11 12
 B   2 4 5 6 3 1 7 12 11 10 9 8   13 18 19 20 17 14 15 16
 C   2 8 11 12 7 1 5 6 3 4 9 10   13 14 15 20 17 18 19 16
~~~

Los índices iniciales son una permutación de 1 hasta h, con $h=10$ en A y 12 en B y C. Los siguientes bloques cubren consecutivamente los índices hasta $h+8t$. El índice 1 lleva signo negativo, el 2 positivo y los demás positivo exactamente en índices impares. Las colas contienen de uno a $r-h-1$ con el signo correspondiente a cada índice $d-\text{magnitud}$. Esto comprueba las etiquetas.

## 5. Simplicidad en las ocho progresiones

Escribir $[k]=\{0,\ldots,k\}$ en este apartado. Tras el bloque inicial y j bloques periódicos, poner $z=4j$. Las posiciones ocupadas son $L\cup(d-H)$ y la posición actual es x como sigue.

| Tipo | L | H | x |
|---|---|---|---|
| A | $[5+z]$ | $([4+z]\setminus\{2\})\cup\{6+z\}$ | $3+z$ |
| B | $[6+z]$ | $[6+z]\setminus\{1\}$ | $4+z$ |
| C | $[7+z]\setminus\{5+z\}$ | $[6+z]\setminus\{3\}$ | $4+z$ |

Para comprobarlo registrar alternadamente el déficit respecto de d y la posición ordinaria, empezando en cero. Un índice i lleva el registro w a $i-w$ en el bloque inicial y a $i+8j-w$ en el periódico. Se obtienen los registros siguientes, con z añadido a cada término de la columna periódica.

~~~
     inicial                      periódico antes de añadir z
 A   3 5 4 2 0 1 6 4 1 3          10 8 7 9 8 6 5 7
 B   2 2 3 3 0 1 6 6 5 5 4 4       9 9 10 10 7 7 8 8
 C   2 6 5 7 0 1 4 2 1 3 6 4       9 5 10 10 7 11 8 8
~~~

Las posiciones impares amplían H y las pares L, sin repetir y dando exactamente la fila de la tabla para $z+4$ en cada transición. Las dos zonas permanecen disjuntas pues $d\ge18+8j$ tras j bloques.

Al terminar las repeticiones restar $4t$ a la posición. La cola produce las siguientes posiciones nuevas, todas distintas y evitando las ocupadas según la tabla anterior.

~~~
18    8 11 9 10 6 13 7
19    11 6 12 9 8 10 14 7
20    11 9 10 13 7 12 8
21    12 9 11 10 14 7 13 8
22    14 6 13 11 12 8 17 7 10 15 9
23    10 14 5 15 8 16 11 13 12 9
24    15 9 16 8 17 7 12 13 11 14 10
25    16 9 17 8 18 7 13 12 14 11 15 10
~~~

Esto prueba la simplicidad y completa el argumento. El [programa](../../experiments/475/onda.py) vuelve a comprobar directamente el núcleo para d de 5 a 1200 y el ciclo completo para las 23 751 elecciones del ejemplo con m de 10 a 35. La inducción por bloques es la parte que cubre d arbitrariamente grande.

## 6. Parejas también por debajo de la diferencia dos

Para $d\ge6$ se puede ampliar la segunda condición de §1. En la lista
$$
                V=(d,-(d-1),d-3,-(d-4),\ldots)
$$
escoger parejas disjuntas de posiciones consecutivas. Se admite que, además de d y $2-d$, se omitan los **opuestos** de las entradas elegidas, manteniendo todas las otras hipótesis, incluida la suma entera cero. Basta borrar dichas parejas de V. La magnitud desciende y los signos siguen alternando desde positivo, así que el camino resultante sigue siendo simple en $[0,d]$. U se conserva. La diferencia de posiciones finales puede cambiar, pero la igualdad al terminar los caminos completos en §2 se deduce directamente de la suma entera cero. Reflexión e intercambio conservan exactamente los pasos exigidos también en este caso.

En particular en el ejemplo de seis omisiones se puede permitir a cada una de las dos parejas $a,-a-1$ y $b,-b-1$ estar a cualquier lado del núcleo de magnitudes $d-2,d-1,d$. Si una pareja $a,-a-1$ está por debajo, se requiere $a+1\le d-3$ y $a\equiv d\pmod2$. En efecto las magnitudes inferiores o iguales a $d-3$ llevan signo positivo en V si su diferencia con d es impar, de modo que V contiene consecutivamente $a+1,-a$. Se mantiene la disjunción de las magnitudes de ambas parejas y se exige que las dos sean menores que m.

**Ampliación del control.** Tras la [primera revisión](../review-475-onda.md), la función de construcción filtra también las magnitudes superiores totalmente ausentes y admite la supresión de parejas en V. El verificador recorre además los 25 350 ejemplos con al menos una pareja inferior, m entre 10 y 35 y las paridades y separaciones prescritas. Para controlar las ausencias completas se fijó $m=d+8$ con d entre 18 y 25 o igual a 5 o 6. Se recorrieron las cuatro posibilidades de cada magnitud superior, conservando las elecciones de §1 con al menos una ausencia completa. Hay 1 680 casos. En cada uno se vuelven a comprobar las etiquetas y las sumas de los prefijos de longitud positiva. Estos controles no sustituyen el argumento general de §2.
