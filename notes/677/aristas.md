# Muchos factores grandes compartidos, incluso a alturas intermedias

30 de diciembre de 2026 UTC. [Problema 677](frontera.md). Se tiene un resultado sobre cualquier pareja de bloques, que conviene separar de su aplicación al problema de Erdős.

## 1. Enunciado

Sean $m\ge n+k$, $n\ge0$, $k\ge2$ enteros. Poner
$$
  H=\log_k(m+k),\qquad
  b_{ij}=\prod_{p>k}p^{v_p(\gcd(n+i,m+j))},\quad
  w_{ij}=\log_k b_{ij}\quad (1\le i,j\le k)
$$
con p primo. Son los pesos de las aristas del grafo de primos grandes, llamado $H_k^{\rm rough}$ por [Cheung](https://doi.org/10.5281/zenodo.25294912). Las celdas con $b_{ij}>1$ se llaman activas. Cada primo mayor que k actúa en una sola celda a lo sumo. Se tiene $0\le w_{ij}\le H$ y la suma de pesos de una fila o columna no supera H.

**Resultado para el 677.** Si $M(m,k)=M(n,k)$, entonces, uniformemente para k suficientemente grande,
$$
    \#\{(i,j):b_{ij}>1\}\gg k\min(k,\sqrt H).                    \tag{1}
$$
Hay al menos esa cantidad, en orden de magnitud, de primos distintos mayores que k que dividen el mcm común. Esto no se sigue de una cota para el número de celdas con máximo común divisor mayor que uno, donde un único primo pequeño puede aparecer en muchas celdas.

**Estimación de concentración.** Para bloques cualesquiera como arriba con $H\ge16$, y para $D$ potencia de dos con $16\le D\le\min(k,\sqrt H)$,
$$
 \sum_{(i,j)\notin E,\ w_{ij}>16H/D} w_{ij}
                         \ll H k^{2/3}D^{1/3}.                    \tag{2}
$$
E es la intersección de la rejilla de índices con la recta que pasa por $(-n,-m)$ y al menos dos puntos de la rejilla, o el vacío si no existe tal recta. En este rango hay a lo sumo una. En caso de igualdad de mcm, E tiene a lo sumo $1+O(k/(H\log k))$ puntos.

En particular, a lo largo de hipotéticas coincidencias con k y H tendiendo a infinito, toda la masa salvo $o(kH)$ procede de celdas con $w_{ij}=o(H)$, en el sentido de que se puede tomar un umbral que es $o(H)$ en (2) y sumar también la excepción E. La [cota cuadrática](energia.md) da mucho más detalle en el rango $H/k^2\to\infty$. Aquí no se exige $H\gg k^2$.

## 2. Las celdas pesadas están en una curva

Sea $16\le d\le\min(k,\sqrt H)$ entero. Los puntos con $w_{ij}>16H/d$ están en una curva de grado a lo sumo $d-1$. Si no, sus vectores de evaluación en los monomios de grado menor que d abarcarían las
$r=d(d+1)/2$ dimensiones. Tomar r puntos B con esas filas independientes.

Al pasar a grado a lo sumo d, el punto $P=(-n,-m)$ da una fila adicional independiente. En efecto, para un punto de B tomar el polinomio de grado menor que d que vale uno allí y cero en los otros. Si no se anula en P, al multiplicarlo por la diferencia entre la primera variable y la primera coordenada de aquel punto se consigue un separador. Si todos se anulasen en P, se restaría de uno su suma. En ambos casos hay independencia.

Elegir un menor cuadrado no nulo de las $r+1$ filas en los monomios de grado a lo sumo d. Restar la fila de P a las demás. En la fila de $(i,j)$ todas las entradas quedan divisibles por $b_{ij}$. Por tanto el logaritmo en base k del valor absoluto del determinante supera $16 r H/d\ge8d H$. Pero desarrollándolo antes de las restas se obtiene a lo sumo
$$
    \log_k((r+1)!)+dr+dH\le 4dH .
$$
Aquí $r\le d^2\le H$ y $r+1\le k^3$. Es la contradicción. Los menores usados son enteros, luego la curva puede tomarse con coeficientes racionales. No hay que estimar su altura.

## 3. Puntos de los factores no lineales

Usamos la siguiente estimación elemental para la unión de las componentes no lineales de una curva de grado a lo sumo d. En $[1,k]^2$, con $1\le d\le k$, hay
$$
                    O(d^{4/3} k^{2/3})                            \tag{3}
$$
puntos enteros en esas componentes. Damos la prueba para explicitar la uniformidad. El único insumo algebraico es [Bézout para curvas planas](https://people.math.ethz.ch/~kowalski/bezout.pdf).

Para una componente irreducible compleja de grado $e\ge2$, si su conjugada es distinta, los puntos reales pertenecen a la intersección y son a lo sumo $e^2$. En otro caso el polinomio se puede tomar real, dividiendo por uno de sus coeficientes no nulos. Sea $R=(k/e)^{1/3}$. Cubrir el cuadrado por una cuadrícula de cuadrados de lado R. Sólo $O(ek/R+e^2)$ cuadrados pueden tener puntos de la curva. En efecto, las rectas de la cuadrícula contienen en total $O(ek/R)$ intersecciones, contando como mucho cuatro cuadrados por punto. Dentro de un cuadrado que no tenga contacto con la frontera, tomar un punto de la curva donde se maximiza la primera coordenada si el conjunto real allí es no vacío. En ese punto se anula la derivada parcial en la segunda variable, también si es singular. Esta derivada no es idénticamente cero ni comparte factor con el polinomio. Así hay a lo sumo $e(e-1)$ de esos cuadrados.

Contar un punto entero por cuadrado ocupado. Cada punto entero adicional da una pareja de puntos distintos en el mismo cuadrado con diferencia entera no nula de tamaño máximo a lo sumo R en cada coordenada. Se puede asignar cada punto a un solo cuadrado si está en la frontera. Para cada diferencia hay a lo sumo $e^2$ parejas por Bézout entre la curva y su trasladada. En efecto, si fueran la misma, sus ecuaciones diferirían por una constante multiplicativa, uno por el término de grado máximo. La periodicidad polinómica implicaría que el polinomio es constante a lo largo de la dirección y depende sólo de una coordenada lineal, imposible para un polinomio irreducible sobre los complejos de grado mayor que uno.

En total se obtienen $O(ek/R+e^2+e^2R^2)=O(e^{4/3}k^{2/3})$ puntos. Sumar sobre las componentes usando $\sum e^{4/3}\le d^{4/3}$ prueba (3).

## 4. Rectas y suma por niveles

Una recta con al menos dos puntos de la rejilla tiene una ecuación entera $A i+B j+C=0$ con $|A|,|B|\le k$, $|C|\le 2k^2$. Si no contiene P, los $b_{ij}$ a lo largo de la recta son coprimos dos a dos y todos dividen $-A n-B m+C\ne0$. La suma de los pesos sobre ella es por tanto a lo sumo $H+3$. Una recta que no tenga dos puntos en la rejilla cuesta a lo sumo H.

Dos rectas distintas de este tipo con dos puntos cada una no pueden pasar por P, pues la regla de Cramer daría $m\le4k^3$, contrario a $H\ge16$. La recta excepcional, si existe, tiene pendiente racional reducida $s/t=(m+j)/(n+i)>1$, con $s,t$ enteros positivos, así que $|E|\le1+(k-1)/s\le(k+1)/2$.

Para cada potencia de dos $16\le d\le D$ tratar las celdas
$$
             16H/d<w_{ij}\le 32H/d .
$$
Las de los factores lineales fuera de E tienen peso total $O(dH)$. Por (3) las de los demás factores suman $O(Hk^{2/3}d^{1/3})$. La suma de estos límites es geométrica, dominada por el último, y las bandas abarcan todos los pesos mayores que $16H/D$. Esto prueba (2).

## 5. Aplicación a la igualdad de mcm

Por conteo de múltiplos de potencias de primo se tiene $P_k(m)/M(m,k)\mid (k-1)!$. En efecto al aparecer una potencia q más de una vez el número de apariciones menos una no pasa de $\lfloor (k-1)/q\rfloor$. Por ello
$$
 \sum w_{ij}\ \ge\ k\log_k m-k-\pi(k)H,                            \tag{4}
$$
pues en caso de igualdad las potencias máximas de los primos mayores que k del segundo bloque aparecen todas en las celdas. Se retiraron las potencias de los primos de hasta k, de tamaño a lo sumo $m+k$ cada una.

Para $H\ge16$ y k suficientemente grande (4) es al menos $.8kH$, ya que $m\ge (m+k)/2$ y $\pi(k)=o(k)$. Fuera de E quedan al menos $.25kH$. Si E no es vacío toda potencia prima de una celda externa divide un entero no nulo $s(n+i)-t(m+j)$ de valor absoluto a lo sumo $2sk$, por comparación con una de las celdas alineadas. El producto de todos los $b_{ij}$ externos divide entonces $L_{2sk}\le4^{2sk}$, por la cota elemental de la [colección citada en frontera](frontera.md). Se deduce $s\gg H\log k$, como se había anunciado. El argumento de separar los términos alineados tiene como antecedente [Kapre, lema 3](https://hexagonmath.org/pdf/2612.05245v1#page=1).

Tomar D la mayor potencia de dos que no supera $\min(c k,\sqrt H)$, con c absoluto suficientemente pequeño para que el miembro derecho de (2) sea a lo sumo $.125kH$. Cuando $D\ge16$, las celdas con pesos entre cero y $16H/D$, excluyendo cero, aportan al menos $.125kH$. Su cantidad es al menos $kD/128$, como se quería en (1).

Para H acotado basta una cota lineal. Si $H\le3/2$, el [teorema 1 de Baker, Harman y Pintz](https://www.cs.umd.edu/~gasarch/BLOGPAPERS/BakerHarmanPintz.pdf#page=1) da un primo en el bloque posterior para k grande, pues $(m+k)^{.525}<k$. Un primo así no divide al mcm anterior. Para $3/2<H<256$, la desigualdad (4), usando $\log_k m\ge H-\log_k 2$, ya da $\gg kH$. Cada celda aporta a lo sumo H. Esto termina la prueba.

## 6. Alcance y verificaciones

Se contrastaron los trabajos de [frontera](frontera.md) y búsquedas por *Erdős 677*, *gcd grid*, *large prime factors*, *rough graph*, *shared factors*, *determinant method*, *lattice points*, *Bombieri–Pila* y *Bézout*. En el gráfico de Cheung las cotas de densidad por inclusión y exclusión se refieren a las celdas con algún factor común, aun pequeño. Allí también hay cotas lineales por grados para otros soportes y [estimaciones por celdas](energia.md) en alturas extremas. No localicé la cota (1) en el rango de crecimiento intermedio. El método del determinante y el conteo en curvas tienen una literatura más amplia, por ejemplo [Binyamini, Cluckers y Novikov](https://arxiv.org/abs/2302.04209). Aquí se prueba directamente la estimación más elemental que se necesita en el argumento.

En [P677Minor](../../lean/Erdos/P677Minor.lean), subtract demuestra la divisibilidad del determinante por el producto de los factores asignados a las filas tras restar la fila del centro. No se exige coprimalidad en ese paso. minor lo prueba para una matriz de monomios bajo las congruencias de las dos coordenadas. mass comprueba el límite por el factorial multiplicado por los máximos de filas. El resto del argumento, incluida la elección de un menor no nulo y el conteo en las curvas, está en papel.

[Ensayo en Python](../../experiments/677/menores.py) · [Salida](../../experiments/677/menores.txt) · [Primera revisión](../review-677-curvas.md) · [Segunda revisión](../review-677-menores.md).

En el ensayo se fuerzan factores primos en los nodos de un triángulo mediante congruencias simultáneas. Después se calculan todos los factores grandes comunes en esos nodos y se verifica la identidad del determinante por división exacta de filas. Se comparan dos cálculos del determinante. En estas muestras no se requiere el umbral asintótico del §2 ni se pretende que haya igualdad de mcm.
