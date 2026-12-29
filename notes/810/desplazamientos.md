# Traslaciones binarias en filas y una obstrucción de quince cuadrados

29 de diciembre de 2026 UTC. Resultados en la [formulación rectangular](anchas.md) de Erdős 810. Aquí las columnas y los colores son dos copias de $G=\mathbb F_2^r$ de tamaño $n=2^r$. A cada fila x se le asigna un desplazamiento $i(x)\in G$. Si se usa el color c en la fila x, su columna debe ser $c+i(x)$. Se permiten desplazamientos repetidos, elecciones arbitrarias de los colores activos en cada fila y tamaños distintos en las filas. La coloración es propia y los rectángulos llenos son multicolores.

## 1. Una potencia para cada densidad fija

**Teorema.** Para cada $\delta>0$ hay $\eta>0$ tal que, con densidad al menos $\delta$, el número m de filas es $O_\delta(n^{1-\eta})$.

Usaremos una cuenta de subespacios afines. Para todo $t\ge1$ fijo, un conjunto de $\mathbb F_2^r$ que no contenga un subespacio afín de dimensión t tiene tamaño
$$
                  O_t(n^{1-1/2^{t-1}}).                               \tag{1}
$$
Para $t=1$ hay a lo sumo un elemento. Para el paso de inducción, si D es ese conjunto y $v\ne0$, la imagen de $D\cap(D+v)$ en el cociente por $\langle v\rangle$ no contiene un subespacio afín de dimensión $t-1$, pues su preimagen completa estaría en D. Aplicar la estimación anterior y usar que la preimagen tiene dos elementos por punto. Sumar en v y usar $\sum_{v\ne0}|D\cap(D+v)|=|D|^2-|D|$, lo que prueba (1).

Para $0<\delta\le1$ hay al menos $\delta m/2$ filas con al menos $\delta n/2$ colores cada una. Para un desplazamiento fijo los conjuntos de colores de sus filas son disjuntos, por la condición de columna. Quedan por tanto al menos $\delta^2 m/4$ desplazamientos distintos con una fila de ese tamaño. Fijar una fila de cada uno.

