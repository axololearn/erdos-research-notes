# Apéndice de criba para el 243

Esta nota reproduce el mecanismo de [DotCSV, §§2–3, ecuaciones (9)–(12)](https://erdosproblemaday.com/submission/vn8hxe) utilizado en [rachas](rachas.md). En la parte analítica basta una versión más débil para los árboles grandes. Se acepta el doble de la proporción de elementos que fijan una hoja. Esto permite usar el resultado de Thorner–Zaman incluso si hay cero excepcional, sin descender a un subcampo cuadrático. Para los tests pequeños usamos Siegel–Walfisz.

## 1. Árbol

Supongamos dados los R saltos inmediatamente anteriores a un salto v del índice j, todos, incluido v, en $H+O(T^\gamma)$ con $H\asymp T^c,\ \gamma<c/2$. Sólo v varía. R permanece fijo. Escribir $S_t=h_{j-1}+\cdots+h_{j-t}$ y $S_0=0$. Según (1) de rachas, para un primo p de $C_j$ se tiene $C_{j-t}\equiv-S_t$ y $x_t=-D_{j-t}$ satisface
$$
             x_0\equiv v,\qquad
             x_t(x_t+S_{t-1})\equiv S_t x_{t-1}\pmod p.
$$
Para $g_t(X)=X(X+S_{t-1})/S_t$, la sucesión de polinomios $F_0=X-v$, $F_t=S_t^{2^{t-1}}F_{t-1}(g_t)$ da por tanto una raíz de $F_R$ para $p\nmid \prod_{t=1}^R S_t$. Son mónicos enteros y todos los grados están acotados y las alturas son $T^{O_R(1)}$ (con c fijo).

Por inducción, las raíces sobre el cierre algebraico son las hojas del árbol de preimágenes. El producto de los discriminantes de la nueva generación es
$$
 A_t=\prod_{F_{t-1}(z)=0}(S_{t-1}^2+4 S_t z)
 =(-4 S_t)^{2^{t-1}} F_{t-1}(-S_{t-1}^2/(4S_t)).
$$
Es una forma lineal entera en v con pendiente no nula y raíz $g_1\circ\cdots\circ g_{t-1}(-S_{t-1}^2/(4S_t))$. Al reescalar por H estas raíces son distintas en el límite y permanecen alejadas de 1. En efecto el mapa límite es $x(x+t-1)/t$, con mínimo $u_t=-(t-1)^2/(4t)$. Para $t\ge2$, $u_{t+1}$ está estrictamente entre el punto crítico y cero, así que aplicar el mapa t al intervalo $[u_{t+1},0)$ da valores estrictamente entre $u_t$ y cero. Se preserva el orden hasta aplicar el primer mapa, que es el cuadrado y lo invierte. Los límites son por tanto 0, $1/64$ y luego valores estrictamente decrecientes positivos. Así no se anula ningún $A_t$, y hay separabilidad.

## 2. Excepciones entre los enteros v

La independencia de las clases de $A_1,\ldots,A_R$ módulo cuadrados sólo falla para $T^{o(1)}$ valores. En una relación no trivial, quitar los contenidos de las formas que intervienen y elegir una de las primitivas $a v+d$. Cada primo que figure con exponente impar en ella divide algún contenido o algún determinante entre dos formas, porque en otro caso su exponente en el producto sería impar. Tales determinantes son no nulos por §1. Así $av+d=m z^2$ con m entero libre de cuadrados con signo que divide un entero no nulo de tamaño $T^{O_R(1)}$, fijo dados los saltos anteriores. La cota de divisores deja $T^{o(1)}$ posibilidades.

Para m fijo, $\gcd(a,mz)=1$, de modo que z pertenece a $T^{o(1)}$ clases módulo $|a|$, por la cuenta de raíces cuadradas de unidades en potencias de primos. Tomando $z\ge0$, como $|av+d|\asymp |a|H$, su intervalo tiene longitud $O(T^\gamma \sqrt{|a|/(|m| H)})=o(|a|)$. Esto prueba la afirmación.

## 3. Grupo de Galois

Si hay independencia, se obtiene todo el grupo de automorfismos del árbol binario. Suponer obtenido hasta el nivel $t-1$. El grupo hasta ese nivel tiene rango de caracteres cuadráticos $t-1$. En efecto, en el último núcleo de intercambios independientes de hermanos la restricción de un carácter debe ser invariante bajo la acción transitiva sobre los padres, por lo que sólo añade una dimensión, y el signo de la última permutación sí añade esa dimensión. Los productos de las raíces cuadradas de los $A_i$ previos generan todos los subcampos cuadráticos, pues cada raíz cuadrada está en el cuerpo por producto de diferencias de hermanos y hay independencia.

Por tanto $\sqrt{A_t}$ no está en el cuerpo previo y el nuevo núcleo contiene un vector de intercambios de peso impar. Es invariante bajo el grupo anterior, un 2-grupo transitivo sobre los padres. Si el núcleo fuese propio, su ortogonal tendría un número impar de vectores no nulos. Uno sería fijo y por transitividad sería el vector de unos, contradiciendo el peso impar. Vale también al partir del árbol de una raíz. Así queda probada la inducción.

La fracción $q_R$ de elementos que fijan alguna hoja se calcula desde $q_0=1$ por $q_{t+1}=q_t-q_t^2/2$, pues el primer par de hijos debe quedar fijo y al menos un subárbol debe tener hoja fija. Tiende a cero.

## 4. Criba uniforme en desplazamientos distintos

Tomar una cantidad acotada de pruebas como las anteriores, o cuadráticas de los dos tipos de rachas §4. Para cada una se exige que los primos de $b+s_i$ admitan una raíz salvo los que dividan cierto entero positivo W. Los desplazamientos enteros son distintos, los polinomios son mónicos separables, sus grados acotados, y W, los desplazamientos y los coeficientes son $(\log X)^{O(1)}$ en valor absoluto. Para $1\le b\le X$ la cuenta es a lo sumo
$$
                   X(\log X)^{-\sum_i\delta_i+o(1)}.
$$
Para una sola cuadrática irreducible $\delta_i=1/2$, para las dos independientes $\delta_i=1/4$, y en el caso de grupo pleno podemos tomar $\delta_i=1-2q_R$.

En efecto fijar $\xi>0$ pequeño y contar primos hasta $y\ge\exp((\log X)^\xi)$. En las dos pruebas de caracteres cuadráticos las condiciones de fallo son sobre clases reducidas de módulo $(\log X)^{O(1)}$ por reciprocidad cuadrática. Su fracción exacta proviene de independencia de los caracteres asociados a las clases módulo cuadrados. Por [Siegel–Walfisz](https://warwick.ac.uk/fac/sci/maths/people/staff/harper/elementarymethodsnotes2.pdf#page=11), usando cualquier potencia fija de $\log y$ suficientemente grande para absorber el módulo, el total es $(\delta_i+o(1))\operatorname{Li}(y)$.

En el grupo pleno, el discriminante absoluto del cuerpo de descomposición es $(\log X)^{O(1)}$. Para verlo, una combinación entera acotada de las raíces que distingue las inmersiones genera el cuerpo. Existe evitando un número acotado de hiperplanos en una caja entera de lado mayor que ese número. Acotando las raíces se acota el discriminante del generador y éste es múltiplo del del cuerpo. Por [Thorner–Zaman, teorema 1.1](https://msp.org/ant/2019/13-5/ant-v13-n5-p02-s.pdf#page=3) la cantidad de primos no ramificados cuyo Frobenius fija una hoja es a lo sumo $(2q_R+o(1))\operatorname{Li}(y)$, sumando sobre las clases correspondientes. Basta mayorar el término del posible cero excepcional por $\operatorname{Li}(y)$ en valor absoluto. Los dos errores relativos tienden a cero uniformemente porque el grado es acotado y el logaritmo del discriminante es $O(\log\log X)$. Excluyendo divisores del discriminante del polinomio, el test de raíz módulo p es precisamente el de Frobenius. El teorema de los números primos da al menos $(\delta_i-o(1))\operatorname{Li}(y)$ fallos. Aquí y en lo anterior los errores son uniformes en los parámetros indicados, no en R.

Quitar los primos de W, discriminantes y diferencias de desplazamientos. Su masa recíproca es $o(\log\log X)$ por Mertens y la cota sobre su producto. Para $r=2\lceil(\log\log X)^2\rceil$, $z=X^{1/(4r)}$, sea $g(p)$ la cantidad de pruebas fallidas módulo p entre los primos restantes hasta z. Son tantas clases prohibidas distintas. Por sumación parcial a partir de $\exp((\log X)^\xi)$ y haciendo $\xi$ arbitrariamente pequeño,
$$
       G=\sum g(p)/p\ge(\sum\delta_i-o(1))\log\log X,
       \qquad G=O(\log\log X).
$$
Truncar inclusión-exclusión por arriba en orden r. Por el teorema chino, cada conjunto de primos cuesta $X\prod(g(p)/p)$ con error a lo sumo $\prod g(p)$. El total de errores es $O((1+Cz)^r)\ll X^{1/3}$ para C fijo grande. La cola del producto principal normalizado es a lo sumo $\sum_{j>r}G^j/j!$, menor que cualquier potencia negativa fija del logaritmo. El producto completo es a lo sumo $e^{-G}$, como se requería.
