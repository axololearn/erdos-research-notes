# Empaquetar rectas en haces con plazas de control

29 de diciembre de 2026 UTC. Lema para el [segundo término de la cota universal](segundo.md) de [Erdős 1159](fuentes.md). Se prueba directamente por marcaciones independientes en rondas pequeñas. La idea de formar emparejamientos por rondas es el método clásico de Rödl. Aquí se divide cada haz en partes de tamaño decreciente y se mantienen las mismas plazas de control en cada parte. No se usa un teorema externo de emparejamiento.

## Enunciado

En un plano proyectivo arbitrario de orden q suficientemente grande, poner
$$
        x=\log q,\qquad \Delta=q+1,\qquad
        K=2^{\lfloor\log_2(x/100)\rfloor}.
$$
Sean $\mathcal H,\mathcal J$ dos familias disjuntas de rectas con $|\mathcal H|+|\mathcal J|\le qK/8$. Hay una distribución de conjuntos W de puntos tal que

1. Cada punto elegido pertenece al menos a una recta de $\mathcal H$ y a lo sumo a K de ellas. Toda recta de $\mathcal J$ tiene a lo sumo 64 puntos elegidos.
2. El número esperado de rectas de $\mathcal H$ no cubiertas por W es a lo sumo $8q$.
3. Si $1\le j\le\lceil4x\rceil$ y $P_1,\ldots,P_j$ son distintos,
$$
                 \Pr(P_1,\ldots,P_j\in W)\le(6/\Delta)^j.             \tag{1}
$$

Se trata de un resultado de cobertura parcial. La familia $\mathcal J$ permite imponer un límite determinista en rectas que ya estén cerca de su tope. En las demás se usará (1).

## 1. Grafo de incidencias auxiliar

Sea $m=|\mathcal H|+|\mathcal J|$, $v=q^2+q+1$. Cada punto P está en $a_P$ rectas de la unión de las dos familias. Contar incidencias y parejas ordenadas de rectas da
$$
   \mu=\frac1v\sum_P a_P=\frac{\Delta m}{v}\le K/4,
   \qquad \sum_P(a_P-\mu)^2=qm-m^2 q/v\le qm .
$$
Se excluyen los puntos con $a_P>K$. El número total de incidencias perdidas es a lo sumo
$$
              \frac4K\sum_P(a_P-\mu)^2\le q^2 .                      \tag{2}
$$

Construir un hipergrafo auxiliar con dos clases de vértices. Se llamarán principales y de control.

* Cada recta de $\mathcal H$ es un vértice principal. Cada punto no excluido en al menos una de esas rectas da una arista con sus rectas de $\mathcal H$. Completar esa parte de la arista hasta K vértices con vértices principales nuevos, distintos para cada arista. Dos aristas comparten a lo sumo un vértice. Los grados son a lo sumo $\Delta$.
* Se regulariza la parte principal **antes** de añadir los vértices de control. Tomar $K M$ copias disjuntas de lo construido, con $M=K\Delta$, indexadas por $(a,b)\in\{0,\ldots,K-1\}\times\mathbb Z/M\mathbb Z$. Conservar como distinguida la copia $(0,0)$. Para cada vértice original z de grado d y para $0\le t<\Delta-d$, $b\in\mathbb Z/M\mathbb Z$, añadir la arista formada por las K copias de z en $(a,b+ta)$ al variar a. Cada vértice alcanza grado $\Delta$. Dos de las aristas nuevas que correspondan al mismo z y coincidan en dos posiciones cumplirían $M\mid (a-a')(t-t')$ con $a\ne a'$. El producto es de valor absoluto menor que M, así que las aristas serían idénticas. Las demás intersecciones también tienen tamaño a lo sumo uno porque cada arista nueva toma a lo sumo un vértice de cada copia.
* En la copia distinguida llamar reales a las aristas que proceden de puntos del plano. Para cada recta de $\mathcal J$ dividir sus $\Delta$ puntos en 64 clases de tamaños lo más próximos posible. Cada clase es un vértice de control. En cada arista real incluir el vértice de control correspondiente a su punto por cada recta de $\mathcal J$ que lo contenga. Completar con vértices de control nuevos y exclusivos hasta tener K en cada arista, también en las no reales. Siguen valiendo las intersecciones de tamaño a lo sumo uno, pues dos puntos sólo comparten una recta. Los grados de control son a lo sumo $\lceil\Delta/64\rceil\le\Delta/32$ para q grande.

