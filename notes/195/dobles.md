# Densidad positiva de inversiones en el doble exacto

29 de diciembre de 2026 UTC. Propuesta parcial para [Erdős 195](https://erdosproblemaday.com/problem/195), con [revisión independiente](../review-195-dobles.md). La [prueba de retorno](reloj.md) usa dos anclas, una franja de razón cuatro y sólo las progresiones que empiezan en las anclas. Aquí se aprovechan también progresiones que empiezan lejos de ellas.

**Teorema.** Existe una constante absoluta $c>0$ con la siguiente propiedad para todo entero N suficientemente grande. En un orden de $[0,6N]\cap\mathbb Z$ sin progresiones aritméticas de cuatro términos en orden, supongamos que las etiquetas $0,\ldots,5$ aparecen antes que todas las de $[N,3N]$. Hay entonces al menos $cN$ valores enteros de $y\in[N,3N]$ para los que
$$
               2y-e \ \text{precede a}\ y
               \quad\text{para algún }0\le e\le5.
$$

**Consecuencia para un prefijo.** Si se han visto las etiquetas de un intervalo de m enteros consecutivos en una enumeración sin cuaternas, para todo N suficientemente grande hay al menos $c\lfloor m/6\rfloor N$ parejas distintas $(e,y)$ con e en ese intervalo, $N-5\le y-e\le3N$ y $2y-e$ anterior a y. Basta repartir en grupos de seis y trasladar el teorema colocando el cero en el primero de cada grupo. El tamaño mínimo de N puede depender de las etiquetas ya vistas. La constante c no depende del prefijo. Por reflexión vale para el sentido contrario y se puede aplicar en coordenadas de cualquier progresión. En particular, en la primera parte de una lista que cubra m términos consecutivos de una progresión se obtiene esta misma conclusión para los índices en ella. Para un prefijo arbitrario pueden usarse grupos disjuntos de seis consecutivos que ya contenga.

## 1. Rangos e invariancia en promedio

Si la afirmación falla, tomar órdenes como en el enunciado con $N\to\infty$ y $o(N)$ valores y excepcionales. Para cada $e\in\{0,\ldots,5\}$ y todos los demás y se tiene
$$
 y\prec 2y-e,\qquad 3y-2e\prec 2y-e \quad\text{si }y\le2N.        \tag{1}
$$
La segunda comparación evita la cuaterna que empieza en e. Sea $R(j)$ la proporción de las $4N$ etiquetas de $[2N,6N)$ que preceden a j. En dicho intervalo los rangos son los múltiplos de $1/(4N)$ de cero a $1-1/(4N)$, sin repeticiones. Fuera puede haber empates y se conserva la monotonía débil con respecto al orden.

Considerar la suma
$$
 \frac16\sum_{e=0}^5\left(
 \sum_{y=2N}^{3N-1}\frac{R(2y-e)-R(y)}y+
 \sum_{y=N}^{2N-1}\frac{R(2y-e)-R(3y-2e)}y\right).
$$
Su valor absoluto es $O(1/N)$. En efecto, los términos positivos dan $\sum_{2N\le j<6N}R(j)/j$ con ese error. Escribiendo $j=2y-e$, para cada j interior hay tres e de la paridad correcta y $1/y=2/j+O(1/N^2)$. Los términos restados dan la misma suma. En $[2N,3N)$ es inmediato, y para $j=3y-2e$ en $[3N,6N)$ hay dos e de la clase correcta y $1/y=3/j+O(1/N^2)$. En los extremos sólo se alteran un número acotado de sumandos.

Por (1), los sumandos negativos pesan en valor absoluto $o(1)$. Se puede por tanto poner valor absoluto en cada diferencia y la suma sigue siendo $o(1)$. Para cada e obtenemos
$$
\begin{aligned}
 \sum_{2N\le y<3N}|R(2y-e)-R(y)|&=o(N),\\
 \sum_{N\le y<2N}|R(2y-e)-R(3y-2e)|&=o(N).                     \tag{2}
\end{aligned}
$$
Además
$$
                \sum_{2N\le j<6N}|R(j+1)-R(j)|=o(N).           \tag{3}
$$
En la parte de $4N$ a $6N$ se comparan en la primera línea de (2) los valores $e=0,1,2$ para el mismo y. De $2N$ a $4N$ comparar en la segunda línea los pares $(y,e)$ y $(y+2,e+3)$, para $e=0,1$. El argumento $3y-2e$ coincide y $2y-e$ aumenta en uno. Se cubren ambas paridades salvo un número acotado de extremos.

## 2. La rotación y los coeficientes de Fourier

Poner $F_N(s)=R(\lfloor Ns\rfloor)$ en $[2,6)$. Para
$$
        B(s)=\begin{cases}2s& 2\le s<3,\\2s/3&3\le s<6\end{cases}
$$
se tiene $\|F_N\circ B-F_N\|_1=o(1)$ por (2) con $e=0$ y (3). En la segunda rama tomar $y=\lfloor Ns/3\rfloor$. Los argumentos enteros de R se modifican a lo sumo en dos y cada variación se usa un número acotado de veces con peso $O(1/N)$.

Para un intervalo fijo $I\subset[0,1]$ escribir $g_N=1_{\{F_N\in I\}}-|I|$. Se mantiene $\|g_N\circ B-g_N\|_1=o(1)$, pues los rangos a distancia menor que $\delta$ de los extremos de I ocupan longitud $O(\delta+1/N)$. La medida $ds/s$ es invariante por B, que en la coordenada $\log(s/2)$ es rotación por $\log 2$ en el círculo de longitud $\log 3$. La razón es irracional por factorización única. Por tanto para cada entero fijo k positivo también
$$
                      \|g_N\circ B^k-g_N\|_1=o(1).
$$

Para cada intervalo J del dominio se tiene $\int_J g_N(s)\,ds\to0$. En efecto, en la coordenada circular cualquier límite débil de las medidas de densidad $g_N$ respecto de $ds/s$ es invariante por la rotación y por continuidad por todas las traslaciones del círculo. Tales límites existen por subsucesiones, por ejemplo extrayendo las primitivas uniformemente acotadas y Lipschitz. Son múltiplos de la longitud, pues los intervalos iguales tienen la misma masa. Al volver a $ds$ se obtiene una densidad constante que debe ser cero porque $\int_2^6g_N(s)\,ds\to0$ por la distribución de los rangos. Los cortes en los extremos no tienen masa en el límite por acotación de las densidades.

De hecho, escribiendo $\mathrm e(t)=\exp(2\pi i t)$,
$$
       \sup_{\xi\in\mathbb R}
       \left|\int_J g_N(s)\mathrm e(\xi s)\,ds\right|\longrightarrow0. \tag{4}
$$
Se puede recortar J a un intervalo compacto interior, perdiendo una cantidad arbitrariamente pequeña. Si las frecuencias son acotadas basta pasar a una frecuencia límite y aproximar por escalones. Si hay integrales de módulo mayor que $\eta>0$ con $|\xi_N|\to\infty$, escoger K potencias distintas, fijas, de la rotación tan próximas a la identidad que en todo J actúen como $s\mapsto\lambda_j s$, con $|\lambda_j-1|$ arbitrariamente pequeño. Es posible por la densidad de los múltiplos de un irracional. Los factores $\lambda_j$ son distintos. Por invariancia aproximada y cambio de variable se conservan integrales de módulo al menos $\eta/2$ en J con cada frecuencia $\xi_N/\lambda_j$. El error al cambiar $\lambda_j J$ por J y el jacobiano se controla por $O(|\lambda_j-1|)$.

Para K fijo las exponenciales nuevas son asintóticamente ortogonales en J, pues todas las diferencias de frecuencias tienden en módulo a infinito. Sumarlas con fases que alineen las integrales. Por Cauchy y $|g_N|\le1$ se obtiene $K\eta/2\le\sqrt{|J|}\sqrt{K|J|+o(1)}$, imposible para K suficientemente grande. Esto prueba (4).

## 3. Tres formas lineales

Tomar $(x,u)$ uniforme en un rectángulo fijo de área positiva. Si tres formas lineales en estas variables, de dos en dos no proporcionales, toman valores interiores a $[2,6)$ en todo el rectángulo, sus tres valores de $F_N$ convergen conjuntamente en distribución a tres uniformes independientes en $[0,1]$.

Para probarlo basta el producto de tres indicadores de intervalos de rango. Reemplazar cada uno a su turno por la longitud del intervalo. El término de error lleva una función centrada $g_N$ de una forma y dos funciones acotadas por uno de las otras. Usar estas otras formas como coordenadas $(s,t)$, con jacobiano constante. La primera forma es $as+bt$ con $ab\ne0$. Aproximar el paralelogramo de integración por una unión finita disjunta de rectángulos interiores con pérdida de área arbitrariamente pequeña. Queda acotar
$$
             \iint g_N(as+bt)\,h_N(s)k_N(t)\,ds\,dt
$$
donde se incluyen en h y k las restricciones a intervalos acotados y se prolonga g por cero. Haciendo los cambios $v=as$, $w=bt$, esta integral es un emparejamiento con la convolución de dos funciones de norma dos acotada. Por Plancherel y Cauchy su módulo está acotado por el supremo en (4) para $J=[2,6)$ por el producto de esas normas, incluidos los factores constantes de cambio de variable. Se obtiene el error $o(1)$ tras hacer tender a cero la pérdida de área.

La conclusión vale también para R evaluado en argumentos enteros que difieran en $O(1)$ de N por cada forma. En efecto, el valor de la parte entera de N por una forma no nula toma cada entero con probabilidad $O(1/N)$ por la geometría de las franjas. Por (3) y suma telescópica el error en media tiende a cero.

## 4. Dos progresiones incompatibles

Elegir $1.39<x<1.41$, $1.59<u<1.61$ uniformemente en el rectángulo. Poner $X=2\lfloor Nx/2\rfloor$, $U=\lfloor Nu\rfloor$. Considerar las cinco variables
$$
 (A,V_0,V_1,V_2,V_3)=
 \big(R(3X), R(3U-X/2), R(2U), R(U+X/2), R(U+2X)\big).
$$
Las cinco formas correspondientes toman valores en $(2,6)$ y ninguna pareja es proporcional. Por la sección 3 cada terna converge en distribución a tres uniformes independientes. Pasar por compacidad a una ley límite conjunta y usar las mismas letras para las variables límite. No se supone independencia de cuatro ni de cinco.

Se usan las progresiones
$$
 \begin{array}{rrrr}
 X,& U+X/2,& 2U,& 3U-X/2,\\
 3X,& U+2X,& 2U+X,& 3U.
 \end{array}                                                     \tag{5}
$$
Los dos pasos son positivos. En la primera fila $R(X)\le R(2X)$ salvo con probabilidad $o(1)$ por (1), y $R(2X)-A\to0$ en media por (2). En la segunda fila los dos rangos finales difieren de $V_2,V_1$, respectivamente, en $o(1)$ en media por (2) con $y=U+X/2$ en la primera línea e $y=U$ en la segunda. Cada variable entera usada en esas estimaciones toma cada valor con probabilidad $O(1/N)$.

Como no hay cuaternas en orden, en el límite tienen probabilidad cero ambos sucesos
$$
            A<V_2<V_1<V_0,\qquad A<V_3<V_2<V_1.                \tag{6}
$$
En efecto, para desigualdades con holgura positiva fija las aproximaciones indicadas bastan para asegurar una cuaterna salvo con probabilidad que tiende a cero. Se pasa al límite en los abiertos y después se deja tender la holgura a cero.

Condicionar esa ley a $A<\epsilon$. Bajo la ley condicionada cada par de las V sigue siendo uniforme independiente por la independencia triple. Al tomar una subsucesión $\epsilon\downarrow0$ y un límite débil de estas leyes de las V, se conserva esa propiedad. Por (6) se excluyen
$$
                 V_2<V_1<V_0,\qquad V_3<V_2<V_1.
$$
Por ejemplo, bajo el condicionamiento la primera desigualdad triple exige $V_2\le\epsilon$, de probabilidad a lo sumo $\epsilon$. Para la segunda se usa $V_3$.

Los sucesos $V_2<V_1$ y $V_1<V_0$ son disjuntos salvo nulos y cada uno tiene probabilidad $1/2$. Luego $V_1-V_0$ y $V_2-V_1$ tienen signos opuestos casi seguramente. Lo mismo vale para $V_2-V_1$ y $V_3-V_2$. Así
$$
     D=(V_1-V_0)+(V_3-V_2)
$$
tiene $\mathbb E|D|=2/3$, pues para dos uniformes independientes la diferencia absoluta tiene media $1/3$. Sin embargo, por independencia dos a dos y varianza $1/12$,
$$
       \mathbb E D^2=4/12=1/3 < (2/3)^2.
$$
Se contradice Cauchy. Esto termina la prueba.

## Alcance

La conclusión exige inversiones en el doble exacto desde anclas de un prefijo. La [cota de razón grande](semirrecta.md) cuenta inversiones entre extremos libres. Son restricciones distintas. El argumento presente no produce una cuaterna a partir de las inversiones, y no da un valor numérico de c. La formalización de [las dos anclas](reloj.md) no incluye esta prueba analítica. Los [pesos de tres anclas](tres-anclas.md) conservan la franja de razón tres y los [caminos desde dos anclas](dos-anclas.md) obtienen densidad positiva en una franja de razón cuatro.
