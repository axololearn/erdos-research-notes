# Obstrucción por las diagonales de cualquier número fijo de plantillas aditivas

29 de diciembre de 2026 UTC. Descarta el intento de completar [la esfera](esfera.md) aun permitiendo los cambios afines independientes de [la nota sobre pendientes](pendientes.md). No descarta el problema 734 general. [Revisión independiente de IA](../review-734-19.md), con la precisión de índices añadida a continuación.

## Modelo

Sean X y H grupos abelianos finitos, $|X|\to\infty$, e $I\subset X$ de densidad al menos $\alpha>0$. Para $1\le e\le k$ con k fijo sean $w_e:X\to H$ homomorfismos y $F_e:I\times H\to\{0,1\}$ indicadores de soportes. Para $x,y\in I$ distintos y $h\in H$ considerar el número de encuentros
$$
 \mu(x,y,h)=\sum_e F_e(x,h+w_e(x+y)) F_e(y,h+w_e(x+y)).
$$
La columna z de e tiene densidad $p_e(z)=\mathbb E_{x\in I} F_e(x,z)$.

**Proposición.** Si la proporción de triples con $\mu\ge 2$ tiende a cero, entonces $\sum_e\mathbb E_z p_e(z)\le 1+o(1)$. Si además la proporción con $\mu=0$ tiende a cero, se cumple
$$
 \sum_e\mathbb E_z p_e(z)^2=1+o(1),\qquad
 \sum_e\mathbb E_z p_e(z)(1-p_e(z))=o(1).
$$
Así las columnas intermedias tienen densidad despreciable y hay $(1+o(1))|H|$ casi completas. En este último enunciado se puede tomar un umbral de la forma $1-\epsilon$ con cualquier $\epsilon$ fijo en $(0,1)$, o dejar que $\epsilon$ decrezca suficientemente despacio.

## Prueba

Para $e\ne f$ definir D como el conjunto de $(x,h)\in I\times H$ con
$$
 F_e(x,h+2w_e(x))=F_f(x,h+2w_f(x))=1.
$$
Si D tiene densidad al menos $\delta>0$ en $X\times H$, entonces una fracción positiva de los $(x,h,t)\in X\times H\times X$ satisface simultáneamente
$$
 (x,h+w_e(t)),\quad(x,h+w_f(t)),\quad
 (x+t,h-w_e(t)),\quad(x+t,h-w_f(t))\ \in D.                  \tag{1}
$$
La constante depende sólo de $\delta$. En efecto, usar el [teorema de Hales–Jewett para conjuntos densos, teorema 1.4 de D. H. J. Polymath](https://arxiv.org/pdf/0910.3926#page=2) con alfabeto de cuatro letras y densidad $\delta/2$. Sea N una longitud suficiente. Denotar por $P_1,\ldots,P_4$ los cuatro homomorfismos de $X$ a $X\times H$ dados por los términos de (1) menos $(x,h)$. Tomar $d_1,\ldots,d_N$ uniformes en X y b uniforme en $X\times H$, todos independientes. Asignar a la palabra s la posición
$$
 b+\sum_{j=1}^N P_{s_j}(d_j).
$$
Cada posición es uniforme, así que con probabilidad al menos $\delta/2$ la proporción de palabras que acaban en D es al menos $\delta/2$. En ese caso las cuatro palabras de alguna recta combinatoria acaban en D. Hay a lo sumo $5^N$ rectas, luego una recta fija funciona con probabilidad al menos $\delta/(2\cdot5^N)$. Para esa recta, t es la suma de los $d_j$ en las posiciones variables, conjunto no vacío, y $(x,h)$ es b más la contribución de las posiciones fijas. Son independientes y uniformes. Esto prueba (1), incluso en característica acotada y si los homomorfismos no son inyectivos.

Salvo una fracción $1/|X|$, se tiene $t\ne0$. En (1) están activos en la columna $h+w_e(2x+t)$ los dos grupos $x,x+t$ por la primera y la tercera posición. Lo mismo ocurre en f por las otras dos. Así $\mu(x,x+t,h)\ge2$ en una proporción positiva de triples, contradicción. Cada D tiene por tanto densidad $o(1)$, también respecto a $I\times H$. Al sumar el número de activaciones diagonales sobre $(x,h)$, cada par de activaciones simultáneas cuesta un D. Esto da la primera conclusión por $r\le1+\binom r2$ y porque trasladar h por $2w_e(x)$ conserva su ley.

Si casi todos los triples tienen un encuentro, su media es $1+o(1)$ puesto que $k$ está acotado. Incluir la diagonal $x=y$ en la fórmula de la media sólo cuesta $O(k/|I|)$. Para cada e el cambio $z=h+w_e(x+y)$ permite entonces promediar x e y independientemente a z fijo. Así se obtiene el segundo momento y con él la proposición.

## Aplicación a las celdas llenas

En las fórmulas de [pendientes](pendientes.md), tomar $X=I=\mathbb F_p$ y $H=\mathbb F_p^2$. Fijar la celda i. La diferencia de coordenadas físicas dividida por $x-y$ para dos grupos distintos x e y tiene la forma
$$
 h=M_e(a+i,-2\beta_e u)+M_e(0,\beta_e(x+y)).
$$
Incluso con matrices invertibles $M_e$ elegidas por plantilla y celda, $z=M_e(a+i,-2\beta_e u)$ parametriza biyectivamente las columnas de cada plantilla si $\beta_e\ne0$. Usar $w_e(t)=-M_e(0,\beta_e t)$. Cada columna que encuentra a ambos grupos aporta exactamente un bloque indexado para cada pareja de puntos con esa diferencia prescrita, por las dos traslaciones libres. Se permiten reetiquetados biyectivos arbitrarios de columnas, incluido $a=j+u$.

Para [la esfera](esfera.md) las 22 plantillas satisfacen $p_e(z)\ge0.05$ para p grande por los márgenes de esa nota. Su suma media supera uno por una constante. Otra prueba usa $d/p\to4.68$. Luego hay $\gg p^4$ triples con al menos dos encuentros, de modo que hay $\gg p^6$ parejas dobles o de mayor multiplicidad por celda llena. También en las dos plantillas de la versión original o de [tolerancia](tolerancia.md) a parámetro fijo se tiene $d/p$ separado de uno por arriba. La exactitud de la carga interna de cada celda da, en todos estos casos, $\gg p^6$ parejas ausentes. El argumento cuenta parejas ordenadas, con un factor dos al pasar a no ordenadas.

Con matrices elegidas por celda no se presupone inyectividad global. Aquí las multiplicidades y el coste de modificación cuentan cada bloque por su índice, aun si dos índices distintos producen el mismo subconjunto. Si se suprimen copias idénticas, las ausencias persisten.

Aunque se permitiera corregir los bloques indexados uno por uno fuera de las plantillas, habría que tocar $\gg n$ de los existentes. Cada bloque principal contiene como máximo p puntos por celda, luego toca a lo sumo $p^2$ parejas en ella. Los bloques de grupo no cubren tales parejas. Para eliminar los excesos en una sola celda llena se necesitan así $\gg p^4\asymp n$ cambios. Este coste afecta a las construcciones con parámetros fijos, sin uniformidad al hacer decrecer la tolerancia.
