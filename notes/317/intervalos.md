# Sumas distintas en intervalos de centro arbitrario

**Antecedente.** [Yi Yu, proposición K](https://doi.org/10.5281/zenodo.25094311) ya aplica la criba mayor a las mismas clases para obtener acotación de las sumas positivas pequeñas a este umbral y calcular la constante. Damos la cuenta con centro arbitrario y redondeo discreto como explicación de ese método. No la contamos como mejora.

Usamos las notaciones de [divisor](divisor.md). Sea $N$ grande y $\mathcal S_N$ el conjunto de las sumas con signos, incluidos cero y los valores negativos. Para $\lambda>\kappa$ fijo y **todo** intervalo I de longitud $e^{-\lambda N}$ se tiene
$$
        (|\mathcal S_N\cap I|-1)(\lambda-\kappa)
                                  \le\kappa+o(1).                \tag{1}
$$
Afecta a sumas **distintas**. Contando representaciones, ni siquiera el origen admitiría una cota constante por las identidades de fracciones unitarias.

## Prueba

Se trata de la criba mayor de Gallagher aplicada al problema. Escribimos la cuenta para precisar la escala. Si $r=|\mathcal S_N\cap I|\ge2$, los r enteros $L_N x$ con $x\in\mathcal S_N\cap I$ son distintos. El producto de las diferencias en valor absoluto sobre parejas **ordenadas** distintas tiene logaritmo a lo sumo $r(r-1)(\log L_N-\lambda N)$.

Para k fijo, cada primo $N/(k+1)<p\le N/k$ deja a estos números en a lo sumo $A_k$ clases por el argumento de [divisor §5](divisor.md). La suma de los cuadrados de las ocupaciones menos r da un exponente de al menos $r^2/A_k-r$. Sumar sólo hasta K fijo da
$$
 r(r-1)(1-\lambda+o(1))\ \ge\
 r^2\sum_{k\le K}\frac1{k(k+1)A_k} - r\frac K{K+1}+o_K(r^2)
$$
por el teorema de los números primos. Dividiendo por $r^2$ y pasando al límite primero en N y luego en K se obtiene uniformemente
$1/r\ge 1-\kappa/\lambda-o(1)$, ya suficiente para (1).

## Refinamiento para cantidades pequeñas

Para r fijo, sea $q_k=\lfloor r/A_k\rfloor$. En la cuenta anterior se gana usando que
$x(x-1)\ge2q_k x-q_k(q_k+1)$ para ocupaciones enteras x, pues $(x-q_k)(x-q_k-1)\ge0$. Completando con clases vacías, la existencia de r valores distintos en I obliga a
$$
 \lambda\le 1-\frac{1}{r(r-1)}\sum_{k\ge1}
         \frac{2q_k r-A_k q_k(q_k+1)}{k(k+1)}+o_r(1).
$$
Sólo hay finitos sumandos no nulos porque $A_k\ge 2k+1$ usando cero y sumas de un solo término. Para ocho valores los dos primeros términos dan $\lambda\le73/84+o(1)$. A tasa $0.873$ quedan pues a lo sumo siete valores distintos cerca de cualquier centro. En el intervalo centrado en cero son a lo sumo tres positivos, por simetría. Se admite multiplicar la longitud por una constante fija, absorbida en el error.
