# Reglas arbitrarias sobre las paridades

29 de diciembre de 2026 UTC. Extensión de las [capas afines](rango-afin.md) para el [problema 644](https://erdosproblemaday.com/problem/644). Ahora se puede aceptar **cualquier conjunto de valores** de las sumas, en vez de uno solo. Se exige una cota más restrictiva para el rango.

## Teorema

A cada punto v de un conjunto finito no vacío V de tamaño n asignar un vector binario $x_v$. Escribir $y_v=(1,x_v)$, $y(A)=\sum_{v\in A}y_v$ y $r+1=\operatorname{rk}(V)$ para el rango de las columnas aumentadas. Para una colección arbitraria de valores permitidos $\mathcal S$, tomar
$$
 H=\{A\subseteq V:|A|=k,\ y(A)\in\mathcal S\}.
$$
Si $3k\ge20r+22$ y cualesquiera siete miembros distintos admiten una transversal de tamaño a lo sumo dos, entonces
$$
 \tau(H)\le t=\lceil(3k+3)/4\rceil .
$$

Se pueden imponer directamente reglas sobre la intersección con un conjunto excepcional de puntos incorporando sus indicadores a las coordenadas de x. El teorema permite también reglas no lineales sobre paridades en las que intervengan todos los puntos. No se supone ninguna cota en n ni en el número de valores admitidos.

## Preparación del suelo

Suponer $\tau(H)>t$. Cada conjunto de $w=n-t=k+j$ puntos contiene una fila de H, con $j\ge0$. Hay más de siete filas porque $t\ge5r+7$. Escoger $O\subseteq V$ maximizando $|O|-3\operatorname{rk}(O)$. El objetivo en V es positivo. Sea $P$ el espacio generado por las columnas de O, de dimensión $d+1$. Por comparación con V,
$$
 |V\setminus O|\le3(r-d).
$$
La comparación con cada subconjunto de O y el [teorema de unión de matroides](https://kostochk.web.illinois.edu/math583/matroids3.pdf#page=8) dan tres bases disjuntas de P en O. Reservarlas y llamar U al resto de O.

Sea I un subconjunto de tamaño máximo de $V\setminus O$ con $y(I)\in P$. Poner $T=V\setminus(O\cup I)$ y $h=|T|$. Ninguna parte no vacía de T suma en P, así que $h\le r-d$. Se tiene
$$
 |U|\ge n-3r-3,\qquad |U|-w\ge t-3r-3\ge 2d+4.
$$

## Dos filas libres y dos obtenidas por cobertura

Tomar las trazas en T de las filas de H contenidas en $U\cup T$. Hay al menos una, incluso si se pide que la fila esté en U. Elegir una traza A de tamaño máximo y después una traza B que maximice $|B\setminus A|$. Las dos elecciones pueden coincidir. Fijar una fila testigo de cada una y escribir $Y_A,Y_B$ para las sumas aumentadas de sus respectivas partes en U. Usaremos
$$
 a=|A|,\quad b=|B|,\quad i=|A\cap B|,\quad
 u=|A\cup B|=a+b-i .
$$
Por cobertura aplicada a T y $w-h$ puntos cualesquiera de U, se tiene $a\ge h-j$.

**Tercera traza.** Sea q el menor entero al menos $w-h+i$ con la paridad de $a+b$. Tomar $W_C\subseteq U$ de tamaño q con suma $Y_A+Y_B$. En efecto, $Y_A+Y_B$ pertenece al espacio generado en U y tiene primera coordenada $a+b\bmod2$. El [lema de intercambios](paridad.md#intercambios-que-preservan-el-número-de-puntos) se aplica porque $k-h\le q\le w+1$, el extremo inferior supera d y quedan al menos d puntos fuera. No hace falta que U siga generando P.

El conjunto $W_C\cup(T\setminus(A\cap B))$ tiene al menos w puntos. Elegir una fila contenida en él con traza C y tamaño de traza $c=|C|$. Escribir $Y_C$ para la suma aumentada de la parte de la fila en U. Los puntos borrados en $W_C$ para llegar a esa parte tienen suma $Y_A+Y_B+Y_C$. Elegir un subconjunto D de esos borrados con la misma suma y cardinal mínimo p. Entonces $p\le d+1$ por independencia y
$$
 m_C=k-c+p\le q.
$$
Además $A\cap B\cap C=\varnothing$. Poniendo $v=|C\setminus(A\cup B)|$, por la elección de B resulta
$$
 v\le |B\setminus A|,\qquad u-v\ge a\ge h-j. \tag{1}
$$

**Cuarta traza.** Tomar $q'$ como el menor múltiplo de cuatro al menos $w-h+u+v$. En $U\setminus D$ elegir $W_E$ de tamaño $q'$ y suma cero. El lema de intercambios se aplica de nuevo, pues $k-h\le q'\le w+3$ y $|U|-p-q'\ge d$. Ahora $W_E\cup(T\setminus(A\cup B\cup C))$ contiene una fila. Escribir E para su traza en T, $e=|E|$ y $Y_E$ para la suma aumentada de su parte en U. De los puntos de $W_E$ que faltan en la fila elegir $D'$ de suma $Y_E$, de tamaño mínimo $p'$ en el residuo $e-k\bmod4$. El total de los borrados ya sirve en ese residuo. La parte de acortamiento del [lema de representantes](rango-afin.md#representaciones-cortas-con-un-residuo-prescrito) da $p'\le d+3$. En particular,
$$
 D\cap D'=\varnothing,\qquad m_E=k-e+p'\le q',\qquad 4\mid m_E.
$$

## Cuatro grupos de índices

Usar los números de 0 a 7 como vectores binarios de tres coordenadas, comenzando por el bit de menor valor. Los siete índices no nulos de fila se agrupan así.

| Grupo | Índices | Tamaño provisional en $O\cup I$ | Suma provisional en $O\cup I$ |
|---|---|---|---|
| A | 1, 5 | $m_A=k-a$ | $Y_A$ |
| B | 2, 6 | $m_B=k-b$ | $Y_B$ |
| C | 3, 7 | $m_C$ | $Y_A+Y_B$ |
| E | 4 | $m_E$ | 0 |

Se pide que la suma provisional de **todo** el conjunto en $O\cup I$ sea la última columna. Al repartir I por piezas de suma en P se podrá corregir en O la contribución de I. Las sumas de la tabla dependen linealmente del índice de fila y sus primeras coordenadas son las paridades de los tamaños. En C esto se sigue de la suma de D.

A cada punto en $O\cup I$ dar una etiqueta binaria l. La fila provisional de índice z contiene exactamente los puntos de producto $z\cdot l=1$. La etiqueta 1 cubre los grupos completos A y C, la 2 cubre B y C, la 3 cubre A y B. Cada una de las cuatro etiquetas 4 a 7 cubre la fila de E y una de cada uno de los demás grupos. Asignar multiplicidad $m_E/4$ a cada una de estas cuatro. Para la etiqueta que cubre los dos grupos X,Y de entre A,B,C, con Z el otro, usar la multiplicidad
$$
 \lambda_{XY}=(m_X+m_Y-m_Z)/2-m_E/4 .
$$
Estas cantidades enteras dan exactamente los tamaños solicitados. En efecto, $m_A+m_B+m_C$ es par y cada índice en el grupo X recibe las dos etiquetas que incluyen ese grupo, más la mitad de las etiquetas altas, con sus multiplicidades.

Queda sitio en $O\cup I$ para todas. Cuatro veces el número necesario es
$$
 \begin{aligned}
 2m_A+2m_B+2m_C+m_E
 &\le 4k-2a-2b+3(w-h)+2i+u+v+5\\
 &=4k+3w-3h-u+v+5\\
 &\le 4(n-h)+2 .
 \end{aligned}
$$
Para la última desigualdad, la diferencia de $4(n-h)$ y la expresión intermedia es $4t-3k+j-h+u-v-5\ge-2$ por (1). Como el lado izquierdo es múltiplo de cuatro, no supera $4(n-h)$. Usar la etiqueta cero en los lugares que sobren.

## Reparto y ajuste

Las etiquetas 1 y 2 tienen cada una al menos $k/4-h-(d+3)/4$ lugares y la etiqueta 3 al menos $k/4-h-(d+1)/2-(d+3)/4$. Esto usa $k-h\le m_A,m_B\le k$, $k-h\le m_C\le k+d+1$ y $k-h\le m_E\le k+d+3$. En particular, la multiplicidad de 3 es no negativa. Las etiquetas altas tienen cada una al menos $(k-h)/4$ lugares.

Las cuentas que siguen incorporan el reparto propuesto en la [lectura adversarial](../review-644-20.md).

1. Reservar d lugares en cada una de las seis etiquetas distintas de 0 y 3. Las cotas anteriores lo permiten, pues $k\ge5r+3\ge4h+5d+3$. Para la etiqueta 3 sin reserva basta $k\ge4h+3d+5$. Asignar D entre las etiquetas 1 y 2, para que ambos índices de C contengan D. Tras la reserva hay capacidad conjunta suficiente, pues
$$
 \lambda_{AC}+\lambda_{BC}-2d=m_C-m_E/2-2d
 \ge p+k/2-h-(d+3)/2-2d\ge p.
$$
2. Repartir $D'$ entre las cuatro etiquetas altas fuera de las reservas. Hay $m_E-4d=k-e+p'-4d$ lugares y quedan $k-e-4d$ tras este paso. Descomponer I en piezas minimales no vacías de suma cero en el cociente por P. Cada pieza tiene a lo sumo $r-d+1$ puntos. Ponerlas enteras en las etiquetas altas, llenando una hasta que la pieza siguiente ya no quepa y pasando entonces a la siguiente etiqueta. Si en la cuarta quedase una pieza sin entrar, las tres anteriores tendrían cada una a lo sumo $r-d$ lugares sin usar y la cuarta menos lugares libres que el tamaño de esa pieza. Por ello
$$
 |I|>k-e-4d-3(r-d)\ge 3(r-d)-h\ge |I|,
$$
donde se usa $e\le h$ y $k\ge6r$. Esta contradicción asegura el reparto. La contribución de I a cada etiqueta pertenece a P.
3. Ampliar las tres bases reservadas a tres grupos disjuntos de $2d+1$ puntos de $O\setminus(D\cup D')$. Hay espacio dado que $|O|\ge n-3r$, $p+p'\le2d+4$ y $n\ge7k/4$. En cada grupo el lema de intercambios da d parejas de puntos con diferencias que generan el subespacio de P de primera coordenada cero. En el primer grupo dar a cada pareja las etiquetas $(1,4)$, en el segundo $(2,5)$ y en el tercero $(6,7)$. Sus diferencias son 5, 7 y 1, linealmente independientes. Completar las multiplicidades de cualquier modo.
4. Como las contribuciones desde I pertenecen a P, el error en las sumas provisionales es una aplicación lineal de los índices al subespacio de P de primera coordenada cero. Intercambiar las etiquetas de una pareja de puntos $l_1,l_2$ cuya diferencia de etiquetas es f cambia la suma de la fila z en $(z\cdot f)(y_{l_1}+y_{l_2})$. Los tres grupos permiten anular la aplicación de error.

## Incorporar las trazas

En cada grupo añadir a sus filas la traza correspondiente en T. Borrar D en las filas de C y $D'$ en la de E. En A y B las partes exteriores a T tienen tamaño y suma de las filas testigo. En C también, porque el tamaño baja a $k-c$ y la suma a $Y_C$. En E el tamaño baja a $k-e$ y la suma es $Y_E$. Por tanto las siete filas finales pertenecen a H.

Cada punto de T en E está únicamente en el índice 4 y puede recibir la etiqueta 4. Cualquier otro punto de T aparece en a lo sumo dos de los grupos A,B,C. Puede recibir una de las etiquetas 1, 2 o 3 que cubra esos grupos. En consecuencia, en todo el suelo cada punto pertenece sólo a filas donde su etiqueta tiene producto uno con el índice. Para dos puntos hay un índice no nulo que anula ambas etiquetas y su fila evita los dos. Esto contradice la propiedad de siete, por ampliación si hubiera repeticiones.


## Muchas paridades en un suelo de hasta 177k/100

**Corolario.** Para cualquier k positivo, si $n\le177k/100$ y $|\mathcal S|\le 2^{k/500}$, se obtiene la misma cota $\tau(H)\le t$ sin hipótesis de rango.

Bajo la contradicción, $j\le k/50-3/4$ obliga a $k\ge38$. Si $r\ge R=\lfloor(3k-22)/20\rfloor+1$, repetir la proyección del [corolario para una sola suma](rango-afin.md#deducción-del-corolario). Una fila contenida en un w-conjunto puede tener ahora cualquiera de las sumas permitidas. Por tanto
$$
 2^R\le |\mathcal S|\binom{w+R}j .
$$
Para $j=0$ esto contradice $R>3k/20-11/10$. Si $j>0$ se tiene $w+R\le117k/100$ y
$$
 \log_2\binom{w+R}j\le f(j),\qquad f(z)=z\log_2\big(117\mathrm e k/(100z)\big).
$$
Por $\mathrm e<11/4$ y $161^5<2^{37}$, resulta $f(k/50)<37k/250$. La derivada en $k/50$ es $\log_2(117/2)>5$, de modo que $f(j)<37k/250-15/4$ por concavidad. Al sumar $k/500$ el resultado queda estrictamente por debajo de R. Así $r<R$ y se aplica el teorema.
