# Intervalos en los tres giros de cada vértice

30 de diciembre de 2026 UTC. [Antecedentes y límites](frontera-giros.md). Partimos del cálculo de intervalos de García. Se controla una suma con signo para **cada** par de conexiones de una pieza. La prueba permite puentes en cualquier parte de la base y una fracción de vértices sin ampliar.

## 1. Enunciado

Sea B un grafo simple cúbico de n vértices. Se reemplaza cada vértice v por una pieza conexa con tres puertos, asignados a sus aristas en cualquier orden, y se conecta cada par de puertos correspondientes mediante la arista de la base. Las piezas son disjuntas. Pueden coincidir puertos de la misma pieza, e incluso se permite la pieza de un solo vértice, que deja v sin cambio. Llamemos G al resultado.

Cada par ij de las tres incidencias en v será un **giro**. Elegir un intervalo de enteros $[l_{ij},u_{ij}]$ tal que, para cada t en él, existe un camino simple de longitud $t-1$ en la pieza entre ambos puertos. Se permite el camino de longitud cero. El uno que se suma cuenta la arista de salida. Suponer $1\le l_{ij}\le u_{ij}\le M$. Elegir números reales $s_{ij}$ y $p_v$ tales que, localmente,
$$
 -1\le s_{ij}\le\min(2,u_{ij}-2l_{ij}),\qquad
 -3\le p_v\le\min(3,\sum_{ij}s_{ij},3+2\min_{ij}s_{ij}).          \tag{1}
$$
Sea $0<\varepsilon\le1$. Hay ciclos simples disjuntos por vértices en B, de unión A, tales que
$$
                 \sum_{v\in A}(p_v+3)\ge
                 \sum_{v\in B}p_v-\varepsilon n.                   \tag{2}
$$
Cada uno se levanta a un ciclo simple de G de longitud potencia de dos entre 4 y
$$
 M(D+L),\qquad D=2\left\lceil\log_{1+\varepsilon/36}(2n)\right\rceil,
 \qquad L=\lceil 40(D+1)/\varepsilon\rceil .                       \tag{3}
$$
Los levantamientos son disjuntos por vértices. Se puede omitir el error en (2) renunciando a la cota superior. Si G carece de potencias se tiene incluso $\sum p_v\le-6c$, donde c es el número de componentes de B.

Por ejemplo, si salvo b piezas se puede poner $p_v=1$ y en las demás $p_v=-3$, se cubren al menos $(1-\varepsilon)n/4-b$ vértices del primer tipo. Se permiten ciclos internos en las piezas, pues sólo se usan los caminos indicados.

## 2. Pesos de aristas y ciclos breves

En un ciclo simple C de B sumar los extremos de los intervalos de sus giros para obtener I y U, respectivamente. Se realizan todas las longitudes enteras intermedias, al poder elegir de manera independiente el camino de cada pieza. Si el ciclo no admite potencia, $P<I\le U<2P$ para una potencia P de dos, pues $I\ge3$. En particular
$$
                         \sum_C s_{ij}\le U-2I\le-3.               \tag{4}
$$

Asignar a la incidencia i de v el número $(s_{ij}+s_{ik}-s_{jk})/2$, con j,k las otras dos. La suma de dos incidencias da su s, y cada valor absoluto es a lo sumo $5/2$. Dar a cada arista e el peso $w_e$ suma de sus dos incidencias. Así $|w_e|\le5$ y sobre un ciclo se recupera exactamente la suma de sus giros.

Trabajar en un subgrafo J de B. Supongamos que ningún ciclo de J de hasta $D+L$ aristas admite una potencia mediante los intervalos. Dividir sus vértices en partes conexas de diámetro interno a lo sumo D quitando a lo sumo $\varepsilon |J|/12$ aristas, con $|J|$ el orden. En el inducido que queda en cada paso, crecer una bola desde cualquier vértice hasta la primera vez que la capa siguiente tenga a lo sumo $\varepsilon/36$ veces el tamaño de la bola actual. Se detiene antes de superar radio $D/2$ por crecimiento geométrico. Retirar la bola como una parte. Las aristas salientes son como mucho tres por vértice de la capa siguiente.

Denotar por F el subgrafo que queda de J conservando todas las partes sin aristas entre ellas. Para cada ciclo simple C de F se tiene
$$
                    w(C)\le-3+\frac{5D+3}{L}|C|.                  \tag{5}
