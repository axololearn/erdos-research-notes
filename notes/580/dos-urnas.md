# Dos urnas y un mínimo interno en H

29 de diciembre de 2026. [Antecedentes](frontera.md). Aquí sólo se pide controlar un grado dentro de los k altos. Se usa el [resultado de empaquetamiento de Kaul y Reiniger](https://arxiv.org/abs/2111.12762), indicando explícitamente el tramo que ya da por sí solo.

## 1. Proposición y preparación

Sea $k\ge3$ entero y sea H un conjunto de k puntos con grado total al menos k para cada uno, dentro de un grafo arbitrario. Basta
\[
                    \delta(H)\ge .746k
\]
para incluir todo árbol T de k vértices. No se pide grado fuera de H. Los §§1–3 dan la prueba directa desde 50000 y el §4 cubre el resto por aritmética entera. Para esta afirmación particular del 580 ya se sabe, sin un umbral efectivo en el resultado general, la conclusión para todo k suficientemente grande.

Tomar $D=k-\delta(H)$. Sean $\ell$ las hojas de T, N el árbol de sus no hojas de orden $m=k-\ell$, y $s$ las hojas de N. Basta situar N en H, pues las hojas originales se pueden añadir por grado total. Si $m\le k-D+1$ se hace directamente. En otro caso $\ell\le D-2\le .254k-2$. Cada hoja de N tiene una hoja de T asociada y $s\le\ell$.

Al completar N a k lugares con aislados y aplicar Kaul y Reiniger al complemento del grafo en H, basta
\[
                      3(D-1)+s-2\le k.
\]
La excepción de una estrella de orden k no es posible con aislados. Supondremos que no vale esta desigualdad. Por tanto
\[
        .238k+5<s\le\ell\le .254k-2,\qquad
        .492k+4\le m-s <.524k.
\]

## 2. La elección inicial para $k\ge50000$

Fijamos una no hoja de N como raíz en una posición arbitraria de H. Se crece primero por todas las otras no hojas de N, en orden fijo desde la raíz, eligiendo cada imagen uniformemente entre los vecinos aún libres de la del padre. Hay lugar porque $m-s<.524k$. Después se añaden las hojas de N por lotes, uno por padre, también uniformemente sin reposición, parando en el primer lote que no quepa.

Sólo puede fallar un padre x con grado $h_x=|N_H(x)|<m-1$. Para un x así, escribir $Z=H\setminus N_H(x)$ y $z=|Z|$. Se cumple $z\ge\ell+2>.238k$. Llamaremos útiles para x a los puntos y de H que ven al menos $t=\lceil .09k\rceil$ posiciones de Z. En particular x no es útil.

El número b de puntos no útiles satisface
\[
 b(z-.09k)\le zD,\qquad b\le .409k.
\]
En efecto desde Z se pierden como mucho D incidencias por punto, contando el lugar propio, y cada y no útil pierde más de $z-.09k$. Se ha usado $.254\cdot.238/.148<.409$. Cualquier padre en H ve al menos $.746k-.409k=.337k$ puntos útiles.

En las primeras $m-s-1$ elecciones aleatorias, el número de lugares útiles ocupados, incluyendo la raíz, domina el de marcas en igual número de extracciones sin reposición de una urna con $g-1$ marcas y $b'=\lfloor .409k\rfloor$ sin marcar, donde $g=\lceil .337k\rceil$. Restamos una unidad para ignorar el punto inicial. En efecto quedan inicialmente al menos $g-1$ vecinos útiles y a lo sumo $b'$ no útiles, pero los padres no tienen por qué ver todos los no útiles aún libres. Tras i elecciones con j útiles, quedan al menos $g-1-j$ disponibles útiles y a lo sumo $b'-(i-j)$ no útiles. Al igualarse las cuentas se acoplan las elecciones con una misma uniforme, como en [urna §3](urna.md). El tamaño inicial de la urna es mayor que el número de extracciones.

La fracción de marcas es al menos .451. Por [Hoeffding para muestras sin reposición](https://www.cs.rpi.edu/academics/courses/spring06/random/hoefding.pdf), la probabilidad de obtener menos de $R=\lceil .20k\rceil$ puntos útiles entre las no hojas de N es a lo sumo
\[
       \exp(-2\cdot .492k\cdot .044^2)\le\exp(-.0018k),
\]
pues $R-1<.20k$ y $.20/.492<.407$.

## 3. La segunda urna

Cada no hoja de N ha de actuar como padre al menos una vez, bien en la construcción inicial o bien al final. Considerar sólo las elecciones aleatorias de hijos de padres útiles para x, desde el comienzo, incluidas las de la fase inicial. Al contar las posiciones en Z ocupadas se domina una urna con t marcas y $h_x$ sin marcar, un paso por elección considerada. Si ya hubo i de tales pasos y j puntos de Z ocupados, quedan en la fila útil al menos $t-j$ posiciones posibles de Z y a lo sumo $h_x-i+j$ exteriores a Z. El resto de pasos sólo puede aumentar el número de posiciones ocupadas en Z. Completar la urna hasta R si faltan pasos y detener la cuenta de la urna en R si sobran.

Supongamos que el primer fallo ocurre en x y que ya había al menos R padres útiles al terminar la fase inicial. Sean i los pasos considerados hasta el fallo y l el tamaño del lote que no cabe. Si $i<R$, hay al menos $R-i$ hijos todavía por colocar de padres útiles, distintos de los l de x. Por tanto las posiciones ocupadas son a lo sumo $m-l-(R-i)$. Si j de ellas son de Z y no cabe el lote,
\[
                j<m-h_x-(R-i).
\]
La urna completada tendrá menos de $m-h_x$ marcas. Si $i\ge R$, en las primeras R extracciones tampoco alcanzó esa cantidad porque el fallo implica $j<m-h_x$. La cuenta no condiciona las elecciones de la segunda urna al buen resultado de la primera. Se usa la implicación entre sucesos y una unión de cotas marginales, aunque la primera fase alimente a ambas cuentas.

Tenemos $m-h_x\le D-\ell<.016k$. La proporción de marcas es al menos $.09/(.09+.762)>.105$, y $.016k/R\le .08$. La probabilidad del suceso en la segunda urna es a lo sumo
\[
                   \exp(-2\cdot.20k\cdot.025^2)=\exp(-.00025k).
\]
Por unión en los k posibles x, la probabilidad de fallo es a lo sumo $2k\exp(-.00025k)<1$, pues la función decrece y para 50000 basta $\exp(12.5)>100000$. Esto prueba la proposición.

La prueba no resuelve el 580 para huéspedes donde los altos tienen grado interno mucho menor. El uso de dos urnas sirve para hacer innecesaria una hipótesis adicional sobre la dispersión de las filas en esta banda.

## 4. Eliminación del umbral

Para $3\le k<50000$ ampliar ahora D a la cota entera $\lfloor127k/500\rfloor$. Como en §1 sólo queda considerar
\[
                 k-3D+6\le s\le\ell\le D-2,
\]
en particular $4D\ge k+8$. La construcción determinista de la primera fase sigue siendo posible por las mismas desigualdades sobre $m-s$. Se toma $R=\lfloor207k/1000\rfloor$ y se mantienen $t=\lceil9k/100\rceil$ y la definición de utilidad.

Para todo x vigilado se tiene $z\ge\ell+2\ge z_0=k-3D+8$. Al ser entero el número de posiciones útiles en cada fila, todo y no útil pierde al menos $z-t+1$ posiciones en Z. Como $z/(z-t+1)$ es no creciente se puede usar
\[
                b_0=\left\lfloor\frac{z_0D}{z_0-t+1}\right\rfloor
\]
como cota del número de no útiles. En una urna con x marcas y y fichas sin marcar, escribir $P(x,y,n,j)$ para la probabilidad de sacar a lo sumo j marcas en n extracciones sin reposición. Las dos probabilidades de §§2–3 están acotadas respectivamente por
\[
 \begin{aligned}
   P_1&=P(k-D-1-b_0,b_0,k-2D+3,R-1),\\
   P_2&=P(t,k-z_0,R,4D-k-7).
 \end{aligned}
\]
Para la primera basta mirar las primeras $k-2D+3$ elecciones, pues $m-s-1\ge k-2D+3$. Si se vigilan más pasos que fichas en la primera urna, se detiene la comparación con ella al llegar a ese horizonte. La segunda tiene el mismo acoplamiento si se amplía el número de fichas sin marcar de $h_x$ a $k-z_0$. La desigualdad de fallo en §3 da $m-h_x-1\le D-\ell-1\le4D-k-7$. No hace falta que los dos sucesos sean independientes.

Se calcula una cota racional de P. Dividiendo la masa en $i-1$ por la de i en el soporte, para $i\le j$, se obtiene
\[
 \frac{i(y-n+i)}{(x-i+1)(n-i+1)}
    \le \frac{j(y-n+j)}{(x-j+1)(n-j+1)}=\rho.
\]
Se verifica en cada uso que j está en el soporte y $0\le\rho<1$. De aquí
\[
            P(x,y,n,j)\le
       \frac{\binom xj\binom y{n-j}}{\binom{x+y}n(1-\rho)}.
\]
Se ejecuta desde la raíz, sin desactivar aserciones,

~~~sh
python3 experiments/580/doble.py
~~~

El [programa](../../experiments/580/doble.py) ensaya todos los k del intervalo que sobreviven a $4D\ge k+8$. Mantiene seis enteros binomiales entre iteraciones mediante la razón de sus factoriales, verificando divisibilidad sin resto. Se usa aritmética entera de Python. La salida fue

~~~text
49407 (441978, 1500)
~~~

En los 49407 tamaños se verificó $k(P_1+P_2)<1/2$ con las cotas racionales. La segunda entrada da el máximo, tras multiplicar por un millón y tomar suelo, y un tamaño que lo alcanza. Esto cubre todo el intervalo. La prueba numérica es externa a Lean y no implica que .746 sea óptimo.

## 5. Umbral adicional para k grande

La [revisión](../review-580-dos-urnas.md) propone bajar el mínimo a $.745k$ para $k\ge250000$. Se repiten §§1–3 con $D\le.255k$, $s>.235k+5$, $m-s-1>.49k$ y $t=\lceil .096k\rceil$. Así $b\le.4312k$ por $.255\cdot.235/.139<.4312$. Se elige $R=\lceil .202k\rceil$ y se toman $\lceil.3138k\rceil-1$ marcas frente a $\lfloor.4312k\rfloor$ fichas sin marcar en la primera urna. La proporción inicial es al menos .421, que excede $.202/.49$ en más de .0087. En la segunda urna la diferencia mínima es $.096/.861-.020/.202>.0124$. Ambas colas se acotan por $\exp(-.00006k)$ y $2k\exp(-.00006k)<1$ desde el umbral indicado. Esta variante no se extiende aquí por programa al tramo anterior.

El [alcance formal](lean.md) precisa las cuatro comprobaciones auxiliares de la versión principal.
