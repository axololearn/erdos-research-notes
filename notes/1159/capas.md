# Una selección que respeta las rectas prescritas y parece aleatoria en las otras

29 de diciembre de 2026 UTC. Lema para [la cota con objetivo móvil](movil.md) de [Erdős 1159](fuentes.md). Se adapta el [empaquetamiento por rondas](empaquetamiento.md) a una única clase de vértices. Se obtienen aquí también cotas inferiores, necesarias para calcular la probabilidad de dejar vacía una recta.

## Lema

Sea q el orden de un plano proyectivo arbitrario, $x=\log q$, $y=\log x$, $\Delta=q+1$, $v=q^2+q+1$. Sea $\mathcal J$ una familia de a lo sumo $q x/y^{12}$ rectas. Para q suficientemente grande hay una distribución de conjuntos W de puntos con las siguientes propiedades simultáneas y uniformes.

1. Cada recta de $\mathcal J$ tiene a lo sumo un punto de W.
2. Si $1\le j\le\lceil4x\rceil$ y los puntos $P_1,\ldots,P_j$ son distintos,
$$
               \Pr(P_1,\ldots,P_j\in W)
                          \le (1+O(x^{-3}))\Delta^{-j}.                \tag{1}
$$
3. Para cada recta $L\notin\mathcal J$,
$$
                    \Pr(L\cap W=\varnothing)=e^{-1}+O(y^{-9}).         \tag{2}
$$
4. Se tiene $\mathbb E|W|=q(1+O(y^{-10}))$ y $\operatorname{Var}|W|=O(q^2y^{-10})$.

### 1. Aristas reales

Tomar $b=\lfloor x/(100y)\rfloor$. Excluir los puntos en más de b rectas de $\mathcal J$. Para cada $L\notin\mathcal J$, al sumar en sus puntos el número de rectas de $\mathcal J$ que pasan por ellos, el resultado es $|\mathcal J|$. Por tanto quedan en L al menos $\Delta-|\mathcal J|/b=\Delta(1-O(y^{-11}))$ puntos. En el plano entero la proporción excluida es igualmente $O(y^{-11})$ por el conteo de $\Delta|\mathcal J|$ incidencias.

Usar un vértice por recta de $\mathcal J$. Para **cada** punto no excluido formar una arista con los vértices correspondientes a las rectas que lo contienen, completándola hasta tamaño b con vértices ficticios exclusivos de esa arista. Esto incluye los puntos sin ninguna incidencia. El hipergrafo es lineal, es decir, dos aristas distintas comparten a lo sumo un vértice. Los grados no exceden $\Delta$.