Tomar t suficientemente grande para el [teorema de Hales–Jewett de densidad](https://arxiv.org/abs/0910.3926) en alfabeto de cuatro letras y densidad $\delta/2$. Si los desplazamientos retenidos contienen $i_0+H$ con H de dimensión t, hay una clase $c_0+H$ de colores en la que la fracción media de colores usados en las correspondientes filas alcanza $\delta/2$, por promedio sobre las clases. Elegir una misma base de H en las dos coordenadas. Los pares activos $(i,c)$ en esas clases se convierten en palabras de longitud t sobre $\{0,1\}^2$. Una línea combinatoria da cuatro pares activos
$$
                   (i,c),\ (i+d,c),\ (i,c+d),\ (i+d,c+d)
$$
con $0\ne d\in H$. En las filas de i e $i+d$ se llenan las dos columnas $c+i$ y $c+i+d$, repitiéndose los dos colores en las diagonales. Es imposible. Ahora (1) da la conclusión con $\eta=2^{1-t}$. No hay afirmación cuantitativa útil aquí sobre el tamaño de t.

## 2. Dos filas por desplazamiento y todos los colores

Para cada $i\in D\subset G$ usar las dos filas $(i,0),(i,1)$. Para cada c usar el color exactamente una vez en esa pareja, en la fila $(i,f_i(c))$ y la columna $c+i$, siendo $f_i:G\to\{0,1\}$ cualquier función. La densidad es $1/2$. La condición sobre los rectángulos equivale a que para $i\ne j$, $d=i+j$ y todo c,
$$
     f_i(c)\ne f_i(c+d)
                \quad\text{o}\quad f_j(c)\ne f_j(c+d).                 \tag{2}
$$
En efecto la primera desigualdad indica que la columna $c+j$ falta en la fila de la entrada de c del par i. La segunda dice lo recíproco. El resto de la condición propia se cumple por las traslaciones y la distinción de los índices en D.

**Teorema.** La mayor dimensión posible de un subespacio afín contenido en D es cuatro, y se alcanza. En particular
$$
                           |D|=O(n^{15/16}).                            \tag{3}
$$
La prueba no restringe el grado de las funciones.

## 3. Una identidad de paridad

Supóngase que $D$ contiene $i_0+H$ de tamaño $s=2^t$, con $t\ge4$. Usar sólo estos índices y los colores de una clase $c_0+H$. Para un par no ordenado de índices distintos i,j y c uniforme en esa clase diremos que hay dos cambios si se cumplen ambas desigualdades de (2). Para índices uniformes distintos y color uniforme independiente la probabilidad p de dos cambios satisface
$$
                               p\le \frac1{s-1}.                       \tag{4}
$$
En efecto para i fijo, al tomar j distinto y c, el par $(c,c+i+j)$ es uniforme entre los pares ordenados distintos en la clase. En una función de dos valores la probabilidad de diferencia es a lo sumo $s/(2(s-1))$. El número esperado de cambios para el par de índices es por ello a lo sumo $s/(s-1)$ y por (2) es exactamente $1+p$.

En $\mathbb F_2^4$, con notación entera para los cuatro bits y suma bit a bit, considerar los seis vectores y los diez vectores siguientes
$$
 \begin{aligned}
  (a_0,\ldots,a_5)&=(0,1,2,4,8,15),\\
  (z_0,\ldots,z_9)&=(0,14,3,8,15,1,13,5,4,7).
 \end{aligned}
$$
Asociar a cada $z_j$ una terna de índices mediante
$$
       T_j=\{j,j+1,5\},\qquad T_{5+j}=\{j,j+1,j+3\}
                           \quad(0\le j<5),
$$
donde las sumas con j dentro de las llaves se reducen módulo cinco y el índice 5 de la primera terna queda fijo. Para cada par $u,v$ entre los seis índices hay exactamente dos ternas $T_h,T_l$ que lo contienen, y
$$
                         a_u+a_v=z_h+z_l .                             \tag{5}
$$
Se puede comprobar en la tabla, con el par de índices de las ternas escrito concatenado.

| uv | 01 | 02 | 03 | 04 | 05 | 12 | 13 | 14 | 15 | 23 | 24 | 25 | 34 | 35 | 45 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| hl | 05 | 79 | 57 | 49 | 04 | 16 | 58 | 68 | 01 | 27 | 69 | 12 | 38 | 23 | 34 |

Elegir una inyección lineal $L:\mathbb F_2^4\to H$ y traslaciones $i_*,c_*$ en las dos clases respectivas. Para cada uno de los quince pares usar (2) con los dos índices $i_*+La_u,i_*+La_v$ y los dos colores $c_*+Lz_h,c_*+Lz_l$. Es legítimo por (5). Si ningún par tuviera dos cambios, en cada cuadrado de dos índices y dos colores los cuatro valores de f sumarían uno módulo dos. Al sumar los quince cuadrados cada valor aparecería dos veces, una por cada compañero de un índice en una terna que lo contiene. El total daría cero y también uno, contradicción.

Al elegir L uniformemente entre las inyecciones y las dos traslaciones uniformemente e independientemente, cada par fijo da índices distintos uniformes y un primer color uniforme independiente de ellos. Esto usa que la imagen por L de un vector no nulo prefijado es uniforme entre los vectores no nulos de H. El número esperado de pares con dos cambios es $15p$, y siempre hay al menos uno. Por (4), $s\le16$. Aplicar (1) con $t=5$ da (3).

## 4. Ejemplo en dimensión cuatro

Las filas de la tabla siguiente corresponden a c de cero a quince y las columnas a i en el mismo orden. Tomar todos los desplazamientos. La tabla se encontró buscando asignaciones booleanas de (2). El [verificador](../../experiments/810/squares.py) no usa el buscador. Comprueba las quince incidencias de (5), los 960 cuadrados distintos en el ejemplo y directamente las entradas del rectángulo coloreado.

~~~
0000000000000000
0110100101101001
0011001111001100
0101010101010101
0011110000111100
0110011010011001
1010010101011010
1111000000001111
0101101010100101
0000111111110000
1100001111000011
1001100101100110
1100110000110011
1010101010101010
1111111111111111
1001011010010110
~~~

El ejemplo alcanza la dimensión máxima del subespacio, sin afirmar que (3) tenga el exponente óptimo para conjuntos de índices arbitrarios. Las dos restricciones de esta nota dependen de usar traslaciones binarias en todas las filas.

