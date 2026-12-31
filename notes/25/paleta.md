# Compresión que conserva el peso de las preparaciones binarias

30 de diciembre de 2026 UTC. Véanse los [antecedentes](frontera.md), en particular la construcción de preparaciones solapadas y las cotas anteriores con hipótesis de rango o multiplicidad. El resultado que sigue se refiere a la masa de la **unión** de las clases añadidas sobre el espacio profinito, sea cual sea su solapamiento. Para la transferencia a enteros con congruencias activadas en el módulo distinguimos las conclusiones según el cociente.

## 1. La cota periódica

Sea P un conjunto finito de primos impares, $\lambda=\sum_{p\in P}1/p$. Sea $R(x)$ el número de p en P para los que $x\bmod p$ pertenece a la paleta de dos cifras prefijadas en p, por ejemplo 0 y 1. En los enteros profinitos con medida de Haar $\mu$ poner
$$
                         T=\{x:R(x)\le2\lambda\}.
$$
Sea U cualquier unión finita de clases de congruencia, incluso con repeticiones de módulo, **sin restricción en sus cifras, primos ni exponentes**. Sea $\alpha$ la masa periódica de la unión $U_0$ de los múltiplos de sus módulos. Entonces, uniformemente en U y las paletas, para $\lambda\ge1$,
$$
                  \mu(U\cap T)\ \ge\ \alpha^2/2-O(\lambda^{-1/2}).
                                                                  \tag{1}
$$
En particular si un conjunto S de supervivientes de una preparación cumple $\mu(T\setminus S)=o(1)$, cualquier unión de clases añadidas con $\mu(U\cap S)=o(1)$ cumple $\alpha=o(1)$ cuando $\lambda\to\infty$. La condición se impone a la preparación y es importante.

## 2. Reordenación y coste de los aciertos

Trabajamos en un producto finito de coordenadas módulo potencias primas que contiene todos los módulos relevantes, también las pruebas de P. Traducir las coordenadas locales de modo que las paletas sean $\{0,a_p\}$. Para cada primo p que aparezca en U, sustituir todas las condiciones locales de las clases en p por divisibilidad por la misma potencia prima. Al fijar las demás coordenadas sólo cuentan las clases que las admiten. La nueva sección en p es vacía si no hay ninguna, y si las hay, por anidamiento tiene el tamaño de la mayor clase admitida. Es el menor tamaño posible. Además, con peso $1_T$, entre secciones de ese tamaño obtiene el peso más pequeño posible. En efecto, para p en P una clase comprimida propia está completamente en la zona de éxito, de peso mínimo. Para los restantes primos el peso no cambia con la coordenada. Si tiene todo el espacio local como sección no hay elección. Iterando se obtiene
$$
                    \mu(U\cap T)\ge \mu(U_0\cap T).              \tag{2}
$$

Sea $G$ el número de primos de P que dividen a un entero profinito uniforme. Condicionar en todos los órdenes de divisibilidad por los primos pertinentes, información que determina $G$ y $U_0$. Los aciertos distintos del cero proceden entonces de los p de P con orden cero y son ensayos independientes de probabilidad $1/(p-1)$. Pueden dominarse por una variable B independiente de todos esos órdenes, suma de Bernoulli de parámetros $1/(p-1)$ sobre **todo** P. Así
$$
             \mu(U_0\cap T)\ge
                 \mathbb E[1_{U_0}\Pr(B\le 2\lambda-G\mid G)].
$$