Aplicar la regularización de [empaquetamiento, §1](empaquetamiento.md#1-grafo-de-incidencias-auxiliar), con b en lugar de K y sin vértices de control. Se toman $b^2\Delta$ copias y se completan los grados por progresiones transversales entre copias. Queda un hipergrafo de tamaño polinómico en q, lineal, b-uniforme y regular de grado $\Delta$. En una copia distinguida se llaman reales las aristas iniciales de los puntos no excluidos. Las aristas reales de puntos de una misma recta L fuera de $\mathcal J$ son disjuntas, pues L es la única recta por cada pareja de esos puntos.

### 2. Selección por rondas

Tomar
$$
 \delta=x^{-4},\quad I=\lceil y/\delta\rceil,\quad
 \eta=q^{-1/20},\quad u_i=e^{-i\delta},\quad D_i=\Delta u_i^{b-1}.
$$
Al principio todos los vértices están vivos. En las rondas $0\le i<I$ usar sólo las aristas enteramente vivas. Si el grado actual de algún vértice vivo difiere de $D_i$ en más de $\eta D_i$, se declara fallo y se devuelve el conjunto vacío. De lo contrario, poner
$$
              h_i=\frac{\delta}{(1+\eta)D_i},\qquad
              p_i=1-e^{-h_i}.
$$
Marcar cada arista viva independientemente con probabilidad $p_i$. Dar a cada vértice vivo de grado actual g una eliminación independiente adicional con probabilidad $1-e^{-\delta+gh_i}$, no negativa por el control. Retirar todo vértice tocado por alguna de las dos operaciones. Aceptar las aristas marcadas disjuntas de las demás marcas de la ronda, sin importar las eliminaciones adicionales. Las aristas aceptadas durante todo el proceso forman un emparejamiento. Sin fallo devolver los puntos de las aristas reales aceptadas. Esto da la primera propiedad del lema.

Precisamos la cota de fallo, pues después se comparará con probabilidades tan pequeñas como $\exp(-O(x^2))$. Tenemos $D_i\ge q^{0.98}$ incluso para $i=I$. La probabilidad condicional de supervivencia conjunta en una ronda de un conjunto A de vértices vivos es
$$
       \exp(-\delta |A|+h_i R_i(A)),\qquad
                 0\le R_i(A)\le\binom{|A|}2,                          \tag{3}
$$
contando las marcas que tocan a más de un vértice como en [empaquetamiento, (4)](empaquetamiento.md#3-estabilidad-de-los-grados). La supervivencia de un vértice z fija sólo el valor cero de sus marcas incidentes y de su eliminación adicional. Condicionado a ella, el grado esperado de z para la próxima ronda es el grado observado multiplicado por $D_{i+1}/D_i$ salvo error aditivo $\le q^{0.2}$. En efecto la corrección relativa es a lo sumo $\exp(h_i\binom b2)-1\le q^{-0.9}$ y hay a lo sumo $\Delta$ aristas.

Para el grado condicionado hay a lo sumo $b\Delta^2$ marcas y $b\Delta$ eliminaciones adicionales que pueden influir, con variación individual acotada por b, por linealidad. La suma de las cotas de varianza de la martingala de exposición es $\le b^2(b\Delta^2p_i+b\Delta)\le q^{1.1}$. La [estimación exponencial de empaquetamiento, §3](empaquetamiento.md#3-estabilidad-de-los-grados) con parámetro $q^{-0.55}$ da una desviación a lo sumo $q^{3/4}$ salvo probabilidad $2\exp(-q^{0.1})$. De nuevo sólo importan los grados de los supervivientes. Los errores previos no se amplifican porque el cociente de referencias no supera uno y $I(q^{0.2}+q^{3/4})<\eta q^{0.98}$. Por unión sobre los controles la probabilidad de fallo es menor que $\exp(-q^{0.09})$.

### 3. Comparación con elecciones independientes en aristas disjuntas

Fijar $j\le\lceil4x\rceil$ aristas reales distintas. Si se cortan, es imposible aceptarlas todas. Si son disjuntas fijar una ronda $i_a$ para cada arista a. Para que todas sean aceptadas en las fechas asignadas, en cada ronda t se requiere

* que se marquen las aristas asignadas a t,
* que sobrevivan los vértices de las aristas asignadas a fechas posteriores,
* que ninguna otra marca toque las aristas asignadas a t.

Dado un historial que ha pasado el control actual y cumplido todos los requisitos anteriores, las aristas necesarias siguen vivas. Las marcas exigidas son independientes de las dos restricciones restantes por disjunción. La supervivencia exigida involucra a lo sumo bj vértices. Al omitir el último requisito y multiplicar (3) en todas las rondas se obtiene para la probabilidad de éxito sin fallo la cota superior
$$
            \exp\left(\sum_{t<I}h_t\binom{bj}{2}\right)
                      \prod_{a=1}^j p_{i_a}u_{i_a}^b .
$$
El exponente es $O(q^{-0.9})$. Para una cota inferior, condicionar además a esa supervivencia en la ronda t sólo prohíbe marcas y eliminaciones concretas. No aumenta la probabilidad de otras marcas. La cota de unión para que una marca adicional toque una arista fijada en t es $b\delta$ por arista fijada, por el control de grados. Como $jb\delta=o(1)$, se obtiene la cota inferior
$$
           (1-jb\delta)\prod_{a=1}^j p_{i_a}u_{i_a}^b-\exp(-q^{0.09}).
$$
En efecto, las pérdidas relativas por marcas conflictivas se suman en todas las rondas a lo sumo a $jb\delta$. Las pérdidas absolutas por primer fallo de control se suman a lo sumo a la probabilidad de fallo, aplicando en cada paso la cota condicional sobre los historiales aún válidos. Así no se ha condicionado la ley de las marcas por el éxito de los controles futuros.

Los sucesos de aceptación para las distintas asignaciones de rondas son disjuntos. Al sumar, el producto da la potencia j de
$$
          \sum_{i<I}p_i u_i^b
          =\Delta^{-1}(1+O(\eta))\sum_{i<I}\delta u_i,
      \qquad 1-O(1/x)\le\sum_{i<I}\delta u_i\le 1+O(\delta).
$$
El error absoluto $I^j\exp(-q^{0.09})$ es menor que $q^{-1}\Delta^{-j}$ en todo el rango indicado. Se obtiene (1), pues $j\delta=O(x^{-3})$, y para aristas reales disjuntas se obtiene también
$$
     \Pr(\text{se aceptan las j y no hay fallo})
                   \ge(1-O(j/x))\Delta^{-j}.                           \tag{4}
$$

### 4. Rectas ajenas y tamaño

Para una recta $L\notin\mathcal J$ poner $Z=|L\cap W|$. Por la cantidad de puntos no excluidos en ella y la disjunción de sus aristas reales, para $j\le\lceil y\rceil+1$ se tiene
$$
          \mathbb E\binom Zj=(1+O(y^{-10}))/j!
$$
usando (1), (4) y que $j^2/\Delta$ es despreciable. Las dos truncaciones consecutivas de inclusión-exclusión en $\lceil y\rceil$ y $\lceil y\rceil+1$ acotan la probabilidad de cero por ambos lados. El error de truncación en la serie exponencial es $o(y^{-10})$ por la cota factorial. Esto da (2). Para el tamaño total, el caso individual de (4) y el conteo global de puntos excluidos dan el primer momento afirmado. Para el segundo momento factorial basta la cota superior (1) con $j=2$. Restar el cuadrado de la media da la varianza indicada. $\square$
