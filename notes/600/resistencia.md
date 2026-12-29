# Resistencia simultánea a las adiciones y a la duplicación de vecindades

29 de diciembre de 2026 UTC. Obstrucción a dos métodos para [Erdős 600](https://erdosproblemaday.com/problem/600), en el caso de pasar de uno a dos triángulos por arista. Prueba candidata. No se afirma que estos ejemplos sean extremales.

## 1. Resultado

Hay una sucesión de grafos simples G de orden $n\to\infty$ y números $D=D(n)$ tales que

* $D\ge n\exp(-O((\log n)^{2/3}))$ y todo grado es $(1+o(1))D$, uniformemente.
* Cada arista está en un solo triángulo y cada pareja no adyacente de vértices distintos tiene al menos cinco vecinos comunes.
* Para **toda** elección simultánea de dos conjuntos disjuntos X,Y del mismo cardinal positivo b, suprimir X, quitar las aristas sin testigos y duplicar cada vértice de Y, poniendo todas las aristas entre copias de extremos adyacentes, pierde al menos $Db/10$ aristas respecto de G.

El resultado del intercambio tiene cada arista en uno o dos triángulos. La segunda condición impide mejorar G sólo por adiciones. La tercera impide todas las mejoras por el intercambio anterior, incluso si $b$ tiene orden lineal en n. No se excluyen cambios de aristas no prescritos por estas dos operaciones ni una combinación del intercambio con nuevas adiciones. La estimación de densidad es más débil que la de [la primera construcción saturada](saturacion.md), en la cual no se pedía resistencia a la duplicación.

## 2. Criterio suficiente para la tercera condición

Usaremos dos propiedades de distribución. En un grafo donde cada arista está en un triángulo único, considerar las seis ordenaciones de cada triángulo y escribir $\mathbb E_T$ para el promedio uniforme sobre los triples ordenados resultantes. Las dos propiedades que buscamos son
$$
 \begin{split}
  \mathbb E_T f(x)g(y)j(z)&=\bar f\,\bar g\,\bar j+o(1)
       &&\text{uniformemente para }f,g,j:V(G)\longrightarrow[0,1],\\
  e_G(U)&\le D|U|/20 &&\text{para }|U|\le10^{-21}n.                    \tag{1}
 \end{split}
$$
Las barras son medias uniformes en los vértices y $e_G(U)$ cuenta las aristas internas. La primera propiedad se usará sólo en conjuntos de tamaño proporcional a n.

En efecto, si $b\le10^{-21}n$, suprimir X cuesta $\sum_{x\in X}d(x)-e_G(X)$ aristas más las de los triángulos con un solo vértice en X que quedaron sin testigos. El número de estos triángulos es al menos
$$
                  \frac12\sum_{x\in X}d(x)-2 e_G(X).
$$
Cada triángulo con dos vértices en X suma dos en el primer término y se descuenta dos, y con tres se descuenta de más. La ganancia por las copias no supera $\sum_{y\in Y}d(y)+e_G(Y)$. El balance a favor de G es al menos $(1/2-o(1))Db-3e_G(X)-e_G(Y)$, suficiente.

Si $b>10^{-21}n$, poner $w=1+{\bf1}_Y-{\bf1}_X$. La proporción de aristas que queda tras el intercambio es exactamente
$$
             \mathbb E_T w(x)w(y){\bf1}_{w(z)>0}.
$$
Se cuenta cada arista orientada con su testigo único. Aplicando (1) a $w/2,w/2,{\bf1}_{w>0}$, el valor es $1-b/n+o(1)$. Como hay $(1+o(1))nD/2$ aristas, esto da la conclusión con la constante indicada.

## 3. Esquema y parámetros

Todos los logaritmos son naturales. Tomar h potencia de tres que tiende a infinito. Usaremos los siguientes parámetros.
$$
\begin{gathered}
 k=\lfloor\sqrt{\log h}\rfloor,\quad M=h^k,\quad
 q=h^{20},\quad d=2h^2,\quad K=h^4,\quad Q=h^{100},\\
 s=\lfloor h^{1-83/k}\rfloor,\qquad
              D_*=2d s^k=(1+o(1))\,4qM/(Qh).
\end{gathered}                                                      \tag{2}
$$
En lo sucesivo h es suficientemente grande. Cada una de q clases se divide en $2K$ hojas, K a la izquierda y K a la derecha. Cada hoja tiene M vértices ordinarios. Los centros, en cantidad $\binom K2 Q^3h^2=o(M)$, son vértices aparte. Primero construimos un grafo de diámetro dos con un triángulo por arista y grados $(1+o(1))D_*$. Una ampliación final lo lleva a cinco testigos en las parejas no adyacentes. La ampliación y las estimaciones de distribución se prueban en las secciones finales.

Las aristas **principales** están entre clases distintas. Se prescriben mediante triángulos entre hojas y una construcción aditiva dentro de cada triple de hojas. Darán casi todo el grado de cada vértice ordinario. En una misma clase habrá aristas **auxiliares** entre hojas izquierdas y derechas. Cada centro se unirá a un emparejamiento inducido en cuatro hojas por clase. Las aristas auxiliares y las aristas de los centros servirán para cubrir las parejas sin testigo. Casi todas las aristas del grafo serán principales, aunque los centros tengan grado comparable al de los demás vértices.

## 4. Triángulos entre clases y entre hojas

Empezar por una familia de triples de las q clases. Se requiere que cada clase esté en $(1+o(1))d$ triples, que cada pareja figure en a lo sumo uno y que todo triángulo del grafo de parejas sea un triple elegido. Se requiere además la primera propiedad de (1) para esos triples y la cota
$$
               e(U)\le10^{-6}d|U|\qquad(|U|\le10^{-12}q).          \tag{3}
$$
Aquí e cuenta las parejas inducidas en el grafo de clases.

**Existencia.** Tomar independientemente cada triple con probabilidad $2d/q^2$. Los grados en triples son sumas de Bernoulli de media $(1+o(1))d$ y se concentran uniformemente. Para conjuntos fijos de clases A,B,C contar las ordenaciones en $A\times B\times C$. La media es $2dq(|A||B||C|/q^3+O(1/q))$. Las contribuciones de los triples distintos son independientes, con sumandos acotados por seis y varianza total $O(dq)$. La desigualdad de Bernstein con error $d^{-1/4}dq$ da probabilidad $\le2\exp(-\Omega(\sqrt d\,q))$ de desviación mayor. Basta sumar sobre las $8^q$ elecciones, incluyendo los tres conjuntos completos para el denominador. El resultado pasa de indicadores a funciones en $[0,1]$ por integración de conjuntos de nivel.

Para $|U|=u\le10^{-12}q$ el número de triples elegidos con dos o más vértices en U tiene media a lo sumo $du^2/q$. Cada uno da a lo sumo tres parejas en U. Por la cota binomial $(\mathrm e\mu/b)^b$ para superar $b=10^{-6}du/3$ con media $\mu$, la probabilidad de violar (3) es $\exp(-\Omega(du))$ como máximo. Basta sumar sobre a lo sumo $q^u$ conjuntos por tamaño. Las estimaciones de concentración de este párrafo y el anterior son las usuales para variables independientes. Para los grados se puede usar la misma desigualdad de Bernstein con desviación $d^{3/4}$.

En el grafo de incidencia de clases con triples, dos ciclos distintos de longitudes cuatro o seis cuyas colecciones de triples usan alguna clase común darían una colección conexa de $a\le6$ triples con al menos dos ciclos independientes. Si sus triples usan b clases, el grafo de incidencia tiene $3a$ aristas y $a+b$ vértices. Por tanto $b\le2a-1$. El número esperado de tales colecciones es $O(\sum_{a=1}^6 q^{2a-1}(2d/q^2)^a)=o(1)$, pues sólo hay un número acotado de formas. Con probabilidad tendiente a uno podemos eliminar un triple por ciclo corto perdiendo a lo sumo uno en cada clase. Se conserva (3) y el error en la distribución de triples es $o(1)$. La ausencia de ciclos de cuatro impide repetir parejas. Un triángulo de parejas que no sea un triple elegido usaría tres triples distintos en un ciclo de seis.

Para cada triple de clases emparejar sus tres listas de $2K$ hojas en triples mediante dos biyecciones independientes y uniformes, independientemente entre triples de clases. El grafo de parejas de hojas sigue teniendo un solo triángulo por arista. Dos hojas de una misma clase no tienen vecino común en ese grafo. Cada hoja tiene a lo sumo $3d$ hojas vecinas. Necesitaremos que el nuevo grafo tenga la primera propiedad de (1) para las hojas y
$$
                 e(U)\le10^{-3}d|U|\qquad (|U|\le10^{-17}\cdot 2Kq).                \tag{4}
$$

Para el primer requisito, fijar tres subconjuntos de hojas. La esperanza de la proporción de triples ordenados en su producto es la media anterior sobre las clases con las tres funciones de proporciones dentro de cada clase. Intercambiar dos imágenes de una biyección cambia a lo sumo doce términos del recuento. Al revelar las biyecciones imagen a imagen, la diferencia de esperanzas condicionales correspondientes a dos opciones se acota por doce, pues se emparejan las terminaciones intercambiando esas imágenes. Hay $O(dKq)$ pasos. La desigualdad de Azuma para esta martingala de esperanzas condicionales, con error $d^{-1/4}dKq$, da probabilidad $\le2\exp(-\Omega(\sqrt d\,Kq))$. Se suma sobre las $8^{2Kq}$ elecciones y se pasa a funciones por integración.

Para comprobar (4) y otras cotas posteriores se usarán dos observaciones.

1. Si un grafo de N vértices y grado máximo $\le3d$ cumple $e(U)\le\eta d|U|$ para $|U|\le pN$, entonces, para $0\le u_i\le1$ con $\sum u_i\le p\gamma N$, se tiene
$$
                   \sum_{ij\in E}u_i u_j\le (2\eta+3\gamma)d\sum_i u_i.           \tag{5}
$$
En los extremos con $u_i\ge\gamma$ hay a lo sumo pN vértices. Todo subgrafo suyo tiene un vértice de grado a lo sumo $2\eta d$ y eliminándolos uno a uno se cobra cada producto al primer extremo eliminado. Si un extremo es ligero basta cobrar $\gamma$ veces el peso del otro.
2. Si se eligen v posiciones uniformes sin reemplazo entre N números no negativos de media a, la esperanza del producto no supera $a^v$. Es la desigualdad entre medias simétricas. Se ve también promediando dos entradas extremas repetidamente. No disminuye la función simétrica elemental de grado v, pues los términos lineales en ellas se conservan en suma y el producto no disminuye. Este proceso converge a entradas iguales por la disminución de la suma de cuadrados.

Fijar U de hojas como en (4) y llamar $u_i$ a su proporción dentro de la clase i. Para cada pareja de clases adyacentes el número de parejas de hojas marcadas es la intersección de un emparejamiento uniforme con dos subconjuntos fijados. Por la segunda observación, el momento exponencial de parámetro uno es a lo sumo $\exp((\mathrm e-1)2K u_i u_j)$, usando números de valor $\mathrm e$ en el segundo subconjunto y uno fuera. Las tres parejas de cada triple no son independientes. Aplicar Hölder con exponentes tres dentro del triple, y multiplicar entre triples, da
$$
       \mathbb E\exp(e(U)/3)
       \le\exp\left(\frac{\mathrm e-1}{3}\,2K\sum_{ij\in E}u_i u_j\right).
$$
Por (5) con $\eta=10^{-6},\gamma=10^{-5}$ la suma multiplicada por $2K$ es a lo sumo $0.000032d|U|$. Por Markov el fallo de (4) tiene probabilidad a lo sumo $\exp(-\Omega(d|U|))$. La suma sobre tamaños y sobre a lo sumo $(2Kq)^{|U|}$ elecciones por tamaño tiende a cero. Fijar desde ahora triples de hojas que satisfagan ambos requisitos.

## 5. Posiciones y aristas principales

Cada hoja lleva las mismas M posiciones
$$
       (b,v,g),\qquad 1\le b\le M/(Q^3h),\quad v\in\mathbb F_Q^3,\quad g\in\mathbb Z/h\mathbb Z.
$$
Llamaremos columna al índice b y celda a los h lugares con b y v fijados.

En cada triple de hojas se numeran sus hojas de primera a tercera y se dan en cada una etiquetas de $(\mathbb Z/h\mathbb Z)^k$, biyectivamente. Las biyecciones son propias de cada triple. Se exige que en **cada celda** y cada una de las k coordenadas de la etiqueta aparezcan los h residuos una vez. Para ello repartimos las clases laterales de la diagonal $\{(x,\ldots,x)\}$ uniformemente al azar entre las celdas y dentro de cada celda asignamos uniformemente sus h etiquetas a sus h posiciones. Todas las biyecciones de clases laterales y las biyecciones internas se eligen independientemente.

Tomar $S\subset\mathbb Z/h\mathbb Z$ de tamaño s sin progresiones de tres términos no constantes. Para ver que existe, sean $l=k$ y $c=\lfloor h^{1/l}/4\rfloor$. Con l cifras de base $2c$ en $[0,c)$ tomar una clase de igual suma de cuadrados de tamaño al menos $c^l/(lc^2+1)$. Los números son menores que $h/2$, no hay acarreos en la igualdad de progresión y el punto medio de dos vectores distintos de una esfera no está en la esfera. Esta cota es al menos $h\exp(-6\sqrt{\log h})$ para h grande, usando $c\ge h^{1/l}/5$. Basta recortar a s.

Entre las tres hojas colocar las aristas de los triángulos
$$
                       x,\quad x+u,\quad x+2u,\qquad u\in S^k .
$$
Toda arista entre dos hojas del triple tiene un testigo único. La ausencia de progresiones lo prueba coordenada a coordenada y la multiplicación por dos es invertible. Cada relación entre dos hojas es regular de grado $s^k$. No se generan otros triángulos entre clases por la sección 4. Para una pareja de hojas adyacentes, dos posiciones que no se unen fallan por alguna coordenada. En ella, el par de residuos de sus etiquetas no pertenece a una relación bipartita regular de grado s entre dos listas de h residuos.

## 6. Aristas auxiliares y sus colores

En cada clase numerar por separado sus hojas izquierdas y derechas del uno al K. Las dos hojas con un mismo número se llamarán compañeras. En cada clase y para cada pareja formada por una hoja izquierda y otra derecha **de números distintos** se hará la construcción de esta sección. Las hojas compañeras no se unen entre sí. La única variación permitida será un cambio lineal invertible en v en cada una de las dos hojas, propio de la pareja e independiente de b y g. En las coordenadas transformadas, escribir v como un punto $(u,y)$ con $u\in\mathbb F_Q^2$, $y\in\mathbb F_Q$ en la hoja izquierda. En la derecha se escribe como un plano $(a,d')$ con a una forma lineal en dos variables y $d'\in\mathbb F_Q$. Las aristas auxiliares son exactamente las que tienen la misma columna b y cumplen
$$
                        y=a(u)+d'.
$$
Los índices g no intervienen. Cada posición tiene $Q^2 h$ vecinos en la otra hoja.

Usamos una versión de las [incidencias con planos tangentes](saturacion.md#incidencias-en-una-copia). Fijar una forma anisótropa $P(u)=u_1^2-\nu u_2^2$ con $\nu$ no cuadrado y su polar $B(u,w)=P(u+w)-P(u)-P(w)$. La forma representa todo elemento del cuerpo porque los conjuntos de valores de $u_1^2$ y de $c+\nu u_2^2$ tienen $(Q+1)/2$ elementos cada uno para cualquier c. Para cada forma lineal p y cada escalar r usar el color $(p,r)$. En las posiciones v sin g ni b, al color le corresponden
$$
   (u,P(u)+p(u)+r)\quad\text{a la izquierda},\qquad
   (B(w,\cdot)+p,r-P(w))\quad\text{a la derecha}.                  \tag{6}
$$
Cada color define un emparejamiento inducido de $Q^2$ aristas, ya que la incidencia equivale a $P(u-w)=0$. Las incidencias se reparten exactamente entre los colores porque u y a determinan p para $w=u$ y luego el plano determina r.

En cada lado el conjunto de v de un color corta todo plano afín del espacio tridimensional, incluso tras un cambio lineal invertible. En efecto, en la izquierda es la gráfica de P más una función afín y en la derecha es una gráfica del mismo tipo con $-P$ tras cambio de variables, dado que $w\mapsto B(w,\cdot)$ es invertible. Para un plano vertical basta elegir los dos primeros parámetros en su proyección. Para los demás se completa el cuadrado y se usa que la forma representa todo elemento.

Dentro de una columna fijada, una vez elegido el color, se podrá seleccionar para cada v del color **una sola posición g** de su celda, independientemente en las dos hojas. El resultado sigue siendo un emparejamiento inducido. Para particionar las aristas de la columna usaremos $h^2$ copias de cada color. Basta que para cada pareja de celdas emparejadas por el color, las $h^2$ posibilidades de los dos índices g aparezcan una vez. Lo conseguiremos dando en cada celda una numeración de sus posiciones por residuos módulo h y tomando un residuo común por hoja, de modo que los dos residuos recorran todas sus posibilidades. La numeración de una celda puede depender del color.

Elegir ahora los cambios lineales de las parejas de hojas para garantizar lo siguiente. Cualesquiera dos posiciones de una misma columna y clase en hojas del **mismo lado**, aun dentro de una sola hoja, tienen algún vecino auxiliar común. Usar como cambios posibles la identidad y el intercambio de la primera y última coordenadas. Para dos hojas izquierdas, incluso iguales, y cualquiera de los dos cambios T, pedimos una hoja derecha donde las dos parejas correspondientes usen T a la izquierda y la identidad a la derecha. Se pide simétricamente para hojas derechas. Existen tales elecciones por independencia al azar, pues en cada prueba hay al menos $K-2$ oportunidades independientes con probabilidad al menos $1/16$ y sólo $O(qK^2)$ pruebas. Dados los dos vectores v, si son diferentes alguno de los dos cambios distingue sus dos primeras coordenadas como par. Dos puntos con proyecciones distintas admiten un plano común, y dos planos de pendientes distintas admiten un punto común. Si los dos vectores son iguales la afirmación es directa.

## 7. Elección de las hojas que atiende un centro

Un centro tendrá, en **cada** clase, dos números distintos de hoja y las cuatro hojas de esos dos números. Entre ellas se usan dos parejas cruzadas, la izquierda del primer número con la derecha del segundo y viceversa. En cada pareja cruzada el centro tomará un emparejamiento de (6) con posiciones g elegidas en cada columna de las dos hojas, uniéndose a todos sus extremos. Por ello tendrá $4q M/(Qh)$ vecinos. Las dos parejas no se interfieren porque no hay aristas auxiliares entre hojas compañeras ni en un mismo lado. Debemos garantizar que entre los vecinos de distintas clases no haya aristas principales, sin perder la posibilidad de cubrir parejas que no tengan tales aristas.

Una tabla tiene $\binom K2$ columnas de tabla, distintas de las columnas b de las hojas. En cada clase se coloca una permutación de las $\binom K2$ parejas de números en las columnas de tabla. Cada columna de tabla representa así una elección de cuatro hojas por clase. Habrá las siguientes tablas.

* Una tabla sin designación especial.
* Para cada pareja de clases distintas, una elección de un número de hoja por cada una y una de las k coordenadas de las etiquetas de la sección 5, una tabla con esas dos clases, esos dos números y esa coordenada designados.

Hay $O(q^2 K^2 k)<h^{50}$ tablas. En una tabla con designación, una columna de tabla señalada debe contener ambos números designados en sus respectivas clases. Exigimos que en cualquier columna de tabla **no haya hojas adyacentes en el grafo de hojas**, salvo las posibles adyacencias entre las dos hojas de un número designado y las dos del otro en la columna de tabla señalada. Estas excepciones forman un emparejamiento de tamaño a lo sumo dos porque entre dos clases hay a lo sumo un emparejamiento de hojas. Además dos columnas de tabla cualesquiera, de la misma tabla o de tablas distintas, compartirán una hoja izquierda en una clase sin designación para ninguna de ambas tablas.

**Construcción de las tablas.** Fijar $5K^2$ clases auxiliares a distancia mutua mayor que dos en el grafo de clases de la sección 4. La selección voraz es posible porque cada bola de radio dos tiene tamaño a lo sumo $1+3d+9d^2$ y $q=h^{20}$. Numerar las columnas de tabla del mismo modo en todas las tablas. En cada uno de cinco grupos de $K^2$ clases auxiliares, fijar permutaciones de las parejas de números de tal manera que dos índices de columnas de tabla coincidan en al menos un número en al menos una clase del grupo. Existen por elección aleatoria independiente. Para dos índices distintos la probabilidad de intersección en una clase es $2(K-2)/(\binom K2-1)>1/K$ y hay sólo $O(K^4)$ pares de índices. Para dos índices iguales la coincidencia es automática. En cada tabla se respetan estas elecciones salvo en las clases auxiliares iguales o vecinas a una de sus dos clases designadas. Como cada clase designada afecta a lo sumo a una auxiliar, entre dos tablas hay a lo sumo cuatro excepciones, dejando alguna coincidencia sin afectar.

Para completar una tabla, asignar primero las dos clases designadas si las hay. En una columna señalada fijar los números designados, completando en ambas clases con segundos números sin más adyacencias. Es posible porque se trata a lo sumo de un emparejamiento entre las listas de hojas y $K>6$. En la primera clase llenar el resto arbitrariamente y en la segunda evitando las adyacencias con la primera. Colocar las clases auxiliares sin excepción como se acaba de indicar. No tienen adyacencias entre sí ni con las clases designadas. Por último llenar todas las clases restantes una a una evitando las adyacencias con las anteriores.

En cada paso de permutación con prohibiciones hay una solución por Hall. En efecto, una columna de tabla prohíbe a lo sumo $12dK$ parejas de números de la clase nueva, porque hay a lo sumo $3d$ clases vecinas ya puestas, y en cada una se han seleccionado cuatro hojas. En sentido inverso, una pareja fija está prohibida en a lo sumo $12dK$ columnas de tabla, pues cada hoja en una clase anterior aparece en $K-1$ columnas. Aun quitando la fila y columna de la asignación ya fijada en la segunda clase designada, queda grado mínimo mayor que la mitad en ambas partes del grafo bipartito de opciones para h grande. Esto basta por Hall. Quedan construidas las tablas.

## 8. Reparto de los colores y cobertura entre clases

Dividir $\mathbb F_Q$ en tantos bloques como tablas, con tamaños que difieren en a lo sumo uno. Para la tabla cuyo bloque tiene tamaño l, usar los colores $(p,r)$ con primera componente de p en ese bloque. Son $lQ^2$ colores. Para cada v, tanto de punto como de plano, exactamente $lQ$ de ellos lo contienen. En puntos basta fijar p y despejar r. En planos se puede elegir p igualmente, pues a y p determinan w y después r. Obsérvese que $l\ge h^{49}$.

A cada columna de tabla de esta tabla corresponden $lQ^2h^2$ centros distintos. En cada clase, todos ellos usarán las mismas dos parejas cruzadas elegidas por la columna de tabla. En cada pareja cruzada y cada columna b de sus dos hojas, asignar a los centros las $lQ^2h^2$ ternas
$$
                      ((p,r),g_1,g_2)
$$
biyectivamente. Aquí el color pertenece al bloque y los $g_i$ son los dos residuos que indican una posición por celda como en la sección 6. Los centros de todas las tablas suman $\binom K2 Q^3h^2$. Como cada pareja cruzada de hojas aparece exactamente una vez por tabla y los bloques de colores particionan los colores, cada arista auxiliar queda en el emparejamiento de un centro único.

**Asignaciones ordinarias.** Salvo en las parejas cruzadas que intervengan en una adyacencia excepcional de la sección 7, hacer todas las asignaciones uniformemente al azar de modo independiente en cada pareja cruzada, columna de tabla y columna b. Usar la numeración g original de las celdas. Así cada posición tiene exactamente $lQh$ centros entre los $lQ^2h^2$ de su columna de tabla, repartidos como subconjunto uniforme de ese tamaño.

**Adyacencias excepcionales.** En cada adyacencia excepcional de la columna señalada se deben evitar las aristas principales entre las dos hojas adyacentes, que en lo que sigue se llaman designadas para esa adyacencia. Si hay dos adyacencias, las dos hojas compañeras de cada uno de los números designados intervienen en parejas cruzadas **distintas**. Así cada pareja cruzada está involucrada en a lo sumo una adyacencia excepcional. Hacer la construcción que sigue independientemente para cada adyacencia. En cada una de ellas numerar los h lugares de cada celda por la coordenada designada de las etiquetas de la sección 5 para el triple de hojas que contiene la pareja. Es una biyección por la condición de las celdas. En la otra hoja de su pareja cruzada se puede usar la numeración original.

Partir los centros de esta columna de tabla al azar en listas de los tamaños especificados, uniformemente entre las particiones de esos tamaños, una por cada pareja $(a,b'')$ de residuos **permitida**, es decir, que no da adyacencia en la coordenada designada del patrón de la sección 5. Cada lista tendrá al menos $lQ^2/2$ centros y en cada margen de residuo fijo habrá exactamente $lQ^2h$ centros. En efecto, las parejas permitidas forman un grafo bipartito regular de grado $h-s$ y se descomponen en $h-s$ emparejamientos perfectos por Hall aplicado sucesivamente. Repartir $lQ^2h$ entre esos emparejamientos lo más uniformemente posible y dar a cada pareja del emparejamiento la cantidad correspondiente.

Mantener esos dos residuos de cada centro en **todas** las columnas b de sus dos hojas designadas. Así nunca habrá dos vecinos del centro en esas hojas unidos por arista principal. Para cada una de las dos clases y cada columna b, completar las asignaciones al azar dentro de cada margen, independientemente. Con el residuo de la hoja designada fijado, se dispone de exactamente $lQ^2h$ ternas al poder elegir el color y el residuo de la otra hoja de su pareja cruzada. Cada posición de la hoja designada es elegida por un subconjunto uniforme de tamaño $lQh$ en el margen de su residuo.

## 9. Verificación del grafo antes de ampliar

No se ponen aristas entre centros. Los únicos triángulos de vértices ordinarios son los principales. En efecto, las aristas auxiliares internas a una clase son bipartitas y ninguna hoja de otra clase es adyacente en el grafo de hojas a dos hojas de una misma clase. En la vecindad de un centro no hay aristas principales por las tablas y el reparto de residuos. Las demás aristas en esa vecindad forman precisamente sus emparejamientos inducidos, pues las dos parejas cruzadas de la misma clase no se tocan por aristas y no hay aristas auxiliares entre columnas b distintas. Por tanto cada arista tiene un triángulo único. Los grados principales son $(1+o(1))2ds^k$ por la sección 4. Cada vértice ordinario tiene $(K-1)Q^2h$ aristas auxiliares y otras tantas a centros, pues cada emparejamiento que lo contiene usa una sola de sus aristas auxiliares, y cada centro usa a lo sumo una vez ese vértice. Estas dos contribuciones son $o(D_*)$. El grado de los centros es $4qM/(Qh)$, de acuerdo con (2).

Verificamos el diámetro dos. Para dos subconjuntos uniformes independientes de tamaños a,b en un conjunto de tamaño c, la probabilidad de ser disjuntos es a lo sumo $\exp(-ab/c)$ por muestreo sin reemplazo. También usaremos que una intersección de media $\mu=ab/c$ con un subconjunto fijo tiene probabilidad $\le\exp(-\mu/8)$ de tener tamaño inferior a $\mu/2$. En efecto, para su tamaño X, la segunda observación de la sección 4 da $\mathbb E 2^{-X}\le\exp(-\mu/2)$ y se aplica Markov.

* **Dos posiciones en clases distintas.** Si sus hojas no son adyacentes, tomar una tabla y columna señaladas para los números de sus hojas. Las listas de centros que las contienen son independientes y uniformes de tamaño $lQh$ entre $lQ^2h^2$, con probabilidad de fallo a lo sumo $\exp(-l)$. En este caso se usan asignaciones ordinarias o adyacencias excepcionales diferentes. Para estas últimas la uniformidad marginal se sigue de que las listas de residuos se repartieron al azar entre los centros. Si las hojas sí son adyacentes pero las posiciones no, tomar la tabla que designa alguna coordenada en que falla la adyacencia. La pareja de residuos es permitida. Dentro de la lista correspondiente de tamaño al menos $lQ^2/2$, la primera posición tiene en media al menos $lQ/2$ centros, pues es elegida con fracción $1/Q$ en su margen. Salvo probabilidad $\le\exp(-lQ/16)$ hay al menos $lQ/4$. Para la segunda posición, con reparto independiente en su propio margen, la probabilidad de evitarlos todos es a lo sumo $\exp(-l/4)$.
* **Dos posiciones de una clase.** Usar la tabla sin designación y una columna de tabla que elija los números de ambas hojas, completando con otro número arbitrario si sólo se necesita uno. Si las posiciones están en parejas cruzadas distintas o en columnas b distintas se aplica la estimación $\exp(-l)$ por independencia. Si están en una misma hoja y columna b sirve la elección de transformaciones de la sección 6. Resta una misma pareja cruzada y columna b con lados opuestos. Dadas las coordenadas transformadas de un punto y un plano siempre hay un color de (6) que los contiene a ambos. En efecto, basta resolver $P(u-w)=y-a(u)-d'$ y tomar $p=a-B(w,\cdot)$ y $r=d'+P(w)$. En la tabla del color y columna de tabla de la pareja aparece una terna con los residuos requeridos para esos dos lugares de las celdas, dando el centro común.
* **Centro y posición ordinaria.** En la clase de la posición, mirar una hoja elegida por el centro en el lado opuesto y de número distinto al de la posición, dentro de la misma columna b. Hay dos números para elegir. El centro elige allí un conjunto de vectores de (6), uno por cada parámetro en dos dimensiones. La condición de ser vecino auxiliar de la posición fija es una ecuación de plano afín, posiblemente en otras coordenadas, e ignora el índice g. Por la sección 6 tiene una solución.
* **Dos centros.** Sus columnas de tabla coinciden en una hoja izquierda de una clase auxiliar en que se aplican las asignaciones ordinarias, por la sección 7. En cada columna b de esa hoja considerar una posición fija. Cada centro la contiene con probabilidad $1/(Qh)$. Para centros de columnas de tabla diferentes hay independencia, y para dos de la misma hay muestreo sin reemplazo de dos ternas, con probabilidad conjunta al menos $1/(2Q^2h^2)$. Las columnas b son independientes. La probabilidad de no lograr ninguna coincidencia es a lo sumo $\exp[-M/(2Q^5h^3)]$.

La suma de probabilidades de fallo es $o(1)$ porque $l\ge h^{49}$, $M=h^k$ con $k\to\infty$ y hay sólo $O((qKM)^2)$ parejas. El resultado es uniforme en las etiquetas principales admisibles de la sección 5. Para cada elección de éstas fijar asignaciones que den diámetro dos.

## 10. Ampliación a cinco vecinos comunes

Usar $a=\lceil 3\log\log M\rceil$, $A=27^a$, $E=10^a$. Tomar el grafo sobre A posiciones que es producto directo de a copias del [complemento del grafo de Schläfli](saturacion.md#un-grafo-auxiliar-en-27-vértices). En la sección enlazada se comprueban por enumeración de tipos sus propiedades. Tiene grado E, toda pareja adyacente tiene un único testigo y todo par no adyacente de posiciones diferentes tiene al menos cinco vecinos comunes. Se debe usar en el producto una arista en cada coordenada. Si las posiciones son iguales hay E vecinos comunes.

Sustituir cada vértice, ordinario o centro, por una fibra de A posiciones. Por cada triángulo de la base asignar en cada una de sus tres fibras una biyección uniforme a las posiciones del grafo precedente, independientemente entre incidencias de vértice y triángulo. Entre dos fibras del triángulo poner todas las aristas que corresponden a aristas de ese grafo. Las aristas de la base están en un solo triángulo, así que no hay ambigüedad. Todo triángulo de la ampliación se proyecta a uno de la base. Cada arista tiene un testigo único por la propiedad del producto. Dos vértices no adyacentes en fibras de una arista de base tienen al menos cinco testigos en la tercera fibra. Para dos posiciones distintas de una misma fibra hay al menos un testigo en cada fibra vecina. Incluso si se vuelven adyacentes en el producto para alguna de las biyecciones, ese testigo existe. Basta sumar sobre cinco fibras vecinas, que las hay por la cota del grado mínimo de la base.

Para dos fibras de una pareja no adyacente de la base, fijar un vecino común en ella. Las aristas que llegan a él proceden de triángulos distintos. Para dos posiciones dadas, sus vecinos en la tercera fibra son por tanto dos subconjuntos uniformes independientes de tamaño E. Su intersección tiene media $E^2/A=(100/27)^a\gg(\log M)^3$. La estimación hipergeométrica de la sección 9 permite cubrir simultáneamente todas las parejas con al menos cinco vecinos comunes con probabilidad $1-o(1)$. En efecto, el orden
$$
             n=A\left(2KqM+\binom K2 Q^3 h^2\right)
$$
satisface $\log n=(1+o(1))\log M$.

Todo grado se multiplica por E. Ponemos $D=E D_*$. Por (2), $\log(n/D)=O(\log h)=O((\log n)^{2/3})$. Faltan las cotas (1). Las comprobaremos con probabilidad $1-o(1)$ para el mismo experimento, usando sólo las aristas principales ampliadas y el control determinista de las restantes.

## 11. Distribución tras las permutaciones

En esta sección una hoja ampliada tiene $N=MA$ lugares y una celda ampliada tiene $H=h A$. Cada relación principal ampliada entre dos hojas de un triple es regular de grado $D'=E s^k$, de modo que $D=2dD'$.

Es útil precisar una equivalencia de muestreos. Por cada triple de hojas preparar primero el patrón aditivo de la sección 5 en sus etiquetas abstractas y ampliarlo como en la sección 10 con las biyecciones de los triángulos principales. Este patrón ampliado está fijo en lo que sigue. Para enviarlo a las hojas reales, asignar en cada una las clases laterales de la diagonal a las celdas por una permutación uniforme, después las etiquetas de cada clase a los h lugares de base de su celda por otra permutación uniforme y finalmente las A posiciones de cada etiqueta a las de la fibra por una nueva permutación uniforme. Las elecciones son independientes entre incidencias de hoja y triple de hojas. Esto da marginalmente la misma ley para las aristas principales ampliadas que las secciones 5 y 10. En efecto, las nuevas permutaciones dentro de las fibras sólo componen las biyecciones uniformes independientes de los triángulos principales, preservando su ley conjunta al condicionar en las nuevas permutaciones. Las aristas auxiliares y los centros de la base se pueden construir tras las etiquetas, y sus propias biyecciones de ampliación se toman independientemente. En las estimaciones siguientes se condiciona sólo en los patrones abstractos ampliados, antes de aplicar las permutaciones de envío. Las estimaciones son uniformes en esos patrones.

### Distribución de los triples

Fijar tres subconjuntos de los vértices ordinarios ampliados. La esperanza de la proporción de triples ordenados principales en su producto es la media de los triples ordenados de hojas aplicada a las proporciones de los tres subconjuntos en cada hoja. Cada triple de hojas produce la misma cantidad de triángulos y sus tres envíos son independientes y uniformes en cada lugar individual. Por la sección 4 la esperanza difiere del producto de las tres proporciones globales en ordinarios en $o(1)$.

Revelar, por incidencia de hoja y triple de hojas, el envío de una celda ampliada cada vez, con todas sus permutaciones interiores. Al comparar dos opciones para una celda, se pueden emparejar las terminaciones conservando las asignaciones fuera de esa celda y de a lo sumo otra celda del mismo envío. Basta intercambiar, si son distintos, los dos bloques de etiquetas y conservar permutaciones interiores uniformes en la otra celda. En cada envío un lugar está en $D'$ triángulos. Por tanto la oscilación de las esperanzas condicionales para el recuento ordenado es a lo sumo $12 H D'$. Hay $O(dKqN/H)$ pasos y $\Theta(dKq N D')$ triples ordenados. Por Azuma, una desviación relativa al total de $\rho=h^{-1/4}$ tiene probabilidad
$$
             \le 2\exp(-\Omega(\rho^2 d KqN/H)).
$$
Como $\rho^2d/H\to\infty$, se puede sumar sobre las $8^{2KqN}$ elecciones y pasar a funciones. El total de las aristas no principales ampliadas es $o(nD)$ y los centros ampliados constituyen $o(n)$ vértices. Cada arista corresponde a dos ordenaciones de su triángulo con esa arista en los dos primeros lugares. Añadir los triángulos de centros, todos de aristas no principales, altera cualquier media de funciones acotadas en $[0,1]$ en $o(1)$. Queda la primera propiedad de (1).

### Conjuntos pequeños

Fijar un conjunto U de vértices ordinarios ampliados con $|U|\le10^{-20}\cdot 2KqN$ y escribir $u_i$ para su proporción en la hoja i. Para una pareja de hojas i,j de un triple, sea Z el número de aristas principales ampliadas de esa pareja dentro de U. Se tiene
$$
                   \mathbb E\exp(Z/(HD'))
                 \le \exp((\mathrm e-1)N u_i u_j/H).                \tag{7}
$$
Para verlo, fijar el envío del lado j. Cada lugar abstracto del lado i recibe un número en $[0,1]$ igual a la fracción de sus $D'$ vecinos que van a U. La media de estos números es $u_j$ por regularidad. El cociente $Z/D'$ suma los números que se envían a U en el lado i.

Separar las posiciones reales de U en ese lado en H listas, por su índice dentro de cada celda, con a lo sumo una posición por celda en cada lista. Aplicar Hölder con H exponentes iguales a H a las exponenciales de las sumas en cada lista divididas por H. Para una lista de longitud v se dispone de v celdas abstractas distintas elegidas sin reemplazo y en cada una de un lugar uniforme, independientemente entre las celdas elegidas. Esto último sólo necesita uniformidad individual en cada celda y la independencia de las permutaciones internas. Para el momento exponencial de parámetro uno de la suma de una lista, aplicar la segunda observación de la sección 4 a las medias por celda de las exponenciales de los números. La media global de esas exponenciales es a lo sumo $1+(\mathrm e-1)u_j$, por convexidad en $[0,1]$. Sale a lo sumo $\exp((\mathrm e-1)vu_j)$. Multiplicar las raíces de orden H para las listas, con suma de longitudes $N u_i$, prueba (7).

Ahora aplicar Hölder con exponentes tres dentro de cada triple de hojas y multiplicar entre triples independientes. Si $e_*(U)$ cuenta sólo las aristas principales ampliadas, resulta
$$
          \mathbb E\exp\left(\frac{e_*(U)}{3HD'}\right)
           \le \exp\left(\frac{\mathrm e-1}{3H} N\sum_{ij\in E_{\rm hojas}}u_i u_j\right)
           \le \exp\left(\frac{\mathrm e-1}{3H}\,0.005d |U|\right),
$$
por (4) y (5) con $\eta=\gamma=10^{-3}$. Así, salvo probabilidad $\exp(-\Omega(d |U|/H))$,
$$
                       e_*(U)\le 0.04d D' |U|.
$$
Dado que $d/H=2h/A\gg\log n$ con cociente tendiente a infinito, esta estimación se cumple simultáneamente para todos los U del rango con probabilidad $1-o(1)$, sumando sobre a lo sumo $n^{|U|}$ elecciones por cardinal.

Finalmente, cualquier conjunto de a lo sumo $10^{-21}n$ vértices tiene una parte ordinaria en ese rango. Toda arista no principal tiene al menos un extremo ordinario. En cada vértice ordinario hay $2(K-1) Q^2 h E=o(D)$ aristas no principales. Se obtiene la segunda cota de (1) porque $0.04dD'=0.02D$.

Las dos estimaciones son de probabilidad tendiente a uno en el experimento de las secciones 5 y 10, como también el mínimo de testigos fuera de las aristas. Se puede fijar una elección simultánea. La sección 2 da entonces toda la conclusión. ∎