$$
Para los ciclos breves vale (4). En uno más largo, tomar cualquier tramo de L aristas consecutivas y unir sus extremos por un camino de hasta D aristas en la parte. La diferencia simétrica de los dos conjuntos de aristas tiene grados pares. Como el grafo es subcúbico, consta de ciclos simples disjuntos, todos de longitud a lo sumo $L+D$. Su peso es no positivo. Al cambiar las aristas del camino de vuelta el peso cambia en a lo sumo $5D$, incluso si coincide parcialmente con el tramo. Por tanto cada tramo pesa a lo sumo $5D$. Al promediar todas las posiciones de inicio se obtiene $w(C)\le5D|C|/L$, suficiente para (5).

## 3. Puentes y promedio

Sean h el déficit $\sum_{v\in F}(3-d_F(v))$, c el número de componentes de F, z el número de aislados **tras quitar los puentes** y b el número de las demás componentes tras quitarlos. Todo vértice no aislado tiene entonces grado dos o tres, pues cada arista conservada está en un ciclo que se ha conservado. Si d cuenta los de grado dos tras la operación, el bosque de puentes tiene $b+z-c$ aristas. Por tanto
$$
                        d=2(b-c)-z+h .                             \tag{6}
$$

En cada componente no trivial después de quitar los puentes, elegir uniformemente un subconjunto de aristas de grados pares, incluido el vacío. Es el espacio de ciclos sobre el cuerpo de dos elementos. En cada vértice de grado dos se usa el giro con probabilidad $1/2$, pues cambiar las aristas de un ciclo por ese vértice conmuta las dos posibilidades. En uno de grado tres las cuatro posibilidades tienen probabilidad $1/4$ cada una. En efecto las restricciones de los subconjuntos forman un subespacio del espacio par de tres coordenadas. Cada arista aparece en algún ciclo, por lo que se realizan al menos dos giros diferentes, y éstos generan el espacio. Las fibras tienen el mismo tamaño por traslación.

Cuatro veces el peso esperado total es al menos
$$
 \sum_{v\in F}p_v-3d-3z
     =\sum_{v\in F}p_v-6b+6c-3h .                              \tag{7}
$$
En grado tres se usa la suma de los tres giros. En grado dos el doble del giro disponible es al menos $p_v-3$ por (1). En los aislados basta $p_v\le3$.

En cada una de las b componentes se elige algún ciclo con probabilidad al menos $1/2$. Además, en cada realización la suma de longitudes de los ciclos es a lo sumo $|F|$. Por (5), cuatro veces el peso esperado es a lo sumo
$$
                     -6b+\frac{4(5D+3)}L |F| .
$$
Comparando con (7), usando $4(5D+3)/L\le\varepsilon/2$ por (3), y cobrando dos unidades por cada arista cortada entre las partes, resulta
$$
                \sum_{v\in J}p_v\le
                 3\sum_{v\in J}(3-d_J(v))+\varepsilon |J| .        \tag{8}
$$
Sin límite de longitud no hay que dividir en partes y se usa directamente (4) sin el término positivo de (5). Así en (8) puede reemplazarse el término de error por $-6c$ para $F=J$.

## 4. Empaquetamiento

Elegir una familia maximal de ciclos disjuntos en B, de longitud a lo sumo $D+L$ cada uno, que admitan potencia mediante los intervalos. Al borrar su unión A, el inducido J restante satisface la hipótesis de §2. Su déficit es el número de aristas entre A y J, a lo sumo $|A|$, pues cada vértice de A usa dos aristas en su ciclo. Esto y (8) dan (2). Al no exigir límite de longitud se puede hacer la misma elección con todos los ciclos y usar la última frase de §3. Por último la cota (3) para el levantamiento se sigue de $u_{ij}\le M$.

## 5. Corrección y refuerzo

La [revisión](../review-64-giros.md) detectó un sumando $2z$ espurio en una primera versión de (7). Se ha retirado en los dos lugares, pues $-3d-3z=-6b+6c-3h$. También propuso mejorar el término constante. En cada componente de rango cíclico r se puede usar $1-2^{-r}$ como probabilidad exacta de obtener algún ciclo. El rango es el número de aristas menos el de vértices más uno, pues las aristas fuera de un árbol generador determinan libremente un subgrafo par y se completan de manera única por paridad desde las hojas. Así, sin límite de longitud, se resta además $6-12\cdot2^{-r}$ por esa componente. Para el propio B, en cada árbol de puentes una hoja, o su único nodo, corresponde a una componente cúbica con a lo sumo un punto de grado dos. Se descarta un aislado porque tendría tres puentes. Por simplicidad y paridad la componente tiene al menos cuatro vértices o, con un punto de grado dos, cinco. Su rango es al menos tres. Por tanto si no se puede levantar ningún ciclo de B a una potencia, $\sum p_v\le-21c/2$.

