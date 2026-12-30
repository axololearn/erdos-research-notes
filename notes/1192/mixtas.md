# Sumas mixtas de la curva de potencias impares

29 de diciembre de 2026 UTC. Continuación de [impares](impares.md). Se adaptan el método de contactos y el argumento de bloques de [Hong](https://hexagonmath.org/pdf/2612.07885v1). El [contraste previo](frontera.md) explica la diferencia en las hipótesis de dirección. Aquí una misma curva de direcciones puede aparecer más de una vez y cada punto genérico de dirección tiene dos levantamientos por marco.

## 1. Proposición

Sea $r\ge3$ fijo, $n=r-1$, $d=2r-1$, $q$ potencia de un primo
$$
                         p>r(d-1)d^{r-1}+4r+12.
$$
Sobre $\mathbb F_q$, tomar $X(t)=(t,t^3,\ldots,t^d)$ y marcos invertibles $L_i$. Denotar $X_i(t)=L_iX(t)$, $C_i=X_i(\mathbb F_q)$. Exigir que para $i\ne j$ las curvas geométricas $X_i,X_j$ no sean múltiplos escalares entre sí, ni siquiera sobre la clausura algebraica. Una lista consiste en
$$
                 v+\sum_i m_i C_i,\qquad m_i\ge0,\quad\sum_i m_i=r,
$$
con $m_i C_i$ la suma de $m_i$ copias, y $v\in\mathbb F_q^r$. Para M listas distintas por su vector de multiplicidades o por v, el número de blancos omitidos por todas es al menos
$$
                        3^{-M}q^r-O(B_r^M q^{r-1/2})                  \tag{1}
$$
para cierta constante $B_r$. En particular una unión de s curvas $v_i+C_i$ que cubra en orden r requiere $s\gg_r(\log q)^{1/r}$, pues hay a lo sumo $\binom{s+r-1}r$ listas. También se admiten varias traslaciones de una misma curva entre las s, agrupando por el marco y por el desplazamiento total en la suma. No se han incluido dos dilataciones escalares que den curvas distintas del mismo tipo.

## 2. Separación de los signos

Trabajar sobre $k=\overline{\mathbb F}_q$. Una normal proyectiva genérica $\xi$ da para cada marco el polinomio de grado n
$$
          P_i(Z)=\sum_{j=0}^n(2j+1)(\xi L_i)_j Z^j .
$$
Sea $K=k(\mathbb P^n)$ y E el compuesto de los cuerpos de descomposición de los $P_i$ sobre K, usando cualquier carta genérica. Denotar por $z_{iu}$ las raíces y fijar una raíz cuadrada $t_{iu}$ de cada una. Los contactos de la curva i son los puntos $\pm X_i(t_{iu})$, pues $\xi X_i'(t)=P_i(t^2)$. En la extensión de E obtenida adjuntando las raíces cuadradas, cada $t_{iu}$ transforma por un carácter cuadrático.

**Afirmación.** Ningún carácter es trivial y dentro de un marco son todos distintos. Si dos marcos comparten un carácter, después de identificar los índices correspondientes, sus parámetros satisfacen $t_{jv}=c/t_{iu}$ con $c\in k^*$.

Para probarlo usar los dos hiperplanos de coeficiente constante y principal nulos en cada $P_i$, llamados sus extremos. La discriminante de la forma binaria es una hipersuperficie irreducible de grado $2n-2$ en el espacio de coeficientes proyectivo, no un hiperplano. En efecto las formas con raíz doble son la imagen de elegir dicha raíz y la forma restante, y en la forma genérica con una raíz doble se tiene ramificación simple al ordenar las raíces. La transformación de coordenadas de $\xi$ a los coeficientes es invertible. Así en un extremo genérico de cualquier marco todas las formas tienen raíces simples proyectivas, y E es no ramificado. En el extremo de coeficiente constante nulo del marco i, exactamente una raíz tiene valuación uno y las otras cero. En el opuesto exactamente una tiene valuación menos uno, por inversión. Se puede tomar cualquier índice como el distinguido eligiendo un lugar por encima del extremo, por la transitividad de las raíces de un polinomio genérico.

Dos raíces tienen el mismo carácter si y sólo si su cociente es cuadrado en E. Las valuaciones anteriores prueban la no trivialidad, la distinción dentro de un marco y que una igualdad entre marcos exige el mismo par no ordenado de extremos. También deben coincidir las hipersuperficies discriminantes. De lo contrario una transposición de la inercia en la primera, conjugada para mover el índice elegido, fijaría todas las raíces de la otra. Transportando la igualdad de clases cuadráticas se obtendría una repetición dentro del primer marco.

La hipersuperficie discriminante determina la curva de direcciones
$$
                  R_i(Z)=[L_i(1,3Z,\ldots,d Z^n)^{\mathsf T}].
$$
En efecto en una forma con una raíz doble genérica z su espacio tangente consiste en las variaciones de la forma que se anulan en z, por diferenciación. Las normales a la discriminante recorren pues precisamente la curva de direcciones por clausura. Si las discriminantes coinciden, las dos parametrizaciones de esta curva normal racional difieren por un automorfismo de la recta proyectiva. Los extremos comunes corresponden al mismo par de puntos $R_i(0),R_i(\infty)$, por dualidad de hiperplanos y puntos. Por ello los parámetros correspondientes son $Z'=c^2 Z$ o $Z'=c^2/Z$. El índice correspondiente tiene el mismo carácter y es el único posible por la distinción dentro del marco.

En el primer caso $X'_j(ct)$ y $X'_i(t)$ son proporcionales con factor constante. En efecto sus vectores de polinomios son primitivos y tienen el mismo grado. Integrando en grado menor que p y usando el valor cero en el origen se tendría una homotecia, excluida. Queda el caso recíproco, absorbiendo un posible signo en c. Para un carácter dado sólo caben dos marcos, pues entre dos de orden recíproco al primero se tendría el caso excluido.

**Consecuencia.** Una igualdad entre dos sumas de contactos con sendas constantes de traslación determina los mismos coeficientes enteros con signo en cada $(i,u)$ si en cada lado se usan r contactos contando multiplicidades. Primero coinciden las constantes y luego los sumandos de cada carácter por proyección en la extensión multicuadrática, de orden primo con p. Dentro de un carácter compartido, $X_i(t)$ y $X_j(c/t)$ son independientes sobre k como funciones vectoriales por sus polos en extremos opuestos. Así coinciden los coeficientes en k, y en los enteros por $p>2r$.

## 3. Elegir una ramificación para cada tipo de lista

Para una lista mixta, es decir con al menos dos marcos, considerar el mapa ordenado
$$
             F((t_\nu))=v+\sum_{\nu=1}^r X_{i_\nu}(t_\nu)
$$
con $m_i$ posiciones del marco i. Es dominante y genéricamente separable. Se pueden elegir columnas independientes de la diferencial una a una porque cada familia de direcciones genera todo el espacio. Tomar como acción de la lista las hojas del mapa cociente que identifica permutaciones dentro de cada marco. Su fuente es el espacio afín de los coeficientes de los polinomios mónicos de raíces agrupadas por marco. El mapa cociente es polinómico de grado a lo sumo d por las identidades de Newton y tiene grado genérico a lo sumo $d^r$ por Bézout. La acción geométrica es transitiva por irreducibilidad.

En la normal genérica $\xi$, elegir las r posiciones entre los contactos de §2 sin repetir índice dentro de ningún marco. Es posible hacer que las columnas de la diferencial tengan rango n. Para las primeras n elegir sucesivamente una dirección fuera del span previo, ya que en cada marco las n direcciones disponibles forman una base del núcleo de $\xi$ por Vandermonde. Para la última queda al menos un índice en su marco porque $m_i\le n$.

La diferencial tiene una relación única salvo escala, con coeficientes $w_\nu$ en E porque las derivadas primeras son pares. La segunda derivada en esa dirección, proyectada por $\xi$, es
$$
                    \sum_\nu w_\nu^2\, 2 t_\nu P'_{i_\nu}(t_\nu^2).
$$
No se anula si todos los caracteres son distintos, ya que cada término con $w_\nu\ne0$ pertenece a su carácter y es no nulo. Si se repite un carácter, hay dos columnas proporcionales en marcos recíprocos, y la relación se concentra en ellas. Para esos dos parámetros usar las coordenadas locales que escriben las curvas como $U(t)=X_i(t)$ y $V(t)=X_j(c/t)$ en el mismo punto t, cada una con su variable independiente. Por la proporcionalidad en §2,
$$
             V'(t)=\alpha(t)U'(t),\qquad
             \alpha(t)=c_0 t^{-(2n+2)},\quad c_0\ne0 .
$$
En efecto $t^{2n}X'_j(c/t)$ y $X'_i(t)$ son vectores primitivos de igual grado y direcciones iguales. La relación de las nuevas columnas es $(\alpha,-1)$, y la segunda derivada proyectada es $(\alpha^2+\alpha)\xi U''(t)\ne0$. Se usó que $\xi U'(t)=0$ y que t es trascendente sobre k.

En consecuencia se tiene ramificación simple en un divisor cuyo lugar de valores críticos tiene normales densas. Para explicitarlo, en una carta con menor de orden n invertible tomar n salidas como coordenadas locales de la fuente y completar por una variable u. La última salida tiene derivada en u nula y segunda derivada no nula, pues se proyecta por el normal que anula la primera diferencial. La ecuación crítica resuelve u en función de las otras coordenadas. Tras restar el valor crítico, la última salida es el cuadrado de la diferencia en u por una unidad, que admite raíz cuadrada en el anillo local estrictamente henseliano. El divisor crítico se proyecta con rango n y su imagen tiene normal $\xi$, arbitraria genérica por construcción. Las posiciones dentro de cada marco son distintas, de modo que el paso al cociente es étale en el punto y conserva esta ramificación.

Para una lista pura se usa en cambio la acción sobre las r raíces de [impares §2](impares.md). Su divisor de colisión tiene por contacto el peso 2 en un índice y peso 1 en los demás con los signos elegidos. También da una transposición y sus normales son densas.

## 4. La transposición actúa en una sola lista

Fijar uno de los divisores de valores críticos de §3, llamado H. Se comprueba que por encima de su punto genérico actúa sólo la transposición escogida.

**Límites al infinito.** Para cada mapa ordenado compactificar los parámetros en $(\mathbb P^1)^r$ y cerrar el grafo conservando los blancos afines. La frontera tiene dimensión a lo sumo n e imagen cerrada. Si una de sus componentes dominara H, en el punto genérico habría un parámetro t con polo. Se puede tomar un arco con punto especial en ese punto y genérico en el grafo afín, por normalización en el divisor de frontera. Sustituir ese parámetro por $t+c\,t^{1-d}$ con $c\in k$. La posición límite en la fuente compactificada permanece, y el valor límite de la suma cambia en $dc L_i e_n$, donde $e_n$ es el último vector coordenado. Es el desarrollo binomial y las potencias inferiores no aportan al límite.

Así toda la recta que pasa por el blanco genérico con esa dirección pertenece a la imagen de la frontera. Como ésta tiene dimensión a lo sumo n, la recta está en H, única componente de dimensión n que contiene al punto genérico. La dirección fija estaría en el núcleo de una normal genérica, imposible. Por tanto sobre un entorno del punto genérico de H los mapas ordenados son propios y afines, luego finitos. Lo mismo vale para sus cocientes por grupos de permutaciones, ya que el anillo de funciones del cociente es un submódulo del ordenado, finito sobre la base noetheriana.

**Otros valores críticos finitos.** Si para un mapa ordenado una componente del jacobiano crítico domina H, tiene dimensión n y la restricción es separable. En efecto la componente tiene grado a lo sumo $r(d-1)$ y el grado de la restricción a lo sumo $r(d-1)d^n$ por intersección con las preimágenes de n hiperplanos generales y Bézout con multiplicidades. Es menor que p. Así en el punto genérico de esa componente la diferencial de la restricción tiene rango n. La diferencial total, crítica, tiene por imagen precisamente el hiperplano tangente a H. Cada parámetro de la tupla es por tanto un contacto para la misma normal $\xi$.

En el contacto elegido en §3, el vector de coeficientes de §2 tiene suma de valores absolutos igual a r, también en el caso puro. Al compararlo con la tupla competidora, §2 fuerza las mismas constantes de traslación y las mismas multiplicidades con signo en cada índice. No hay sitio para cancelaciones. Por ello coincide la lista y la única libertad son las permutaciones internas que se han eliminado en el cociente. Toda ramificación del cociente se vería en el mapa ordenado por la regla de la cadena, también en una diagonal de parámetros iguales. Para la acción pura sobre las raíces usamos que el único divisor de ramificación posible además de la colisión es cilíndrico por [impares §2](impares.md), y que la colisión sí viene de un valor crítico del mapa ordenado. Un cilindro no puede contener H.

Sobre el punto genérico geométrico de H queda así un único punto crítico para la acción mixta que se eligió, con ramificación simple, o la única raíz doble si se eligió una lista pura. La inercia en el compuesto tiene un elemento que actúa por esa transposición y fija todas las demás acciones. Esto vale para cada lista por separado.

## 5. Probabilidad de omisión

Se aplica el argumento de [Hong, lema 5.1](https://hexagonmath.org/pdf/2612.07885v1). Sea G la imagen aritmética conjunta en las permutaciones de hojas sobre un abierto común donde todas las cubiertas son finitas étales, y $G_0$ la geométrica. En cada acción unir dos hojas cuando su transposición actúa sólo allí y pertenece a $G_0$. No hay vértices aislados por §4 y la transitividad geométrica. Las componentes son bloques permutados por G, por normalidad de $G_0$. Las transposiciones de un grafo conexo generan el grupo simétrico de sus vértices. Por tanto el producto S de los grupos simétricos de todos los bloques de todas las acciones está contenido en $G_0$.

En la clase de Frobenius módulo $G_0$, elegir uniformemente un elemento g y multiplicarlo por un elemento uniforme independiente de S. Sólo los bloques fijos de g pueden dar puntos fijos. En cada uno se obtiene una permutación uniforme independiente, sin punto fijo con probabilidad al menos $1/3$ por la fórmula de inclusión-exclusión en tamaño al menos dos. El número total N de bloques fijos de g tiene media M, pues en cada acción $G_0$ actúa transitivamente en sus bloques. Luego la probabilidad de no fijar hoja alguna en ninguna acción es al menos $\mathbb E 3^{-N}\ge3^{-M}$. No se ha supuesto independencia de las permutaciones de los bloques.

## 6. Uniformidad del conteo

Para cada lista eliminar una hipersuperficie de grado acotado sólo por r para que el mapa elegido sea finito étale. En las puras excluir D y la colisión, y usar la ecuación mónica de las raíces tras eliminar denominadores. En las mixtas se puede hacer explícito del modo siguiente. Cada coordenada y de la fuente cociente satisface una relación $P(s,y)=0$ de grado acotado no trivial en y, con s el blanco. Basta tomar más monomios de grado a lo sumo T en $r+1$ variables que monomios de grado a lo sumo $dT$ en r variables y sustituir el mapa. T depende sólo de r. Por dominancia no hay relación en s solamente. La relación y su factorización se eligen sobre $\mathbb F_q$. Tomar un factor irreducible que se anule tras sustituir. Es separable en y sobre el cuerpo de funciones porque la extensión genérica del mapa es separable. Excluir coeficientes principales y resultantes con la derivada en y para cada coordenada. Así la extensión se vuelve finita y no ramificada, pues las diferenciales relativas de todas las coordenadas se anulan. Es étale por el criterio jacobiano entre abiertos lisos de la misma dimensión.

Sobre la intersección U de estos abiertos denotar por $x_i(s)$ el número de hojas racionales de la acción i en el blanco s. Si alguna lista representa s, hay al menos una hoja racional de su acción, ya sea una raíz racional o un conjunto de polinomios con coeficientes racionales. Para acotar por debajo las omisiones basta contar los blancos de U con todos los $x_i=0$. Poner $D_*=d^r$, que domina todos los grados de las acciones. Su indicador es
$$
               \prod_{i=1}^M \prod_{j=1}^{D_*}(1-x_i/j).
$$
Desarrollar en monomios $\prod_i x_i^{h_i}$. La suma de los valores absolutos de los coeficientes es $(D_*+1)^M$. La suma de cada monomio sobre U cuenta los puntos racionales del producto fibrado de $h_i$ copias de cada cubierta sobre U, permitiendo repeticiones de hojas. Este producto es liso de dimensión r, finito étale sobre U. Se presenta en espacio afín de dimensión $O_r(M)$ por ecuaciones de grado acotado sólo por r, añadiendo una variable inversa por cada polinomio excluido de cada lista, también si $h_i=0$.

Como en [impares §4](impares.md), por Wan y Zhang, trazas y pesos, su número de puntos es
$$
                   b q^r+O(C_r^M q^{r-1/2}),
$$
donde b es la cantidad de componentes geométricas fijas por Frobenius. En efecto las componentes son disjuntas por lisura y en la cohomología superior con soporte compacto se permutan con el factor $q^r$. Esas componentes son las órbitas de $G_0$ en las tuplas de hojas del producto. El número b es la media del mismo monomio en las cantidades de hojas fijas de un elemento uniforme de la clase de Frobenius módulo $G_0$. Para verlo, cada órbita estable aporta en promedio un punto fijo por transitividad, y las no estables ninguno. Así al sumar con sus coeficientes se obtiene la probabilidad de §5 por $q^r$, con error absorbible en (1). Esto prueba la proposición.