Así todas las aristas tienen K vértices de cada clase. El número de vértices y aristas es polinómico en q por la construcción. En los vértices correspondientes a $\mathcal H$ de la copia distinguida, el total de incidencias de aristas no reales no supera $q^2$ por (2). Si la familia que se desea cubrir está vacía basta $W=\varnothing$.

## 2. Rondas y probabilidades

Trabajar con los parámetros
$$
 \delta=x^{-4},\qquad I=\lceil(\log x)/\delta\rceil,\qquad
 \eta=q^{-1/20}.
$$
Los índices de ronda son $0\le i<I$. Poner, también para $i=I$ cuando se usen los valores finales,
$$
 u_i=e^{-i\delta},\quad
 s_i=2^{\lfloor\log_2(1+i\delta)\rfloor},\quad
 r_i=K/s_i,\quad \beta_i=s_i u_i/8,\quad
 v_i=\exp\left(-\delta\sum_{t<i}\beta_t\right).
$$
Para q suficientemente grande, $s_i$ divide a K. Tenemos $1/2<v_i\le1$ y $0<\beta_i\le1/8$ porque
$$
                \sum_{i<I}\delta s_i u_i
                \le\sum_{i\ge0}\delta(1+i\delta)e^{-i\delta}
                \le3.                                                 \tag{3}
$$

Para cada i fijar de antemano una partición de los K principales de cada arista en $s_i$ partes iguales. Cada **grupo en la ronda i** consiste en una de esas partes junto con **todos** los K vértices de control de la arista. En cada índice i, dos vértices distintos pertenecen simultáneamente a lo sumo a $s_i$ grupos, ya que determinan a lo sumo una arista original. Cada principal pertenece a $\Delta$ grupos y cada control z a $s_i d_z$ grupos si su grado antes de formar grupos es $d_z$.

Todos los vértices empiezan vivos. En cada ronda se trabajan sólo grupos vivos, con todos sus vértices vivos. Vamos a igualar las probabilidades de supervivencia por ronda a $e^{-\delta}$ en los principales y $e^{-\delta\beta_i}$ en los controles. Para todo $i\le j<I$, se observarán al comienzo de i los grados de los vértices vivos en los grupos del índice **futuro** j que siguen vivos. Sus valores de referencia son
$$
 D_{ij}=\Delta u_i^{r_j-1}v_i^K \quad\text{en los principales},\qquad
 E_{ij}(z)=s_j d_z u_i^{r_j}v_i^{K-1} \quad\text{en los controles}.
$$
El valor $D_{ij}$ supera $q^{0.96}$ porque $i\delta r_j\le2K$ y $-K\log v_i<K$, con $K\le x/100$. Además $E_{ij}(z)/D_{ij}\le s_j u_i/16$.

Para proteger el proceso, si algún grado observado difiere de su referencia en más de $\eta D_{ij}$, se declara fallo y se devuelve $W=\varnothing$. Probaremos que la probabilidad de fallo es menor que $q^{-10}$. Cuando se ha pasado el control, escribir
$$
           h_i=\frac{\delta}{(1+\eta)D_{ii}},\qquad p_i=1-e^{-h_i}.
$$
Marcar con probabilidad $p_i$, independientemente, cada grupo vivo de i. Para un vértice vivo z escribir g para su grado actual en esos grupos y $b_z=1$ si es principal, $b_z=\beta_i$ si es de control. El control de grados garantiza $g h_i\le\delta b_z$. Para el segundo tipo basta usar $E_{ii}(z)\le\beta_iD_{ii}/2$ y $\eta<\beta_i/2$, pues $u_i\gg1/x$.

