# Toda cota fija sobre los testigos de intersección da sublinealidad con siete filas

29 de diciembre de 2026 UTC. Resultado parcial para el [problema 644](https://erdosproblemaday.com/problem/644). La [reducción cromática de Plasma](https://erdosproblems.ai/wiki/research/erdos_644/helly_and_chromatic_reduction) plantea en particular la posibilidad de sublinealidad con número de Helly tres y siete filas locales. Esta prueba mantiene siete filas para **cualquier** número de Helly fijo. También da una versión para números de Helly crecientes. Las [revisiones](../review-644-24.md) [independientes](../review-644-25.md) del [argumento inicial de norma mínima](helly.md) sugirieron el uso de entropía. Damos una prueba completa con la recíproca de un momento exponencial como potencial. Los logaritmos son naturales.

## Resultados

Sea H una familia de conjuntos no vacíos de tamaño a lo sumo k. Su número de Helly es a lo sumo h si cada subfamilia con intersección vacía contiene una de tamaño a lo sumo h con intersección vacía. Escribir $P_7$ si cualesquiera siete miembros distintos tienen una transversal de tamaño a lo sumo dos. Escribir $T=\tau(H)$ para el menor tamaño de una transversal de H.

**Teorema.** Si H satisface $P_7$ y tiene número de Helly a lo sumo h, con $h\ge2$ entero, entonces, para h fijo y $k\to\infty$,
$$
 T=O_h\left(\frac{k}{(\log\log k)^{1/(h-1)}}\right).
$$
Si $h=o(\log\log\log k)$, se sigue teniendo $T=o(k)$. No se exige cota sobre el tamaño del suelo. Más precisamente, si $T>6$, en el caso finito se tiene
$$
 \log(T/4)\ \le\
 h^{\lceil32h(12k/T)^{h-1}\rceil}
 \left(\log(4k/T)+\frac{\log C_h}{h-1}\right),\qquad C_h=8\cdot5^{h-1}. \tag{1}
$$
La estimación (1) se aplica a familias con $T>6$ porque entonces hay al menos siete miembros y cualquier selección menor tiene también una transversal de tamaño a lo sumo dos.

**Alcance.** Una familia completa de k-conjuntos sobre $7k/4-1$ puntos para k múltiplo de cuatro tiene $P_7$ y $T=3k/4$, como en la [construcción clásica](https://kostochk.web.illinois.edu/docs/2000/dm1999FlaWoo.pdf#page=2). Contiene los k-subconjuntos de un conjunto de $k+1$ puntos, que forman un testigo minimal de intersección vacía. La hipótesis sobre h restringe de forma sustancial el enunciado general.

## 1. Encontrar trazas grandes sin aumentar el número de Helly

En este apartado la familia H es finita. Si $T>6$, hay un miembro B y una subfamilia cuyas trazas en B forman una familia $\mathcal A$ con
$$
 m=|B|\le k,\qquad \tau(\mathcal A)\ge T/4,\qquad |A|\ge T/12\quad(A\in\mathcal A).
 \tag{2}
$$

En efecto, fijar primero $B_0\in H$. Si las filas E con $|E\cap B_0|\ge T/12$ tienen transversal mínima de tamaño al menos $T/2$, tomar sus trazas y $B=B_0$. Pasar a las trazas no disminuye el tamaño de la transversal mínima.

En otro caso la subfamilia de filas con $|E\cap B_0|<T/12$ tiene transversal mínima mayor que $T/2$, por subaditividad. Si existe una subfamilia de a lo sumo tres de estas filas cuya intersección es vacía, reunir sus trazas en $D\subseteq B_0$, de tamaño menor que $T/4$. Las filas pequeñas en traza que evitan D tienen transversal mínima mayor que $T/4$. Cualesquiera tres de ellas se intersectan. En caso contrario, las dos ternas testigo, o listas más cortas, junto con $B_0$ contradicen $P_7$. En una transversal de dos puntos, el que corta $B_0$ deja intacto el segundo testigo si está en D, y el primero en caso contrario. El otro punto sería insuficiente. Si no había primer testigo, la propia subfamilia de trazas pequeñas ya es de intersección no vacía de tres en tres.

En ambos casos queda una subfamilia $\mathcal G$ de transversal mínima mayor que $T/4$ con intersección no vacía de hasta tres en tres. Tomar $B\in\mathcal G$. Para cada $E\in\mathcal G$, el conjunto $E\cap B$ corta toda $\mathcal G$, así que tiene más de $T/4$ puntos. Las trazas en B dan (2).

La familia $\mathcal A$ tiene número de Helly a lo sumo h. A una selección de trazas con intersección vacía asociar sus filas originales y añadir B. Un testigo de intersección vacía entre estas filas de tamaño a lo sumo h induce otro de igual o menor tamaño entre las trazas. Si se usa B como fila adicional, basta omitirlo al tomar las trazas.

**Mejora de las constantes.** Se puede sustituir simultáneamente 4 y 12 por 5 en (1) y (2), según la [revisión 27](../review-644-27.md). Usar como umbral para los tamaños de traza y para la transversal mínima de las filas grandes el mismo valor $T/5$. En la segunda rama las filas pequeñas en traza requieren más de $4T/5$ puntos y D ocupa menos de $3T/5$. Después de suprimir las filas cortadas por D todavía hacen falta más de $T/5$ puntos. El resto de la extracción es idéntico. Así (3) se aplica con $\alpha=T/(5k)$ y $\sigma\ge T/(5k)$ en un suelo de tamaño al menos $T/5$.

## 2. Lema para familias de conjuntos grandes

Sea U finito de tamaño $m\ge1$. Supongamos que una familia no vacía $\mathcal A$ de subconjuntos de U de número de Helly a lo sumo h satisface $|A|\ge\alpha m$ para cada A, con $0<\alpha\le1$. Escribir $\sigma=\tau(\mathcal A)/m$. Sin ninguna hipótesis de transversalidad local se tiene
$$
 \log m\ \le\
 h^{\lceil32h\alpha^{1-h}\rceil}
 \left(\log(1/\sigma)+\frac{\log C_h}{h-1}\right). \tag{3}
$$

Escribir $\mathbb E$ para la media uniforme sobre U. Para cada fila A tomar $z_A=(\alpha m/|A|)\mathbf1_A$, de valores entre cero y uno y media $\alpha$. En la envolvente convexa de los $z_A$ de una subfamilia no vacía $\mathcal B$ elegir f que minimice
$$
 \Psi(f)=\mathbb E f\log(f/\alpha),
$$
con la convención $0\log0=0$. Existe por compacidad. Poner $F=\mathbb E f^h$. Todas las funciones en la envolvente tienen media $\alpha$. Por convexidad, $\Psi(f)\ge0$. Por la desigualdad de Jensen con los pesos $f(x)/(\alpha m)$ aplicada a $f^{h-1}$ mediante el logaritmo, se cumple
$$
 \alpha\ge F\ge\alpha^h\exp\big((h-1)\Psi(f)/\alpha\big). \tag{4}
$$

### 2.1. Incremento tras una restricción

Desde $\mathcal B=\mathcal A$ se repite lo siguiente. Poner $\mu=\tau(\mathcal B)/m$. Para una función $g:U\to[0,1]$ con $\mathbb E fg\ge F/4$ definir
$$
 \mathcal D(g)=\{A\in\mathcal B:\mathbb E z_Ag<(1-1/h)\mathbb E fg\}.
$$
Si alguna de ellas tiene $\tau(\mathcal D(g))>m\mu^h/C_h$, reemplazar $\mathcal B$ por esa subfamilia y volver a minimizar. Si no, detenerse.

Todo z en la envolvente anterior se anula donde f se anula. De lo contrario, al avanzar de f hacia z, el cociente incremental de $\Psi$ tendría límite $-\infty$, por las contribuciones en esas coordenadas y las derivadas finitas en las restantes. Sobre el soporte de f se puede por tanto usar la derivada, y por minimalidad
$$
 \mathbb E\left[(z-f)(1+\log(f/\alpha))\right]\ge0,
$$
omitiendo las coordenadas de valor cero en f. Si z está en la envolvente nueva,
$$
 \begin{aligned}
 \Psi(z)-\Psi(f)&\ge\mathbb E\big[z\log(z/f)-z+f\big]\\
 &\ge\mathbb E\frac{(f-z)_+^2}{2f}
 \ge \frac{(\mathbb E [g(f-z)_+])^2}{2\mathbb E fg}
 \ge \frac{F}{8h^2}.
 \end{aligned} \tag{5}
$$
Para la segunda desigualdad, cuando $z\le f$ la segunda derivada de $x\log x$ en $(0,f]$ es al menos $1/f$ y se usa continuidad en cero. Cuando $z>f$ basta la no negatividad. En la tercera se aplica Cauchy–Schwarz y $g^2\le g$. En la última se usa la pérdida relativa de todas las filas de la nueva envolvente.

El potencial $P=\exp(-(h-1)\Psi(f)/\alpha)$ está en $(0,1]$. En cada reemplazo disminuye por lo menos en
$$
 P(1-e^{-u})\ \ge\ Pu/2\ \ge\
 \frac{h-1}{16h^2}\alpha^{h-1}
 \ \ge\ \frac{\alpha^{h-1}}{32h},
 \qquad u=\frac{(h-1)F}{8h^2\alpha}.
$$
En efecto $0\le u\le1$ por (4), y se usa de nuevo (4) en el producto $PF$. Se realizan como máximo $N=\lceil32h\alpha^{1-h}\rceil$ reemplazos. Cada uno cambia $\log(1/\mu)$ a un número menor que $h\log(1/\mu)+\log C_h$. Al final,
$$
 \log(1/\mu)\le h^N\left(\log(1/\sigma)+\frac{\log C_h}{h-1}\right). \tag{6}
$$

### 2.2. El estado final tiene una transversal de un punto

Si $b=\mu m\ge2$, partir U en L bloques no vacíos de a lo sumo $\lfloor b/2\rfloor$ puntos con $L\le4/\mu$. Es posible pues $\lfloor b/2\rfloor\ge b/3$. Elegir $A_1,\ldots,A_L$ en la última $\mathcal B$, pidiendo que $A_i$ evite el bloque i.

En la elección i considerar para cada $J\subseteq[ i-1 ]$ con $|J|\le h-1$ el producto puntual
$$
 g_J=f^{h-1-|J|}\prod_{j\in J} z_{A_j},
$$
interpretando la potencia cero como uno. Si $\mathbb E fg_J\ge F/4$, prohibir las filas en $\mathcal D(g_J)$. Hay como máximo $(1+L)^{h-1}\le(5/\mu)^{h-1}$ pruebas. Por la regla de parada la unión de las subfamilias prohibidas admite una transversal de tamaño a lo sumo
$$
 (5/\mu)^{h-1}\,m\mu^h/C_h=b/8 .
$$
Juntarla con el bloque i da menos de b puntos, luego hay una fila que evita ambos y satisface todas las pruebas.

Por inducción, para toda selección J de s índices ya elegidos con $0\le s\le h$ se cumple
$$
 \mathbb E\left[f^{h-s}\prod_{j\in J}z_{A_j}\right]\ge(1-1/h)^s F.
$$
Para el paso de inducción quitar el índice mayor de J. La media anterior con $s-1$ factores elegidos es al menos $F/4$, ya que $(1-1/h)^{h-1}\ge e^{-1}>1/4$. Se aplicó por tanto la prueba correspondiente al elegir la última fila. Esto da el factor restante. En particular toda selección de hasta h miembros se intersecta. Pero la intersección de todos es vacía porque cada bloque fue evitado. El número de Helly prohíbe esta situación incluso si hay repeticiones. Se sigue $b=1$ y (6) es precisamente (3).

## 3. Conclusión

Aplicar (3) a (2) con $\alpha=T/(12k)$, $m\ge T/4$ y $\sigma\ge T/(4k)$, obteniendo (1). Nótese que $T\le4k$ por (2). Para h fijo, si $T\ge\sqrt k$, el logaritmo de (1) da
$$
 \log\log k-O(1)\le O_h((k/T)^{h-1}),
$$
y para valores menores la conclusión es inmediata. Si para algún $\epsilon>0$ se tuviera $T\ge\epsilon k$ en una sucesión con $h=o(\log\log\log k)$, el logaritmo de la parte derecha de (1) sería a lo sumo
$$
 \big(1+32h(12/\epsilon)^{h-1}\big)\log h+O_\epsilon(1)
 =o(\log\log k),
$$
contradicción. La versión asintótica para familias infinitas se deduce de la finita. Si no existe transversal de tamaño b, elegir una fila no cortada por los puntos escogidos hasta el momento en cada nodo de un árbol de profundidad b y ramificar por los puntos de esa fila hasta la última profundidad. Incluidas las filas de los nodos finales se obtiene un testigo finito de la inexistencia de la transversal. La propiedad de Helly y la de siete se heredan por subfamilias.

