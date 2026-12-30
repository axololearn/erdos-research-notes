# Comparación de dos orientaciones en los enlaces

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). Uso la notación de [Lopez, Paired roots in graph links](https://github.com/Javilop/erdos-719-paired-roots/blob/1061246f649fdf862089b5992566f166557c5341/paper.pdf). La prueba incluye las reducciones que se utilizan de allí.

## 1. Tramos cortos

Para un grafo simple finito G sea D el conjunto de los vértices de grado al menos tres. Poner $H=G[D]$ y Z el conjunto de vértices con grado al menos tres en H que pertenecen a algún ciclo impar de H.

Cortar cada ciclo impar de H que toca Z en los tramos entre visitas sucesivas a Z. Una sola visita da el ciclo entero como tramo. Suponer que Z es independiente y que cada tramo de longitud tres vuelve al mismo extremo y tiene los dos vértices interiores de grado tres en G.

**Proposición.** G admite un emparejamiento M y una cubierta de vértices de $G-M$ de tamaño a lo sumo $|M|$, propiedad WKE. No se exige que Z tenga tamaño acotado.

Elegir los dos vértices interiores de cada tramo de longitud tres como pareja y tres interiores en cada tramo impar más largo como terna. En un ciclo impar que no toque Z tomar una terna cualquiera. Todos estos grupos son disjuntos contando una sola vez cada tramo no orientado. Los interiores tienen grado dos en H, de modo que cada uno determina el tramo al seguir las dos direcciones o un ciclo que constituye una componente. Cada ciclo impar contiene un grupo. Cada vértice de un grupo tiene algún vecino ligero, o sea de fuera de D.

Si para una pareja x,y hay un camino x,u,v,y con u,v ligeros, retirar los cuatro vértices comprando x,y y emparejando xy y uv. Todas las aristas incidentes están pagadas o emparejadas. Repetir, conservando la designación original de vértices ligeros y los grupos que quedan. Los retirados de D sólo tenían aristas en H hacia su pareja y hacia Z. Cada grupo restante conserva sus vecinos ligeros porque u,v tenían grado dos. Los ciclos impares restantes conservan al menos un grupo completo y cada pareja restante conserva el mismo vértice terminal común.

## 2. Las raíces de Lopez

En el grafo restante tomar un conjunto independiente maximal I de ligeros que maximice el número de vértices no ligeros servidos por un vecino en I. Sea A el complemento.

En A construir el multigrafo B con una arista por cada marca de I de grado dos entre sus dos vecinos, y un lazo en el vecino de cada marca de grado uno. Los vértices aislados de B entran en los dos lados R,S. En cada árbol no trivial de B elegir dos hojas distintas y asignar una a cada lado. Ningún otro vértice entra en los lados. Para cualquiera de los dos órdenes $(U,V)$ de los lados basta conseguir
$$
                  \tau(G[U])\le\nu(G[V]),                                  \tag{1}
$$
donde se usan cubierta de vértices y emparejamiento usuales. En efecto, comprar $A\setminus U$ y la cubierta del lado U. Emparejar el lado V internamente y emparejar cada vértice de $A\setminus V$ con una marca que lo sirve. En B orientar los árboles desde la raíz de V y en cada componente con ciclo orientar un ciclo y desde él un bosque abarcador. Usar la marca entrante en cada vértice que la tenga. Las hojas de U reciben su única marca y los aislados ninguna, de modo que toda arista sin pagar está emparejada. Además $|A\setminus V|=|A\setminus U|$.

Todo ligero en A tiene a lo sumo un vecino en A. Decir que un no ligero está protegido en un lado si falta en él o si allí tiene un ligero como hoja. Para cada vértice de grupo servido por I, o bien falta en ambos lados o bien la variable que ordena las hojas de su árbol especifica su lado de ausencia.

Para un vértice de grupo y no servido, elegir su vecino ligero v en A. Hay una marca u vecina de v. El intercambio de u por v ganaría y, así que se perdería otro no ligero z que tiene a u como única marca. Aquí se usa que podemos volver a completar I hasta maximalidad. La variable del árbol de dos vértices v,z en B da protección a y en el lado que toma v en lugar de z, pues y es aislado en B. Cada variable aparece a lo sumo dos veces, bien en sus dos hojas no ligeras con lados opuestos, bien en y,z con el mismo lado. Llamaremos a cada aparición una petición de protección.

## 3. Ciclos de peticiones

Se ignoran los grupos con protección automática en ambos lados. Construir el multigrafo de variables con una arista por pareja entre las dos variables que la sirven. Pedir que los dos extremos de cada arista especifiquen lados distintos. Los grados son a lo sumo dos contando los lazos por dos. Resolver cada ciclo compatible y, en cada ciclo incompatible, suprimir una arista y resolver el camino. Queda en esa arista el mismo lado para las dos peticiones. Elegir S invirtiendo si hace falta. Un ciclo incompatible de una sola arista sería un lazo de peticiones iguales, descartado por la retirada del camino del §1.

En los caminos restantes podemos también atender cada terna. En el bosque que forman las aristas de las parejas restantes un árbol de t variables gasta $2t-2$ de sus $2t$ posibles apariciones, por lo que entre las tres peticiones de cada terna hay dos en componentes distintas. Añadir una arista que exija lados opuestos entre ellas y repetir. Los ciclos previos ya habían gastado todas sus apariciones. Orientar el bosque final desde una variable por componente.

## 4. Comparar dos realizaciones

Dejar fijas sólo las variables de ciclos incompatibles. Comparar la realización anterior con la que invierte todas las demás variables. S admite en ambas realizaciones una cubierta y un emparejamiento iguales en tamaño. En efecto, en S toda pareja y toda terna tiene un protegido. Por cada protegido presente pagar el vértice y emparejarlo con su hoja ligera. Tras retirarlos no queda ciclo impar y se aplica König.

Analizar ahora en ambos lados un ciclo incompatible con l parejas. Cada una de las variables de este ciclo tiene exactamente dos apariciones.

* Las de peticiones opuestas dejan una hoja no ligera de B por lado. El vértice presente no tiene ningún otro vecino ligero en G, por el grado tres en las parejas.
* La de peticiones iguales de y,z deja en su lado de protección el vértice y con hoja v, que se retiran de ambos problemas al precio de una unidad de cubierta y una unidad de emparejamiento. En el otro deja y y z, sin hojas ligeras. En efecto, los tres vecinos de cada uno ya están especificados.

Si hay t variables de peticiones iguales, son $(t+1)/2$ en S y $(t-1)/2$ en R por la cuenta de peticiones $(l+1,l-1)$ en S y R. Tras las retiradas anteriores las $l-1$ parejas satisfechas dejan cada una un vértice por lado, unido sólo a su terminal común si está presente. La pareja fallida deja sus dos vértices en R. Emparejarlos entre sí en R y retirarlos, pues en R sólo se busca un emparejamiento. Así se han sumado **las mismas unidades** al emparejamiento de R que las retiradas en S para la cubierta, a saber $(t+1)/2$.

Repetir en todos los ciclos incompatibles. Cada S residual es isomorfo al R residual de la **otra** realización. Fuera de las variables fijas los lados se intercambian exactamente. De las variables fijas sólo subsisten los vértices sueltos de las parejas satisfechas, que se identifican entre sí en cada pareja, pues tienen el mismo terminal. Ningún ligero adicional aparece en estas variables. Cada S residual admite todavía una cubierta de tamaño igual al emparejamiento máximo, bien por el mismo pelado, bien porque retirar una hoja y su vecino descuenta una unidad exacta a ambos óptimos. Elegir como S el residual con menor número de emparejamiento. El otro proporciona el de R y las unidades reservadas coinciden. Esto prueba (1) y la proposición.

## 5. Para el 719

En una familia mínima de k-conjuntos, $k\ge3$, que viole la cubierta por a lo sumo $k-1$ caras de tamaño $k-1$ por miembro de un empaquetamiento máximo sin cara repetida, ningún componente con aristas de ningún enlace en $k-2$ puntos A satisface la proposición. Es [la reducción de Lopez, §16](frontera.md). Si existe el testigo anterior en la componente comprar A más cada vértice pagado, y comprar cada pareja emparejada más A salvo un punto de A en todas las formas posibles. El coste es a lo sumo $(k-1)|M|$. Se cubren todas las filas representadas por la componente y todas las que comparten una cara con alguna de las filas emparejadas. El problema restante admite entonces añadir las filas emparejadas. La reducción se puede repetir siempre que en cada paso se verifiquen las hipótesis sobre los enlaces actuales.

## 6. Todas las multiplicidades y todos los triángulos terminales

Se puede quitar la hipótesis de grado tres en G sobre los dos interiores de cada tramo de longitud tres. Tampoco hace falta la independencia de Z si se formula la hipótesis directamente con grupos.

**Versión ampliada.** Supongamos que hay grupos disjuntos de vértices de D con vecinos ligeros, de tamaño tres o dos, de modo que todo ciclo impar de H contiene un grupo y que cada pareja x,y satisface
$$
                 N_H(x)=\{y,c\},\qquad N_H(y)=\{x,c\}
$$
para algún c exterior a todas las parejas. Entonces G es WKE.

La reducción inicial del camino x,u,v,y sigue funcionando. Aunque x,y tengan otros vecinos ligeros, ambos quedan pagados y los únicos ligeros eliminados son los del camino que ya tenían completos sus dos grados.

Para cada vértice w de grupo que no falte automáticamente en ambos lados, considerar **todas** las posiciones que le ofrecen protección. Una posición es una de las dos hojas escogidas en un árbol. La propia hoja w, si está elegida, le ofrece protección en el lado que la omite. Cada hoja ligera v elegida vecina de w le ofrece protección en el lado que la incluye, pues allí w falta o tiene a v como hoja. Hay al menos una oferta por el §2. Cada posición sirve a lo sumo a un vértice, pues un ligero de A tiene a lo sumo un vecino en A. Comenzar el §3 eligiendo una de las ofertas de cada vértice.

Si alguna petición en un ciclo incompatible del multigrafo de parejas tiene segunda oferta, reasignarla a esa otra posición. La posición nueva está libre y su variable tiene a lo sumo una incidencia, de modo que está en una componente distinta, un camino o una variable aislada. La antigua arista abre el ciclo y la nueva une dos caminos sin crear ciclo. Esto vale también con un lazo. Repetir hasta que cada petición de los ciclos incompatibles tenga una única oferta.

Ahora un vértice servido en tales ciclos usa su propia posición y carece de vecino ligero en los dos grafos de raíces. Un vértice no servido y tiene su posición ligera v según el §2 y no puede tener otro vecino ligero en ninguno de los grafos de raíces. En efecto, todo ligero de A tiene una marca vecina, así que para aparecer en algún lado ha de ser hoja elegida y ofrecería otra posición. Su variable es la del árbol v,z del §2. Por la saturación de las posiciones en el ciclo, z usa la otra posición para sí mismo. Esto recupera exactamente las dos clases de variables del §4, incluidas las incidencias relevantes con ligeros y la exclusión del lazo incompatible. Terminar por §§3–4.

En particular basta que cada ciclo impar de H contenga tres vértices consecutivos de grado dos en H, o bien el ciclo sea un triángulo con dos vértices de grado dos en H. Para el segundo caso con un vértice de grado superior elegir su pareja. Las cadenas maximales de vértices de grado dos que contengan tres consecutivos en un ciclo permiten elegir una terna por cadena. En componentes que sean ciclos impares elegir una terna cualquiera.

Esta última condición se conserva al quitar aristas y vértices de G. El conjunto de no ligeros sólo disminuye y en cada ciclo impar superviviente los vértices de grado dos en H deben seguir teniendo ese grado en el nuevo subgrafo de no ligeros. Por ello en una secuencia de borrados como la del corolario 3 de Lopez basta comprobar en cada componente prevista esta última condición de ciclos antes de los borrados adicionales del §5.

## 7. Familias no limitadas por el número de ramificaciones

Sea b par, al menos cuatro. Partir de $K_{b,b}$ y en cada vértice izquierdo $a_i$ colgar un triángulo $a_ix_iy_i$. Por cada par de índices consecutivos $i=2j-1,i'=2j$, añadir dos caminos de interiores nuevos, de longitud tres entre $x_i,x_{i'}$ y de longitud dos entre $y_i,y_{i'}$. Entonces H es el grafo anterior a los caminos y los únicos ciclos impares de H son los triángulos. En G hay ciclos impares largos, por ejemplo utilizando el camino de longitud tres, las aristas hacia los dos terminales y un vértice derecho común. El conjunto Z tiene tamaño b y es independiente. La cota de Lopez para Z independiente da $\lfloor b/4\rfloor$, mientras que aquí el defecto es a lo sumo cero.

Cada camino de longitud dos aporta una marca obligada por maximalidad y por tanto una variable de peticiones opuestas. Cada camino de longitud tres aporta exactamente una marca y da una variable de peticiones iguales. Así, con las parejas de §1, para cada pareja de índices se genera un ciclo incompatible de longitud dos, con multiplicidad arbitrariamente grande en conjunto. El ejemplo muestra la diferencia con los enunciados del teorema 1 de Lopez. No pretende descartar otras maneras de encontrar testigos en estos grafos concretos.

## 8. Qué hace falta cuando los terminales difieren

En la versión ampliada se permiten también parejas $x,y$ con $N_H(x)=\{y,c\}$ y $N_H(y)=\{x,d\}$ para terminales c y d fuera de todas las parejas. Basta exigir que, tras las reasignaciones del §6, en cada ciclo incompatible se pueda designar una pareja para el fallo de modo que, entre las demás, coincidan los dos multisets de terminales de los vértices sueltos en R y S del §4. En particular basta una sola pareja con terminales distintos por ciclo incompatible, pues se la puede designar para el fallo.

Para justificarlo, en cada ciclo incompatible probar cada posible arista de fallo con las peticiones de esa arista fijadas en S. En lugar de identificar el vértice suelto con su compañero, usar cualquier biyección de los vértices sueltos de R a los de S que conserve el terminal. El grafo residual sigue siendo el de la realización inversa incluso si algún terminal falta en ese lado. El resto de la comparación permanece igual. Este criterio depende de los datos finales de elección de ofertas y no se afirma que se conserve al quitar aristas.
