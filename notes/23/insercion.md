# Variar el soporte y los pesos a la vez

29 de diciembre de 2026 UTC. Para los antecedentes de primera variación en una plantilla fija y máximos de grafones véase [frontera](frontera.md). Usamos masas de vértices no negativas de suma uno. Sea $Q_C$ el coste de aristas sin cortar en un corte C, cada arista una vez, $\beta=\min_C Q_C$ y B el supremo de $\beta$ sobre todos los grafos finitos sin triángulos y todos los pesos.

## 1. Una sola ley para todas las inserciones

En una plantilla G con pesos w, fijar las funciones
$$
 a_i(C)=\sum_{ij\in E,\ C_i=C_j}w_j,\qquad
 h_I(C)=\min\{w(I\cap C_+),w(I\cap C_-)\}.
$$
La segunda es la carga mínima de un vértice nuevo con vecindad I. Para que sea legal, I debe ser independiente. Incluir el vacío es inocuo.

Para cada $t>0$ hay una ley de cortes C de la plantilla tal que
$$
 \mathbb E Q_C+t\max\big\{\max_i\mathbb E a_i(C),\max_I\mathbb E h_I(C)\big\}
 \le (1+t)^2 B.                                                  \tag{1}
$$
Los índices i incluyen vértices de peso cero. Se permite sustituir B por cualquier cota para el máximo sobre las ampliaciones que siguen.

En efecto, enfrentar los cortes con las columnas de ambos tipos mediante el juego de pagos $Q_C+t a_i(C)$ y $Q_C+t h_I(C)$. Una mezcla de columnas con coeficientes $u_i,v_I$ añade $t u_i$ al peso de i y crea un vértice de masa $t v_I$ para cada I, adyacente precisamente a I y sin aristas nuevas entre los vértices creados. No hay triángulos. Cualquier corte ampliado que induzca C paga al menos
$$
 Q_C+t\sum_i u_i a_i(C)+t\sum_I v_I h_I(C).
$$
Se han descartado productos no negativos de cantidades añadidas. En algún corte el coste ampliado es a lo sumo $(1+t)^2 B$ por normalización. Por el teorema minimax finito se obtiene (1).

Poner $\delta=B-\beta$. La media de $a_i$ con pesos w es $2Q_C$. De (1) se deducen simultáneamente
$$
 \mathbb E Q_C\le B+\frac{Bt^2}{1+2t},\qquad
 \max_i\mathbb E a_i,\ \max_I\mathbb E h_I\le 2B+Bt+\delta/t.      \tag{2}
$$
También $\sum_i w_i|\mathbb E a_i-2B|\le 2(Bt+\delta/t)+2\delta$, restando el exceso positivo dos veces de la diferencia firmada. Si $\beta=B$, tomar un límite de leyes cuando t tiende a cero. Así hay una mezcla de cortes óptimos en que todos los vértices de peso positivo tienen carga media $2B$ y **cada** independiente tiene carga minoritaria media a lo sumo $2B$. En cada vecindad de un vértice positivo hay igualdad, pues cambiar de lado sólo ese vértice no mejora un óptimo.

El caso $\beta=B$ finito no es una hipótesis que se pueda imponer sin prueba en la búsqueda de un contraejemplo. En cualquier sucesión que se acerque al supremo se puede usar (2) con $t\to0$ y $\delta/t\to0$. La ley puede cargar cortes no óptimos y es esencial permitirlo. Otra formulación exacta es la del apartado siguiente.

## 2. Máximo sobre grafones

Sea W un grafón sin triángulos sobre $[0,1]$ que maximice el coste mínimo. Usamos aquí los resultados estándar de compacidad en distancia de corte y densidad de los grafos muestreados. Las integrales que definen el coste de un corte son continuas uniformemente en el corte para la norma de corte, las densidades de triángulos también son continuas y al muestrear de un grafón sin triángulos se obtienen grafos sin triángulos casi seguramente. Por tanto hay máximo y vale B. Se puede sustituir W por el indicador de su soporte positivo, que sigue sin triángulos y no disminuye el mínimo. Supondremos realizada la sustitución.

Usar funciones de signo fraccionarias f de la bola unidad de $L^\infty$ con la topología débil estrella. Es compacta metrizable. Las expresiones
$$
 Q_f=\tfrac14\iint W(x,y)(1+f(x)f(y)),\qquad
 a_f(x)=\tfrac12\int W(x,y)(1+f(x)f(y))\,dy
