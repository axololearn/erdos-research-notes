# Arcos cíclicos y curvas en orden cuadrado impar

29 de diciembre de 2026 UTC. Resultado parcial de IA en [Erdős 1159](fuentes.md) a partir de [triángulos](triangulos.md), [listas](listas.md) y [ciclos](ciclos.md). En particular, a diferencia de la [construcción binaria](cuarenta.md), ninguna cantidad fija de arcos de Kestenband bloquea para r impar suficientemente grande. No se exige que los grupos de Singer coincidan.

## Teorema

Sea $q=r^2$ con r potencia de un primo impar p. En $\mathrm{PG}(2,q)$ tomar k arcos distintos de Kestenband y m curvas geométricamente irreducibles distintas definidas sobre $E=\mathbf F_q$ de grados $2\le d_i<p$. Denotar la unión de todos sus puntos racionales por T, y poner
$$
       D=\sum_i d_i,\qquad J=\prod_i d_i,\qquad N=k+2(D-m).
$$
Se admiten familias vacías con las convenciones $D=0,J=1$ si no hay curvas. Para cualquier $\varepsilon>0$ fijo, si
$$
                         N\le(1/2-\varepsilon)\log_2 r,                \tag{1}
$$
T deja sin cubrir al menos $(1-o(1))q^2/(2^k J)$ rectas y todo bloqueador S de tope fijo satisface
$$
                            |S\setminus T|\ge(1-o(1))q .
$$
Los errores son uniformes en las elecciones para r creciente. En particular se requieren al menos $(1/4-o(1))\log_2 q$ arcos de Kestenband para que su unión bloquee.

## 1. Rectas y centros admisibles

