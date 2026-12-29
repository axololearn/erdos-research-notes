# Presupuesto conjunto de reescalados y efecto de la escala lineal

29 de diciembre de 2026 UTC. Condición necesaria para [Erdős 153](https://erdosproblemaday.com/problem/153). Un límite de concentración en los extremos puede reducir el margen de la desigualdad de densidades del límite global. Describimos a qué normalización ocurre, la corrección de la diagonal en la escala lineal y por qué este ensayo no descarta las masas de orden lineal por un logaritmo.

## 1. Varios perfiles simultáneos

Sea $A_n$ un conjunto de Sidon de n enteros. Para centro $c_n\in\mathbb R$, radio $R_n\to\infty$ y signo $\sigma=\pm1$ formar
$$
       \mu_n^{c,R,\sigma}
        = R_n^{-1/2}\sum_{a\in A_n}\delta_{\sigma(a-c_n)/R_n}.
$$
Se pueden elegir centros y radios según el conjunto. Una lista finita o numerable de estos parámetros se llama separada si, para cada par distinto i,j,
$$
       R_i/R_j+R_j/R_i+
           |c_i-c_j|/\max(R_i,R_j)\longrightarrow\infty .
$$
Se han suprimido los subíndices n en la lista. Pasando a una subsucesión, todas las medidas tienen límite vago, es decir frente a funciones continuas de soporte compacto. Cada límite tiene una densidad no negativa $g_i\in L^2(\mathbb R)$. Si $R_i/n\to\infty$ para cada i entonces
$$
                          \sum_i\|g_i\|_2^2\le1.                   \tag{1}
$$
En particular si el diámetro D es comparable a $n^2$, se puede incluir como primer perfil el de $c=0,R=n^2$ tras poner el mínimo a cero. Es el perfil f de la [nota de la traza](traza.md). Se pueden incluir después los dos extremos simultáneamente para cualquier sucesión de radios $n\ll R\ll n^2$ con ambos cocientes tendiendo a infinito, y varias sucesiones de radios asintóticamente separados.

La existencia de los límites se obtiene por la cota local $O(1+\sqrt u)$ de marcas en un intervalo de longitud u, por unicidad de diferencias. Esta cota da masas acotadas en cada compacto y permite extracción diagonal, por ejemplo usando una familia numerable densa de funciones continuas en cada compacto. Para cada índice por separado se tiene $\mu_i*\widetilde\mu_i\le dx$ en el sentido de probar primero las parejas en compactos y luego agotar la recta. En efecto, sobre cada compacto las diagonales tras dividir por R tienen masa $O(R^{-1/2})$ y las otras diferencias ocupan sitios distintos de una malla de paso $1/R$. Este argumento no requiere $R/n\to\infty$. Una aproximación de la identidad, como en la [prueba del perfil global](traza.md#perfil-de-un-contraejemplo), da la densidad y $\|g_i\|_2\le1$. También se pueden aplicar las cuentas de suavizado que siguen sólo a las marcas de un compacto ligeramente ampliado, tomando ancho entre $\sqrt R$ y R.

**Prueba conjunta.** Basta una sublista finita. Definir
$$
         F_h(x)=h^{-1}\sum_{a\in A_n}{\bf1}_{[a,a+h)}(x).
$$
Para h entero positivo,
$$
 \|F_h\|_2^2
     =n/h+\frac1{h^2}\sum_{a\ne a'}(h-|a-a'|)_+
     \le n/h+1-1/h,                                             \tag{2}
$$
por las diferencias enteras distintas. Escoger $n=o(h)$ y $h=o(\min_i R_i)$. Los operadores
$$
           U_i v(x)=R_i^{-1/2}v(\sigma_i(x-c_i)/R_i)
$$
son isometrías de $L^2$. Para $v_i$ continuas de soporte compacto,
$$
           \langle F_h,U_i v_i\rangle\longrightarrow\int g_i v_i
$$
con funciones reales. En efecto, sustituir el promedio en cada intervalo de ancho h por el valor a su inicio cuesta a lo sumo un módulo de continuidad a escala $h/R_i$ por una masa local acotada. Además los productos escalares cruzados $\langle U_i v_i,U_j v_j\rangle$ tienden a cero por separación. Cuando los radios son muy distintos, la cota es una constante por la raíz del cociente menor entre mayor, por longitud del soporte más corto. Si son comparables los soportes se separan. Estas dos estimaciones juntas cubren también los cocientes oscilantes. Aplicar $2\langle F_h,\sum U_i v_i\rangle\le\|F_h\|_2^2+\|\sum U_i v_i\|_2^2$ y pasar al límite. Aproximar después $v_i=g_i$ en norma dos da (1).

Una consecuencia cuantitativa sin extraer un segundo perfil es que si $\|f\|_2^2=1$, para todo $R_n$ con $n=o(R_n)$ y $R_n=o(n^2)$ se tiene
$$
                   \sup_x |A_n\cap[x,x+R_n]|=o(\sqrt{R_n})
$$
en la subsucesión con perfil global f. De lo contrario elegir centros al inicio de intervalos de masa positiva normalizada y extraer ese perfil. Una función continua que cubra $[0,1]$ detecta la masa, contra (1).

## 2. La diagonal en radio n

Mantener los perfiles de (1) y añadir otra lista de centros $d_j$ con distancias mutuas divididas por n tendiendo a infinito, todos con radio exactamente n. Denotar las nuevas densidades por $w_j$. Para cada $b>0$ se tiene
$$
 \sum_i \|g_i\|_2^2+
   b^{-2}\sum_j\iint (b-|x-y|)_+ w_j(x)w_j(y)\,dx\,dy
                      \le1+1/b.                                  \tag{3}
$$
En particular si los primeros perfiles consumen el presupuesto uno completo, las nuevas densidades son integrables y satisfacen
$$
                         \sum_j\left(\int w_j\right)^2\le1.       \tag{4}
$$
Por ejemplo, si el perfil global tiene norma uno, cualquier concentración persistente en radio n que se prolongue en todos los múltiplos fijos de ese radio está afectada por (4).

Para (3) volver a una lista finita y tomar $h=\lceil bn\rceil$. Los primeros perfiles siguen dando los límites anteriores. En los nuevos, el límite de $\langle F_h,U_j v\rangle$ usando signo positivo es
$$
             \int_{\mathbb R} w_j(x)\frac1b\int_0^b v(x+t)\,dt\,dx .
$$
La convergencia de la función promediada es uniforme en un soporte compacto fijo. Esto identifica el perfil que se debe ensayar como $b^{-1}w_j*{\bf1}_{[0,b]}$. Su norma cuadrática al cuadrado es el término triangular de (3). Los productos cruzados desaparecen por la separación de centros o por la de radios. Ahora en (2) sobrevive el término $1/b$. Si la primera suma de (3) vale uno, restarla y multiplicar por b deja el núcleo $(1-|x-y|/b)_+$ y cota uno. La convergencia monótona al crecer b prueba (4), también para listas numerables.

La misma desigualdad da una cota local con margen $\delta=1-\sum_i\|g_i\|_2^2$ arbitrario. Para cada j fijar un intervalo $I_j$ de longitud $u>0$. Truncar $w_j$ al intervalo antes de la convolución sólo reduce su norma suavizada, por positividad. El resultado de esa convolución tiene soporte de longitud a lo sumo $u+b$ y masa $\int_{I_j}w_j$. Cauchy y (3) implican
$$
             \sum_j\left(\int_{I_j}w_j\right)^2
              \le (u+b)(\delta+1/b).
$$
Escoger $b=\sqrt{u/\delta}$, o hacerlo tender a infinito si $\delta=0$, da la cota $(1+\sqrt{u\delta})^2$. Por ejemplo para un único perfil global f y un solo intervalo móvil de longitud $un$, en la subsucesión de f el supremo de la cantidad de marcas de ese intervalo es a lo sumo
$(1+\sqrt{u(1-\|f\|_2^2)}+o(1))\sqrt n$.
Basta extraer un perfil en la posición que realiza el supremo, usando que las fronteras de los intervalos son de masa nula para cualquier densidad.

## 3. El límite del argumento

La restricción $R/n\to\infty$ para (1) no se puede quitar sin reservas en una afirmación para todos los Sidon. Por ejemplo, tomar un núcleo de p marcas con diámetro $O(p^2)$ y concentrarlo a distancia del origen. A su izquierda y en una franja de altura $R=o(p)$ se pueden injertar otras $\asymp\sqrt R$ marcas de Sidon. Basta suprimir una marca del núcleo por cada diferencia compartida con el injerto, a lo sumo R, y separar las dos piezas por una distancia mayor que ambos diámetros juntos. La familia de extras puede tomarse casi máxima para obtener norma límite uno allí. Damos detalles para no exigir resultados de distribución.

Para primos impares q y módulo $q^2-1$ considerar un generador $\theta$ del grupo multiplicativo de $\mathbb F_{q^2}$. Los q exponentes $a_x\in[0,q^2-2]$ de $\theta+x$, $x\in\mathbb F_q$, dan el Sidon clásico de Bose y Chowla. La igualdad de productos de dos factores implica, restando, una relación de grado a lo sumo uno en $\theta$ sobre $\mathbb F_q$, de modo que coinciden la suma y el producto de las dos etiquetas y por tanto el par. Aplicar esto primero a $q=p$ y después a primos q crecientes con $R=q^2=o(p)$. Colocar las p marcas desde $3p^2$ y las q desde cero, y efectuar los borrados indicados. El cardinal final $n\sim p$. En la escala $n^2$ el perfil tiene masa uno en $[3,4]$, luego norma dos uno por Cauchy y la cota individual. En la escala R el perfil en el origen tiene masa uno en $[0,1]$, luego también norma uno. La suma de los dos cuadrados vale dos. En este ejemplo el coste de los huecos es enorme y no se infringe (3).

Incluso con R comparable a n puede fallar (1), según la [revisión de la nota](../review-153-28.md). Elegir p primo entre $4q^2$ y $8q^2$ por Bertrand. Entonces $n\ge3p/4$ y, en una subsucesión, $p/n\to\lambda\in[1,4/3]$. El perfil global tiene masa uno en $[3\lambda^2,4\lambda^2]$, de modo que el cuadrado de su norma es al menos $9/16$. El perfil de radio $R=q^2$ mantiene norma uno y $R/n$ queda entre dos constantes positivas. Cambiar este radio por n sólo dilata el perfil mediante una isometría en $L^2$ tras extraer una subsucesión donde el cociente converge.

Tampoco descartan (1) y (3) por sí solas los perfiles logarítmicos de [Bernoulli](bernoulli.md). En la normalización por $n^2$, para una densidad global f de soporte acotado y singularidades logarítmicas en ambos extremos, el modelo continuo de masa local en una franja de anchura R es a lo sumo del orden de
$$
              (R/n)\big(1+\log(n^2/R)\big).
$$
Al dividir por $\sqrt R$ esto tiende a cero siempre que $R=o(n^2)$. Así los reescalados menores dan densidad nula en esa normalización y son compatibles con toda la reserva asignada a f. Es una observación sobre el modelo continuo. La [construcción de paquetes](paquetes.md) controla ambos extremos a nivel de enteros en un rango de escalas y la [construcción crítica](critico.md) llega hasta la franja de orden $n^{3/2}$, pero no se ha realizado el perfil logarítmico en enteros con coste global acotado.
