# Adiciones a la construcción cíclica

30 de diciembre UTC. Para el [719](frontera.md) con $r=3$ usar tres clases A, B y C de q puntos cada una, en este orden cíclico. La familia de referencia R conserva las ternas ABC y las de tipo AAB y sus rotaciones. No tiene tetraedros. En efecto una cuaterna con tres puntos del mismo color contiene una terna monocroma y en reparto dos más dos falta un tipo. En el reparto dos, uno y uno falta una terna que usa ambos puntos del color repetido.

Sea G cualquier familia de ternas sobre esos puntos. Llamar adiciones a las de $G\setminus R$ y bajas a las de $R\setminus G$, de recuentos z y w. Probaremos
$$
                    z-w\le 3\nu(G),                          \tag{1}
$$
si no hay bajas, y también si toda pareja está en a lo sumo $q/3$ adiciones, incluso con bajas arbitrarias. En ambas situaciones $|G|-3\nu(G)\le|R|\le T_3(3q)$, sin usar la conjetura sobre la extremalidad de R.

## 1. Tres empaquetamientos

Numerar cada clase por el grupo cíclico de orden q. Una lista usa todas las adiciones AAA y ABB. Las otras dos se obtienen por rotación. Cada adición está en una sola lista. En la primera dar a cada AAA el punto de B de número igual a la suma de los tres números más una constante fija. Dar a cada ABB el punto de C calculado por la misma fórmula, con otra constante.

Las cuaternas del primer grupo sólo necesitan tres ternas AAB como ayuda. Las del segundo usan dos ABC y una BBC. No pueden compartir cara entre grupos. Dentro de un grupo una cara de ayuda determina el punto añadido, conocido por su clase de color, y dos de los tres puntos de la adición. La ecuación de la suma determina el número faltante de modo único y su clase de color está determinada. Así cada lista es un empaquetamiento si R está intacta. Esto da (1) sumando las tallas de las tres listas.

## 2. Bajas arbitrarias

Para una terna f de R, sea $d(f)$ el número de adiciones que podrían usarla como ayuda para alguna elección de las constantes. Para ABC se obtiene la suma de adiciones ABB sobre su pareja AB, BCC sobre BC y CAA sobre CA. Para AAB son las adiciones AAA sobre su pareja AA y CAA sobre la misma pareja. Las rotaciones dan todo lo demás.

Elegir las constantes uniformes. Por cada adición candidata la probabilidad de usar f es $1/q$. Al retirar de las tres listas las cuaternas que perdieron alguna cara de ayuda se pierden en esperanza a lo sumo $\sum_{f\in R\setminus G}d(f)/q$. Como cada lista que queda tiene tamaño a lo sumo $\nu(G)$, se obtiene (1) siempre que
$$
                    \sum_{f\in R\setminus G} d(f)\le qw .       \tag{2}
$$
La hipótesis sobre parejas implica (2), incluso con margen para las bajas no tricolores. También vale la conclusión con sólo (2), sin cota alguna para las parejas que no participan en bajas.

## 3. Una reserva de cuaternas con dos adiciones

La lista que usa AAA y ABB admite además cuaternas CCAA disjuntas en caras de las iniciales, porque sólo usan CAA y CCA. Para cada pareja de A, de números $a,a'$, sean p los puntos de C que junto a esa pareja son adiciones. Se eligen pares distintos $c,c'$ de esos p puntos por
$$
                         c+c'=a+a'+s\pmod q
$$
con el mismo s para toda la lista. No se repite ninguna cara de esas cuaternas, pues cualquier tres vértices determinan el cuarto. Por tanto, para s uniforme hay en esperanza $\binom p2/q$ cuaternas por pareja de A antes de cobrar las bajas CCA, que suprimen a lo sumo una cuaterna cada una. Rotar el argumento para las otras listas.