$$
dan un coste continuo y, al integrar $a_f$ contra cualquier densidad $g\in L^1$ fijada, un promedio continuo. Basta aproximar el núcleo integrable que multiplica a $f(x)f(y)$ en $L^1$ por sumas de rectángulos. Para verificar $Q_f\ge B$, aproximar W por un núcleo constante en los bloques de una partición finita en norma $L^1$. Dentro de cada clase se puede redondear f a signos conservando su integral, lo que conserva exactamente el coste para el núcleo aproximado. Hacer tender el error a cero.

Afirmamos que existe una ley sobre $f$ con $Q_f=B$ casi seguramente, con $\mathbb E\int g a_f=2B$ para cada densidad g no negativa de integral uno y con
$$
 \mathbb E h_I(f)\le 2B,\qquad
 h_I(f)=\frac{|I|-|\int_I f|}{2},                                  \tag{3}
$$
para cada independiente medible I. Tomar cualquier familia finita de las columnas $\int g a_f$ y $h_I$, incluyendo siempre $g=1$. La prueba de (1) funciona aumentando la densidad inicial uno por $t\sum_g u_g g$ y creando nuevas clases independientes de medidas $tv_I$. El coste puede aproximarse por cortes ordinarios y el espacio ampliado, tras normalizar, sigue siendo de medida sin átomos. El cálculo de cotas inferiores es el mismo porque toda clase insertada paga al menos su peso por $h_I$. Para aplicar minimax basta el casco convexo compacto de los vectores de pagos continuos en dimensión finita. Por compacidad de las leyes sobre la bola, las desigualdades simultáneas valen para toda la familia de columnas por la propiedad de intersección finita. Pasar al límite en t. El valor medio $2B$ para $g=1$ fuerza igualdad para toda densidad acotada al completarla hasta una constante. Truncando se obtiene la afirmación general.

En particular $\mathbb E h_{N(x)}(f)=2B$ para casi todo x. Para ver el punto aun con signos fraccionarios, la optimalidad implica $f(x)(Wf)(x)=-|(Wf)(x)|$ casi en todas partes por derivación en la dirección de $-\operatorname{sgn}(Wf)-f$. Entonces $a_f(x)=h_{N(x)}(f)$ casi en todas partes. Integrar en x y en la ley. La función de la derecha es conjuntamente medible por aproximación de W en secciones por funciones simples, o por medibilidad en x y continuidad en f. Vale (3) en casi todas las secciones pues son independientes. La igualdad media fuerza la igualdad puntual casi en todas partes.

## 3. Por qué hay que probar las inserciones

En la circulante de trece puntos con pasos $\pm1,\pm5$ y masas iguales, el punto uniforme es máximo local estricto con soporte fijo, pero una ampliación con masa arbitrariamente pequeña da un valor estrictamente mayor. La plantilla es maximal sin triángulos. Por tanto ni la maximalidad de las aristas ni todas las variaciones de pesos suficientemente pequeñas en los vértices antiguos implican la prueba de nuevas columnas.

Damos los datos en unidades de masa uno por vértice, sin normalizar. El [programa finito](../../experiments/23/insertar.py) comprueba la maximalidad por vecindades comunes y enumera los $2^{12}$ cortes salvo complemento. El mínimo es seis, con 26 cortes activos. La media de las cargas de cada vértice es $12/13$ por simetría. Las cargas de los trece traslados de un solo corte activo son linealmente independientes. En efecto, el polinomio cuyos trece coeficientes enteros son las cargas tiene suma doce. No se anula en uno ni en una raíz decimotercera primitiva, pues en el segundo caso sería múltiplo de $1+X+\cdots+X^{12}$ y tendría suma divisible por trece. Por diagonalización de la circulante se tiene el rango afirmado. Para cada dirección de suma cero y norma uno alguna derivada activa es estrictamente negativa, pues la media se anula y no pueden anularse todas. Por compacidad de la esfera hay margen uniforme, que domina al término cuadrático. Es el máximo local estricto.

Tomar los 26 conjuntos independientes de tamaño cuatro que no son vecindades, añadiendo un vértice para cada uno, con masa conjunta t repartida por igual y sin aristas nuevas entre ellos. En todo corte activo la suma de sus cargas minoritarias es 28, por el mismo programa. La media $14/13$ supera a $12/13$ para cualquier mezcla de cortes activos. Con $0<t\le1/2$ el nuevo coste mínimo normalizado es
$$
 \frac{6+14t/13}{(13+t)^2}>\frac6{169},
$$
pues un corte inactivo ya paga al menos siete sobre los antiguos y las elecciones de los nuevos son independientes. En $t=1/2$ da $340/9477$. Queda por debajo de $1/25$. Este ejemplo separa condiciones necesarias, sin demostrar una mejora de la cota general ni limitar por sí solo el soporte.
