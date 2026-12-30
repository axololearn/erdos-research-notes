# Sustituir aristas de una red por escaleras

29 de diciembre de 2026 UTC. Ampliación de [escalera](escalera.md) al cerrar el primer bloque de la rotación del 84.

## Clase y cota

Partir de un multigrafo conexo H sin lazos y de grado mínimo dos. Puede tener aristas paralelas. En cada arista dejar un camino de longitud positiva o sustituirla por una escalera de dos carriles, como en la sección 1 de la nota anterior, **sin** el cierre. Usar como terminales las dos esquinas opuestas que iba a unir el cierre. Cada escalera tiene $r\ge2$ peldaños y se exige que la arista correspondiente de H esté en algún ciclo de H, admitiendo ciclos de dos aristas paralelas. Los interiores de las piezas son disjuntos y ajenos a los vértices de H. Exigir que el resultado sea simple. Se permiten vértices aislados hasta n.

Poner $k=|E(H)|-|V(H)|+1$. Existen $c,\epsilon>0$ absolutos tales que al imponer $k\log_2(n+2)\le\epsilon n$, el número de espectros es a lo sumo
$$
                  2^{(1/2-c)n}
$$
para todo n grande. La hipótesis sobre k corresponde a la red previa. Las escaleras pueden introducir en total un número lineal de ciclos independientes adicionales. En particular la cota es uniforme para un anillo con **cualquier número** de escaleras.

Si fallara la afirmación, al tomar $c=\epsilon=1/j$ habría una sucesión de n tendiendo a infinito y al menos $2^{n/2-o(n)}$ registros, cada uno con una realización elegida, tales que $k\log n=o(n)$ uniformemente entre ellas. En lo que sigue todos los errores son uniformes sobre esas realizaciones.

## Qué se puede fijar con pocos bits

El coste q de una pieza es su número de vértices menos uno. Entonces $\sum q\le n+k-1$. En una escalera la suma de los saltos $w_i$ es a lo sumo $q-1$. Las longitudes de ciclos interiores son $2+D(S)$ con $S\subseteq[0,q-1]$ sin consecutivos. Para cada pieza usar también el conjunto P de longitudes de caminos simples entre sus terminales. Por la fórmula (1) y la sección 2 de [escalera](escalera.md), aplicadas sin sumar la constante del cierre, hay a lo sumo $2^{O(q^{3/4}\log(q+2))}$ posibilidades de P para coste q. Esto incluye los caminos como piezas.

Cada ciclo simple no interior atraviesa cada pieza que utiliza de un terminal al otro, proyectándose a un ciclo simple de H. Y todo ciclo de H con una elección de camino en cada pieza produce un ciclo simple del resultado. Denotar por T la unión de las longitudes obtenidas de este modo.

Si H tiene algún vértice de grado mayor que dos, suprimir los de grado dos para dejar cadenas entre vértices de grado alto, admitiendo cadenas que vuelven al mismo vértice. Hay a lo sumo $2k-2$ vértices de grado alto por suma de los excesos sobre dos y a lo sumo $3k-3$ cadenas. Si todos tienen grado dos hay un solo anillo y usamos una sola cadena cerrada. Con $O(k\log(n+2))=o(n)$ bits se describe la red reducida, numerando vértices y enumerando extremos de cadenas. Cada ciclo proyectado usa cadenas enteras, con las cadenas cerradas consideradas ciclos por sí solas. Para conocer T sólo hay que guardar la suma de conjuntos P de cada cadena. El orden en la cadena es irrelevante.

Fijar un umbral entero L grande. Para $q\le L$ hay finitos tipos $(q,P)$, y basta guardar en cada cadena el número de cada tipo. El coste es $O_L(k\log(n+2))=o(n)$. Para $q>L$ hay a lo sumo $(n+k)/L$ piezas. Enumerarlas por cadenas. Guardar sus costes en binario con un código autodelimitado de $O(\log(q+2))$ bits por pieza, por ejemplo anteponiendo en unario la longitud del binario. Separar cadenas con un bit de continuación o de parada por pieza y cadena. Para cada pieza basta entonces su índice entre los P posibles. La cantidad de bits, dividida por n, tiene límite superior
$$
                  O\left(\sup_{q>L} q^{-1/4}\log(q+2)\right)