La media de B y su varianza son $\lambda+O(1)$, y lo mismo vale para G con sus parámetros $1/p$. En ambas sumas el tercer momento absoluto centrado de cada variable está acotado por su varianza. Por [Berry–Esseen](frontera.md), uniformemente para k entero, con $G'$ copia independiente de G,
$$
                 \Pr(B\le 2\lambda-k)=\Pr(G'\ge k)+O(\lambda^{-1/2}).
                                                                  \tag{3}
$$
En efecto ambas probabilidades difieren de $\Phi((\lambda-k)/\sqrt\lambda)$ en ese orden. El cambio de centro en una cantidad acotada cuesta $O(\lambda^{-1/2})$ y el cambio relativo de escala $1+O(1/\lambda)$ cuesta $O(1/\lambda)$ por acotación de la densidad normal multiplicada por el argumento. La unidad de los redondeos queda incluida.

Tomar $G'$ del segundo punto en dos muestras profinitas independientes x,y. Entonces
$$
 \Pr(x\in U_0,\ G(y)\ge G(x))\ge
 \Pr(x,y\in U_0,\ G(y)\ge G(x))\ge \alpha^2/2
$$
por intercambio de las muestras. Junto a (2) y (3), esto demuestra (1).

## 3. Preparación del modelo de padres solapados

En la [construcción publicada en la wiki](https://erdosproblems.ai/wiki/research/erdos_25/overlapping_parent_preparations), P son los primos impares hasta z. Se usan paletas 0 y 1, $k=\lfloor\lambda\rfloor$ y $b=\lceil2\lambda+4\sqrt\lambda\rceil$. Por cada conjunto de k primos se toma su producto como módulo con probabilidad $2^k/\binom bk$ y se elige de forma independiente y uniforme la cifra 0 o 1 en ellos. También se permite la variante de descartar los módulos por encima de z. Sea S el conjunto que evita la unión periódica de estas clases. Para cualquier x en T de §1,
$$
       \Pr(x\notin S)\le\frac{\binom{\lfloor 2\lambda\rfloor}k}{\binom bk}
                     \le (3/4)^{4\sqrt\lambda}
$$
para $\lambda$ grande por el cociente de dos binomiales consecutivos. Por esperanza y Markov, con probabilidad tendiente a uno $\mu(T\setminus S)=o(1)$, tanto para el modelo completo como para el truncado. Esta conclusión no restringe las decisiones posteriores sobre U, que puede depender de la preparación completa. Se aplica también a realizaciones deterministas que cumplan la cota necesaria de $\mu(T\setminus S)$. El mero aserto de existencia de muchos padres no implica esa cota para cualquier realización.

## 4. Transferencia a cocientes acotados

Sea X el final de una época. Cada módulo $q\le X$ aparece ahora a lo sumo una vez en U. Sea A la familia de esos módulos. Se tiene
$$
      \alpha\ \ge\
      \prod_{p\le X}(1-1/p)\sum_{q\in A}\frac1q ,
$$
pues el suceso de tener exactamente los órdenes de q en cada primo hasta X está incluido en $U_0$ y estos sucesos son disjuntos. Por Mertens y (1),
$$
 \frac1{1+\log X}\sum_{q\in A}\frac1q
       \ll\left(\mu(U\cap S)+\mu(T\setminus S)+\lambda^{-1/2}\right)^{1/2}.
                                                               \tag{4}
$$
Los enteros n hasta X eliminados por al menos una de las clases de U en la zona $q\le n\le Kq$ cuestan como máximo $1+\log K$ veces el lado izquierdo, en masa armónica dividida por $1+\log X$. Se usa $\sum_{1\le t\le K}1/(a+tq)\le (1+\log K)/q$ para $0\le a<q$. La estimación incluye **todos** esos enteros, incluso los que no sobrevivían a la preparación y los alcanzados por varias clases.

Por tanto si el incremento en masa periódica de las clases añadidas es $o(1)$ y $\mu(T\setminus S)=o(1)$, ninguna etapa de este tipo con $\lambda\to\infty$ da masa logarítmica positiva mediante cocientes acotados. Se admiten todos los cortes X, clases añadidas de rango arbitrario y cualquier número de clases solapadas en un mismo punto. Esto incluye los padres de rango $\lfloor\lambda\rfloor$ de la wiki. La restricción sobre los cocientes impide deducir la imposibilidad de tales preparaciones en general.

## 5. El perfil óptimo y la razón del cuadrado

Para una paleta de tamaño fijo $h\ge2$ en cada primo $p>h$ de P, contar de nuevo los aciertos R. Poner $T_c=\{R\le h\lambda+c\sqrt\lambda\}$ para cualquier c fijo real. Entonces
$$
 \mu(U\cap T_c)\ \ge\
       \int_0^\alpha\Phi\left(\frac{c+\Phi^{-1}(u)}{\sqrt{h-1}}\right)du
                       -O_h(\lambda^{-1/2}).                         \tag{6}
$$
Aquí $\Phi$ es la función de distribución normal estándar. El error absoluto puede tomarse uniforme en c. Para cada $\alpha_*\in[0,1]$ hay uniones que consiguen $\alpha=\alpha_*+O(\lambda^{-1/2})$ y en (6) la igualdad salvo error $O_h(\lambda^{-1/2})$. Al poner $h=2$ y $c=0$ se recupera el valor $\int_0^\alpha u\,du=\alpha^2/2$.

Repetir la compresión de §2, haciendo que cero pertenezca a la paleta de cada p tras la traslación. Para la unión comprimida la estimación que necesitamos es bilateral. Condicionar otra vez en los órdenes de divisibilidad. En los primos que no dividen al punto las probabilidades adicionales son $(h-1)/(p-1)$. Escribir
$$
       V=\sum_{p\in P,\ p\mid x}\frac{h-1}{p-1}.
$$
Su esperanza es $O_h(1)$. La suma condicional de aciertos adicionales tiene media y varianza $(h-1)\lambda-V+O_h(1)$. Si $V\le (h-1)\lambda/2$, Berry–Esseen y las mismas comparaciones de medias y escalas de §2 muestran que la probabilidad condicional de $T_c$ difiere de
$$
       \psi(Z)=\Phi\left(\frac{c-Z}{\sqrt{h-1}}\right),
          \qquad Z=(G-\lambda)/\sqrt\lambda,
$$
en $O_h((1+V)/\sqrt\lambda)$, uniforme en G y c. La excepción sobre V cuesta $O_h(1/\lambda)$ por Markov. Integrando y usando que $U_0$ está determinado por esos órdenes, la medida de $U_0\cap T_c$ es
$$
                      \mathbb E[1_{U_0}\psi(Z)]+O_h(\lambda^{-1/2}).
$$

Entre los conjuntos de masa $\alpha$, el mínimo de esa esperanza se toma en los mayores Z por monotonía decreciente de $\psi$, permitiendo una parte del último nivel. Si N es normal estándar, las funciones de distribución de $\psi(Z)$ y de $\psi(N)$ difieren uniformemente en $O(\lambda^{-1/2})$ por Berry–Esseen y monotonía, también al tomar límites laterales. Para una variable W en $[0,1]$ el mínimo fraccionario análogo es $\int_0^1(\alpha-\Pr(W\le t))_+\,dt$, integrando sus colas en el conjunto de los valores más pequeños de W. El error al cambiar de $\psi(Z)$ a $\psi(N)$ es pues $O(\lambda^{-1/2})$. Para la variable normal se integra sobre la cola superior de masa $\alpha$ y el cambio $u=1-\Phi(N)$ da (6).

Para alcanzar el límite usar $U_0=\{G\ge k\}$, unión de las clases cero en todos los productos de k primos de P, con la convención de unión vacía si $k>|P|$. Los saltos en las probabilidades son $O(\lambda^{-1/2})$ por la cota de distribución normal, así que un k logra la masa requerida con ese error. Para las paletas iniciales sin cero trasladar la clase mediante el resto chino, con una misma cifra distinguida en cada primo. Para esta construcción la reordenación en los niveles de Z ya tiene exactamente la forma del mínimo.

## 6. Solución exacta del problema finito de pesos

Sea $w(A)$ una función en $[0,1]$ no creciente bajo inclusión de subconjuntos de P. En lugar de $1_{T_c}$ usar el peso $w(A(x))$ con $A(x)$ el subconjunto de aciertos. Las paletas locales pueden tener tamaños $h_p$ distintos entre 1 y p. Sean B y C subconjuntos aleatorios independientes, con inclusiones independientes de probabilidades $1/p$ y $(h_p-1)/(p-1)$, respectivamente. Poner $f(B)=\mathbb E_C w(B\cup C)$. Para uniones finitas de clases con $\mu(U_0)\ge a$, permitiendo módulos con cualquier factor primo, el ínfimo de $\int_U w(A(x))\,d\mu(x)$ es
$$
                    \int_0^1 (a-\Pr(f(B)\le t))_+\,dt .             \tag{7}
$$
El término se expresa por un cálculo en la paleta finita. No se requiere un teorema límite.

En efecto, comprimir hacia un valor distinguido de cada paleta como en §2 reduce la integral. Al trasladar las clases comprimidas a cero y condicionar en los órdenes, el valor medio del peso es precisamente $f(B)$ para B el conjunto de p de P que dividen al punto. La cota inferior es la misma integración de colas de §5. A la inversa $f(B)$ decrece bajo inclusión, así que las dos condiciones $f(B)<t$ y $f(B)\le t$ se realizan por uniones de múltiplos de productos de primos de P. Elegir t de modo que las probabilidades de esas dos condiciones encierren a. Para el empate se añade un ensayo independiente E que sea una unión de múltiplos de primos ajenos a P. Se toma la condición estricta o bien la no estricta junto con E. Esto sigue siendo una unión de múltiplos. Se ajusta la probabilidad de E por arriba a la fracción necesaria con precisión arbitraria, acumulando primos desde uno suficientemente grande. Los saltos son arbitrariamente pequeños y la divergencia de la suma de los recíprocos permite alcanzar cualquier valor menor que uno. Para los valores cero y uno se omite el ensayo y se toma directamente una de las condiciones. Tras la traslación a las paletas iniciales el coste se aproxima al indicado. Esta optimización es sobre familias finitas sin límite previo de módulo. No se garantiza un ínfimo alcanzado con un número fijado de clases.

El [control finito](../../experiments/25/fibers.py) compara la integral comprimida con (7) en 1920 familias que eligen una clase o ninguna para cada uno de 3, 5, 7, 9. La paleta es binaria en 3, 5, 7 y el corte se hace en el número medio de aciertos. Los lemas [compress y two de Lean](lean.md) comprueban otros dos pasos finitos de §2.
