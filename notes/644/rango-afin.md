# Una cuarta parte de k ecuaciones de paridad en un suelo de tamaño arbitrario

Resultado parcial para [Erdős 644](https://erdosproblemaday.com/problem/644). 29 de diciembre de 2026 UTC. Es una extensión del [primer argumento de paridad](paridad.md) y usa su lema de intercambios. Los sistemas de ecuaciones se consideran sobre el cuerpo de dos elementos.

## Enunciado

Sean $V$ un conjunto finito de n puntos, $x_v$ vectores binarios, $y_v=(1,x_v)$ y $S=(k\bmod 2,s)$. Denotar la suma de las columnas aumentadas sobre A por $y(A)$. Supongamos que
$$
 H=\{A\subseteq V:|A|=k,\ y(A)=S\}
$$
satisface la propiedad de que cualesquiera siete miembros distintos tienen una transversal de tamaño a lo sumo dos. Sea $r+1$ el rango de las columnas aumentadas en V, suponiendo V no vacío.

**Teorema.** Si $k\ge 4r+13$, entonces $\tau(H)\le t=\lceil(3k+3)/4\rceil$, sin restricción sobre n.

**Corolario.** La misma cota vale para todo sistema con $k\ge1$ y $n\le(7/4+1/26)k$, sin hipótesis de rango.

La exigencia de incluir todas las soluciones del peso dado es esencial en la última deducción de pertenencia. La cota no resuelve el caso de familias arbitrarias. En particular, el mero hecho de que una familia esté contenida en una capa afín no permite aplicar el teorema a esa familia.

### Deducción del corolario

Suponer $\tau>t$, de modo que cada conjunto de $w=n-t=k+j$ puntos contiene una fila de H y $0\le j\le k/26-3/4$. En particular $k\ge20$. Si $r\ge R=\lfloor(k-13)/4\rfloor+1$, proyectar las x linealmente de forma que sus diferencias tengan rango R. Tomar en V un conjunto de $w+R$ puntos con rango aumentado $R+1$ en la proyección. Esto es posible porque $R\le t$ y basta extender una base. Por el [lema de intercambios](paridad.md#intercambios-que-preservan-el-número-de-puntos), las sumas de los w-subconjuntos recorren $2^R$ valores, ya que $w\ge R+1$. Restando de cada w-subconjunto una fila contenida en él se obtiene
$$
 2^R\le\binom{w+R}j .
$$
Para $j=0$ es imposible. En otro caso poner $N=(5/4+1/26)k\ge w+R$ y $f(z)=N\log_2 N-z\log_2 z-(N-z)\log_2(N-z)$. Se tiene $\binom{w+R}j\le2^{f(j)}$ por la cota binomial usual y la monotonía en N. En efecto, para $M=w+R$ basta mirar el término j del desarrollo de $(j/M+1-j/M)^M$ y luego incrementar M hasta N. Por concavidad y $f'(k/26)=\log_2(65/2)>5$,
$$
 f(j)\le f(k/26)-15/4<k/4-15/4<R.
$$
La desigualdad $f(k/26)<k/4$ resulta de $67^{67}<2^{15}65^{65}$ por aritmética entera. Esto es contradictorio. Luego $r<R$ y se aplica el teorema.

## Representaciones cortas con un residuo prescrito

En un conjunto Z de columnas aumentadas de rango m, con $|Z|\ge3m+1$, cualquier suma alcanzable tiene un representante de tamaño a lo sumo m. También tiene un representante de tamaño a lo sumo $m+2$ en **cada** clase módulo cuatro compatible con su primera coordenada.

Para la primera afirmación basta usar una base. Tras retirar el representante corto quedan más de $2m$ columnas. Las relaciones entre ellas forman un espacio binario de dimensión superior a la mitad de su longitud. Son de peso par. Si todas fueran de peso múltiplo de cuatro, dos cualesquiera tendrían soporte de intersección par por la fórmula del peso de su suma. El espacio estaría contenido en su ortogonal, contradicción. Añadir una relación de peso dos módulo cuatro permite por tanto cambiar al otro residuo.

Para acortar, elegir un representante mínimo en el residuo prescrito. Si su tamaño supera $m+2$, en su soporte hay tres relaciones independientes. En el espacio tridimensional que generan, alguna relación no nula tiene peso divisible por cuatro. En efecto, sobre vectores de peso par el polinomio $\sum_{\alpha<\beta}z_\alpha z_\beta$ da la paridad de la mitad del peso. Al escribirlo en tres parámetros binarios y sumar sus valores sobre los ocho puntos se obtiene cero en el cuerpo binario, pues cada monomio tiene grado menor que tres. No puede valer uno en los siete puntos no nulos. Borrar el soporte de la relación encontrada contradice la minimalidad.

## Separar dos conjuntos antes de buscar las bases

En adelante suponer $k\ge 4r+13$ y $\tau(H)>t$. Como antes, cada conjunto de $w=n-t=k+j$ puntos contiene una fila y $j\ge0$. En particular $n\ge7k/4$ y hay más de siete miembros de H.

Elegir D de tamaño mínimo p con $y(D)=S$. Se tiene $p\le r+1<t$. Por tanto existe una fila que evita D. En $V\setminus D$ elegir $D'$ de tamaño mínimo $p'$ con $y(D')=S$ y $p'\equiv-k\pmod4$. La sección anterior garantiza su existencia y $p\le p'\le r+3$, pues $n-p\ge 3(r+1)+1$.

En $V\setminus(D\cup D')$ maximizar $|O|-3\operatorname{rk}(O)$ sobre sus subconjuntos O con el rango de columnas aumentadas. El valor en el conjunto entero es al menos $n-5r-7>0$. Fijar un máximo y escribir
$$
 P=\operatorname{span}\{y_v:v\in O\},\quad d+1=\dim P,\quad
 J=V\setminus(O\cup D\cup D'),\quad b=|J|.
$$
Comparando con el conjunto entero se tiene $b\le3(r-d)$. Comparando con cada subconjunto de O y aplicando la [fórmula de rango de la unión de matroides](https://kostochk.web.illinois.edu/math583/matroids3.pdf#page=8), O contiene tres bases disjuntas de P. El mismo paso para cuatro bases se detalla [aquí](paridad.md#aislar-las-restricciones-concentradas).

### El vector requerido está en P

Escribir $Y=V\setminus O$, de tamaño a lo sumo $5r-3d+4$. Si $S\notin P$, tomar en el espacio generado por todas las columnas un funcional lineal uniforme entre los que se anulan en P y toman el valor uno en S. Su soporte en V corta cada fila y por tanto tiene tamaño mayor que t. En el cociente por P, las columnas iguales a la clase de S dan siempre uno, las nulas dan cero y las restantes dan uno con probabilidad un medio. Si z de las columnas son iguales a la clase de S, se sigue
$$
 2t<|Y|+z,\qquad z>2t-5r-4>r+1 .
$$
Hay entonces un punto v fuera de D cuya columna es congruente con S módulo P. En $O\cup\{v\}$ el rango es $d+2$ y S es alcanzable. Hay suficientes puntos para el lema de representaciones cortas porque $|O|\ge n-5r+3d-4\ge3(d+2)+1$. La minimalidad de D en V y de $D'$ fuera de D da $p\le d+2$ y $p'\le d+4$. Pero entonces $|Y|\le3(r-d)+2d+6<t$. Una fila que evita Y daría $S\in P$, contradicción.

Así $S\in P$. Aplicando el mismo lema en O y usando de nuevo ambas minimalidades,
$$
 p\le d+1,\qquad p'\le d+3,\qquad
 |Y|\le3r-d+4,\qquad |O|\ge w+d+3. \tag{1}
$$

### Aprovechar el sobrante de la cobertura

Elegir $I\subseteq J$ de tamaño máximo con $y(I)\in P$. Poner $T=J\setminus I$ y $h=|T|$. Ningún subconjunto no vacío de T suma en P. Así $h\le r-d$ y toda fila contenida en $O\cup T$ evita T. Completando T con puntos de O hasta tamaño w resulta $h\le j$.

Poner $u=w-h$. Sea q el menor par al menos u y $q'$ el menor múltiplo de cuatro al menos u. Para cada uno de esos dos tamaños el lema de intercambios aplicado en O da un conjunto de suma aumentada cero, por (1) y $u\ge k$. Al añadir T, cada conjunto contiene una fila, que necesariamente evita T. Por tanto los puntos de ese conjunto fuera de la fila suman S. La minimalidad de D y la de $D'$ (O evita D) dan
$$
 p\le q-k\le j-h+1,\qquad p'\le q'-k\le j-h+3. \tag{2}
$$
En particular $p,p'$ tienen paridad k y $k+p'$ es múltiplo de cuatro.

## Etiquetas para siete filas simultáneas

Tomar los índices no nulos de $\mathbb F_2^3$. Usar números de 0 a 7 para vectores binarios con el bit de menor valor como primera coordenada. El producto escalar es binario. En $V\setminus T$ se asignará a cada punto una etiqueta c de ese espacio. Sea $B_a$ el conjunto de puntos que dan $a\cdot c=1$. Pedir los tamaños
$$
 m_1=m_2=k+p,\quad m_3=k+p',\quad m_4=m_5=m_6=m_7=k
$$
y las sumas $y(B_a)=0$ para $a=1,2,3$ e iguales a S para $a=4,5,6,7$. Estas sumas son lineales en a y tienen la paridad correcta.

Agrupar las etiquetas en cuatro clases de dos, según los dos bits inferiores. Las multiplicidades siguientes son **por etiqueta** salvo en la primera línea, donde se distinguen ambas.

| Clase | Etiquetas | Multiplicidad |
|---|---|---|
| Z | 0, 4 | para 4, $(k-2p-p')/4$, para 0, $n-h-(7k+2p+p')/4$ |
| A | 1, 5 | $(k+p')/4$ |
| B | 2, 6 | $(k+p')/4$ |
| C | 3, 7 | $(k+2p-p')/4$ |

La tabla procede de invertir la incidencia de Fano, como en la [primera prueba](paridad.md#construcción-de-siete-filas). También se comprueba por sustitución. Las expresiones son enteras. Para la etiqueta cero se tiene
$$
 4(n-h)-7k-2p-p'\ge0.
$$
En efecto, $4(n-h)-7k-3(u-k)=4t-3k+j-h\ge3$. Este margen es congruente con $-3u$ módulo cuatro, luego es al menos cinco cuando $u\equiv1\pmod4$. Para los residuos 0, 1, 2 y 3 de u, el exceso $2q+q'-3u$ vale respectivamente 0, 5, 2 y 3. Usar ahora $k+p\le q$ y $k+p'\le q'$. Además, por (2), $p\le p'$ y $t-3k/4\ge3/4$, la multiplicidad de cero es al menos $p'/4-9/4$. La de 4 supera $p'/4$ por (1) y $k\ge4r+13$.

### Puntos fuera de O

Escribir $M=r-d+1$. En el cociente por P, los conjuntos $D,D',I$ tienen cada uno suma cero. Descomponer cada uno en subconjuntos minimales no vacíos de suma cero, retirándolos sucesivamente. Cada pieza tiene tamaño a lo sumo M, pues al retirar un elemento los demás son independientes. Asignar una etiqueta única a cada pieza. Así la suma de columnas que aporta cada etiqueta desde fuera de O pertenece a P.

Usar en D las dos etiquetas de C y en $D'$ las dos de A. En cada reparto poner la pieza siguiente en la etiqueta menos cargada. La diferencia entre cargas nunca supera M. Sean $e_c$ las desviaciones de las cargas respecto de la mitad exacta en cada clase, poniendo $e_c=0$ en B. En una misma clase las desviaciones son opuestas y $|e_c|\le M/2$.

Repartir las piezas de I entre las seis etiquetas de A, B y C con capacidades auxiliares $M-e_c$. Estas capacidades se usan sólo para repartir I. Se suman a las cargas anteriores, con lo que cada etiqueta de C gasta en total a lo sumo $p/2+M$, cada etiqueta de A a lo sumo $p'/2+M$ y cada una de B a lo sumo M.

Para probar la existencia del reparto, colocar las piezas en orden decreciente de tamaño en cualquier etiqueta en que quepan. Si falla una de tamaño x, con $x\le M/2$, la carga total anterior supera $6M-6x\ge3M$ y esto contradice $|I|\le3(r-d)<3M$. Si $x>M/2$, puede haber a lo sumo cuatro piezas anteriores. Las dos etiquetas de B y una de cada una de A y C tienen capacidad al menos M, luego ya están ocupadas las cuatro. Las otras dos tienen capacidad menor que x. Así en cada una de A y C la etiqueta ocupada tiene capacidad mayor que $2M-x$, por lo que su carga supera $2M-2x$. Las dos piezas en B son al menos x cada una. Contando la pieza fallida, el tamaño total superaría $2(2M-2x)+3x=4M-x\ge3M$. Es imposible también en este caso.

Después del reparto quedan disponibles al menos $k/4-p'/4-M$ lugares por etiqueta en A y C y $k/4+p'/4-M$ en B.

### Tres grupos de intercambios

En O se necesitan tres grupos disjuntos de $2d+1$ puntos, ampliando las tres bases disjuntas de P. Hay espacio porque
$$
 |O|\ge n-3(r-d)-p-p'\ge 7k/4-3r+2d-4\ge6d+3,
$$
donde se usan $j\ge p'-3$ y $p\le d+1$. Cada grupo da d parejas disjuntas de puntos con diferencias que son base del subespacio de P de primera coordenada cero.

Las diferencias de etiquetas para los tres grupos serán 2, 1 y 7, independientes. Poner $\ell=\max(0,\lceil(p'-9)/4\rceil)$. Así $2\ell\le d$. En la tabla, dos clases emparejadas admiten dos pares de etiquetas con la diferencia indicada. Repartir el número de parejas entre esos dos pares por mitades. Si d es impar, tras dar las mitades inferiores quedan tres parejas de puntos por etiquetar. Usar respectivamente $(1,3)$ en A con C, $(6,7)$ en B con C y $(2,5)$ en B con A. Las tres diferencias son las pedidas.

| Diferencia | Clases | Número de parejas de puntos |
|---|---|---|
| 2 | Z con B | $2\ell$ |
| 2 | A con C | $d-2\ell$ |
| 1 | B con C | d |
| 7 | B con A | d |

En Z el gasto por etiqueta es $\ell$, cubierto por los dos límites anteriores y la integralidad. En B es $d+\ell\le d+p'/4$. En A y C es $d-\ell\le d+9/4-p'/4$. Estos gastos caben en los lugares disponibles porque $k/4-M\ge d+9/4$. Completar los recuentos en los puntos libres de O.

El error en las sumas es entonces una aplicación lineal del índice a al subespacio de P de primera coordenada cero. En una pareja de puntos $v,w$ con diferencia de etiquetas e, intercambiar las etiquetas cambia esa aplicación en $a\mapsto(a\cdot e)(y_v+y_w)$. Los tres grupos permiten anular el error entero.

De las filas 1 y 2 borrar D y de la fila 3 borrar $D'$. Todas las filas tendrán tamaño k y suma S, luego estarán en H. Dar etiqueta cero a T. Cada punto estará sólo en filas en que su etiqueta dé producto uno. Dados dos puntos, un índice no nulo ortogonal a ambas etiquetas proporciona una fila que evita la pareja. Esto contradice la propiedad de siete, incluso en caso de repeticiones, por ampliación.



## Verificaciones complementarias

Las [comprobaciones finitas](../../experiments/644/affine.py) enumeran multiconjuntos pequeños, prueban el reparto de piezas para M hasta nueve y ensayan los recuentos de etiquetas. Las ideas de redondeo coordinado y de la tangente de entropía surgieron al revisar la versión de constantes más débiles. Las verificaciones numéricas son complementarias a la demostración.