Cuando ambas familias sean vacías el enunciado sigue de que cada punto cubre $q+1$ rectas. En los demás casos contar rectas que sean exteriores a todos los arcos y que, en las curvas, queden fuera de $\Delta$ de [listas, §2](listas.md#2-monodromía-uniforme-en-los-haces) y tengan un ciclo completo de Frobenius en cada componente. Si una de las familias es vacía se omite su condición. Todas estas rectas evitan T.

Fijar un centro P racional fuera de T que no pertenezca a las $4D^4$ rectas excepcionales de listas ni a los $9\binom k2$ puntos excepcionales de triángulos, ambas cantidades como cotas superiores. Vamos a obtener, en su haz, uniformemente
$$
        \#\{\text{rectas contadas por P}\}
                     =(1+o(1))\frac{q}{2^k J}.                        \tag{2}
$$
En el haz hay a lo sumo $b=2D^2$ parámetros geométricos prohibidos por $\Delta$. En el producto del haz y su conjugado las k formas $\Phi_i$ de triángulos son irreducibles, de bigrado $(2,2)$ y distintas salvo escalas. La gráfica $\mu=\lambda^r$ de Frobenius en coordenadas conjugadas tiene intersección de grado $2+2r$ con cada una, pues no está contenida, o directamente sustituyendo parámetros homogéneos. Por (1), $b+k(2+2r)<q+1$ para r grande. Se puede por tanto tomar como infinito de la recta paramétrica del haz una recta racional no prohibida y en la que ninguna de esas formas se anule. La elección de coordenadas en la segunda copia es siempre conjugada de la primera. Si hay curvas, las conjugadas tampoco tienen parámetro prohibido en el infinito.

## 2. Cortes por r rectas afines

En el complemento del infinito usar $\lambda\in E$ y la coordenada independiente $\mu$ en el haz conjugado. Descomponer E en r clases $a+F$ con $F=\mathbf F_r$. En una clase poner
$$
                           \lambda=a+t,\qquad \mu=a^r+t .
$$
Para $t\in F$ se trata del par de parámetros requerido. Geométricamente son cortes paralelos $\mu-\lambda=a^r-a$ y las r constantes son distintas. Las restricciones de $\Phi_i$ son cuárticas en t con coeficientes en F, por [triángulos, §1](triangulos.md#1-extender-las-dos-coordenadas-del-haz-por-separado). El coeficiente de grado cuatro es no nulo por la elección del infinito.

Llamar buenos a los cortes con las siguientes propiedades.

* Las k cuárticas son separables y coprimas dos a dos.
* Los conjuntos prohibidos por $\Delta$ en $\lambda$ y por su conjugada en $\mu$ dan en t dos listas disjuntas. Ninguna de ellas contiene una raíz de las cuárticas.

Se pierden a lo sumo $O((k+b)^2)$ cortes con constante absoluta. En efecto, una raíz múltiple exige un punto común de la forma afín con su derivada en dirección $(1,1)$. Esta derivada no es nula por el término de grado cuatro en la restricción y la característica impar. Por irreducibilidad y Bézout hay a lo sumo doce puntos por forma. Dos formas distintas comparten a lo sumo dieciséis puntos afines. Cada parámetro vertical prohibido corta una horizontal prohibida en un punto y corta a una cuártica en a lo sumo cuatro puntos. Vale la misma cota para una horizontal. Cada punto pertenece a lo sumo a uno de estos cortes. Los puntos al infinito de la recta afín de t se retiran siempre.

## 3. Representaciones en un corte bueno

Trabajar en la recta de t sobre F, retirando el infinito, las raíces de las cuárticas y los dos conjuntos de parámetros prohibidos. El abierto está definido sobre F, pues las dos listas son conjugadas. Se han retirado a lo sumo $1+4k+2b$ puntos geométricos.

Cada cuártica da una representación unidimensional por la cubierta de raíz cuadrada de $\eta\Phi_i$, con $\eta$ un no cuadrado fijo de F. En un parámetro racional t del abierto la acción es el signo cuadrático de $\eta\Phi_i(t)$. Así el determinante de uno menos esta acción vale dos si la recta es exterior al arco y cero en otro caso, por [Singer](singer.md#cuenta-de-intersecciones). Cada cubierta tiene índices dos en sus cuatro raíces y es no ramificada en el infinito.

En la primera recta de parámetros, sobre E, las listas de puntos de intersección con las curvas llevan grupo geométrico $G_0=\prod_i S_{d_i}$ por listas. El cambio $\lambda=a+t$ es una traslación sobre E y no altera este grupo. Mirar la misma cubierta como un morfismo al abierto sobre F componiendo con el cambio de cuerpo de grado dos. Para la componente i, en un punto geométrico las $2d_i$ hojas se dividen en dos copias de $d_i$ hojas, correspondientes a dicha cubierta y su conjugada. El grupo geométrico conserva ambas copias. El Frobenius de un punto racional de F las intercambia y su cuadrado sobre la primera es el Frobenius de la fibra sobre E. Tomar las representaciones de permutación quitando en cada copia la recta de constantes. Esto es una representación aritmética bien definida porque la suma de las dos rectas de constantes es estable.

El grupo geométrico conjunto, antes de quitar constantes, es
$$
                       \{\pm1\}^k\times G_0\times G_0.                 \tag{3}
$$
En efecto, sobre la clausura algebraica las dos clausuras galoisianas provenientes de las curvas y las k cubiertas cuadráticas tienen conjuntos de ramificación disjuntos dos a dos. El compositum de cualesquiera de ellas sólo puede ramificar en la unión respectiva. Su intersección con la siguiente sería una extensión no ramificada de la recta proyectiva geométrica y por Riemann–Hurwitz es trivial. Esto da la independencia por inducción. La conjugación aritmética puede intercambiar las dos familias de curvas, pero no sus índices i, que están definidos sobre E. La imagen aritmética tiene orden primo con p porque todos los $d_i<p$ y sólo se añade a las dos copias, como máximo, el intercambio simultáneo de orden dos. Las acciones de signo también tienen orden divisor de dos. Al usar el cuerpo de coeficientes de [ciclos](ciclos.md) se toma un primo auxiliar distinto de p.

En las dos representaciones estándar de la componente i, un operador que las intercambia mediante matrices A y B tiene
$$
        \det\left(I-\begin{pmatrix}0&A\\ B&0\end{pmatrix}\right)
                        =\det(I-AB).
$$
Por ello en un parámetro racional t su factor de determinante vale $d_i$ precisamente si el Frobenius **sobre E** es un ciclo completo, y cero de otro modo. En la clase lateral de Frobenius por el grupo geométrico (3), los signos son uniformes independientes y para cada i el producto de las dos biyecciones de hojas es una permutación uniforme, independientemente entre componentes. De hecho se multiplica un intercambio fijo por las dos permutaciones independientes de cada factor. Para k sin curvas se usa sólo el argumento de signos.

Así el determinante en la suma directa tiene promedio uno en la clase lateral y rango de representación total N. Su valor racional es $2^k J$ si se cuentan esas rectas, y cero si no. La cota (1) de [ciclos, §1](ciclos.md#1-determinante-sobre-una-recta-paramétrica) da en un corte bueno
$$
       \left|2^k J\cdot\#\{\text{rectas contadas del corte}\}-r\right|
                    \le (1+4k+2b)\,2^N\sqrt r .                      \tag{4}
$$
Los t omitidos por una cuártica corresponden a tangencias. Los omitidos por cualquiera de los dos conjuntos prohibidos, si son racionales en F, pertenecen a ambos por conjugación y quedan fuera de la cuenta. Por ello no se pierden rectas buscadas en el abierto afín.

## 4. Suma de los cortes

Por (1), $k+D=O(\log r)$ y el error derecho de (4) es $o(r)$. Los cortes malos y el punto al infinito contribuyen a lo sumo $O((1+k+b)^2r)$ rectas, cantidad $o(q/(2^k J))$ porque $2^k J\le 2^N$. Esto prueba (2).

Hay $(1-o(1))q^2$ centros racionales admisibles. En efecto las componentes racionales aportan a lo sumo $D(q+1)$ puntos, cada arco aporta $q-r+1$ y el coste de las excepciones es $O(D^4(q+1)+k^2)$. Sumar (2) en los centros y dividir por $q+1$ da la cota para el número de rectas. Los puntos de S fuera de T que no son centros admisibles cubren a lo sumo $O_C((D^4+k^2)(q+1))=o(q^2/(2^k J))$ de las contadas. El resto cubre cada uno a lo sumo lo que indica (2). Esto da el número de puntos exteriores indicado. $\square$

## Orden de crecimiento para arcos solos

El orden logarítmico basta en ambos sentidos. Para la cota superior, sea $a=q-r+1$ el tamaño de un arco. Una imagen proyectiva uniforme da una recta fija como secante con probabilidad $\binom a2/(q^2+q+1)=1/2+O(1/r)$, contando las parejas del arco. Con $\lceil(2+\varepsilon)\log_2 q\rceil$ imágenes independientes la suma de probabilidades de que alguna recta no sea secante de ninguna es $o(1)$. Ésta es una cobertura con tope a lo sumo dos veces la cantidad de arcos. En cambio la construcción de característica dos usa sólo cuarenta imágenes para todos los órdenes cuadrados considerados.
