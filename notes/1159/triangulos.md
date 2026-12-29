# El triángulo conjugado de un arco de Kestenband en un haz

29 de diciembre de 2026 UTC. Usamos el modelo de [Singer](singer.md) con r impar, $F=\mathbf F_r$, $E=\mathbf F_{r^2}$ y $L=\mathbf F_{r^6}$. La barra en L significa potencia $r^3$ e induce la potencia r en E. Trabajaremos con varios arcos de Kestenband, permitiendo grupos de Singer distintos.

## 1. Extender las dos coordenadas del haz por separado

Fijemos una realización de cada arco como imagen del arco A de Singer por un isomorfismo E-lineal entre L y el espacio de los puntos. En las coordenadas de esa realización, un centro P racional corresponde a $[u]$, $u\in L^*$, y la recta de parámetro x a $\operatorname{Tr}_{L/E}(xu')=0$ en el punto $[u']$. Usar las tres coordenadas
$$
              X_i=x^{r^{2i}},\qquad U_i=u^{r^{2i}}
                 \qquad (0\le i\le2).
$$
Se consideran como formas E-lineales con coeficientes en L y, tras extender los escalares a la clausura algebraica, como coordenadas independientes. Esto se debe al desdoblamiento de la extensión separable $L/E$. El emparejamiento de incidencia es $\sum_i X_iU_i$. En el plano de puntos, sean $V_i$ los tres vértices coordenados de U. Son no colineales y Frobenius sobre E los permuta cíclicamente.

En el haz de P usar $a_i=X_iU_i$, con $\sum a_i=0$. Todas las $U_i$ son no nulas. En una copia conjugada del haz usar también $b_i=\bar X_i\bar U_i$ con $\sum b_i=0$. Aquí $\bar X_i$ representa la forma lineal de coeficientes conjugados en las variables conjugadas. Al estudiar polinomios dejamos independientes los parámetros de las dos copias. Más explícitamente, si el parámetro del haz es $\lambda\in E$ y $x=x_0+\lambda x_1$ con $x_0,x_1\in L$, la segunda copia usa $\bar x_0+\mu\bar x_1$ con parámetro independiente $\mu$. Sólo para contar rectas del plano sobre E se impone $\mu=\lambda^r$. Los parámetros de las dos copias forman geométricamente un producto de dos rectas proyectivas.

Poner $n_i=U_i\bar U_i$. El discriminante de Singer se restringe a la forma de bigrado $(2,2)$
$$
 \Phi_P(a,b)=\sum_i(a_i b_i/n_i)^2
        -2\sum_{i<j}(a_i b_i/n_i)(a_j b_j/n_j).                       \tag{1}
$$
En efecto, los tres términos $z_i=X_i\bar X_i$ dan los productos indicados. La forma es invariante bajo Frobenius sobre E que permuta los índices. En coordenadas conjugadas de los haces, sus coeficientes están en E y la conjugación los transforma intercambiando las variables de las dos copias. Así al poner $\lambda=a+t$, $\mu=a^r+t$ con $a\in E$, el polinomio de t está en $F[t]$.

## 2. Irreducibilidad y los cuatro puntos de ramificación

Si P no pertenece al arco, los $n_i$ son distintos dos a dos, porque son los tres conjugados de $Nu$ sobre F y $Nu\notin F$. Escribir $c_i=a_i/n_i$. Como cuadrática en $b_0,b_1$ tras poner $b_2=-b_0-b_1$, la matriz simétrica de (1) tiene determinante
$$
                          4c_0 c_1 c_2(c_0+c_1+c_2).                  \tag{2}
$$
Por ejemplo, la matriz antes de restringir es $\operatorname{diag}(c_i)(2I-J)\operatorname{diag}(c_i)$, con J la matriz de unos. Tomar el determinante sobre el plano de suma cero en la base $e_0-e_2,e_1-e_2$, o expandir la cuadrática, da (2).

Los cuatro factores se anulan en puntos distintos de la primera recta. El último no se anula idénticamente por ser distintos los $n_i$ y, si $a_i=0$, se evalúa en un múltiplo no nulo de la diferencia de los otros dos recíprocos. El discriminante no es un cuadrado en el cuerpo de funciones de la primera recta, luego la cuadrática es irreducible sobre dicho cuerpo. Tampoco hay factores dependientes sólo de la primera coordenada, porque dividirían con su cuadrado el determinante. Esto prueba irreducibilidad geométrica en el producto.

Los tres puntos $a_i=0$ representan las rectas $PV_i$ del haz. Son distintos y se permutan cíclicamente por Frobenius sobre E. El cuarto, definido por $\sum c_i=0$, es racional sobre E. Así se distinguen intrínsecamente los tres puntos conjugados entre los cuatro ceros del determinante, que tampoco dependen de la base de la segunda recta.

## 3. Comparación entre arcos

Para cada pareja de arcos, excluir los centros racionales que estén en alguna de las rectas que unen un vértice del primero a un vértice **distinto** del segundo. Cada recta así contiene a lo sumo un punto racional, pues si fuese racional contendría la órbita de uno de esos vértices, formada por tres puntos no colineales. Por tanto se pierden a lo sumo nueve centros por pareja.

Si dos restricciones a un centro no excluido exterior a ambos arcos definen la misma curva geométrica, sus tres puntos conjugados de (2) coinciden como conjuntos. En consecuencia los triángulos de vértices deben coincidir, pues dos vértices distintos que se proyecten al mismo punto del haz definirían una de las rectas excluidas. Tras reordenar índices, los dos sistemas de coordenadas X en el espacio dual se relacionan por $X'_i=d_i X_i$ con $d_i\in L^*$ y los primales por $U'_i=U_i/d_i$. Así $a'_i=a_i$, $b'_i=b_i$ y $n'_i=n_i/(d_i\bar d_i)$. Los escalares están en L porque ambos sistemas se obtienen de bases de L sobre E.

Las formas de (1) son proporcionales por irreducibilidad. Al evaluar en $a_i=0$ con índices restantes j y k, la forma se vuelve el cuadrado de $a_j(b_j/n_j+b_k/n_k)$. La proporcionalidad de estos cuadrados da $n'_j/n_j=n'_k/n_k$, pues $b_j,b_k$ son coordenadas independientes. Repitiendo para cada i se obtiene que los tres $d_i\bar d_i$ coinciden. Ahora la condición de pertenencia al arco para cualquier punto racional es la igualdad de los tres productos $U_i\bar U_i$. Esta condición no cambia al pasar al otro sistema. Por tanto ambos arcos coinciden como conjuntos de puntos.

En conclusión, para k arcos distintos y fuera de a lo sumo $9\binom k2$ centros racionales, cada haz de centro exterior a todos da k formas geométricamente irreducibles y no proporcionales de bigrado $(2,2)$. $\square$
