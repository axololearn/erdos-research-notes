# Una obstrucción para la compresión con información exterior independiente

31 de diciembre UTC. [Antecedentes](frontera.md). Se muestra que cierta versión de la compresión condicionada falla incluso si se exige que el conjunto de primos tenga su ley habitual, la información exterior se sortee independientemente de ese conjunto y los puntos que acreditan las elecciones tengan marginal dominada por Haar. El modelo es finito. No se construyen los aciertos de los enteros del problema 25.

## 1. Enunciado

Para enteros L grandes tomar un conjunto finito de primos P, todos mayores que $L^4$, tal que
$$
            L\le\sum_{p\in P}1/p\le L+L^{-4}.
$$
Existe por la divergencia de la serie. En el producto de los restos módulo esos primos, de ley uniforme $\mu$, poner $Z(x)=\{p\in P:x_p=0\}$ y
$$
                        V=\{x:|Z(x)|\le L\}.
$$
La ley $\lambda$ de $Z(x)$ incluye cada primo con probabilidad $1/p$ independientemente. Elegir $S\sim\lambda$ y, **independientemente**, una etiqueta aleatoria W con un número finito de valores. Se puede construir lo siguiente, con c positivo absoluto.

* Para cada w y cada S se da una clase módulo $\prod_{p\in S}p$ o ninguna. Escribir $U_w$ para su unión al recorrer S.
* Con probabilidad al menos c en $(W,S)$ hay clase asignada. Sobre ese suceso se puede generar un X de esa clase y perteneciente a V. La ley de X condicionada a que se haya asignado clase está dominada por $c^{-1}\mu$.
* Para todo w,
$$
                 \mu(U_w\cap V)\le \exp(-\sqrt L\log L/4).
$$

Las dos últimas propiedades son compatibles porque X puede depender de W. Incluso se puede exigir, reduciendo c, que para todo w conservado el conjunto de S asignados tenga probabilidad al menos c. Basta descartar las etiquetas de probabilidad de asignación menor que la mitad del límite inferior obtenido y renormalizar la ley de W, manteniendo su independencia de S. Así la unión de los múltiplos del sistema de cada una de esas etiquetas tiene medida al menos c.

## 2. Dos niveles de tamaños

Usar los intervalos de enteros
$$
 I=[L-\sqrt L,L],\qquad J=[L+4\sqrt L,L+5\sqrt L].
$$
Ambos tienen probabilidad separada de cero bajo la ley de $|S|$. Para verlo poner $b_p=1/(p-1)$, $B=\sum b_p=L+O(L^{-3})$. Si $k\le2L$,
$$
 \sum_{|T|=k}\prod_{p\in T} b_p=\frac{B^k}{k!}(1+O(L^{-3})).
$$
En efecto k ensayos de probabilidades $b_p/B$ repiten algún valor con probabilidad a lo sumo $\binom k2\max_p b_p/B=O(L^{-3})$. Multiplicar por $\prod_p(1-1/p)=\exp(-L+O(L^{-3}))$ y usar Stirling para obtener probabilidad de orden $1/\sqrt L$ en cada talla de los intervalos.

Para $s\in J,k\in I$, si se condiciona $|S|=s$ y se toma una k-parte uniforme T de S, su ley está dominada por dos veces la de $\lambda$ condicionada al tamaño k. Para generar S se pueden hacer s ensayos como arriba y condicionar a que sean todos distintos. Por simetría sirven los primeros k para T. El cociente de las probabilidades de distinción para k y para s es a lo sumo dos, como se requería.

## 3. Colorear y seleccionar

Tomar $H=\lceil\exp(\sqrt L\log L)\rceil$. A cada T con tamaño en I darle un color entre 1 y H al azar, uniforme e independiente. Después de fijar esta tabla, la etiqueta W contiene los siguientes datos independientes.

1. Una talla k sorteada según la ley de $|S|$ condicionada a I, en una copia independiente.
2. Un color j uniforme y un orden uniforme de todas las partes de P, también independientes.
3. Un resto $r_p$ uniforme no nulo por cada p, con independencia entre posiciones.

Para un color j definir
$$
  D_j=\{x\in V:\ \exists T\subseteq Z(x),\ |T|\in I,\quad
                      T\text{ de color }j\}.
$$
Cualquiera que sea la tabla, la media de $\mu(D_j)$ en los colores no supera
$$
        H^{-1}\sum_{k\in I}\binom Lk
           \le\exp\big\{(-1/2+o(1))\sqrt L\log L\big\},
$$
por la cota $\binom Ld\le(eL/d)^d$ cuando $1\le d\le\sqrt L$ y el término de $d=0$. Descartar los colores con masa mayor que el límite del §1. La proporción descartada es $o(1)$ por Markov.

Usar sólo $s=|S|\in J$. Si el color sirve y hay al menos $\binom sk/(2H)$ partes de talla k de S de color j, tomar entre ellas la primera T según el orden de la etiqueta. En los otros casos no asignar clase. Para S, k y j fijos el recuento antes de los descartes es binomial con esperanza $\binom sk/H$. Esta esperanza tiende uniformemente a infinito, pues $4\sqrt L\le s-k\le6\sqrt L$ y
$$
           \binom sk\ge (s/(s-k))^{s-k}
                     \ge \exp\{(2-o(1))\sqrt L\log L\}.
$$
Así en media sobre las tablas la fracción perdida por recuentos pequeños tiende a cero por Chebyshev. Fijar una tabla con probabilidad de asignación al menos $\lambda(|S|\in J)/2$.

La clase se fija poniendo cero en T y $r_p$ en $S\setminus T$. Luego $U_w\cap V\subseteq D_j$ para toda etiqueta de color admitido, y las demás no tienen clases. Para generar X completar en $P\setminus S$ con restos independientes uniformes no nulos. En particular $Z(X)=T$.

## 4. Control de la marginal y límite del modelo

Para S de talla s y k dados, la probabilidad de asignar una T concreta, contando también la posibilidad de no asignar, es a lo sumo
$$
                  \frac1H\frac{2H}{\binom sk}=\frac2{\binom sk}.
$$
En efecto sólo sirve su propio color y el orden elige uniformemente entre las partes admitidas. Por §2, la subprobabilidad de salida en T al sortear S de talla s está dominada por cuatro veces la ley de $\lambda$ a talla k. Mezclando con k de la ley indicada y s en J y dividiendo por la probabilidad de asignación se pierde como máximo el factor total $8/\lambda(|S|\in I)$. Los restos no nulos de X son independientes uniformes dado T porque la selección de T no usa los $r_p$. Se obtiene así la dominación por Haar, y por tanto el enunciado eligiendo c suficientemente pequeño.

En una eventual construcción aritmética la etiqueta tendría que leerse en los factores exteriores del módulo y sus clases tendrían que contener los enteros objetivo con sus **verdaderos** restos y con activación en el módulo. Aquí sólo se cuenta con una ley acoplada de X. Además la medida pequeña se refiere a la porción en V. La medida de V tiende a $1/2$, de modo que no se ha conseguido una sucesión de preparaciones de coste sumable ni una realización de este modelo con una sola clase para cada módulo total.