$$
que tiende a cero al crecer L. Por tanto hay $2^{o(n)}$ opciones de T.

También se puede fijar la lista ordenada por tamaños de los costes de todas las escaleras, usando $o(n)$ bits. Los de coste a lo sumo $\sqrt n$ se describen por sus multiplicidades y hay $O(\sqrt n)$ más grandes. Si no hay escaleras, T es el registro completo. En otro caso fijar T y esa lista conservando al menos $2^{n/2-o(n)}$ registros. Elegir una escalera de coste máximo m como primera. Los registros fuera de T sólo pueden variar entre 3 y $m+1$, de modo que $m\ge n/2-o(n)$.

## Una sola escalera debe consumir casi todo el orden

Fijar para la primera escalera uno de los $2^{o(n)}$ contenedores de la sección 3 de [escalera](escalera.md), con parámetro de orden $m+1$. Mantener $2^{n/2-o(n)}$ registros. Sus posiciones $S_1$ están en A y sus diferencias contienen F. Además $|F|\ge|A|-o(n)$ por el primer punto no excepcional de la sección 4, con cota trivial si quedan cero puntos. Los bits que queden libres en $[3,m+1]$ son a lo sumo $m-|F|$. Se obtiene
$$
                     n/2-o(n)\le m-|A|+o(n).
$$

Por otra parte el registro completo queda determinado por T y las listas de posiciones de todas las escaleras. En cada escalera secundaria de coste q las posiciones contienen 0. Particionar $[1,q-1]$ en parejas consecutivas y, en su caso, un punto suelto. Hay a lo sumo $3^{\lfloor(q-1)/2\rfloor}2^{(q-1)\bmod 2}\le3^{q/2}$ posibilidades porque cada pareja omite una de sus cuatro opciones. Con $\kappa=(\log_2 3)/2<1$ concluimos
$$
                    n/2-o(n)\le |A|+\kappa(n-m)+o(n).
$$
Sumando resulta $(1-\kappa)(n-m)\le o(n)$, luego $m=n+o(n)$ y $|A|=|F|=n/2+o(n)$.

## La obstrucción de paridad sigue presente

Fijar también la unión de todos los ciclos interiores secundarios, que sólo puede variar en longitudes hasta $n+k-m=o(n)$ más una unidad. Denotar E esa unión junto con T. Quedan $2^{n/2-o(n)}$ registros de la forma $E\cup (2+D(S_1))$. En particular $|E\setminus(2+F)|=o(n)$ y cada $S_1$ da un solo registro. La sección 4 de [escalera](escalera.md) se aplica con E en lugar de T. Así F contiene sólo $o(n)$ impares y E también.

Para cualquier realización con $r\ge\alpha n$ en la primera escalera y con algún salto impar, elegir un ciclo de H por su arista y fijar un camino por cada una de las demás piezas de ese ciclo. Al variar el camino de la primera escalera el resultado está en T y por la sección 2 contiene $\gg_\alpha n$ impares. Es una contradicción. Por tanto las realizaciones con muchos peldaños tienen sólo saltos pares en la primera escalera, con sólo $o(n)$ bits pares sin decidir. Las de pocos peldaños dan a lo sumo $\sum_{j<\alpha n}\binom{m}{j}$ registros posibles. Para $\alpha$ pequeño ambas cuentas juntas tienen tasa estrictamente menor que un medio. Esto concluye la demostración.

Si se permitiera una escalera principal en un puente, faltaría el ciclo de H necesario para la última contradicción. Una escalera sola, sin cierre, ya permite la tasa un medio según la nota anterior.