Sea H el número de bajas no tricolores y sea P la suma de $\binom p2$ para todas las parejas de una sola clase, rotando la definición de p con ella. Como indicó [la lectura independiente](../review-719-ciclica.md), otra opción para las caras CCA es usarlas como ayuda en una lista adicional de CCC completada por A, incluida en la primera lista de §1. Se puede elegir entre ambas reservas. Si M es el número de adiciones monocromas, las tres listas permiten reemplazar (2) por
$$
                 \sum_{f\in R\setminus G}d(f)\le qw+\max(0,P-qH,qM-qH).  \tag{3}
$$

Por ejemplo, si hay todas las adiciones no monocromas y sólo se suprimen ternas tricolores, $d(f)=3(q-1)$ para cada baja y $P=3\binom q2^2$. Basta por ello $w(2q-3)\le 3\binom q2^2$, aunque $d(f)>q$ en todas las bajas para $q\ge2$.

## 4. Usar exclusivamente las reservas

Las tres familias de cuaternas con dos adiciones pueden usarse juntas si se prescinde de las listas originales, ya que las tres parejas de colores dan huellas disjuntas de ternas. Así $\nu\ge P/q-H$. También $\nu\ge M-H$ por las tres reservas monocromas juntas. Es posible mezclar, pues para cada pareja de clases las dos reservas que compiten por su tipo de ayuda no interfieren con las demás parejas de clases. Resulta entonces
$$
               \nu\ge \sum_i\max\{P_i/q,M_i\}-H
$$
con índices i sobre los tipos de ayuda AAB, BBC y CCA. Para CCA, $P_i$ suma $\binom p2$ sobre las parejas de A y $M_i$ cuenta las CCC. Esto incluye el ejemplo final de §3 sin limitar en absoluto las bajas tricolores, para $q\ge3$ y sin adiciones monocromas, pues $P/q=3q(q-1)^2/4\ge q\binom q2=z/3$.

## 5. Dos tamaños cuando q es impar

Se obtiene (1) **sin bajas** también si cada clase tiene q o $q+1$ puntos y $q\ge5$ es impar. Las reservas CCAA del §3 se calculan con inyecciones en el grupo de orden $q+1$, con ganancia media $P/(q+1)$ al sumar las listas. Para las monocromas AAA de las listas ordinarias y las de reserva se usa el mismo grupo con constante uniforme, omitiendo la cuaterna cuando el resultado no pertenece a la clase de llegada. Así se conservan en media al menos $qM/(q+1)$ en cada una de esas dos modalidades.

Para las mixtas ABB que se completan en C usar el grupo de orden q. Colorear las parejas de B con q colores, distintos en las parejas con un vértice en común. Basta hacerlo con $q+1$ puntos numerados por los residuos y un símbolo adicional. A la pareja de dos residuos dar su semisuma modular y a la que use el símbolo adicional dar el otro residuo. Elegir el elemento de C numerado en un subconjunto de tamaño q por la suma del color de la pareja y el número del punto de A. Para A de tamaño q numerar biyectivamente. Si tiene tamaño $q+1$, repetir un número en una única pareja de A elegida uniformemente y dar a los restantes puntos números distintos de los ya usados.

Una ayuda ABC determina el segundo punto de B por la propiedad de la coloración. Una ayuda BBC puede repetirse únicamente si los dos puntos de A que se completaron compartían número. Para cada pareja de B con p adiciones ABB el coste esperado de conservar sólo una de las dos en conflicto es a lo sumo $\binom p2/\binom{q+1}2$. Rotar. Así el coste total esperado por las mixtas se acota por $2P/[q(q+1)]$.

Tomar la media de las dos modalidades de reserva. El total esperado en las tres listas es al menos
$$
  (z-M)-\frac{2P}{q(q+1)}+\frac{3qM}{2(q+1)}+\frac{P}{2(q+1)}\ge z,
$$
como se quería. Ninguna de estas numeraciones usa el tamaño exacto del número de Turán.
