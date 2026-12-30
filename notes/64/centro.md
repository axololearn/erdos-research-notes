# Una sola estrella a través de varias reducciones de escala

30 de diciembre de 2026 UTC. [Fuentes](frontera-bloques.md). Se combinan [la prueba para la pieza mínima](marcas.md), [el recuento local de defectos](frontera-interior.md) y la saturación por caminos de [Nostos, apéndice B](https://doi.org/10.5281/zenodo.24635956).

## 1. Resultado

Sean $0<\delta<1/10$ y T un entero positivo fijados. Para cualquier pieza mínima G de [marcas](marcas.md) suficientemente grande, de orden N, existen conjuntos W de tamaño acotado por una constante $N_0(\delta,T)$ con las siguientes propiedades.

* En W hay una lista de excepciones D de tamaño a lo sumo $\delta |W|$. Los conjuntos $W-D$ son disjuntos entre sí y en total cubren al menos $c_0 N$ vértices, para una constante $c_0>0$.
* Cada vértice de $W-D$ tiene grado al menos dos en el inducido de W. Añadiendo **un solo vértice** vecino de todos los de grado dos de $W-D$, se consigue grado al menos tres en $W-D$ sin introducir ninguna potencia de dos como longitud de ciclo hasta T inclusive.
* Si $|W|+1\le T$, hay al menos una excepción. De hecho con cero excepciones y ese tamaño se obtiene una contradicción, pues el vértice añadido sería la única posible excepción de grado y podría podarse si es hoja.

Las piezas no tienen restricción de grado máximo. Cada centro es auxiliar y puede representar vecinos exteriores distintos. No se excluyen potencias largas en el grafo aumentado. No se deduce que los W sean disjuntos en sus excepciones.

## 2. Un criterio local con centro previo

Tomar $a=1/200$, $b=\delta/8$, $c=b(1-2^{-a})/4$ y $K=\lceil(3/c)^{1/(1-a)}\rceil$. Un estado es un inducido J de G, de m vértices, con una lista D de excepciones que pueden tener grado arbitrario, y un centro auxiliar o que se puede unir a los de grado dos fuera de D. Los demás fuera de D tienen grado al menos tres en J. Pedir que $J+o$ con esas conexiones evite las potencias hasta $K+4$ inclusive.

Existe $\eta>0$ constante, que podemos tomar menor que b, tal que para m suficientemente grande no existe tal estado con
$$
 |D|\le\eta m,\qquad \Delta(J)\le m^{3/4},\qquad
 |N_J(S)|\ge c |S|^{1-a}\quad (1\le |S|\le m/2).              \tag{1}
$$
Aplicar la construcción de [dos §2](dos.md) dentro de J para $\epsilon=1/4$ y $\alpha=c m^{-a}$. En cada paso local se retiran Q para formar R como allí. En los inicios descartar dos uniones de conjuntos conexos de R de tamaño hasta M con frontera en R a lo sumo tres, como en [frontera interior](frontera-interior.md).

* Descartar los que tocan Q por arista. Su unión tiene tamaño $o(\nu m)$ por la cuenta de dos, y suma de grados en R de orden $o(m)$ porque esos grados no superan $M+2$.
* Descartar también aquellos que no tocan Q y contienen algún miembro de D. Por (1) su orden es a lo sumo K, su unión tiene tamaño a lo sumo $(K+4)^4\eta m$ y los grados son a lo sumo $K+2$.

La unión U de lo descartado contiene a todos los vértices de grado menor que tres en R que tocan Q o pertenecen a D, por considerar los conjuntos de un punto. Fuera de U cada vértice tiene grado al menos tres en R o es una marca de grado dos unida al centro previo. Nadie tiene dos vecinos de estas últimas por prohibición de cuadrados con el centro. Hay al menos $m/4$ vértices fuertes fuera de U, tomando $\eta\le1/(100(K+4)^6)$. En efecto, salvo a lo sumo la suma de grados de U, cada marca tiene un vecino fuerte fuera de U y los vecinos asignados son distintos. Elegir un fuerte a' fuera de U y de su vecindad y un vecino fuerte b' también fuera de U.

Para todo conjunto pequeño de frontera a lo sumo tres que contenga a' o b' y sea conexo, la frontera es la misma en R y en J, su orden es a lo sumo K y no contiene excepciones. Si la frontera tiene tamaño uno o dos, se aplican las cuentas de [marcas §2](marcas.md). El centro previo está disponible también al considerar caminos que pasen por la frontera, aunque algún vértice de ésta sea excepcional. En el subgrafo de orden a lo sumo $K+2$, añadir el centro a las marcas interiores no introduce potencias. Así se obtiene el mismo resultado sobre separadores, incluida la hipótesis de [bipolar](bipolar.md). Si la frontera mínima es tres se aplica [marcas §3](marcas.md) sin cambios. El cierre de marcas §4 dentro de J produce una potencia prohibida, demostrando el criterio.

## 3. Reunir los centros

Poner $F(m)=\max(T,K+4)\,(\log(2m))^4$, con logaritmos naturales. Trabajar con un estado de orden m grande en que el centro evita potencias hasta $F(m)$. Sólo se usará esta condición adicional durante la reducción. Al comienzo sirve G con centro vacío y sus dos defectos como excepciones.

La suma de grados de cualquier inducido de G es $O(m)$ por [Liu y Montgomery](https://rhmontgomery.warwick.ac.uk/papers/22oddcycleproblem.pdf#page=1). Tomar en $J+o$ el conjunto $X_0$ del centro y de todos los vértices de grado en J mayor que $m^{3/5}$. Así $|X_0|=O(m^{2/5})$. Para $h=\lceil(\log\log m)^2\rceil$ rondas y $i=0,\ldots,h-1$, por cada longitud t potencia de dos entre 2 y $F(m)/2$, tomar una familia maximal de caminos de esa longitud entre extremos distintos en $X_i$, con interiores fuera de $X_i$ y disjuntos entre sí dentro de la familia. Añadir todos los interiores a $X_i$ para formar $X_{i+1}$.

Cada familia tiene $O(|X_i|)$ miembros. No hay extremos repetidos por ausencia de potencia $2t$ en $J+o$. En el grafo de las parejas sobre $X_i$, quitar o. Cada ciclo que queda se levanta a un ciclo en J de t veces la longitud, de modo que este grafo no contiene potencias **de ningún tamaño** y se aplica Liu y Montgomery. Sólo se perdieron a lo sumo $|X_i|-1$ parejas. Esto prueba
$$
                |X_h|\le O(m^{2/5})(C F(m))^h=m^{2/5+o(1)}.
$$

Elegir i con diferencia de vecindades cerradas $N[X_{i+1}]-N[X_i]$ de tamaño a lo sumo $(m+1)/h$. Retirar $X_{i+1}$ y conservar como excepciones, además de las antiguas que queden, esa diferencia y todos los que pierden dos o más vecinos en $J+o$, contando también la eventual pérdida del propio centro. Estos últimos son a lo sumo $|X_{i+1}|^2$ por ausencia de cuadrados. Se han añadido a lo sumo $2m/h$ excepciones para m grande. Fuera de ellas el grado restante es al menos dos, y todo vértice de grado dos tiene vecino en $X_i$. Se puede poner **un nuevo centro único** para todos ellos, sin crear potencias hasta $F(m)/2$, por maximalidad de las familias como en [marcas §1](marcas.md).

## 4. Cortes y reinicios

Sin contar el centro como vértice, dividir lo restante por (1) mientras falle la condición de expansión. Con tamaño actual s y un testigo de tamaño $x\le s/2$, su frontera de tamaño $y<cx^{1-a}$ se incluye en ambos hijos, de tamaños $x+y$ y $s-x$. Ambas copias de cada punto de frontera pasan a ser excepciones. Todo punto restante conserva en su hijo sus adyacencias internas y, si procedía, su conexión al centro. El centro se restringe por separado en cada hijo. Con $r=|D|$, el potencial
$$
                            r-b s^{1-a}
$$
no aumenta al sumar los dos hijos. En efecto r sube a lo sumo $2y$ y la ganancia en las potencias de tamaño es al menos $(1-2^{-a})x^{1-a}$, como en [frontera interior §2](frontera-interior.md).

Para un hijo final de orden l, detenerse si $l\le N_0$, o si $l\ge m^{4/5}$. En el segundo caso y con $l>N_0$, el grado máximo es a lo sumo $m^{3/5}\le l^{3/4}$ y el criterio de §2 implica $r>\eta l$. Si $N_0<l<m^{4/5}$, reiniciar §3 con ese estado. Vale $F(l)\le F(m)/2$ para m suficientemente grande. Se conserva siempre el umbral T, incluso en los terminales pequeños. Tomar $N_0$ tan grande que se cumplan todas las exigencias anteriores, uniformemente para los estados que se procesan.

## 5. Coste total

Llamar reinicios también a la etapa inicial de §3. El coste de un reinicio de tamaño m en el potencial de §4 es a lo sumo $3m/h$, pues se pierden a lo sumo $m^{2/5+o(1)}$ puntos y la función $s^{1-a}$ pierde a lo sumo uno por punto. El total de puntos retirados también está acotado por esta misma cuenta. Sea L la suma de tamaños de los estados terminales, con multiplicidad, y C la suma de los costes $3m/h$. La duplicación acumulada por cortes es a lo sumo la suma terminal de excepciones más el total retirado. En efecto por cada copia extra se añade al menos una excepción, conservada hasta el final salvo retirada. Por el potencial,
$$
  \sum r_{\rm fin}\le 2+C+bL,\qquad
  N-C\le L\le N+2+2C+bL.                                           \tag{2}
$$

Además $C\le o_{N_0\to\infty}(1)(L+C)$. Para verlo, cada unidad de masa de un reinicio puede seguirse a una ocurrencia terminal o retirada, eligiendo en una duplicación sólo una copia. Para una misma ocurrencia, los reinicios que la cargan forman una cadena de antecesores, con los valores de $\log\log m$ decreciendo en cada paso al menos en $\log(5/4)$. Así la suma de $3/h$ es $O(1/\log\log N_0)$ por la cola de los recíprocos de cuadrados. Esto prueba la cota sin suponer que las piezas sean disjuntas. Con (2) podemos exigir $C\le\eta N/100$ y $L\le 2N$ aumentando $N_0$.

Llamar malas a las terminales grandes y a las pequeñas con $r>\delta l$. El potencial final sobre las malas es al menos $\eta/2$ por unidad de masa, tomando $bN_0^{-a}\le\eta/2$. Las buenas aportan al menos $-b$ por unidad, pero esta última cota por sí sola no controla las malas grandes cuando $b>\eta$.

Sea g la masa buena. Se tiene
$$
          (\eta/2)(L-g)-b g\le 2+C,
$$
luego $g\ge (\eta/(4b+2\eta))N$ para N suficientemente grande. En cada pieza buena hay al menos una fracción $1-\delta$ de puntos no excepcionales, y no se repiten porque toda duplicación crea dos excepciones. Esto prueba §1.

Con $T\ge 2/\delta$, cada pieza buena tiene por tanto más de $1/\delta-1$ vértices. La dependencia de $N_0$ respecto de T impide deducir que la estrella sea inocua a todas las longitudes en cada pieza. El centro previo de §2 se necesita sólo para los subconjuntos de talla a lo sumo $K+2$.