En paralelo y con independencia de todo lo marcado en esa ronda, realizar en cada vértice una eliminación adicional con probabilidad
$$
                       1-\exp(-\delta b_z+g h_i).
$$
Los vértices tocados por cualquier marca o eliminación se retiran. Se aceptan los grupos marcados que no tengan vértices en común con otros marcados de esa ronda. Una eliminación adicional en ellos no afecta a la aceptación. Los grupos aceptados en todo el proceso son disjuntos. Cada arista original da a lo sumo uno, porque sus grupos en cualquier ronda comparten los controles.

Al final, sin fallo, incluir en W el punto de cada arista real en que se aceptó un grupo. La primera propiedad del lema se cumple por construcción, pues cada clase de cada recta de $\mathcal J$ aporta a lo sumo un punto.

## 3. Estabilidad de los grados

Dado un historial sin fallo hasta el control de la ronda i inclusive, para cualquier conjunto A de vértices vivos, la probabilidad de que todos sobrevivan esa ronda vale
$$
   \exp\left(-\delta\sum_{z\in A} b_z+h_i R_i(A)\right),\qquad
     0\le R_i(A)\le s_i\binom{|A|}2 .                                 \tag{4}
$$
En efecto al multiplicar las probabilidades individuales, el requisito de no marcar un grupo que toca A en l puntos se cobra l veces en lugar de una. La corrección $l-1$ para $l\ge1$ está limitada por el número de parejas que cubre en A. La fórmula para un vértice es exacta sin corrección.

Fijar un vértice z vivo, un índice $j>i$ y condicionar además a que z sobreviva la ronda. Eso fija a cero las marcas que lo tocan y su eliminación adicional, dejando las demás decisiones independientes. Para cada grupo vivo de j que contiene z, la probabilidad condicional de conservarlo se obtiene dividiendo (4) por la supervivencia de z. Es igual al cociente entre su referencia de grado en $i+1$ y la referencia en i, multiplicado por un factor entre 1 y $1+q^{-0.9}$, pues $h_i s_i\binom{2K}2\ll q^{-0.96}x^3$. Si el grado de control inicial es cero, el grado observado es siempre cero y se omite el cociente. Como los grados no superan $\Delta s_j$, el error aditivo en la esperanza al aplicar sólo el cociente al grado observado es menor que $q^{0.2}$.

Afirmamos que el nuevo grado se aparta de esa esperanza condicional en a lo sumo $q^{3/4}$, salvo probabilidad $\le 2\exp(-q^{0.1})$. Basta considerar las decisiones sobre los otros vértices que comparten con z un grupo vivo del índice j, como máximo $2K\Delta s_j$ vértices. Pueden influir a lo sumo $2K\Delta^2 s_j s_i$ marcas y $2K\Delta s_j$ eliminaciones adicionales. Cambiar una sola decisión cambia el grado contado en a lo sumo $2K s_j$, porque cada vértice distinto de z aparece con él en a lo sumo $s_j$ grupos.

Para verlo con las constantes necesarias, exponer sucesivamente esas variables de Bernoulli independientes y tomar la martingala de esperanzas condicionales del grado. Si $b=2K s_j$ y una variable tiene probabilidad r, el incremento de la martingala es esa variable centrada multiplicada por una diferencia de módulo a lo sumo b. Su esperanza condicional es cero y su segundo momento condicional es a lo sumo $b^2r$. La suma de estas cotas es a lo sumo
$$
        b^2(2K\Delta^2s_js_i p_i+2K\Delta s_j)\le q^{1.1}
$$
para q grande, por $p_i\le q^{-0.96}$ y los factores polilogarítmicos. Con $\lambda=q^{-0.55}$, la desigualdad $e^t\le1+t+t^2$ para $|t|\le1$ acota la esperanza exponencial de la suma de incrementos por $\exp(\lambda^2 q^{1.1})$, tanto con $\lambda$ como con su opuesto. Markov da la cota anunciada.

