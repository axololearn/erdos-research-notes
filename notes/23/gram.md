# Un criterio convexo de cualquier rango

29 de diciembre de 2026 UTC. Se conservan las convenciones de [esfera](esfera.md). Sea G una matriz de Gram de vectores unitarios reales $u_x$ de dimensión arbitraria, $g_{xy}=u_x\cdot u_y$. No se exige ningún momento a priori, ni siquiera centrado.

## 1. Enunciado

Para toda plantilla simple sin triángulos en la banda $.2486\le p\le .3197$, basta encontrar G con
$$
 \mathcal L(G)=.04+.896 p+1.4\int_{xy} g_{xy}^2+3.2\int_{xy}A_{xy}g_{xy}
 \le 1/200000                                                     \tag{1}
$$
para obtener $\beta<1/25$. Los cortes se eligen igual que en esfera. La función objetivo es convexa sobre la sección de las matrices semidefinidas positivas con diagonal uno. En particular, promediar G por automorfismos que preserven las masas sólo puede ayudar en la hipótesis. Esto no demuestra que toda plantilla en la banda satisfaga (1).

## 2. Control de los términos positivos

Escribir $a=1/200000$. Para los mismos polinomios y la distinción por aristas de [esfera §2](esfera.md), expandir literalmente da
$$
 \mathcal L(G)=\int D_{xy}+.44\left\|\int u_x\right\|^2
                       +\left\|\int u_x^{\otimes3}\right\|^2.       \tag{2}
$$
En particular cada término cuesta a lo sumo a. Tomar una arista ij al azar como allí y usar $T_x,f_x,s_x,e_x$ de §3. Las estimaciones (4) y (5) de esa nota sólo necesitan la cota sobre $\int D$. Por tanto
$$
 \mathbb E\int e_x^2\le 137.5a/p<.053^2 .
$$
Al integrar $s=f+e$ en x, el término de f se obtiene contrayendo el primer momento con $(5/2)(u_i+u_j)$, de norma a lo sumo cinco. Lo mismo ocurre al integrar $s_x u_x^{\otimes2}$, ahora con el tercer momento. Para e se usa Cauchy y que cada tensor unitario tiene norma uno. Por Minkowski,
$$
 \left(\mathbb E(\int s)^2\right)^{1/2}\le 5\sqrt{a/.44}+.053 < .070,
 \qquad
 \left(\mathbb E\left\|\int s_xu_x^{\otimes2}\right\|^2\right)^{1/2}
 \le5\sqrt a+.053<.065 .                                         \tag{3}
$$

## 3. El término con signo favorable

La media de $g_{ij}$ en la arista aleatoria es a lo sumo $-.6+\sqrt{(5/8)a/p}<-.596$ por el segundo caso de D en aristas. Por Cauchy,
$$
 \begin{aligned}
 .947 &\le 1-\mathbb E\int |e_x|
 \le \mathbb E\int |f_x|
 =\frac52\mathbb E\left[(u_i+u_j)\cdot\int s_xu_x\right]\\
 &\le \frac52\sqrt{.808}\left(\mathbb E\left\|\int s_xu_x\right\|^2\right)^{1/2}.
 \end{aligned}
$$
De ahí que el último segundo momento sea al menos $.08\cdot.947^2/.404$.

Usar $\phi$ de [esfera §2](esfera.md), donde la cota puntual de la diferencia con A no depende de la dimensión. Reemplazar A por $\phi(g)$ cuesta a lo sumo $\sqrt{1.34 a}<.0026$ en $\int_{xy}A_{xy}s_xs_y$. Desarrollar $\phi(g)=(25/32)(g^2-1.2g+.2)$ da, en promedio sobre la arista,
$$
 4\beta\le p+\mathbb E\int_{xy}A_{xy}s_xs_y
 \le .3197+.0026+\frac{25}{32}(.065^2+.2\cdot.070^2)
      -\frac{15}{16}\frac{.08\cdot.947^2}{.404}<.16.
$$
Así se obtiene la afirmación.

## 4. Eliminar ambas restricciones sobre la plantilla

De hecho (1) basta **en todo grafo simple**, sin suponer la banda ni excluir triángulos. Esta versión también refuerza [igualdad §1](igualdad.md).

Primero recuperar p. Sea $q(t)=t^3-1.24t+.24$. Para cada par, con $t=g_{xy}$,
$$
 |q(t)-.768 A_{xy}|\le 1.3\sqrt{D_{xy}}.
