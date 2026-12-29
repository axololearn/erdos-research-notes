# Una partición fija para muchas elecciones posteriores de marcas y proyecciones

29 de diciembre de 2026 UTC. Corolario propuesto de [la prueba de recortes](recortes.md). Se mantiene el patrón modular B de k elementos en G con los mismos d, M y E. Los coeficientes de la proyección entera pueden elegirse después de la partición. El resultado garantiza que existe una partición adecuada, sin afirmar que cualquier partición prefijada funcione.

## Enunciado

Fijar $0<\varepsilon<1/6$ y enteros $s,b$ con $k^{2/3+\varepsilon}\le s\le k$, $1\le b\le k$. Definir

$$
a=1+\lceil\log_2(k/s)\rceil,\qquad b/a\to\infty.
$$

Existe una partición de B en $\lfloor k/b\rfloor$ clases de tamaños entre b y 2b tal que se cumple lo siguiente simultáneamente.

* Elegir cualquier unión X de esas clases con $|X|\ge s$.
* Elegir cualquier automorfismo afín F de G, tomar representantes en Ω y aplicar cualquier forma lineal entera L, siempre que $L(F(B))$ tenga k elementos y sea Sidon en los enteros.
* Elegir cualquier conjunto de Sidon A de n enteros que contenga una traslación de $L(F(X))$.

Para todas estas elecciones vale

$$
Q(A)\gg_{d,\varepsilon}
\left(\frac{k}{n}\right)^2
\min\{\log(1/E),\ \log(b/a)\}.
\tag{8}
$$

Se puede tomar una partición uniformemente aleatoria con tamaños prefijados equilibrados. La propiedad se cumple con probabilidad tendente a uno. Al final se indica una regla determinista finita. Cuando s es una proporción positiva de k basta que b crezca, por despacio que sea. Para $s=\lceil k^{2/3+\varepsilon}\rceil$ basta $b/\log k\to\infty$. Con $b\ge k^\eta$ para η fijo positivo se conserva la tasa de [la muestra individual](recortes.md), con constante que puede depender de η.

## Prueba

Barajar las k etiquetas y repartirlas en $g=\lfloor k/b\rfloor$ clases de tamaños $\lfloor k/g\rfloor$ o $\lceil k/g\rceil$, elegidos antes para que sumen k. Están entre b y 2b porque $b\le k/g<2b$. Restringir las escalas diádicas de la nota previa a

$$
\delta_* = \max(E^{\varepsilon/(2d)},\sqrt{a/b})\le \delta\le\delta_0.
$$

Como $\delta_*\to0$, el número de escalas es al menos una constante por el mínimo de (8). Para una elección fija de j clases, X es uniforme del tamaño que suman, digamos $\alpha k$. Si $\alpha k\ge s$, la prueba anterior para este tamaño concreto sirve por condicionamiento en la moda binomial. En particular, para F y L fijos, escribiendo $R=\operatorname{diam}L(F(B))$ y $\rho=R/M$, tenemos las siguientes probabilidades de fallo.

1. La muestra omite una de las cajas de esquina de proporción lateral al menos 1/4 con probabilidad a lo sumo $O_d((k+1)\exp(-c_d\alpha k))$. Se toman todas las $2^d$ esquinas y así se cubren todos los signos de los coeficientes de L.
2. Si $\delta\rho\le1$, la existencia de un conjunto de Sidon P de $m=\lceil K\delta\rho k\rceil$ elementos de diámetro a lo sumo $\delta R$ sin ninguna diferencia no nula compartida con $L(F(X))$ tiene probabilidad a lo sumo $(k+1)\exp(-c_d\alpha m)$. Esto es exactamente lo descartado en el paso 5 de [recortes.md](recortes.md) por los grafos de las muestras de P. La enumeración no exigía conocer una extensión de antemano. Como $\rho\gg1$, el exponente en valor absoluto es $\gg\alpha\delta k$. Para $\delta\rho>1$ basta la cota determinista para cualquier P en ese intervalo, por unicidad de sus diferencias.

La uniformidad en F y L tiene coste polinómico en k. En efecto, hay a lo sumo $M^{d+1}$ automorfismos afines porque basta especificar la traslación y las imágenes lineales de d generadores. Para el segundo evento solamente se necesitan $R\le M/\delta_*$. Por las cajas de esquina del patrón completo, $\sum_i|a_i|(m_i-1)\le 2R$, donde $a_i$ son los coeficientes de L. Omitiendo factores triviales, hay como máximo $(1+4M/\delta_*)^d$ posibilidades. Es polinómico pues $M\asymp k^2$ y $\delta_*\gg k^{-\varepsilon/(2d)}$. Las formas restantes sólo requieren el primer evento.

Finalmente, para un tamaño j viable se tiene $jb\le\alpha k\le 2jb$ y $j\ge s/(2b)$. Por tanto

$$
\binom gj\le (eg/j)^j\le (2ek/s)^j=\exp(O(ja)).
$$

El coste total de la unión sobre los dos fallos, las proyecciones, las escalas y todas las uniones de clases es a lo sumo

$$
k^{O_d(1)}\sum_{s/(2b)\le j\le g}
\exp(O(ja)-c j b\delta_*).
$$

Aquí $b\delta_*/a\ge\sqrt{b/a}\to\infty$ y $jb\delta_*\ge s\delta_*/2\gg k^{2/3+\varepsilon-\varepsilon/(2d)}$. La expresión tiende a cero. La presencia de ambas esquinas da $\operatorname{diam} A\ge R/2$. Si hubiera más de $O(\delta\rho k)$ marcas en un intervalo de longitud $\delta R$, las de la muestra ya estarían acotadas por la estimación de cajas y las restantes darían el conjunto P excluido. Se obtiene el coste $\gg M$ por escala igual que en la nota anterior. Esto prueba (8).

## Regla determinista

Para ε racional se pueden determinar las escalas mediante comparaciones enteras. Para cada partición equilibrada, exigir la presencia de todas las esquinas en las elecciones viables y calcular el máximo de $|P|/(\delta\rho k)$ entre los casos del punto 2, permitiendo tamaños variables en P y tomando cero si no hay casos. Para enumerar P basta trasladar su mínimo a cero y explorar subconjuntos de $[0,M]$, ya que $\delta R\le M$. Se puede imponer el límite $|a_i|\le2M/\delta_*$ a cada coeficiente no trivial según lo demostrado. Escoger una partición que minimice el máximo y desempatar por el orden lexicográfico de las etiquetas. Para k grande existe una candidata con máximo acotado por K más un error de redondeo acotado, por la prueba anterior. No se necesita conocer K para definir esta elección. Esta búsqueda finita no tiene una garantía de eficiencia.

El tamaño mínimo b exigido por el recuento sólo es una condición suficiente. No se descartan recortes excepcionales deterministas que dividan esas clases.
