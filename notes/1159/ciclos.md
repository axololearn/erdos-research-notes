# Ciclos completos y coste por dimensión de la representación

29 de diciembre de 2026 UTC. Refuerzo de [listas](listas.md) a partir de una sugerencia del [dictamen 23, §5](../review-1159-23.md). En vez de contar todas las rectas que no ven puntos racionales, basta una familia de ellas más escasa con un error **relativo** pequeño. Usamos como resultados externos las [lecciones de Fouvry, Kowalski, Michel y Sawin, §4](https://people.math.ethz.ch/~kowalski/applied-ell-adic.pdf#page=11), en particular 4.1, 4.2, 4.6 y la identificación (4.2) de la cohomología superior.

## 1. Determinante sobre una recta paramétrica

Sea U el abierto de la recta proyectiva sobre $\mathbf F_Q$ obtenido al retirar b puntos geométricos, $b\ge1$. Tomar una representación continua W de dimensión N del grupo fundamental aritmético de U con imagen finita de orden primo con la característica, sobre $\overline{\mathbf Q}_\ell$ con $\ell$ distinto de ésta. Sea G la imagen del grupo fundamental geométrico y g un representante de la clase de Frobenius geométrico en el cociente aritmético por G. En cada punto racional u escribir $g_u$ para la acción de Frobenius. Con la interpretación compleja de las trazas,
$$
 \left|\sum_{u\in U(\mathbf F_Q)}\det(1-g_u\mid W)
      -\frac Q{|G|}\sum_{s\in G}\det(1-gs\mid W)\right|
                    \le b\,2^N\sqrt Q .                               \tag{1}
$$

En efecto cada potencia exterior da un haz liso puro de peso cero, por tener monodromía finita. La ramificación es moderada, de modo que no contribuyen conductores de Swan. Para una de estas representaciones V, de rango v, la cohomología con soporte compacto en grado cero es nula, y en grado dos es el espacio de coinvariantes geométricos con giro de Tate $(-1)$. Los coinvariantes se identifican con los invariantes por el promedio en G. La traza de Frobenius en grado dos es entonces $Q\sum_{s\in G}\operatorname{tr}(gs\mid V)/|G|$. La fórmula de Grothendieck–Ogg–Shafarevich para la característica de Euler $v(2-b)$ da dimensión en grado uno a lo sumo $bv$. Por la fórmula de trazas y la cota de Deligne para el peso en grado uno, el error es a lo sumo $bv\sqrt Q$. Sumar con signo alternado sobre las potencias exteriores da (1), pues la suma de sus rangos es $2^N$. Las fórmulas cohomológicas citadas valen sobre cualquier cuerpo finito, con Q la cardinalidad del cuerpo de base. Para la formulación en una curva abierta sobre una potencia de primo se pueden consultar también las [notas de Caleb Ji, §3.2, proposición 3.2 y teoremas 3.3 y 3.4](https://www.math.columbia.edu/~calebji/Deligne-equidistribution.pdf#page=4). Para la cota de peso con soporte compacto usamos el teorema 4.6 de las lecciones citadas arriba.

## 2. Cuenta en un haz

Conservar las hipótesis, el conjunto excepcional y la notación de [listas, §§1 y 2](listas.md#2-monodromía-uniforme-en-los-haces). Suponer $m\ge1$. Para cada centro admisible P mirar las rectas del haz fuera de $\Delta$. En cada componente de Y exigir que Frobenius permute las $d_i$ intersecciones en un único ciclo. Al ser $d_i\ge2$, estas rectas no contienen ningún punto racional de Y. Es una condición sobre la recta, independiente de P. Denotar por $M_P$ su número en el haz y poner $J=\prod_i d_i$. Entonces
$$
                    |J M_P-q|\le 2D^2\,2^{D-m}\sqrt q.                \tag{2}
$$

Para verlo, la monodromía geométrica en el haz es $\prod_i S_{d_i}$. La aritmética coincide porque cada componente está definida sobre el cuerpo base. Usar en (1) la suma directa de las representaciones estándar, obtenidas de las permutaciones quitando la recta de constantes en cada componente. Su dimensión es $D-m$. Para una permutación de d letras, si hay dos ciclos o más queda un vector fijo no nulo en la representación estándar y el determinante de uno menos la acción es cero. Para un ciclo único el valor es d, evaluando $(T^d-1)/(T-1)$ en uno. Así, el determinante de (1) en una recta es J si cumple la condición y cero si no. El promedio en el grupo es uno porque una permutación uniforme de d letras es un ciclo con probabilidad $1/d$. El abierto omite a lo sumo $2D^2$ puntos geométricos y al menos uno por la presencia de las curvas duales. Esto prueba (2).

## 3. Consecuencias para el grado total y la cantidad de componentes

Si para algún $\varepsilon>0$ fijo
$$
                        D-m\le(1/2-\varepsilon)\log_2 q,               \tag{3}
$$
se tiene $D\le2(D-m)=O(\log q)$ y en (2) el error relativo es $o(1)$ uniformemente. Además $J\le 2^{D-m}$ porque $d\le2^{d-1}$ para todo entero positivo. Hay $q^2(1-o(1))$ centros racionales admisibles y, por el recuento de incidencias de [listas, §4](listas.md#4-de-los-haces-al-plano), al menos $(1-o(1))q^2/J$ rectas del tipo exigido.

En particular Y no bloquea. Si un conjunto S de tope fijo C bloquea, sus a lo sumo $4CD^4$ puntos en las rectas excepcionales cubren sólo $O(CD^4 q)=o(q^2/J)$ rectas. Cada punto restante fuera de Y cubre a lo sumo $(1+o(1))q/J$ de las exigidas. Resulta
$$
                        |S\setminus Y|\ge(1-o(1))q .
$$

Para construir un bloqueador contenido en una unión como Y con $d_i\le d<p$ y d fijo, incluso sin tope, hacen falta por tanto al menos
$$
              \left(\frac1{2(d-1)\log2}-o(1)\right)\log q
$$
componentes. Para d igual a dos esto alcanza el coeficiente de la cuenta de caracteres cuadráticos del [antecedente de los haces](https://erdosproblems.ai/wiki/research/leads/projective_plane_bounded_blocking/pencil_threshold). Para grados variables las [listas truncadas](listas.md) tienen otra dependencia que puede ser mejor cuando hay pocas componentes grandes.

La cota de puntos exteriores con tope fijo se conserva si se añaden $O(\log q)$ rectas o componentes no definidas sobre el cuerpo base de grado total $O(\log q)$. Cada recta retira a lo sumo C puntos de S y los puntos racionales de una componente no definida sobre el cuerpo base yacen en su intersección con una conjugada distinta. La suma de estas pérdidas por Bézout es $O((\log q)^2)$.
