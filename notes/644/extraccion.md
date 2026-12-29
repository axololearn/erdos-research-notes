# Todo ejemplo lineal contiene subfamilias con intersecciones múltiples grandes y transversal creciente

29 de diciembre de 2026 UTC. Resultado estructural para [Erdős 644](https://erdosproblemaday.com/problem/644). No requiere ninguna condición sobre el número de Helly. Escribir $P_7$ si cualesquiera siete miembros distintos se cortan con dos puntos como máximo. Una transversal de una familia es un conjunto de puntos que corta todas sus filas. Escribir $\tau$ para el menor tamaño de una transversal.

**Teorema.** Fijar $0<\epsilon\le1$ y un entero $h\ge2$. Poner
$$
 \alpha=\epsilon/5,\qquad N=\lceil32h\alpha^{1-h}\rceil.
$$
Sea H una familia de conjuntos no vacíos de tamaño a lo sumo k con $P_7$ y $\tau(H)\ge\epsilon k>6$. Para todo entero $q\ge1$ tal que
$$
 ((h+1)q)^N\log(8q/\alpha)\le\log(4k),                                     \tag{1}
$$
hay una subfamilia $\mathcal S\subseteq H$ con
$$
 \tau(\mathcal S)>q,\qquad
 \left|\bigcap_{A\in J}A\right|\ge\frac{\alpha^h k}{4}
 \quad(\varnothing\ne J\subseteq\mathcal S,\quad |J|\le h).               \tag{2}
$$
Además $|\mathcal S|\le\exp(q((h+1)q)^N\log(8q/\alpha))$. Los logaritmos son naturales.

En particular para cada h fijo se puede elegir
$$
 q\gg_{\epsilon,h}(\log k/\log\log k)^{1/N}.
$$
Basta tomar la parte entera de una constante suficientemente pequeña por la expresión de la derecha. Si se prefiere que $|\mathcal S|\le4k$, se puede tomar la potencia $1/(N+1)$ en su lugar. Para q y h fijos, el límite superior sobre el número de filas **no depende de k**.

Así, para descartar una clase de contraejemplos al coeficiente $3/4$, basta demostrar en esa clase una cota uniforme sobre la transversal mínima de subfamilias con las intersecciones de (2), para algún h fijo y con $\epsilon=3/4$. Se trata sólo de un criterio. La familia completa no está descartada por él.

## 1. Mantener el coste de cubrir las filas originales

Basta tratar el caso finito por la [reducción por árbol](entropia.md#3-conclusión), aplicada al entero $\lceil\epsilon k\rceil-1$. La [extracción con constante cinco](entropia.md#1-encontrar-trazas-grandes-sin-aumentar-el-número-de-helly) proporciona una fila B de tamaño $m\le k$ y una subfamilia $\mathcal B\subseteq H$ con
$$
 b=\tau(\mathcal B)\ge\alpha k,\qquad |A\cap B|\ge\alpha k\quad(A\in\mathcal B).
$$
Esto vale para la transversal de las filas **originales**. En la primera alternativa se exige la cota a las filas de traza grande, antes de proyectar. En la segunda alternativa se obtiene para la familia de intersección triple antes de elegir B. También $b\le m$ porque B corta todas las filas escogidas.

Usar el incremento de [entropía, sección 2.1](entropia.md#21-incremento-tras-una-restricción) sobre B con $\theta=\alpha k/m\in[\alpha,1]$ en lugar de la densidad de aquella nota. Conservar como índices las filas originales aunque se repitan trazas. Para la media uniforme $\mathbb E$ sobre B se usan
$$
 z_A=\frac{\theta m}{|A\cap B|}\mathbf1_{A\cap B},\qquad
 f\in\operatorname*{argmin}_{z\in\operatorname{conv}\{z_A:A\in\mathcal B\}}
      \mathbb E[z\log(z/\theta)],\qquad F=\mathbb E f^h\ge\theta^h.
$$
Para $0\le g\le1$ con $\mathbb E fg\ge F/4$ poner
$$
 \mathcal D(g)=\{A\in\mathcal B:\mathbb E z_Ag<(1-1/h)\mathbb E fg\}.
$$
Mientras sea posible, sustituir $\mathcal B$ por una $\mathcal D(g)$ con
$$
 \tau(\mathcal D(g))>\frac{b}{4(8qk/b)^{q(h-1)}}.                       \tag{3}
$$
Volver a calcular b y el minimizador tras cada paso. El potencial decrece en al menos $\theta^{h-1}/(32h)$, así que hay a lo sumo N pasos. Esta aplicación sólo requiere que la familia de índices conservados sea no vacía y que todas sus trazas hayan fallado la misma prueba. No emplea Helly.

Poniendo $x=\log(8qk/b)\ge\log8$, la nueva x es a lo sumo
$$
 x+\log4+q(h-1)x\le(h+1)qx.
$$
Por tanto al detenernos
$$
 x\le ((h+1)q)^N\log(8q/\alpha)\le\log(4k),
$$
y sigue habiendo $b\ge2q$.

## 2. Un árbol de elecciones por bloques

Construir un árbol de profundidad q, con la raíz a profundidad cero, y una fila de la última $\mathcal B$ en cada nodo. Una vez elegida la fila de un nodo a profundidad menor que q, partir **toda la fila** en bloques no vacíos de tamaño a lo sumo $\lfloor b/(2q)\rfloor$, y crear un hijo por cada bloque. La fila de cada nodo deberá evitar todos los bloques por los que se llegó a él. La unión de esas prohibiciones a lo largo de un camino tiene tamaño a lo sumo $q\lfloor b/(2q)\rfloor\le b/2$.

Se pueden usar a lo sumo $L=\lceil4qk/b\rceil$ hijos por nodo, pues $\lfloor b/(2q)\rfloor\ge b/(4q)$. Se realizan como máximo
$$
 1+L+\cdots+L^q\le(1+L)^q\le(6qk/b)^q
$$
elecciones. Ésta es también una cota superior para el número de filas de $\mathcal S$, menor o igual que $\exp(qx)$.

Visitar cada nodo después de su padre. Si $A_1,\ldots,A_i$ son todas las filas ya elegidas, exigir además que la del nuevo nodo no pertenezca a $\mathcal D(g_J)$ para
$$
 g_J=f^{h-1-|J|}\prod_{j\in J}z_{A_j},\qquad
 J\subseteq\{1,\ldots,i\},\quad |J|\le h-1,\quad \mathbb E fg_J\ge F/4.
$$
La potencia cero es uno. Hay a lo sumo $(1+i)^{h-1}\le(8qk/b)^{q(h-1)}$ pruebas. Por la negación de (3) se pueden cortar todas sus familias prohibidas con a lo sumo $b/4$ puntos. Sumados a los bloques del camino dan menos de b puntos. La definición de b asegura por tanto una elección legal en cada nodo.

Como en la [selección por contracción](contraccion.md#2-el-paso-de-selección), para toda selección J de s índices distintos, $s\le h$, se obtiene
$$
 \mathbb E\left[f^{h-s}\prod_{j\in J}z_{A_j}\right]\ge(1-1/h)^s F\ge F/4.
$$
Para la inducción se quita el último índice y se aplica la prueba correspondiente. Se usa $(1-1/h)^h\ge1/4$ para $h\ge2$, por monotonía de esta expresión. El integrando con $s\ge1$ vale cero fuera de la intersección de las trazas y a lo sumo uno en todas partes. De aquí se obtiene una intersección de tamaño al menos
$$
 m\theta^h/4=(\alpha k)^h/(4m^{h-1})\ge \alpha^h k/4.
$$

Finalmente, de existir una transversal de a lo sumo q puntos de las filas del árbol, se podría bajar en cada paso por el bloque que contiene un punto de esa transversal presente en la fila actual. Todos los puntos utilizados serían distintos, pues los bloques elegidos se evitan de ahí en adelante. Tras q pasos la fila de la hoja no admitiría ningún punto de la transversal. Esto prueba (2), también después de eliminar filas repetidas. Usar sólo bloques dentro de B no habría excluido transversales con puntos exteriores a B.