## 6. Cinco piezas de tres puertos

Se dan cinco piezas en formato graph6 con los tres vértices de grado dos como puertos. Para cada par de puertos se comprueba que las longitudes internas forman todo el intervalo desde un mínimo a hasta el orden m menos uno. Se muestran los tres mínimos ordenados. El [programa](../../experiments/64/giros.py) descodifica los grafos, recorre todos los caminos simples para cada par y contrasta los intervalos y las cuentas, sin usar una biblioteca externa. Véase [el registro](../../experiments/64/giros.txt). Las piezas de 7 y 15 tienen los perfiles clásicos de reemplazo del 64.

| Nombre | graph6 | m | Mínimos a | s ordenados |
|---|---|---:|---|---|
| A7 | `FCptO` | 7 | 2,2,2 | 1,1,1 |
| B7 | `FCZTO` | 7 | 2,2,3 | −1,1,1 |
| A8 | `GCQbeW` | 8 | 2,3,3 | 0,0,2 |
| B8 | `GCQeJo` | 8 | 2,2,2 | 2,2,2 |
| F15 | `N?AA@AODAOP_KGGoGH?` | 15 | 3,3,5 | 2,2,2 |

Aquí se toma $l=a+1$, $u=m$, $s=\min(2,u-2l)$. La tabla da (1) con $p_v=m/7$ para cualquier permutación de las conexiones. Una pieza usada aporta al menos $a+1$ vértices al levantamiento, y en cada fila
$$
                       3(m+21)\le29(a+1).
$$
Se pueden dejar además b puntos sin ampliar o reemplazados por triángulos con puertos distintos, con $[l,u]=[1,1]$ o $[2,3]$ y $p_v=-3$. Si N es el orden total de las piezas de la tabla, los ciclos disjuntos levantados cubren al menos
$$
                 \frac3{29}(N-21b-7\varepsilon n)
$$
vértices en ellas. En efecto su contribución al lado izquierdo de (2) es $(m+21)/7$ por pieza usada y las restantes aportan cero. Basta $M=15$. Sin restricción de longitud se quita el término con $\varepsilon$. Con $b=0$, para cualquier $\tau>0$ se cubre una fracción al menos $3/29-\tau$ de todo el grafo por ciclos de longitud potencia de dos de orden $O_\tau(\log(2n))$. Para ello basta $\varepsilon\le29\tau/3$ pues $7n\le N$. Sin la cota logarítmica se obtiene $3/29$. Si sólo se usan las piezas de orden 7 y 15, la constante 29 puede sustituirse por 28.

Un contraejemplo formado con esta biblioteca necesita $21b\ge N+147c/2$ por §5. Se puede aplicar la misma condición en un grafo cúbico en el que se han reconocido piezas disjuntas de la tabla, siempre que su contracción deje una base simple cúbica. El resto de los vértices puede quedarse como piezas de orden uno. No se sabe garantizar una concentración suficiente de piezas en todo grafo cúbico.

## 7. Elegir la potencia mayor

La [revisión de la tabla](../review-64-piezas.md) da una mejora. Escribir T para la suma de los órdenes de las piezas de la tabla visitadas en la base. En (2) usar $m+21\le4m$. De aquí $4T\ge N-21b-7\varepsilon n$. En todo ciclo levantable, la mayor potencia a lo sumo U pertenece al intervalo realizable y es mayor que $U/2$. Como las piezas de la tabla contribuyen con su orden a U, se cubren en total al menos
$$
                         (N-21b-7\varepsilon n)/8
$$
vértices y, en particular, una fracción próxima a **un octavo** si $b=0$. Para maximizar lo aportado por la tabla a ese levantamiento, tomar el mínimo entre la suma de sus máximos y la potencia menos los mínimos de las demás piezas. Se alcanza porque se suman intervalos de enteros y la potencia es realizable. Como $u-2l=-1$ tanto en los puntos sueltos como en los triángulos, se pierde a lo sumo $b/2$ respecto de $T/2$ dentro de la tabla. La cobertura sólo en esas piezas es por tanto al menos $(N-25b-7\varepsilon n)/8$. Ambas cotas permiten eliminar el error sin límite de longitud.