Las referencias decrecen, así que en un paso el error absoluto aumenta a lo sumo $q^{0.2}+q^{3/4}$ salvo esas excepciones. Los grados son exactos en el primer control y
$$
            I(q^{0.2}+q^{3/4})<\eta q^{0.96}.
$$
Unión sobre vértices e índices, en número polinómico, da la cota de fallo. El condicionamiento a la supervivencia de z es legítimo porque sólo se observa su grado si sobrevive y la probabilidad conjunta de supervivencia y desviación no supera la condicional.

## 4. Probabilidades conjuntas de aceptación

Probaremos (1) incluso para j aristas originales distintas, sean o no reales, pidiendo que de cada una se acepte algún grupo y no haya fallo. Fijar por el momento un grupo concreto de cada una y su ronda $i_1,\ldots,i_j$. Si no son disjuntos como conjuntos de vértices, la probabilidad de aceptación simultánea es cero. En otro caso, para cada ronda t es necesario que se marquen los grupos fijados para t y sobrevivan todos los vértices de los grupos fijados para rondas posteriores. Las marcas exigidas en t no tocan esos vértices, por disjunción. Por tanto son independientes del requisito de supervivencia en esa ronda, dado el historial anterior, siempre que estén vivos y se haya pasado el control. De no ser así el suceso buscado es imposible.

Para cota superior se puede omitir la exigencia de que no haya otras marcas en los grupos fijados. Multiplicar las cotas condicionales sucesivamente en las rondas y aplicar (4) da una probabilidad a lo sumo
$$
  \exp\left(\sum_{t<I}h_t s_t\binom{2Kj}2\right)
       \prod_{a=1}^j p_{i_a} u_{i_a}^{r_{i_a}}v_{i_a}^{K}
             \le 2\prod_{a=1}^j \frac{\delta u_{i_a}}{\Delta}.
$$
El exponente es $o(1)$ uniformemente en el rango de j, y cada grupo de la ronda i necesita la supervivencia de todos sus vértices en todas las rondas anteriores. No se condiciona a la ausencia de fallos futuros.

Por cada arista fijada en la ronda i hay $s_i$ grupos posibles. Al sumar sobre los grupos y las fechas se obtiene, por (3), la cota $2(3/\Delta)^j\le(6/\Delta)^j$, como se quería.

## 5. Cobertura

Para cada vértice principal el riesgo de llegar vivo al final sin fallo es a lo sumo $u_I\le 1/x$ por (4). Si se retira sin pertenecer a un grupo aceptado, o hubo una eliminación adicional en él, o algún grupo marcado por él coincidió con otro marcado en algún vértice. Por el control inferior de grados, la probabilidad de eliminación adicional en él en una ronda en que esté vivo y se pase el control es a lo sumo $2\eta\delta$. La probabilidad de la coincidencia es a lo sumo $2K\delta^2$. En efecto, se suman probabilidades $p_i^2$ sobre pares de grupos distintos. En cada vértice la suma de las probabilidades de marca es a lo sumo $\delta$, y un grupo tiene a lo sumo $2K$ vértices.

Sumando sobre rondas, la probabilidad de que un principal quede sin grupo aceptado o se declare fallo es así a lo sumo
$$
           q^{-10}+1/x+I(2\eta\delta+2K\delta^2)\le 2/x.
$$
Para los principales correspondientes a $\mathcal H$ también se puede perder cobertura si se aceptó un grupo de una arista no real incidente. Pero éstas tienen en dichos vértices a lo sumo $q^2$ incidencias en total por (2), cada una con probabilidad a lo sumo $6/\Delta$ según el caso individual de la sección anterior, contando sólo realizaciones sin fallo. Por ello el número esperado de pérdidas es a lo sumo
$$
             2|\mathcal H|/x+6q^2/\Delta\le 8q.
$$
Se han probado todas las propiedades. $\square$
