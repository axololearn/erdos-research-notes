# Grados crecientes y proyección del indicador de vacío

29 de diciembre de 2026 UTC. Variante de [listas](listas.md), con los mismos símbolos y las mismas hipótesis geométricas. Se sustituye la truncación por longitud en inclusión y exclusión por dos polinomios que acotan el indicador de vacío. La proyección ortogonal en el modelo de permutaciones mantiene reducido el grado que se necesita.

## 1. Resultado

Suponer $m\to\infty$, $d\to\infty$, $2\le d_i\le d$, $d_i<p$ y, para cierto $\varepsilon>0$ fijo,
$$
                       m\log d\le(1/4-\varepsilon)\log q .
$$
Entonces fuera de las rectas excepcionales de listas y de Y se tiene
$$
                         N_P=(1+o(1))\alpha(q+1)
$$
uniformemente. En particular la unión Y no bloquea y cualquier conjunto bloqueador de tope fijo tiene como mínimo $(1-o(1))q$ puntos fuera de Y.

Escribir $n_i$ para el número de puntos fijos de una permutación uniforme de $d_i$ letras, independientemente para cada i, y $N=\sum n_i$. Se denota por $\mathbb E$ la esperanza en este modelo. La misma notación de variables se usará al evaluar polinomios en las cuentas de intersecciones racionales con una recta del abierto del haz. Por [listas, (3)](listas.md#3-cubiertas-de-listas), para todo polinomio en la base de binomiales
$$
        H=\sum_{\mathbf j} a_{\mathbf j}\prod_i\binom{n_i}{j_i},
        \qquad \|H\|_*=\sum_{\mathbf j}|a_{\mathbf j}|\prod_i\binom{d_i}{j_i}
$$
vale
$$
       \left|\sum_{\ell\ {\rm del\ abierto}} H(\ell)
                        -(q+1)\mathbb E H\right|
                              \le 4D^2\sqrt q\,\|H\|_* .               \tag{1}
$$
Los términos con algún $j_i>d_i$ son nulos en ambas evaluaciones. Esta seminorma es submultiplicativa, pues al multiplicar dos binomiales sus coeficientes son no negativos en la misma base, contando pares de subconjuntos de unión dada. Evaluar en $n_i=d_i$ da la cota.

## 2. Separación ortogonal de cada factor

Tomar un entero K grande en función de $\varepsilon$, fijo. Para $d_i\le K$ usar el indicador exacto $F_i=\mathbf1_{n_i=0}$ como único término, de coste cero. Es un polinomio por inclusión y exclusión y tiene seminorma $2^{d_i}$. Para $a=d_i>K$ poner $J=\lfloor a/2\rfloor$, $\delta=\delta_a$ y
$$
   C_j(n)=\sum_{\ell=0}^j(-1)^\ell\binom j\ell(n)_\ell,\qquad
   Q_j(n)=\delta C_j(n)/j!\quad(0\le j\le J).
$$
Con la ley de Poisson de media uno, los polinomios de Charlier $C_j$ son ortogonales y tienen norma cuadrada $j!$. En efecto la serie generadora $\sum C_j(n)t^j/j!=e^t(1-t)^n$ da al tomar la esperanza del producto para t y u la serie $\exp(tu)$. Los momentos de $n_i$ hasta orden a coinciden con los de Poisson, porque $\mathbb E(n_i)_j=1$ para $0\le j\le a$. Por tanto los $Q_j$ son ortogonales también en el modelo de permutaciones y
$$
           \mathbb E Q_j^2=\mathbb E F_i Q_j=\delta^2/j!
$$
por $C_j(0)=1$. Añadir $Q_a=F_i-\sum_{j=0}^J Q_j$, ortogonal a todos ellos. Los términos tienen costes j y a respectivamente, coincidentes con cotas para sus grados.

Dividiendo sus normas cuadradas por $\mathbb E F_i^2=\delta$, los costes tienen distribución
$$
         \Pr(X_i=j)=\delta/j!\quad (0\le j\le J),\qquad
         \Pr(X_i=a)=1-\delta\sum_{j=0}^J1/j!\ll 1/(J+1)!.
$$
La última cota usa $|\delta-e^{-1}|\le1/(a+1)!$ y la cola factorial. Así $\mathbb E X_i\to1$ al crecer a y los momentos exponenciales de cualquier parámetro fijo están acotados uniformemente. Para $d_i\le K$ tomar $X_i=0$. Elegir K de modo que $\mathbb E X_i\le 1+\varepsilon/4$ para todo i.

Para cada coste j en un factor grande se tiene
$$
               \mathbb E[n_i Q_j^2]\le (2j+2)\mathbb E Q_j^2 .       \tag{2}
$$
En efecto si $2j+1>a$ basta $n_i\le a$. En caso contrario basta calcular con Poisson. Al incluir n en la esperanza del producto de generadoras aparece el factor $(1-t)(1-u)$ multiplicando $\exp(tu)$, por lo que la razón de los momentos es $j+1$. En el factor de coste cero pequeño el momento con $n_i$ es cero.

## 3. Truncación conjunta

Tomar $H_0=\lceil(1+\varepsilon)m\rceil$. En el producto de las expansiones anteriores de $F=\prod F_i$ conservar sólo los términos de coste total a lo sumo $H_0$, obteniendo P. Los costes $X_i$ se toman independientes. Por ortogonalidad
$$
      \mathbb E P^2=\mathbb E PF
           =\alpha\Pr\big(\sum X_i\le H_0\big)=\alpha P(0).
$$
Existe $t>0$ fijo tal que $\log\mathbb E e^{tX_i}\le t(1+\varepsilon/2)$ para todo i por la cota uniforme de momentos exponenciales y Taylor. Así $P(0)=1-O(e^{-c m})$ para cierto $c>0$.

Veamos que $\mathbb E NP^2=o(\alpha)$. Para cada i se tiene $n_i P^2=n_i(F-P)^2$. Al expandir el término de la derecha, en todos los factores distintos de i sólo sobreviven los pares de términos iguales por ortogonalidad. Dados esos términos, de coste agregado s, queda en el factor i el momento ponderado por $n_i$ de la suma de los términos de coste $j>H_0-s$ elevada al cuadrado. Por Cauchy con pesos $(j+1)^{-2}$ y (2), es a lo sumo
$$
        C\delta_{d_i} \mathbb E[(1+X_i)^3\mathbf1_{X_i>H_0-s}].
$$
Multiplicar por las normas cuadradas de los otros factores y sumar da
$$
 \mathbb E [n_i P^2]\le C\alpha\mathbb E[(1+X_i)^3
                    \mathbf1_{\sum X_l>H_0}]
                  \ll\alpha e^{-c m/2}
$$
por Cauchy y los momentos uniformes. La suma sobre m factores prueba la afirmación. Tenemos por tanto los dos polinomios
$$
                 (1-N)P^2\le F\le P^2/P(0)^2
$$
en toda la caja entera $0\le n_i\le d_i$, ambos de esperanza $(1+o(1))\alpha$.

## 4. Coste geométrico

En los factores grandes $\|Q_j\|_*\le(1+d)^j$ si $j\le J$, por la expresión en factoriales descendentes. Para el resto de coste a, la desigualdad triangular da $\|Q_a\|_*\le 2^a+\sum_{j=0}^J(1+d)^j\le 3(1+d)^a$. Los factores pequeños cuestan a lo sumo $2^K$ en seminorma. Hay a lo sumo $\binom{H_0+m}{m}=\exp(O(m))$ elecciones de costes admisibles. Así
$$
                  \|P\|_*\le \exp(O_K(m))(1+d)^{H_0}.
$$
Ambos polinomios de acotación tienen seminorma a lo sumo $O(1+D)\exp(O_K(m))(1+d)^{2H_0}$. Aquí $D\le md=q^{o(1)}$ porque $m,d\to\infty$, y $\alpha\ge 3^{-m}=q^{-o(1)}$. Como $2(1+\varepsilon)(1/4-\varepsilon)<1/2$, en (1) el error es $o(q\alpha)$ para ambos polinomios. Reponer las $O(D^2)$ rectas excluidas del haz mantiene ese error. Finalmente la doble cuenta de [listas, §4](listas.md#4-de-los-haces-al-plano) se aplica con error relativo $o(1)$ y $D^4/\alpha=o(q)$, lo que da las dos consecuencias. $\square$