$$
En aristas $q(t)-.768=(t+.6)(t^2-.6t-.88)$, con el segundo factor de módulo a lo sumo uno en $[-1,1]$. En no aristas $q(t)=(t-1)(t-.2)(t+1.2)$ y $(1-t)(t+1.2)^2\le 5324/3375<1.3^2$ por maximización en $4/15$. Por (2), $0\le\int g\le a/.44$ y $0\le\int g^3\le a$. Por tanto
$$
 .768|p-.3125|\le1.3\sqrt a+3a<.768\cdot .004.
$$
En particular $.3085<p<.3165$.

En [esfera (4)](esfera.md) falta considerar x adyacente a ambas puntas. Para ese caso escribir $z=g_{ij}$ y $S=D_{xi}+D_{xj}+D_{ij}$. La suma de los tres productos escalares es al menos $-1.5$ por el cuadrado de la norma de la suma de los tres vectores. Luego, por Cauchy, $S\ge 1.6\cdot .3^2/3=.048$. Si $z\le-.44$, entonces $|T_x|\le\sqrt{2+2z}\le1.06$ y $(|T_x|-.4)^2\le.66^2\le11S$. Si $z>-.44$, poner $b=z+.6>.16$. Por la tangente en uno, $|T_x|\le1.5+z= .9+b$, así que
$$
 (|T_x|-.4)^2\le(.5+b)^2\le(1+.5/.16)^2 b^2\le11\cdot1.6 b^2\le11S.
$$
Esto establece la misma cota puntual para cualquier grafo.

En la integración ahora usar $d_x+d_y+A_{xy}\le3$. Así $\mathbb E\int e^2\le206.25a/p<.058^2$. En (3) de la presente nota se obtienen las constantes $.075$ y $.070$ respectivamente, y en §3 las de $.942$ y $.808$ en vez de $.947$ y $.808$. Se concluye
$$
4\beta\le.3165+.0026+\frac{25}{32}(.070^2+.2\cdot.075^2)
        -\frac{15}{16}\frac{.08\cdot.942^2}{.404}<.16.
$$

## 5. Ejemplos fuera de las plantillas pequeñas

Se pueden cumplir las hipótesis de §1 en grafos conexos sin triángulos, de cromático arbitrariamente grande y mínimo grado normalizado superior a $.15$. Lo siguiente sólo ilustra el alcance y usa la construcción clásica con [grafos de Kneser](https://www.math.ucdavis.edu/~deloera/MISC/LA-BIBLIO/trunk/Matousek/Matousek3.pdf#page=25).

Sobre una ampliación completa de Clebsch con masa $1/16$ por fibra, elegir una fibra B. Los vecinos de B tienen masa $5/16$ y forman un conjunto independiente. Dividirlos en $201r$ parcelas de la misma masa para cualquier entero positivo r. Basta dividir cada fibra vecina en $201r$ partes iguales y agrupar las de igual índice. En B retirar una masa $z=1/200000$ y reemplazarla por vértices de masa igual, etiquetados por todos los subconjuntos de $100r$ índices. Cada nuevo vértice se une a todas las parcelas de su etiqueta y solamente a ellas entre los puntos antiguos. Entre los nuevos vértices, unir los que tengan etiquetas disjuntas.

No aparecen triángulos, pues las parcelas son independientes, dos etiquetas disjuntas no comparten índices y no caben tres etiquetas mutuamente disjuntas. El grafo es conexo por el núcleo inicial y las parcelas no vacías. Los grados antiguos pierden a lo sumo z y los nuevos son de masa al menos $(100/201)(5/16)>.15$. El cromático del grafo entre los nuevos es $r+2$ por el teorema de Lovász. Por ampliación con números de copias proporcionales a las masas racionales y peso igual por copia se obtienen grafos ordinarios con las mismas cotas. Así no basta el caso de homomorfismos a una plantilla fija.

Dar a los nuevos puntos el vector de B. Se preservan exactamente el primer y tercer momento nulos. Por (2), las aristas eliminadas respecto de Clebsch cuestan $1.024$ por unidad de densidad ordenada y las añadidas cuestan $4.096$. Por ello
$$
 \mathcal L(G)\le 1.024\cdot2z\cdot(5/16)+4.096z^2<1/200000.
$$
También se puede cortar directamente el núcleo y pagar todas las aristas restantes en estos ejemplos. No se los presenta como casos difíciles.
