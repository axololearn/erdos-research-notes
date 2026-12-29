# Intercambiar las esquinas de un rectángulo distingue los diseños de tamaños dispersos

29 de diciembre de 2026 UTC. Resultado necesario para todo diseño abstracto. La [revisión independiente de IA](../review-734-14.md) no encontró errores y sugirió la precisión de (6). No se presupone un campo, una simetría ni una representación externa de las rectas. No resuelve [Erdős 734](https://erdosproblemaday.com/problem/734).

## Grafo y enunciado

Sean $n=q^2$ puntos y b rectas de tamaños $k_L$ entre dos y $n-1$, con cobertura única de cada par de puntos distintos. Suponer $b\le K n$ y $k_L\le K q$ para K fijo. Escribir M para la frecuencia máxima de un tamaño. Las dos cotas se siguen de $M\le Cq$, por [el cálculo de haces](haces.md).

Para rectas distintas A y B formar el rectángulo $I\times J$, con $I=A\setminus B$, $J=B\setminus A$. En cada casilla $ij$ poner la recta $L_{ij}$ por los dos puntos. En el grafo usual de intersecciones, dos casillas se unen cuando sus rectas comparten un punto exterior a $A\cup B$. Aquí se cambia la diagonal de cada rectángulo menor. La matriz de adyacencia G cumple
$$
 G_{ij,kl}=\mathbf1\{L_{il}\cap L_{kj}\text{ tiene un punto fuera de } A\cup B\}
 \quad(i\ne k,\ j\ne l),
$$
con cero en las demás entradas. G depende de A y B.

**Teorema.** Fijar $\eta,\rho>0$ y $D\ge0$. Supongamos que para al menos $\rho n^2$ pares ordenados de rectas distintas de tamaños al menos $\eta q$ hay matrices simétricas E, que pueden variar de un par a otro, con
$$
 G+E\succeq -Dq\,\operatorname{Id},\qquad \|E\|_F^2\le \varepsilon n^2.
$$
Entonces
$$
 M\gg_{K,\eta,\rho,D} \frac{q}{q^{-1/2}+\sqrt\varepsilon}.                    \tag{1}
$$
En particular si la menor raíz característica es al menos $-Dq$ sin cambios, se obtiene $M\gg n^{3/4}$. Si $M\le Cq$, en cambio, sólo $o(n^2)$ rectángulos grandes pueden satisfacer la cota espectral con $o(n^2)$ cambios de entradas binarias. Esto incluye intentar representar la adyacencia modificada por intersecciones de conjuntos de tamaño a lo sumo Dq con cada intersección de tamaño cero o uno. La matriz de sus productos escalares sería semidefinida positiva al reponer la diagonal.

**Distribución negativa.** Si $M\le Cq$, salvo a lo sumo $\rho n^2$ de los pares de rectas grandes, G tiene al menos $c q$ autovalores menores que $-c q^{3/2}$, para alguna constante positiva c según $K,\eta,\rho,C$. Se puede elegir $\eta$ fijo de modo que haya $\gg n^2$ pares de este tipo, por $\sum_L k_L(k_L-1)=n(n-1)$ y las dos cotas iniciales.

## Muestreo por parejas de rectas

Usamos normas euclídeas de conteo. Sea N la matriz de incidencia con filas de puntos, $d_x$ el grado de x y $Y=\{x:d_x\le2\sqrt b\}$. De
$$
 NN^*=\mathbf1\mathbf1^*+\operatorname{diag}(d_x-1)
$$
se sigue $\|P_Y N_Y\|_{\rm op}=O(\sqrt q)$, donde N se restringe a Y y $P_Y$ proyecta al complemento de las constantes. Los puntos fuera de Y son $O(q)$ y suman $O(q^2)$ incidencias. En efecto, si hay h y suman S, por Cauchy y el conteo de pares $S^2\le b(S+h(h-1))\le bS+S^2/4$.

Sobre $Y\times Y$ tomar $t_{xy}=k_{xy}/q$ para puntos distintos y cero en la diagonal. Sean $\mu,\sigma^2$ su media y varianza. La media está separada de cero según K, pues las rectas de tamaño a lo sumo $\delta q$ cubren como máximo $K\delta^2 n^2$ parejas ordenadas para $\delta$ suficientemente pequeño. La masa de cada tamaño de recta es $O(M/q^2)$ y la diagonal tiene probabilidad $O(1/n)$. Por Chebyshev un intervalo de anchura $4\sigma$ reúne al menos tres cuartos de la masa. Por tanto
$$
 M\gg \frac{q}{\sigma+1/q}.                                                 \tag{2}
$$

A continuación todas las estimaciones por pares A,B de tamaño al menos $\eta q$ valen simultáneamente salvo a lo sumo $\rho n^2/2$ excepciones, con constantes que pueden depender de $K,\eta,\rho$. Las exclusiones serán un número fijo de aplicaciones de Markov con presupuesto repartido. Escribir $a=|I|$, $r=|J|$, de modo que $a,r\asymp q$. Por la cota de S cada A y B contiene sólo $O(1)$ puntos fuera de Y salvo el número admisible de excepciones. Sea T la matriz de tamaño $a\times r$ dada por $T_{ij}=k_{L_{ij}}/q$, admitiendo todos los puntos de I y J.

Probaremos que
$$
 \begin{split}
 \|T-\mu\mathbf1\mathbf1^*\|_F^2 &= ar\sigma^2+O(q+q^{3/2}\sigma),\\
 \sum_{i\in I}(r^{-1}\sum_{j\in J}T_{ij}-\mu)^2
 +\sum_{j\in J}(a^{-1}\sum_{i\in I}T_{ij}-\mu)^2 &= O(1).                       \tag{3}
 \end{split}
$$

Para la primera igualdad extender por cero fuera de $Y\times Y$ la matriz $V=(t-\mu)^2-\sigma^2$ con cuadrado entrada por entrada. Su suma es cero y $\|V\|_F^2\ll q^4\sigma^2$. Por la fórmula para $NN^*$,
$$
 \sum_{A,B}\left(\sum_{x\in A,y\in B}V_{xy}\right)^2
 =\|N^*VN\|_F^2
 \ll q\sum_x(\sum_y V_{xy})^2+q^2\|V\|_F^2
 \ll q^7\sigma^2 .
$$
Así, el error de suma por par típico es $O(q^{3/2}\sigma)$. Suprimir el punto común, si lo hay, y reponer los puntos pesados cuesta $O(q)$.

Para la segunda igualdad sea $U=t-\mu$ en $Y\times Y$, también extendida por cero. Se tiene
$$
 \sum_x(\sum_y U_{xy})^2\ll q^5.
$$
En efecto, al centrar las sumas en Y, antes de restar la media las sumas de t son las entradas de $N_Y w$ con $w_L=(|L\cap Y|-1) k_L/q$. Usar $\|w\|^2=O(q^4)$ y la norma centrada de incidencia. En consecuencia
$$
 \sum_{A,B}\sum_{x\in A}(\sum_{y\in B} U_{xy})^2
 \ll q\sum_x\left((\sum_y U_{xy})^2+q\sum_y U_{xy}^2\right)
 \ll q^6.
$$
Por par típico son $O(q^2)$ antes de dividir por $r^2$. Los $O(1)$ puntos pesados y el punto común cambian el resultado acotado en a lo sumo una constante en la estimación, pues se añaden $O(1)$ medias acotadas y se cambia en $O(1/q)$ cada media restante. Lo mismo vale para las columnas.

## El intercambio y la compresión

Las $ar$ rectas de las casillas son distintas, pues cada una toca A y B una sola vez. Sea F la matriz de incidencia de esas rectas con los puntos de $Z=Y\setminus(A\cup B)$, con filas de puntos. Se tiene
$$
 F^*F=\operatorname{vec}(T')\operatorname{vec}(T')^*+R,\qquad
 T'_{ij}=\frac{|L_{ij}\cap Z|}{\sqrt{|Z|}},\qquad \|R\|_{\rm op}=O(q).
$$
La cota se obtiene proyectando las filas de F como se hizo para $N_Y$. Además
$$
 \|T'-T\|_F^2=O(q).
$$
En efecto se pierden dos puntos en los ejes y los pesados exteriores. Estos últimos suman $O(q^2)$ pérdidas contando incidencias, con $O(q)$ en una casilla. Dividir la suma de cuadrados por $q^2$ da $O(q)$, y el cambio del denominador tiene coste acotado en norma cuadrática.

Por Cauchy y (3), la segunda cota de (3) sigue valiendo para $T'$. Sea $P_a$ y $P_r$ la proyección perpendicular a las constantes en las dos direcciones. Se deduce
$$
 \|P_a T' P_r\|_F^2\gg q^2\sigma^2-O(q),\qquad
 \sum_{ij} T'_{ij}\gg q^2.                                                    \tag{4}
$$
En la primera cota se entiende una desigualdad $\ge c_1 q^2\sigma^2-c_2 q$ con $c_1>0$, usando $q^{3/2}\sigma\le \delta q^2\sigma^2+q/(4\delta)$ para $\delta$ pequeña. Proyectar las medias quita sólo $O(q)$ de norma al cuadrado. La segunda cota sigue de la media positiva y la cota de las medias por fila.

Para una matriz H de índices en las casillas escribir $H^\Gamma_{ij,kl}=H_{il,kj}$. Entonces
$$
 G=(F^*F)^\Gamma+L,\qquad \|L\|_{\rm op}=O(q).
$$
En efecto se quita la diagonal, de tamaño $O(q)$. Cada punto exterior pesado omitido en F ocupa un conjunto de casillas con a lo sumo una en cada fila y cada columna, porque dos rectas distintas no pueden compartir un punto del eje y ese punto exterior. El producto exterior de su vector indicador, tras el intercambio, es una matriz simétrica de ceros y unos con a lo sumo un uno por fila. Su norma es a lo sumo uno. Hay $O(q)$ puntos que reponer.

Comprimir G a la suma ortogonal de las dos familias de vectores
$$
 u_i/\sqrt r\quad (u\perp\mathbf1),\qquad
 v_j/\sqrt a\quad (v\perp\mathbf1).
$$
El resultado tiene la forma
$$
 \begin{pmatrix}D_1&C_0\\ C_0^*&D_2\end{pmatrix},
 \quad \|D_1\|_{\rm op}+\|D_2\|_{\rm op}=O(q),\qquad
 C_0=\frac{\sum T'_{ij}}{\sqrt{ar}}P_a T'P_r +O_{\rm op}(q).                    \tag{5}
$$
Para las compresiones diagonales, intercambiar las dos columnas de la suma no cambia la primera forma bilineal y transpone la segunda, que es simétrica. La contribución de rango uno a la primera es el producto exterior de $P_a T'\mathbf1/\sqrt r$, de norma al cuadrado $O(q)$ por (3). Para la otra es igual con los ejes invertidos. En el término entre u y v, la entrada $T'_{il}T'_{kj}$ da la expresión principal de (5). El error de R se obtiene al reordenar el vector $R\mathbf1/\sqrt{ar}$ como matriz y proyectar. Incluso su norma de Frobenius es $O(q)$.

## Consecuencias espectrales

Si se cumple la hipótesis para E, hay un rectángulo que también satisface las estimaciones anteriores. La compresión de $G+E+Dq\operatorname{Id}$ es semidefinida positiva. Para un bloque de esta forma, la norma de Frobenius al cuadrado del bloque cruzado es a lo sumo la semisuma de los cuadrados de las normas de Frobenius de los bloques diagonales. Basta tomar sendas bases de vectores singulares del bloque cruzado y aplicar la cota de un menor principal de orden dos en cada pareja. Por (5) los dos bloques diagonales de G tienen norma de Frobenius $O(q^{3/2})$. De aquí
$$
 \|C_0\|_F^2\ll q^3+\varepsilon q^4.
$$
El error en (5) también cuesta $O(q^3)$ al cuadrado en esa norma. Al combinar con (4) resulta $\sigma^2\ll1/q+\varepsilon$. Por (2) se obtiene (1).

Si $M\le Cq$, por (2) se tiene $\sigma\gg_C1$ para q grande. Para ver la multiplicidad de autovalores negativos usamos además
$$
 \sum_j s_j(P_a T'P_r)^4=O(q^3)                                                   \tag{6}
$$
para los valores singulares $s_j$, excluyendo a lo sumo otros $\rho n^2/2$ pares. En efecto, aplicar el [cuarto momento de haces](haces.md) a U, cuya versión centrada en Y satisface $\sum_{x,y}U_{xy}=0$ y $\|U\|_{\rm op}=O(q^{3/2})$ por el mismo argumento de incidencia. En efecto, al formar $N_Y\operatorname{diag}(k_L/q-\mu)N_Y^*$ se resta la diagonal $(n-1+d_x)/q-\mu(d_x-1)$ de norma $O(q)$ para obtener U sobre Y. El cambio entre U y su versión de diagonal cero tiene en cambio norma acotada. Así la suma de cuartas potencias de las restricciones de U a $A\times B$, sobre todos los pares A,B, es $O(q^7)$. Suprimir filas y columnas y proyectar no aumenta la norma de Schatten de orden cuatro. Reponer los $O(1)$ puntos pesados de los ejes y sustituir T por $T'$ añade una matriz de norma de Frobenius $O(\sqrt q)$, suficiente para (6).

Las cotas (4) y (6) implican que al menos $c q$ valores singulares superan $c\sqrt q$ para c suficientemente pequeño. Basta separar los menores de ese umbral y usar Cauchy en los restantes. El bloque principal de (5) sin las diagonales y sin el error tiene por autovalores los valores singulares del bloque cruzado principal y sus negativos, además de posibles ceros. Los errores de norma de operador $O(q)$ no alteran la conclusión por el principio del mínimo y el máximo, que también la pasa de la compresión a G.

## Qué queda

El intercambio de esquinas no conserva en general la positividad de una matriz de productos escalares. Para obtener la imposibilidad general habría que encontrar una segunda representación del grafo intercambiado o una razón independiente que limite su parte negativa. El ejemplo de [dos tamaños](mixta.md) también tiene varianza separada de cero y debe presentar este efecto. Por tanto la mera dispersión entre dos tamaños ya impide deducir automáticamente esa positividad de la linealidad del espacio.
