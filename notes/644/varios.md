# Subfamilias críticas para varias transversales

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 644](https://erdosproblemaday.com/problem/644). Escribir $\tau$ para el tamaño mínimo de una transversal y $P_7$ para la propiedad de que cualesquiera siete miembros distintos se cortan con a lo sumo dos puntos. Para un entero $q\ge1$, decir que una subfamilia es **crítica para q** si es minimal por inclusión entre las que requieren más de q puntos. Su transversal mínima tiene tamaño exactamente $q+1$, pues basta volver a poner una fila en una familia que se corta con q puntos. Para $q=1$ se trata de los testigos de intersección vacía del [resultado de lagunas](espectro.md). Para $q=2$ son las obstrucciones minimales a la existencia de los dos puntos del problema.

**Teorema.** Sea H una familia de conjuntos no vacíos de tamaño a lo sumo k con $P_7$. Fijar enteros $q\ge1$, $h\ge2$. Si toda subfamilia crítica para q tiene a lo sumo $hq$ miembros, entonces, para q y h fijos,
$$
 \tau(H)=O_{q,h}\left(k\left(\frac{\log\log k}{\log k}\right)^{1/(h-1)}\right). \tag{1}
$$
También se tiene $\tau(H)=o(k)$ si $h=o(\log\log k)$ y $\log(2q)\le(\log k)^{1-\delta}$ con $\delta\in(0,1)$ fija.

**Consecuencia para el tamaño de las obstrucciones.** Para cada $\epsilon\in(0,1]$ y $\delta\in(0,1)$, suponer $\tau(H)\ge\epsilon k$. Si
$$
 0<c<\delta/\log(10/\epsilon),\qquad \log(2q)\le(\log k)^{1-\delta},
$$
entonces para todo k suficientemente grande H contiene al menos $\lfloor\epsilon k/(2(q+1))\rfloor$ subfamilias críticas para q de tamaño **mayor** que $cq\log\log k$, disjuntas como colecciones de filas. En particular q puede ser dos. La disyunción no exige suelos separados.

## 1. Preparación de la selección

Basta el caso finito, por la [reducción finita](entropia.md#3-conclusión). Una subfamilia crítica dentro de una selección sigue siendo crítica dentro de H, por la misma definición de minimalidad. Si $T=\tau(H)>6$, poner
$$
 \alpha=T/(5k),\quad N=\lceil32h\alpha^{1-h}\rceil,\quad t=hq,\quad
 L=\left\lceil 2t(q\log(2k)+1)\right\rceil.
$$
Vamos a probar bajo la hipótesis sobre las subfamilias críticas la cota finita
$$
 \log(k/(2q)) \le \log(1/\alpha)+N\log\big(4(L+1)^{h-1}\big).              \tag{2}
$$

Usar la [extracción por entropía sobre las filas originales](extraccion.md#1-mantener-el-coste-de-cubrir-las-filas-originales) con esta $\alpha$. Se obtiene una fila B de tamaño $m\le k$ y una subfamilia $\mathcal B$ de transversal mínima $b\ge\alpha k$ con trazas en B de tamaño al menos $\alpha k$. Se pone $\theta=\alpha k/m$ y, sobre B con su media uniforme, se toman los vectores
$$
 z_A=\frac{\theta m}{|A\cap B|}\mathbf1_{A\cap B},\qquad
 f\in\operatorname*{argmin}_{z\in\operatorname{conv}\{z_A:A\in\mathcal B\}}
       \mathbb E[z\log(z/\theta)],\qquad F=\mathbb E f^h\ge\theta^h .
$$
Mientras sea posible, restringir a una subfamilia
$$
 \mathcal D(g)=\{A\in\mathcal B:\mathbb E z_Ag<(1-1/h)\mathbb E fg\},
 \quad 0\le g\le1,\quad \mathbb E fg\ge F/4,\quad
 \tau(\mathcal D(g))>\frac b{4(L+1)^{h-1}},
$$
recalculando b y el minimizador. El [incremento, sección 2.1](entropia.md#21-incremento-tras-una-restricción), da a lo sumo N pasos. Al detenernos,
$$
 b\ge\alpha k\big(4(L+1)^{h-1}\big)^{-N}.
$$
Si falla (2), se tiene $b>2q$.

Ante cada una de L elecciones, habiendo seleccionado $A_1,\ldots,A_i$, prohibir las $\mathcal D(g_J)$ para
$$
 g_J=f^{h-1-|J|}\prod_{j\in J}z_{A_j},\quad J\subseteq\{1,\ldots,i\},
 \quad |J|\le h-1,\quad\mathbb E fg_J\ge F/4
$$
con potencia cero igual a uno. Como hay a lo sumo $(L+1)^{h-1}$ pruebas, las prohibidas juntas se pueden cortar con a lo sumo $b/4$ puntos. Las permitidas tienen transversal mínima de tamaño al menos $3b/4>q$. Para cualquier sucesión que use sólo filas permitidas en sus respectivos pasos, toda selección de hasta h filas se intersecta. En efecto para todo conjunto J de hasta h índices, por inducción al quitar el mayor,
$$
 \mathbb E\left[f^{h-|J|}\prod_{j\in J}z_{A_j}\right]
 \ge(1-1/h)^{|J|}F\ge F/4.
$$
El último índice pasó la prueba pues para los anteriores se alcanzaba el umbral. Se han usado $(1-1/h)^h\ge1/4$ y $F>0$.

## 2. Una pérdida de peso sin acotar el tamaño del suelo

Mantener una lista con repeticiones de conjuntos S de a lo sumo q puntos, de peso individual $(2k)^{-|S|}$. Empezar con la lista que contiene sólo el conjunto vacío, de peso total uno. Al elegir una nueva fila A se hace lo siguiente con cada término de la lista.

* Si $S\cap A\ne\varnothing$, conservar S.
* Si $S\cap A=\varnothing$ y $|S|<q$, sustituir S por todos los $S\cup\{a\}$ con $a\in A$.
* Si $S\cap A=\varnothing$ y $|S|=q$, suprimir S.

El peso de los términos que no cortan A pasa así a lo sumo a la mitad, ya que cada uno tiene a lo sumo k hijos. Si hubiera una transversal Q de tamaño a lo sumo q para todas las filas elegidas, todavía quedaría tras el último paso un término $S\subseteq Q$. En efecto se puede seguir uno en cada paso, añadiendo, cuando haga falta, un elemento de $A\cap Q$ que necesariamente es nuevo.

En cada paso las permitidas tienen una subfamilia crítica para q, de tamaño a lo sumo t por hipótesis. Cada S actual falla en al menos una fila de esa subfamilia. Por promedio se puede elegir una fila permitida que deje sin cortar al menos la fracción $1/t$ del peso total actual, con la conclusión trivial si la lista ya está vacía. Usar esa fila para actualizar la lista. Al final el peso es a lo sumo
$$
 (1-1/(2t))^L\le e^{-L/(2t)} < (2k)^{-q}.
$$
Así que la lista es vacía. Las L filas elegidas no admiten transversal de tamaño q. Entre ellas hay, por hipótesis, una subfamilia crítica para q de a lo sumo $t=hq$ filas. Pero éstas se reparten en a lo sumo q grupos no vacíos de a lo sumo h filas, cada grupo con intersección no vacía por las pruebas de producto. Un punto por grupo contradice la criticidad. Esto demuestra (2).

## 3. Parámetros crecientes

Con q y h fijos, en (2) se tiene $\log(L+1)=O_{q,h}(\log\log k)$. El término $\log(1/\alpha)$ es a lo sumo una constante por $\alpha^{1-h}$, y de aquí se sigue (1).

Si $T\ge\epsilon k/2$ y $h\le c\log\log k+1$ con c como en el enunciado, se tiene $\alpha\ge\epsilon/10$ y
$$
 N=O_\epsilon\big((1+\log\log k)(\log k)^{c\log(10/\epsilon)}\big),\qquad
 \log(L+1)=O_\delta\big((\log k)^{1-\delta}\big)
$$
en el rango indicado para q. El lado derecho de (2) es $o(\log k)$ y el izquierdo es $(1-o(1))\log k$. Por tanto en ese régimen **existe** una subfamilia crítica de tamaño mayor que $hq$. Esto excluye la sucesión de transversal proporcional para $h=o(\log\log k)$ bajo la hipótesis del teorema.

Si inicialmente $T\ge\epsilon k$, tomar $h=\lceil c\log\log k\rceil$. Retirar subfamilias críticas de tamaño mayor que $hq$ una tras otra. Tras j retiradas, la transversal restante tiene tamaño al menos $\epsilon k-j(q+1)$ por subaditividad. Mientras sea al menos $\epsilon k/2$, se puede aplicar de nuevo la contradicción. Esto prueba el recuento.

La propiedad local por sí sola da que una subfamilia crítica para dos tiene al menos ocho miembros cuando $|H|\ge7$. El aumento de ese umbral para muchos testigos bajo la hipótesis de transversal lineal no permite aún decidir el coeficiente de la pregunta original.

