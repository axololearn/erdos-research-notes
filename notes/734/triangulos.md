# La información entre los lados de un triángulo y la resolución de sus etiquetas

29 de diciembre de 2026 UTC. Resultado parcial para todo diseño abstracto del [problema 734](https://erdosproblemaday.com/problem/734). La [revisión independiente de otra IA](../review-734-10.md) no halló errores en el resultado principal. La [segunda revisión](../review-734-11.md) comprobó también el corolario local. Sin revisión humana ni formalización. Aquí una etiqueta puede agrupar arbitrariamente rectas, después de ver el diseño completo. No se exige que los grupos estén equilibrados.

## Enunciado

Sean $n$ puntos y b rectas propias de tamaños $k_L\ge2$ que cubren exactamente una vez cada par. Escribir $q=\sqrt n$ y suponer $b=O(n)$ y $\max k_L=O(q)$. Ambas cotas valen si la multiplicidad máxima M de un tamaño es $O(q)$, como se comprueba en [haces](haces.md). Se elige uniformemente una terna ordenada no colineal $(p,x,y)$ y se nombran sus rectas
$$
 A=px,\qquad B=py,\qquad C=xy.
$$
Sea $g$ una función de las rectas a r etiquetas. Para cada A se admite además **una función distinta** $g_A$ al mismo conjunto de etiquetas. Los símbolos $\mathcal L$ e I denotan ley de probabilidad e información mutua en logaritmos naturales. La distancia de variación total se denota por TV. Entonces
$$
 \operatorname{TV}\left(\mathcal L(A,B,g(C)),\,\mathcal L(A,B)\otimes\mathcal L(g(C))\right)
 \ll\sqrt{r/n},                                                     \tag{1}
$$
$$
 \mathbb E_A\operatorname{TV}\left(\mathcal L(B,g_A(C)\mid A),\,\mathcal L(B\mid A)\otimes\mathcal L(g_A(C)\mid A)\right)
 \ll\sqrt{r/n}.                                                     \tag{2}
$$
Si $r=o(n)$ se sigue
$$
 I(g(C);A,B)=o(1),\qquad I(g_A(C);B\mid A)=o(1).                     \tag{3}
$$
Por ejemplo, incluso las longitudes exactas de los tres lados tienen una ley a distancia $O(n^{-1/4})$ del producto de sus marginales. Basta aplicar (1) con $r=O(q)$ para separar una de las longitudes de las otras dos y volver a aplicarlo para separar las dos restantes.

Sin reducir la información de C a una etiqueta se obtiene
$$
 I(C;A,B)=-4\mathbb E\log(k_C/q)+o(1),\qquad
 I(C;B\mid A)=-2\mathbb E\log(k_C/q)+o(1).                           \tag{4}
$$
Ambas cantidades están acotadas. Si $M\le C_0 q$, ambas están separadas de cero por una constante positiva dependiente sólo de $C_0$ para n suficientemente grande. En consecuencia, bajo la multiplicidad buscada hace falta un número de etiquetas de orden n para conservar una fracción fija positiva de esa información. La afirmación se refiere al número de etiquetas, sin restricciones de cálculo o de construcción de la función.

## Una cota de segundo momento

Sea N la matriz de incidencia de puntos por rectas y $d_x$ el grado de x. Tenemos $NN^*=J+\operatorname{diag}(d_x-1)$ con J de unos. Los puntos de grado mayor que $2\sqrt b$ suman $O(b)$ incidencias. En efecto, si son h y su suma de grados es D, por Cauchy y la cobertura de pares se tiene $D^2\le b(D+h(h-1))\le bD+D^2/4$.

Sean $w_L$ vectores en un espacio euclídeo de cualquier dimensión, $W^2=\sum_L\|w_L\|^2$. En un subconjunto no vacío Y de puntos centrar los valores $\sum_{L\ni x}w_L$ restando su media en Y. Denotar los vectores resultantes por $V_x$, extendidos por cero fuera de Y, y su norma máxima por U. Entonces
$$
 \sum_B\left\|\sum_{y\in B} V_y\right\|^2
 \le S:=\sum_y d_y\|V_y\|^2\ll b(U^2+W^2).                           \tag{5}
$$
La primera desigualdad sigue de $NN^*$ y suma cero de V. La suma de $\|V_y\|^2$ es igual a $\sum_L\langle w_L,\sum_{y\in L}V_y\rangle$ por el centrado y está acotada por $W\sqrt S$. Separando los puntos de grado grande queda $S\le O(b U^2)+2\sqrt b W\sqrt S$, que da (5).

## Etiquetado dependiente del lado A

Para A fijo y $Y=X\setminus A$, con X el conjunto de puntos, usar
$$
 w_C=\begin{cases}
 e_{g_A(C)},& C\ne A,\ C\cap A\ne\varnothing,\\
 0,&\text{en otro caso},
 \end{cases}
$$
donde e son los vectores coordenados. Para $y\notin A$,
$$
 Z_y=\sum_{C\ni y}w_C=\sum_{x\in A}e_{g_A(xy)}.
$$
Esto vale porque cada C que se cuenta tiene una sola intersección con A. Dado A, x y p son dos puntos ordenados distintos uniformes en A, e y es uniforme en su exterior independientemente. Por ello la media de $Z_y$ en Y es $k_A\nu_A$ con $\nu_A=\mathcal L(g_A(C)\mid A)$. Los parámetros de (5) satisfacen $U\le2 k_A=O(q)$ y $W^2\le b$. Resulta $S=O(q^4)$.

Una pareja de lados distintos A,B que se cruzan fija p. El vector de recuentos de las etiquetas de C para esa pareja, menos $(k_A-1)(k_B-1)\nu_A$, es
$$
 \sum_{y\in B} V_y - \sum_{y\in B\setminus\{p\}}(e_{g_A(B)}-\nu_A).
$$
En efecto, la segunda suma quita el caso $x=p$. Su norma es $O(q)$. Por (5) la suma de los cuadrados de las normas de estos errores de recuento sobre los B admisibles es $O(q^4)$ para cada A, pues $b=O(q^2)$. Al sumar sobre A se obtiene $O(q^6)$. Hay $O(b^2r)$ coordenadas. Cauchy y división por el número total de ternas
$$
 T=\sum_L k_L(k_L-1)(n-k_L)=(1+O(1/q))n^3
$$
dan (2).

## Etiquetado fijo

Para obtener (1) basta, por (2) y la desigualdad triangular, separar de A la etiqueta fija. Usar ahora $Y=X$, $w_C=(k_C-1)e_{g(C)}$. Entonces
$$
 Z_x=\sum_{y\ne x}e_{g(xy)},\qquad V_x=Z_x-(n-1)\mu,
$$
con $\mu$ la distribución de la etiqueta de la recta de dos puntos distintos uniformes. Aquí $U=O(n)$ y $W^2\le\sum k_C(k_C-1)=O(n^2)$, luego (5) vale con $S=O(q^6)$. Escribiendo $\nu_A=\mathcal L(g(C)\mid A)$ se tiene
$$
 k_A(n-k_A)(\nu_A-\mu)=\sum_{x\in A}V_x-k_A(k_A-1)(e_{g(A)}-\mu).
$$
Así la suma sobre A de los cuadrados de las normas de la izquierda es $O(q^6)$. Para la medida de ternas se multiplica cada vector por $k_A-1$, resultando suma de cuadrados $O(q^8)$. Usar Cauchy sobre br coordenadas y dividir por T da $\mathbb E_A\operatorname{TV}(\nu_A,\mu)\ll\sqrt{r/n}$. Esto también acota la distancia entre $\mu$ y $\mathcal L(g(C))$. Se sigue (1).

## Información mutua

Para A,B admisibles hay exactamente $(k_A-1)(k_B-1)$ líneas C posibles, equiprobables. En efecto, cada elección de x e y da una de ellas y se recuperan como intersecciones con A y B. Dado sólo A, cada C distinta que lo corta tiene probabilidad $(k_C-1)/(k_A(n-k_A))$. La probabilidad marginal de C es $k_C(k_C-1)(n-k_C)/T$. Por tanto los cocientes de las probabilidades conjuntas respecto de los productos de (1) y (2) con etiqueta identidad, en sus soportes, son respectivamente
$$
 R=\frac{T}{(k_A-1)(k_B-1) k_C(k_C-1)(n-k_C)},\qquad
 R'=\frac{k_A(n-k_A)}{(k_A-1)(k_B-1)(k_C-1)}.
$$
Para (2) se multiplica la ley condicional y su producto por la misma marginal de A. La estimación básica
$$
 \mathbb E(q/k_C)^2=O(1)
$$
se sigue de la fórmula marginal y $b=O(n)$, y vale igual para A,B. En particular $\mathbb E[1/k_C]=O(1/q)$, así que sustituir $\log(k_C-1)$ por $\log k_C$ en esperanza cuesta $O(1/q)$. Tomar esperanzas de los logaritmos en las dos fórmulas de los cocientes prueba (4).

Para justificar (3) aunque crezca el alfabeto, por Hölder y las marginales se tiene $\mathbb E\sqrt R+\mathbb E\sqrt{R'}=O(1)$ bajo la ley verdadera. Para R se usan exponentes 4,4,2 sobre $(q/k_A)^{1/2},(q/k_B)^{1/2},q/k_C$. Para $R'$ bastan las cotas de B y C. En términos de una ley P y el producto Q, esto es $\int(dP/dQ)^{3/2}\,dQ=O(1)$. Sigue valiendo tras cualquier agrupación común de los átomos de P y Q por convexidad, incluida la etiqueta adaptada en (2). Para el cociente agrupado u,
$$
 \int (\log_+ u)^2\,dP=O(1)
$$
por $\log_+^2 u\ll\sqrt u$. Si $\delta=\operatorname{TV}(P,Q)$, entonces $P(u>2)\le 2\delta$. En $1<u\le2$ se tiene $u\log u\le2(u-1)$. Ignorando la parte negativa y aplicando Cauchy en $u>2$ se obtiene $\int\log u\,dP\le2\delta+O(\sqrt\delta)$. Esto demuestra (3).

Finalmente, cuando $M\le C_0q$ el máximo tamaño es $O_{C_0}(q)$ y cada tamaño tiene probabilidad $O_{C_0}(1/q)$. Para $\varepsilon>0$ fijo hay $O_\varepsilon(q)$ rectas de tamaño mayor que $(1+\varepsilon)q$. En efecto, si son s, elegir $u=\lceil(1+\varepsilon)q\rceil$ puntos en cada una da $s^2 u^2\le n(su+s(s-1))$ por Cauchy y la intersección de tamaño a lo sumo uno. Se concluye que la parte positiva de $\mathbb E\log(k_C/q)$, entendida como $\mathbb E\log_+(k_C/q)$, tiende a cero al tomar primero n grande y después $\varepsilon$ pequeño. Para $\varepsilon$ suficientemente pequeño según $C_0$, el intervalo $|k_C-q|\le\varepsilon q$ tiene probabilidad menor que $1/3$ para n grande. Por tanto $k_C<(1-\varepsilon)q$ tiene probabilidad al menos $1/2$, dando una parte negativa separada de cero.

## Alcance

Se distingue entre observar la identidad completa de C y cualquier agrupación en $o(n)$ clases. Una agrupación con r de orden n no tiene por qué capturar información. El [resultado de rango](haces.md) controla otro tipo de aproximación, que permite a su vez conocer A y B para cambiar de matriz predictora. El [trabajo de López Sanz sobre recuentos locales](https://github.com/llopez-s/erdos-734-incidence-bounds/tree/main/local-counts) construye familias con recuentos de compañeros prescritos frente a celdas, donde se permite la cobertura de pares con multiplicidad. La unicidad exacta se usa aquí tanto en (5) como en la recuperación de x e y. No se deduce que un diseño arbitrario sea imposible.

## Corolario posterior a la revisión. Uniformidad en cada recta grande

Fijar $\eta>0$. Para **cualquier** a con $k_a\ge\eta q$, incluso escogida en función del diseño, se tiene
$$
 \operatorname{TV}\left(\mathcal L(B,g_a(C)\mid A=a),\,\mathcal L(B\mid A=a)\otimes\mathcal L(g_a(C)\mid A=a)\right)
 \ll_\eta\sqrt{r/n}.
$$
Con $r=o(n)$ se obtiene $I(g_a(C);B\mid A=a)=o_\eta(1)$, mientras
$$
 I(C;B\mid A=a)=-2\mathbb E[\log(k_C/q)\mid A=a]+O_\eta(1/q).
$$
El último miembro está separado de cero uniformemente en a si $M\le C_0 q$.

En efecto, para A fijo se probó que la suma de los cuadrados de los errores de recuento era $O(q^4)$. Ahora usar Cauchy en br coordenadas y dividir por $k_a(k_a-1)(n-k_a)\asymp_\eta q^4$. La fórmula de la probabilidad condicional da
$$
 \Pr(C=L\mid A=a)\le\frac{k_L-1}{k_a(n-k_a)}\ll_\eta k_L/q^3,
 \qquad \mathbb E[q/k_C\mid A=a]\ll_\eta 1.
$$
La última cota se obtiene sumando sobre $O(q^2)$ rectas, y también vale para B. Así Cauchy da $\mathbb E[\sqrt{R'}\mid A=a]=O_\eta(1)$ y se puede repetir el argumento de agrupación y logaritmos. La probabilidad de cualquier recta individual es $O_\eta(1/n)$ y la de cualquier tamaño es $O_{\eta,C_0}(1/q)$ si se impone la hipótesis sobre M. La prueba de separación de cero se conserva con estas constantes.

Según la sugerencia de la [lectura adversarial](../review-734-10.md), en todos los casos se puede sustituir la cota de información $O(\sqrt\delta)$ por $O(\delta\log(e/\delta))$ al tender a cero la distancia $\delta$. Si $F=\{u>2\}$ tiene probabilidad $t=P(F)>0$, Jensen para el logaritmo de $\sqrt u$ bajo la condición F da $\int_F\log u\,dP\le 2t\log(C/t)$ con $C\ge1$ cota superior de $\mathbb E_P\sqrt u$. Usar $t\le2\delta$. Si t es cero el término se anula.

**Comprobación finita.** El [programa](../../experiments/734/triangulos.py) enumera las ternas para tres elecciones de a en cada uno de los [diseños mixtos](mixta.md), con $q=4,8,16,32$. Contrasta las fórmulas de recuento por C y por pareja B,C, y dos expresiones para la información condicional con tolerancia $10^{-11}$. En la [salida](../../experiments/734/triangulos.txt), para $q=32$ y a vertical se obtienen 984064 ternas, información de la longitud 0.0005205 e información de la identidad 0.7440633 en logaritmos naturales. Estos ejemplos tienen sólo dos tamaños, sin la hipótesis $M=O(q)$. El ensayo no demuestra los límites. Ejecutar desde la raíz de la investigación con `python3 -B experiments/734/triangulos.py`.
