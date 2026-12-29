# Una ley conjunta para los cuartos momentos de todas las subfamilias

29 de diciembre de 2026 UTC. Límite de un método para [Erdős 153](https://erdosproblemaday.com/problem/153). Con [revisión por otra IA](../review-153-15.md). Se estudian los momentos de Fourier equilibrados de órdenes dos y cuatro, fuera del arco principal y con pesos macroscópicos en las marcas, según [la prueba de la traza](traza.md). Se construye una sola familia de variables aleatorias para todos los pesos. Esta realización admite densidades no acotadas en los extremos. No proporciona conjuntos de Sidon enteros.

## Enunciado

Sea $I=[0,L]$, $d\mu=f(x)dx$ una medida de probabilidad y
$$
 \epsilon=\int_I f(x)^2dx\le 10^{-3}.
$$
Para $h\in L^2(\mu)$ escribir $F_h(t)=\int h(x)e^{2\pi i tx}d\mu(x)$. Existe una aplicación compleja lineal $h\mapsto Y_h$ en $L^4$ de un mismo espacio de probabilidad, invariante en ley conjunta bajo multiplicación de todas las variables por una fase común, con
$$
 \mathbb E Y_h\overline{Y_g}=\langle h,g\rangle_{L^2(\mu)}
$$
y, para cualesquiera cuatro pesos,
$$
 \begin{aligned}
 \mathbb E Y_{h_1}Y_{h_2}\overline{Y_{h_3}Y_{h_4}}
 &=\langle h_1,h_3\rangle\langle h_2,h_4\rangle
   +\langle h_1,h_4\rangle\langle h_2,h_3\rangle \\
 &\quad -\int_{\mathbb R} F_{h_1}(t)F_{h_2}(t)
            \overline{F_{h_3}(t)F_{h_4}(t)}\,dt .             \tag{1}
 \end{aligned}
$$
El producto escalar es lineal en la primera entrada. No se optimiza la constante. La realización es la suma de una parte lineal y otra cúbica en variables gaussianas. El núcleo cúbico se ajusta mediante una contracción.

### Consecuencia para el problema

Por [traza](traza.md), con pesos continuos, los miembros derechos son exactamente los valores requeridos después de retirar el arco principal. Para cuatro pesos distintos se usa la misma prueba por los dos emparejamientos de las sumas. Toda desigualdad que se deduzca **sólo** de la existencia de una ley con estos momentos, por ejemplo por positividad de cualquier polinomio equilibrado de grado a lo sumo cuatro en una lista finita de variables, vale por tanto para cualquier f del enunciado.

Un ejemplo es
$$
 f(x)=\frac{1-\log(x/L)-\log(1-x/L)}{3L},\qquad 0<x<L,
$$
con L fijo suficientemente grande. La integral es uno y la integral cuadrática es una constante dividida por L. La densidad de sumas sin contar el orden, $(f*f)(s)/2$, tiene recíproco integrable en $(0,2L)$. Para $0<s\le L$ basta la cota inferior $s(1-\log(s/L))^2/(18L^2)$ y para el otro extremo se usa la simetría. Es el mismo fenómeno de la [prueba con Bernoulli](bernoulli.md) en coordenadas de diámetro L. Aquí se satisfacen además las condiciones de momentos para todas las proyecciones ortogonales finitas y todos los pesos con soportes disjuntos. Estas dos realizaciones son separadas y no se afirma que vengan de un mismo objeto aditivo.

## 1. La integral que hay que restar

Elegir una versión boreliana, finita y no negativa de f y extenderla por cero fuera de I. Poner $w=\sqrt f$, $H_j=h_j w$, de modo que $\|H_j\|_{L^2(dx)}=\|h_j\|_{L^2(\mu)}$. Sea
$$
 \Sigma=\{(x_1,x_2,x_3,x_4)\in I^4:x_1+x_2=x_3+x_4\}
$$
con la medida $d\sigma=dx_1 dx_2 dx_3$ dejando $x_4=x_1+x_2-x_3$. Se puede omitir cualquiera de las cuatro coordenadas y usar las tres restantes porque el determinante tiene módulo uno. Por Plancherel en las dos convoluciones, la integral que se resta en (1) es
$$
 \int_\Sigma H_1(x_1)H_2(x_2)\overline{H_3(x_3)H_4(x_4)}
                     \prod_{i=1}^4 w(x_i)\,d\sigma .           \tag{2}
$$
Las integrales son absolutamente convergentes. En efecto, por Cauchy
$$
 |(H_i w)*(H_j w)(s)|^2
 \le (|H_i|^2*|H_j|^2)(s)\,(f*f)(s),
 \qquad f*f\le\epsilon.
$$
Esto vale también al tomar valores absolutos antes de convolucionar. Además $H_i w\in L^1(dx)$, así que las transformadas están definidas.

## 2. Variables gaussianas lineales y cúbicas

Tomar ruido blanco complejo circular sobre $L^2(I,dx)$, es decir, una aplicación lineal $Z(h)$ con valores gaussianos centrados, covarianza $\mathbb E Z(h)\overline{Z(g)}=\langle h,g\rangle_{dx}$ y $\mathbb E Z(h)Z(g)=0$. Se obtiene usando una base ortonormal numerable y variables gaussianas complejas independientes de partes real e imaginaria de varianza $1/2$. Se define sobre tensores
$$
 \begin{aligned}
 J(h\otimes g\otimes\overline l)
 &=Z(h)Z(g)\overline{Z(l)}\\
 &\quad-\langle h,l\rangle_{dx} Z(g)-\langle g,l\rangle_{dx} Z(h)
 \end{aligned}
$$
y se extiende linealmente. Para núcleos K y P simétricos en los dos primeros argumentos,
$$
 \mathbb E J(K)\overline{J(P)}=2\langle K,P\rangle_{L^2(I^3)},
 \qquad \mathbb E J(K)\overline{Z(h)}=0.                      \tag{3}
$$

Precisamos la regla que se usará también para el cuarto momento. En un producto de variables Z, J y sus conjugadas se considera un vértice por variable, de grado uno o tres respectivamente. Cada factor gaussiano sin conjugación da un extremo saliente, cada conjugado uno entrante. Se suman todos los emparejamientos de un extremo saliente con uno entrante de **otro** vértice. Se consideran distintos los extremos aunque tengan funciones iguales. Cada arista recibe una variable de integración en I, común a sus dos extremos. Se integra el producto de los núcleos, conjugando los de vértices conjugados y colocando cada variable en la posición que le corresponde.

En efecto, para gaussianas complejas estándar independientes lo da $\mathbb E \zeta^a\bar\zeta^b=\mathbf1_{a=b}a!$ por la integral gaussiana en polares. Al desarrollar en una base se obtiene la regla sin restricción de vértices para los productos ordinarios. En cada J las dos restas excluyen exactamente los dos posibles emparejamientos internos, que son mutuamente excluyentes. Al multiplicar varios J se aplica inclusión y exclusión. Se obtiene (3) y para productos de hasta cuatro variables cada integral de grafo se acota por el producto de las normas $L^2$ de sus núcleos. Basta aplicar Cauchy en cada variable de arista entre sus dos vértices, reemplazando en cada extremo el factor por su norma cuadrática respecto a esa variable y repitiendo. Esto demuestra la continuidad en $L^4$ de Z y de J desde los correspondientes espacios de núcleos $L^2$, primero en tensores finitos y después por densidad. En particular la regla de grafos vale para los núcleos que siguen.

## 3. Elección del vértice de salida y corrección de la varianza

Trabajar con funciones reales borelianas R en $\Sigma$ de norma suprema puntual a lo sumo uno, invariantes por intercambiar los dos primeros índices, los dos últimos o ambos pares completos. Es una bola completa para la distancia uniforme. Para $\mathbf x\in\Sigma$, definir $\rho_i(\mathbf x)$ igual a cero salvo en los índices que minimizan $f(x_i)$. Entre éstos repartir por igual una masa uno. Así $\sum_i\rho_i=1$ y las cuatro funciones se permutan al permutar los índices.

Dados un peso h y $H=h w$, definir sobre $I^3$
$$
 K_{R,H}(a,b,c)=H(x)\rho_1(x,c,a,b)R(x,c,a,b)
                  w(x)w(c)w(a)w(b),\qquad x=a+b-c,
$$
con valor cero para $x\notin I$. Es simétrico en a y b. Definir
$$
 V_R(x)=2\int_{a,c\in I,\ b=x+c-a\in I}
          \rho_1(x,c,a,b)^2 R(x,c,a,b)^2 f(x)f(c)f(a)f(b)\,da\,dc .
$$
Donde la contribución no es cero, $f(x)\le f(c)$. Por eso
$$
 0\le V_R(x)\le 2\int f(c)^2(f*f)(x+c)\,dc\le2\epsilon^2.   \tag{4}
$$
Éste es el motivo de dirigir el núcleo hacia la menor densidad. No se ha usado una cota para $\sup f$. Además
$$
 \|V_R-V_P\|_\infty\le4\epsilon^2\|R-P\|_\infty.
$$
Poner $A_R(x)=\sqrt{1-V_R(x)}$. Tenemos $0\le A_R\le1$, $|1-A_R|\le2\epsilon^2$ y $\|A_R-A_P\|_\infty\le4\epsilon^2\|R-P\|_\infty$, ya que las dos raíces suman más de uno. El cambio de b por x tiene determinante uno, por lo que $2\|K_{R,H}\|_2^2=\int |H(x)|^2 V_R(x)\,dx$. En particular el núcleo es cuadrado integrable y no depende como elemento de ese espacio de la versión de H.

Usaremos
$$
 Y_h= Z(A_R H)+J(K_{R,H}).
$$
Por (3), (4) y la definición de $A_R$, la covarianza es exactamente la requerida para cualquier R de la bola. Ambas partes se multiplican por la misma fase al girar simultáneamente todas las gaussianas. Queda escoger R para el cuarto momento.

## 4. Términos conexos del cuarto momento

Aplicar la regla de grafos a $Y_{h_1}Y_{h_2}\overline{Y_{h_3}Y_{h_4}}$. Cada vértice es lineal o cúbico según se elija Z o J. El exceso de aristas salientes sobre entrantes en cada uno es respectivamente $+1,+1,-1,-1$ siguiendo los índices. Si el grafo es disconexo, sus componentes necesariamente son dos parejas, cada una con un vértice de cada signo. Al sumar todas las opciones de los vértices, estos términos son exactamente los dos productos de covarianzas del primer renglón de (1).

Un grafo conexo tiene k vértices cúbicos con $1\le k\le4$, y $k+2$ aristas. Denotar por $t_e$ la variable de una arista e. El argumento $x_i$ de la función H en el vértice i cumple
$$
 \sum_{e\text{ saliente en }i} t_e-\sum_{e\text{ entrante en }i}t_e
   = \begin{cases} x_i & i=1,2,\\ -x_i&i=3,4.\end{cases}      \tag{5}
$$
Así $\mathbf x\in\Sigma$ donde el producto no se anula. En un vértice lineal $x_i$ es el propio $t_e$ de su única arista. Escoger un árbol generador. Se pueden tomar $x_1,x_2,x_3$ y los $k-1$ parámetros de aristas fuera del árbol como nuevas variables, con determinante de módulo uno. En efecto, en las ecuaciones (5) de un árbol enraizado en el vértice cuatro se puede despejar sucesivamente la arista del padre desde cada hoja, con coeficiente uno o menos uno. Restringir después las $t_e$ a I. Para $\mathbf x$ fijo, dos elecciones de árbol dan medidas iguales en las variables libres por el mismo cambio lineal de determinante de módulo uno.

Cada arista entre dos vértices cúbicos aporta el factor $w(t_e)^2=f(t_e)$. Cada hoja lineal está conectada a un vértice cúbico y recibe de ahí el factor $w(x_i)$. Cada vértice cúbico ya tenía su propio $w(x_i)$. Por tanto toda contribución conexa es la integral (2) con un coeficiente adicional $C_G(R;\mathbf x)$ dentro de ella. Este coeficiente se obtiene integrando en las $k-1$ variables libres, en el dominio donde todas las aristas están en I, el producto de

* $A_R(x_i)$ por cada vértice lineal,
* $\rho_1 R$ evaluado en $(x_i,c,a,b)$ por cada cúbico, usando sus tres aristas en el orden de su núcleo,
* $f(t_e)$ por cada arista entre dos cúbicos.

Estas funciones son reales y borelianas por integración, con las cotas uniformes que se dan abajo. La suma sobre los grafos es simétrica en los cuatro índices en el sentido requerido para R. En efecto, se pueden renombrar los vértices dentro de cada par. Al intercambiar los dos pares se invierten todas las flechas y se intercambian las posiciones conjugadas con las demás, sin alterar los factores reales ni la medida de integración.

Si $k=1$, para cada elección i de vértice cúbico hay dos emparejamientos por la permutación de los dos extremos del mismo signo. Por las simetrías de R, los ocho términos dan en total
$$
 2R(\mathbf x)\sum_{i=1}^4\rho_i(\mathbf x)\prod_{j\ne i}A_R(x_j).   \tag{6}
$$

## 5. Dos árboles y una cota uniforme

Para $k\ge2$, quitar las hojas lineales y sus aristas. Queda un multigrafo conexo sin lazos con k vértices y $2k-2$ aristas, que admite una partición en dos árboles generadores.

* Con dos vértices son dos aristas paralelas.
* Con tres vértices los grados son 2, 3 y 3. Es un triángulo con un lado duplicado. Se toma una copia de ese lado y otro de los lados en cada árbol.
* Con cuatro vértices todos tienen grado tres. Si no hay aristas repetidas es $K_4$ y un camino de tres aristas que pasa por los cuatro vértices y su complemento son árboles. Si hay una arista doble, no puede haber una triple por conexidad. Cada uno de los dos extremos tiene una sola arista restante hacia los otros dos vértices. Éstos deben estar unidos también por una arista doble y recibir una de las dos conexiones cada uno. Tomar en cada árbol una copia de cada arista doble y una de las dos conexiones.

Para cada árbol, sus $k-1$ aristas pueden usarse como variables libres en (5), pues su complemento junto con las hojas eliminadas es un árbol generador del grafo original. Se aplica Cauchy al producto de los $2k-2$ factores f, separando los dos árboles. En la integral del cuadrado de cada parte se usan como variables libres sus propias aristas. El dominio es un subconjunto de $I^{k-1}$ y por tanto cada integral es a lo sumo $\epsilon^{k-1}$. Se concluye
$$
 |C_G(R;\mathbf x)|\le\epsilon^{k-1}.
$$
Al restar dos coeficientes, cambiar un factor por vez en los k vértices cúbicos y $4-k$ hojas lineales da
$$
 |C_G(R;\mathbf x)-C_G(P;\mathbf x)|
 \le\epsilon^{k-1}\big(k+4(4-k)\epsilon^2\big)\|R-P\|_\infty.  \tag{7}
$$
Estas cotas valen en cada punto de $\Sigma$.

## 6. Cierre

Sea $2R+N(R)$ la suma de coeficientes de todos los grafos conexos. En (6), restar $2R$ deja un término de constante de Lipschitz a lo sumo $36\epsilon^2$, usando $|\prod A_R-1|\le6\epsilon^2$ y la cota para $A_R-A_P$. Para k igual a 2, 3, 4 el número de emparejamientos está acotado por $\binom4k(k+2)!$, respectivamente 144, 480 y 720, al permitir incluso los emparejamientos internos. Por (7) basta por tanto la constante
$$
 36\epsilon^2+432\epsilon+1920\epsilon^2+3600\epsilon^3<1
$$
para N en la bola. Como $N(0)=0$, la aplicación
$$
 R\longmapsto -\tfrac12(1+N(R))
$$
lleva la bola en sí misma y es contractiva. El límite uniforme de iterarla desde cero es un punto fijo real boreliano con las simetrías requeridas. La suma de coeficientes conexos vale entonces $-1$ en $\Sigma$, exactamente lo necesario para (1).

## Control finito y límites

El [programa de emparejamientos](../../experiments/153/check_wick.py), ejecutable con `python3 -I -B experiments/153/check_wick.py`, recorre los cuatro vértices con todos los extremos etiquetados. Cuenta 8, 40, 128 y 168 emparejamientos conexos para $k=1,2,3,4$ y verifica la existencia de los dos árboles cuando $k\ge2$. La demostración no usa esos recuentos exactos.

La ley construida tiene la [traza parcial](traza.md) no acotada del ejemplo logarítmico, aunque los modelos de fases independientes con covarianza condicional fija quedan excluidos en esa nota. Se satisfacen simultáneamente los momentos indicados para pesos macroscópicos fijos. Quedan fuera la condición de que cada variable sea una suma finita con una misma frecuencia aleatoria de origen entero, los pesos que cambian de escala con n y la realización conjunta de la ocupación de huecos y de estos momentos.
