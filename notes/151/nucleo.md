# Un núcleo con cobertura por aristas en el orden 53

> **Atribución corregida.** El [trabajo previo sobre 53](https://erdosproblemaday.com/submission/5jroao) y [la extensión hasta 66](https://erdosproblemaday.com/submission/jnk52w) ya cubrían este alcance. Esta nota conserva otra demostración para comparación. Véase la [rectificación](frontera.md).

Prueba alternativa para un caso del problema 151. Véanse [antecedentes](frontera.md). Estudiamos la imposibilidad de cubrir las cliques maximales por aristas de un grafo sin triángulos en un conjunto **mínimo de vértices**. Así podemos estudiar una sola clique de cuatro, incluyendo información sobre las cuatro vecindades en ese conjunto, y evitar el censo de cliques solapadas de las referencias. La [nota del prisma](prisma.md) da una vía distinta.

**Teorema propuesto.** Si todo grafo sin triángulos de orden 53 contiene un independiente de doce, todo grafo de ese orden admite un libre de doce. Libre significa que no contiene ninguna clique maximal por inclusión de tamaño al menos dos del grafo completo. Para $H(53)=11$ basta el resultado propuesto [hasta 52](https://github.com/twinkevangelism/erdos-research/blob/main/problem151/order50/PROOF.md), pues $R(3,11)\le50$. La cota inferior de $R(3,13)$ excluye valores mayores que doce.

## 1. Dos minimalidades

Sea G un contraejemplo con $\beta(G)\le11$. Reemplazarlo por un subgrafo generador con el mínimo número de aristas entre los que conservan la libertad de cada libre posterior en el original. La propiedad se compone. Usar G para ese mínimo. Las vecindades abiertas son libres y $\Delta(G)\le11$. Los enlaces no tienen gemelos adyacentes, vértices distintos x e y con iguales vecindades cerradas en el enlace de v. De haberlos, borrar vx. En cada clique maximal afectada queda la cara sin x, que contiene v e y y sigue siendo maximal porque un nuevo extensor vería a ambos y habría visto a x también.

Aplicamos la [reducción de trazas y soportes](https://github.com/twinkevangelism/erdos-research/blob/main/problem151/order50/PROOF.md) de twinkevangelism. Para una clique máxima Q de tamaño $q\ge4$ llamar traza de un vértice exterior al conjunto de sus vecinos en Q. Sea W la suma de los tamaños menos uno de todas las trazas no vacías. Para las parejas de anclas que comparten un extremo, los conjuntos de testigos exteriores comunes a la pareja son distintos por la condición de gemelos. Una pareja sin testigos exige ambas trazas opuestas de tamaño $q-1$, pues de otro modo sería seguro borrar su arista. Así $W\ge2q-2$. En efecto, si no hay trazas triples o mayores cada pareja tiene un testigo. Si una traza incluye tres anclas, al restringirnos a éstas se pagan dos y se necesitan otras dos trazas que den parejas allí para distinguir las tres firmas. Restituir cada ancla sucesiva cuesta al menos dos, pues un solo vecino compartido permitiría sólo dos firmas.

Sea $U_b$ cota superior del orden con número libre a lo sumo b. Para $B_i=N(i)\setminus Q$ y Z la clase de traza vacía, $|B_i|\le12-q$ y $|Z|+|B_i|\le U_{12-q}$ pues se pueden añadir las otras anclas a todo libre del residual. Sumando, $53\le U_{12-q}+(q-1)(12-q)-q+2$. Esto excluye $5\le q\le12$ por $U_7=27,U_6=22,U_5=17,U_4=13,U_3=8,U_2=5,U_1=2,U_0=0$ como cotas, usando [Porto](https://github.com/drporto-bit/erdos-problem-151) y los números clásicos de Ramsey.

Para $J\subseteq V(G)$ se pide un subgrafo rojo de $G[J]$ sin triángulos que contenga una arista de cada clique maximal no trivial **de G** enteramente en J. Para $J=V(G)$ no existe, pues su independiente de doce sería libre. Escoger J mínimo por inclusión donde falla la petición. Si J no contiene cuatro-cliques, una buena bicoloración de sus aristas bastaría, tomando un color junto con las aristas globalmente maximales que contiene. Si no admite bicoloración sin triángulo monocromático, aplicar [el censo y la compensación](cincuenta-tres.md) al núcleo de Ramsey de $G[J]$. Los enlaces, codegrados y retenciones se toman en J inducido. Se cobran todos los vecinos descartados en G, se descuentan sólo coincidencias internas y se usa Porto en 28 para grafos arbitrarios. Las no adyacencias se conservan y las aristas hacia los retenidos se extienden también en G. [Transferencia](../review-151-roja.md). Luego J contiene una cuatro-clique Q. Desde aquí estudiamos sólo esta Q.

## 2. Extensión en un enlace

En un enlace L con aristas rojas R sin triángulos, una extensión es un independiente en R que corta cada clique maximal de L sin arista roja. Se incluyen los aislados como cliques de un vértice. Para $v\in J$, tomar el rojo de $J\setminus\{v\}$. Su restricción a $G[J\cap N(v)]$ no admite extensión, pues las cliques exigidas que aparezcan con v dan cliques maximales del enlace y podríamos unir v por aristas rojas a la extensión.

Retirar vértices de grado cero o uno preserva la imposibilidad. Un aislado se elige y un extremo de grado uno se puede elegir al volver si su arista no es roja, dejándolo fuera en caso contrario. Toda otra clique maximal sigue siendo maximal al retirarlo. Queda un enlace inducido $C_v$ de grado mínimo dos. Si v es una ancla, el triángulo de las otras tres sigue presente.

**Censo pequeño.** En todo grafo sin cuatro-cliques de hasta siete vértices y grado mínimo dos hay extensión para cada elección roja sin triángulos. Basta tratar cada componente. Usar [geng](https://pallini.di.uniroma1.it/) e [insert.py](../../experiments/151/insert.py). Dado un rojo parcial R, buscar una extensión S si se toman las aristas libres como no rojas. Toda ampliación que falle debe poner en rojo una arista de S, pues la independencia sólo se pierde así y las cliques alcanzadas mantienen su cobertura. Ramificar por la primera de esas aristas y descartar triángulos rojos. Si S no existe, R ya es obstrucción. En órdenes tres a siete se tratan 1, 2, 8, 40 y 283 grafos. En ocho ya hay obstrucciones.

Cada vértice de J tiene, pues, al menos ocho vecinos en J con los que forma aristas triangulares. Para toda ancla v, $C_v$ tiene al menos ocho vértices. Si tiene exactamente ocho, alguna elección roja debe fallar la prueba anterior.

**Estrella ampliada.** Para I independiente en $C_v$ y $T\subseteq I$ de tamaño tres,
$$
 |I|+\sum_{u\in T}w(c_{uv})\le7,\qquad w(c)=c-4+[c\le6]+[c\le4]+[c\le1],
$$
con c el codegrado en G. Aquí $c\ge2$. Como en la [estrella sin cuatro-cliques](cincuenta-tres.md), en v retener I. En cada u retener v y, entre sus al menos $7-c_{uv}$ vecinos triangulares que no son v ni lo ven, un conjunto **libre en el enlace inducido** de tamaño al menos $[c\le6]+[c\le4]+[c\le1]$, por los umbrales 1, 3 y 6. Una clique maximal de G con u retenida daría una clique maximal en el enlace. Si consta sólo de una arista, ésta es triangular. No se forma una clique con v y otro retenido en la hoja. Se pueden por tanto sumar los cuatro vértices a un libre del resto. El coste no supera $33-|I|-\sum w(c_{uv})$ por los mismos solapamientos, y un coste de 25 deja 28 vértices, imposible. La función w es monótona en los enteros y podemos usar por c el grado de u en el enlace completo de v.

## 3. Presupuesto del soporte

Usamos dos lemas publicados como borradores de twinkevangelism. Remitimos a [coste mixto](https://github.com/twinkevangelism/erdos-research/blob/main/problem151/order50/MIXED_COST.md) para el primero y a [orden 54](https://github.com/twinkevangelism/erdos-research/blob/main/problem151/order50/ORDER54.md) y [fibras grandes en 53](https://github.com/twinkevangelism/erdos-research/blob/main/problem151/order50/MIXED53.md) para el segundo. En particular no se usa como entrada la clasificación en tres perfiles del segundo trabajo.

Escribir $z=|Z|$, $d_i=8-|B_i|$, $D=\sum d_i$, $r_i=z+8-d_i$, $e=e(Z)$, $x_i=e(Z,B_i)$, $X=\sum x_i$. Hay p trazas de dos anclas y t de tres, contando vértices, $W=p+2t\ge6$, $z=17+W+D$. Los vértices de traza unitaria i son $b_i$ en total. De ellos $A_i$ son activos, con un vecino en $B_i$. Una posición compartida es un vértice de traza de tamaño dos o tres.

Para $i\ne j$ sea $\ell_i(j)$ el número de independencia entre los unitarios activos de i sin vecinos en $B_i\cap B_j$. Escribir $k_j=\sum_{i\ne j}\ell_i(j)$. Se pueden añadir estos $k_j$ vértices al residual $Z\cup B_j$ y sigue siendo posible adjuntar $Q-j$ a todo libre. El orden ampliado no excede 35 por $U_8=35$. También $r_j\ge31$. Por coste mixto,
$$
 e+x_j\ge f(r_j+k_j)-8k_j,\qquad
 (f(31),\ldots,f(35))=(95,104,118,129,140).
$$
Los precios provienen de [Goedgebeur y Radziszowski](https://arxiv.org/abs/1210.5826). En el ampliado se omiten del precio las aristas internas de $B_j$ y los añadidos tienen grado a lo sumo ocho. Cada $B_j$ tiene aristas. En caso contrario, en el enlace de j otra ancla i junto con $B_j\setminus B_i$ sería un independiente que corta cada clique maximal, incluyendo aislados. Se podrían borrar las demás aristas desde j, volviendo maximales las retenidas. Por tanto $r_j+k_j\le34$, pues al orden 35 las 140 aristas agotan el grado máximo ocho. Todo vértice de $B_j$ tiene grado interno a lo sumo $36-r_j$. Tiene al menos $r_j-28$ vecinos en Z, ya que si tras quitarlo junto con éstos quedaran 28 vértices, a ocho libres de allí se podría añadir el vértice quitado y las tres anclas. Una clique sólo en $B_j$ se extendería a j.

Sea C la suma de los grados hacia Z de las posiciones compartidas, ponderados con uno en parejas y dos en triples. El segundo lema da
$$
 4e+X\le14z+2C+\sum_i(1+d_i)(b_i-A_i)+t+h+L. \tag{1}
$$
Aquí $h\le t$ cuenta triples sin ancla saturada, $L=0$ salvo en 0111 y 1111 donde valen 2 y 4 como cotas. Recordemos la justificación. Para $\delta=\sum_{v\in Z}(11-d_G(v))$ se tiene $2e+X+\delta=11z+C$. A la vecindad completa de cada v de Z se añaden las anclas cuyos soportes no ve v y una por cada vecino único distinto en un soporte cuando la posición es compartida o activa, truncando en tres anclas. Las anclas así elegidas no comparten vecino en esa vecindad, las aristas nuevas se extienden y las anclas forman un subconjunto propio de Q. Por tanto las inserciones no exceden la deficiencia de v. Contar dos unidades por soporte ausente y una por único vecino admisible cuesta a lo sumo dos por inserción salvo grupos de tres y el truncamiento. Hay a lo sumo $1+d_i$ vértices de Z con el mismo único vecino en $B_i$, por sustitución en $N(i)$. No se omite un soporte saturado. El coste extra de grupos de tres es a lo sumo $t+h$ y el truncamiento añade a lo sumo uno con tres ausentes, dos con cuatro. Un soporte con defecto uno falta a lo sumo en dos vértices de Z, ya que entre tres hay dos que se podrían añadir, lo que da L. Esto prueba $2\delta\ge8z-X-\sum_i(1+d_i)(b_i-A_i)-t-h-L$, equivalente a (1).

## 4. Reducción por el núcleo

Se tiene $W+D-\min d_i\le9$. Así hay una ancla saturada con $D\le3$ o bien $W=6$ y todos los defectos valen uno. En todo caso $23\le z\le27$. De §2 se obtiene $b_i-A_i\le3-d_i$ pues tres anclas y los demás vértices del soporte han de aportar al menos ocho vecinos triangulares. Cada pareja tiene hasta ocho vecinos en Z y cada triple hasta seis. Las tres anclas de un triple necesitan distinguirse en su enlace, para lo que se requieren al menos otros dos vecinos que tocan esas anclas. Llamar u al número de parejas con traza única de tamaño dos sin otro testigo y con al menos una cara opuesta de Q sin extensión exterior. Se ahorra en ellas uno, ya que el triángulo con la posición debe impedir el borrado de la arista de la pareja. Ambas aristas a la posición requieren otro extensor y éstos son distintos. Resulta
$$
 \sum f(r_i)\le14z+16W+12+\sum_i d_i(2-d_i)-7t+h+L-2u. \tag{2}
$$
En $z=27$ el lado derecho no pasa de 494 frente a 516. Para $z=26$ y $W=9,8,7,6$ vale a lo sumo $520,505,490,477$ antes del ahorro de triples y parejas, frente a precios mínimos $516,505,491,480$. Para las dos primeras columnas un triple ahorra siete o más sin término h y, sin triples, cada pareja tiene testigo y al menos $12-W$ son únicas. Queda $z\le25$, donde $h=L=0$.

## 5. Costes locales y censo

Para una posición compartida x en $B_i$ sea a su grado interno allí y c el número de esos vecinos cuya traza comparte otra ancla con la de x. Imputar a i el coste
$$
  \max(0,2a-1-c)\quad\text{en pareja},\qquad 4a-2c\quad\text{en triple}.
$$
Si H es la suma de todos estos costes, $2C\le16W-H$. En efecto, las vecindades internas de una posición cuentan cada vecino común a dos de los soportes dos veces, con corrección de una mitad por cada c. Tres coincidencias implicarían una clique de cinco. De los once lugares de grado se han ocupado además dos o tres con las anclas. Para las parejas sale el coste sin truncar. Cuando un sumando es negativo el otro es a lo sumo dos veces su grado interno, y el límite de ocho en ese residual justifica truncarlo.

En consecuencia
$$
 H+\sum_i\left((1+d_i)A_i+ f(r_i+k_i)-f(r_i)-8k_i\right)
 \le14z+16W+t+\sum_i\left((1+d_i)b_i-f(r_i)\right). \tag{3}
$$
Enumeramos trazas y defectos salvo permutaciones, usando §1, $z\le25$ y el límite de ocho vecinos de §2. El primer filtro numérico usa (2) con $u=0$ y, para cada ancla, $A_i$ al menos cinco menos el número de posiciones compartidas del soporte, con mínimo cero. En la cuenta posterior se retira el descuento de $8t$ sobre $16W$ procedente de las trazas triples y se usan los costes de (3) en su lugar. Se exploran las posiciones de $B_i$ salvo los unitarios inactivos. Se incluyen todas las compartidas incluso aisladas en el soporte. Quedan de cinco a ocho posiciones. Sobre cada posible grafo sin clique de cuatro en ellas se asignan los papeles, se añaden el triángulo de las otras anclas y los contactos que determinan las trazas. Se excluyen gemelos adyacentes y cliques de cuatro en el enlace. Se ensaya cada subconjunto que contenga a los tres compañeros y tenga grado mínimo dos y al menos ocho vértices. Debe satisfacer la estrella de §2, con los codegrados del enlace total. En ocho se requiere además una elección roja inextensible. Para las otras cardinalidades se relaja esta condición. Se combinan independientemente los cuatro soportes minimizando el lado izquierdo de (3), guardando las ampliaciones acumuladas por cada ancla.

Las 112 posibilidades antes del primer límite de actividad se reducen a 87 con 33 distribuciones locales. Los máximos de derecha menos izquierda en (3) para $z=23,24,25$ son respectivamente $-4,-2,-6$. Luego la existencia de Q es imposible.

## Reproducción

Con Python 3.11, un compilador C++17 y geng de nauty 2.8.9, desde la carpeta principal, ejecutar sin desactivar las aserciones.

~~~sh
for n in 3 4 5 6 7; do ruta/a/geng -qckd2 "$n"; done | python3 -B experiments/151/insert.py
python3 -B experiments/151/insert_exact.py ruta/a/geng
python3 -B experiments/151/cover.py ruta/a/geng
~~~

[El programa conductor](../../experiments/151/cover.py) genera las distribuciones con [roles.py](../../experiments/151/roles.py), compila el [verificador local](../../experiments/151/fast6.cpp), le proporciona los soportes y combina los resultados. No usa los listados de ninguna otra fuente. En la primera [revisión](../review-151-nucleo.md) se corrigió a dos la cantidad de grafos pequeños de orden cuatro. El recuento correcto ya figuraba en la salida.

Esta propuesta para un solo orden no da el resultado para todo n. La prueba depende de teoremas previos, de argumentos escritos y de un censo de grafos fuera de Lean.
