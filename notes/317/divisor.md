# Umbral exacto para los argumentos por un divisor fijo

30 de diciembre de 2026 UTC. [Antecedentes](frontera.md). La constante que aparece en la proposición K de [Yi Yu, proposición K](https://doi.org/10.5281/zenodo.25094311) para contar valores pequeños mediante la criba mayor vuelve a aparecer aquí con una interpretación distinta, como límite óptimo para todo divisor fijo polinómico en el sentido preciso de (1). En esta sección se permite cualquier polinomio racional en las observaciones de uno o varios cortes. La obstrucción que probaremos es a un tipo de argumento, sin concluir ninguna de las dos preguntas de Erdős y Graham.

## 1. Enunciado

Sea $\mathcal S_n$ el conjunto de todas las sumas $\sum_{j=1}^n\delta_j/j$ con $\delta_j\in\{-1,0,1\}$. Incluye el cero. Poner $A_k=|\mathcal S_k|$ y
$$
      \kappa=1-\sum_{k=1}^\infty\frac1{k(k+1)A_k}.
$$

Para cortes $n_1,\ldots,n_r\ge N$ y un dominio finito
$\Omega\subseteq\prod_i\mathcal S_{n_i}$, llamo divisor fijo $D$ de $P\in\mathbb Q[X_1,\ldots,X_r]$ al generador positivo del subgrupo aditivo generado por sus valores en $\Omega$. Supongo que hay un valor no nulo, lo que se garantizará en la prueba. En particular
$$
        \log D=\sum_p\min_{x\in\Omega}v_p(P(x))\log p,
$$
con $v_p(p)=1$ y $v_p(0)=+\infty$.

**Teorema.** Sea P no constante con término principal lexicográfico $c X^\alpha$, usando $X_1$ primero y el mayor exponente en cada paso. Supóngase
$$
 \alpha_i\le\exp(\sqrt{n_i}/3)
$$
y que para ciertos intervalos $I_i\subseteq[-1/2,1/2]$ de longitudes al menos $\exp(-\sqrt{n_i}/3)$ se cumple
$$
             \Omega\supseteq\prod_i(\mathcal S_{n_i}\cap I_i).
$$
Entonces, uniformemente al crecer N, sin límite sobre r,
$$
 \log(D/|c|)\le-(\kappa-o(1))\,W,\qquad W=\sum_i n_i\alpha_i.       \tag{1}
$$
La constante es óptima incluso sobre el dominio de sumas estrictamente positivas y estrictamente decrecientes, con cortes distintos. En §§4–5 damos la interpretación para las pruebas de cotas exponenciales y la optimalidad.

## 2. Progresiones dentro de intervalos

Fijar n grande y formar
$$
      b=2^{\lfloor\log_2\sqrt n\rfloor},\qquad
      R=\prod_{2<\ell\le\sqrt n,\ \ell\text{ primo}}\ell,\qquad
      Q=bR.
$$
Se tiene $\log Q\sim\sqrt n$ por el teorema de los números primos. Para todo entero m con $|m/Q|\le3/4$, se puede representar $m/Q$ usando sólo denominadores potencias de dos hasta b y sus productos por uno de los primos de R.

En efecto, por cada tal primo elegir $|u_\ell|\le(\ell-1)/2$ con $u_\ell R/\ell\equiv m\bmod\ell$. Así
$$
       m/R=u+\sum_{\ell\mid R,\ \ell\text{ primo}}u_\ell/\ell
$$
con u entero y $|u|\le3b/4+\pi(\sqrt n)/2<b$. También $|u_\ell|<b$. Dividir por b y desarrollar en binario los valores absolutos, recuperando el signo, da la representación. Todos los denominadores caben hasta n, sin repeticiones porque la parte impar identifica el sumando.

Sea I uno de los intervalos del teorema para este n y $0\le d\le\exp(\sqrt n/3)$ entero. Hay en I al menos $d+1$ puntos consecutivos de la malla $Q^{-1}\mathbb Z$. Lo mismo ocurre con la malla trasladada en $a/p$ cuando $p>\sqrt n$ es primo y $a\in\mathcal S_{\lfloor n/p\rfloor}$ con $p\le n$. El desplazamiento es $o(1)$ uniformemente por la cota armónica. Dichos puntos trasladados también son sumas admisibles porque $a/p$ sólo usa denominadores múltiplos de p.

## 3. Interpolación en cada primo

Fijar K entero positivo. Para cada p elegiremos $d+1$ nodos distintos $z_j$ en $\mathcal S_n\cap I$. Si $p\notin(n/(K+1),n]$, basta una progresión de §2 sin trasladar. Para cada j se cumple
$$
 \sum_{l\ne j} v_p(z_j-z_l)
      = v_p(j!(d-j)!)-d v_p(Q)\le v_p(d!)
$$
numerando desde cero.

En el caso restante, $k=\lfloor n/p\rfloor\le K$ y $p>\sqrt n$ para n suficientemente grande en función de K. Los $A_k$ valores racionales de $\mathcal S_k$ tienen denominadores invertibles y son distintos módulo p, por finitud. Distribuir los $d+1$ nodos entre los $A_k$ trasladados de §2 tan equitativamente como sea posible, usando puntos consecutivos en cada uno. Dos nodos en distintos trasladados difieren con valuación exactamente $-1$, porque p no divide Q. En el grupo de un nodo hay a lo sumo $\lfloor d/A_k\rfloor$ nodos más. Con ellos se aplica el mismo cálculo de los factoriales y, por tanto,
$$
        \sum_{l\ne j}v_p(z_j-z_l)
                 \le v_p(d!)-d(1-1/A_k).
$$
Denotar por $E_p(n,d)$ el mayorante obtenido, con la resta sólo en este segundo caso. Estas cantidades tienen soporte finito en p.

Aplicar ahora la interpolación de Lagrange en $X_1$ con $d=\alpha_1$. Su coeficiente de grado d se expresa como
$$
 \sum_{j=0}^d \frac{P(z_j,X_2,\ldots,X_r)}
                         {\prod_{l\ne j}(z_j-z_l)}.
$$
Iterar sobre este coeficiente y así en cada variable, tomando siempre $d=\alpha_i$ de acuerdo con el orden lexicográfico. Aunque los polinomios tras la primera evaluación puedan contener potencias mayores de las variables siguientes, la extracción sólo se aplica al coeficiente ya sumado, cuyo grado en la siguiente variable sí es el correcto. Por linealidad, al final c es combinación de valores en el producto de los nodos, con coeficientes de valuación al menos $-\sum_i E_p(n_i,\alpha_i)$. Por tanto hay un valor no nulo y
$$
             v_p(D)\le v_p(c)+\sum_i E_p(n_i,\alpha_i).
$$

Por el teorema de los números primos
$$
 \sum_p E_p(n,d)\log p
   =\log(d!)-dn\left(\sum_{k=1}^K\frac{1-1/A_k}{k(k+1)}
                 +o_K(1)\right).
$$
El factorial cuesta a lo sumo $d\sqrt n/3$ incluso para $d=0$. Tras sumar en i, usar $\sum_p v_p(c)\log p=\log |c|$ y hacer K arbitrariamente grande, queda (1). Se elige K antes de exigir N grande. La uniformidad respecto de r viene de la normalización por W.

## 4. Alcance exacto de la obstrucción

Considerar una prueba que deduce una contradicción mediante los dos pasos siguientes.

* Obtener que $P(x)\ne0$ y que todo valor no nulo en $\Omega$ tiene módulo al menos D, usando divisibilidad. Se permiten simultáneamente todos los primos, sus potencias y cualquier coeficiente racional dependiente de los cortes.
* Probar en la región real de tamaños propuesta que $|P(x)|<D$.

Si esa región contiene una caja de intervalos de longitudes al menos $e^{-\lambda n_i}$ con $\lambda<\kappa$ fija, no es posible el segundo paso para N grande. En cada intervalo de longitud l y para $d=\alpha_i\ge1$ usar $d+1$ puntos igualmente espaciados en un segmento interior de longitud $l/2$. En la extracción por interpolación la suma de valores absolutos de los coeficientes está acotada por
$$
               (2d/l)^d\frac{2^d}{d!}\le(4e/l)^d.
$$
Para $d=0$ usar un punto. Por el mismo procedimiento iterativo el supremo en la caja es al menos $|c|\exp(-\lambda W-O(W/N))$, que supera D por (1).

Por ejemplo, si los cortes son enteros distintos y crecientes, la región $0<x_i\le C2^{-n_i}$ con $x_i>x_{i+1}$ y C constante positiva contiene tal caja usando en cada intervalo desde $3/4$ hasta 1 de su tope y cualquier $\log 2<\lambda<\kappa$. Aparte, el dominio aritmético de todas las sumas positivas estrictamente decrecientes admite el producto requerido en (1) cuando r es, por ejemplo, polinómico en N. Basta tomar intervalos disjuntos de longitud $1/(4r)$ en $(0,1/2]$.

Aquí es esencial que el dato aritmético se pruebe en un dominio grande y el dato real en una región separada. Quedan fuera del resultado las pruebas que exploten la minimalidad aritmética, las que condicionen la divisibilidad al tamaño muy pequeño, la selección de polinomios según los dígitos cuando se pierda la caja requerida y las que combinen muchos límites reales sobre regiones distintas sin reducirse a los dos pasos indicados.

## 5. Optimalidad

Tomar $n_i=N+i$ para $1\le i\le r=\lfloor\sqrt N\rfloor$ y P el producto de las $X_i^2-X_j^2$ con $i<j$. Entonces $c=1$ y $W\sim r(r-1)N$. Usar todas las sumas estrictamente positivas decrecientes. Al multiplicar P por $L_{n_r}^{r(r-1)}$ se obtiene siempre un entero.

Para k fijo, todo primo
$n_r/(k+1)<p\le n_1/k$
ve en los r números $L_{n_r}X_i$ módulo p sólo los $A_k$ residuos de $\mathcal S_k$ por un factor común $L_{n_r}/p$. Cada pareja de ceros contribuye dos potencias de p al entero y cada pareja no nula igual salvo signo una. Si las frecuencias por clase salvo signo son $m_0$ y $m_a$ con $a>0$, el exponente es al menos
$$
 m_0^2+\tfrac12\sum_{a>0}m_a^2-r\ge r^2/A_k-r,
$$
por Cauchy, usando peso uno para el cero y dos para cada una de las $(A_k-1)/2$ clases restantes.

Sumar para $1\le k\le K$ fijo y aplicar el teorema de los números primos da
$$
 \liminf_{N\to\infty}\frac{\log D}W\ge -1+\sum_{k=1}^K\frac{1}{k(k+1)A_k}.
$$
Hacer crecer K y usar (1) prueba la optimalidad. Para cualquier $\lambda>\kappa$ este mismo producto excluye, para N grande, que existan a la vez r sumas positivas distintas con esos cortes y cotas $x_i\le e^{-\lambda n_i}$ ordenadas como se exige, porque su valor absoluto es a lo sumo $e^{-\lambda W}$. Los mínimos pueden repetirse. De esta exclusión no se sigue una cota puntual para cada n.

## 6. Valor de la constante

El cálculo entero de [constante.py](../../experiments/317/constante.py) da
$$
                      0.803989<\kappa<0.803990 .
$$
Al pasar de $k-1$ a k cada numerador se transporta al nuevo mínimo común múltiplo y se añaden las tres opciones. Los cardinales para $k=1,\ldots,15$ son
$$
 3,7,21,45,135,159,477,981,2943,5121,15363,16443,49329,115101,122661.
$$
La cola después de 15 es a lo sumo $1/(16 A_{15})$ por monotonía. Incluso sin cálculo automático bastan los dos primeros términos para ver $\kappa>\log 2$, pues $1-1/6-1/42-1/21=16/21$.
