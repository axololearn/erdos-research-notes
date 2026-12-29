# Una congruencia para el hiperdeterminante que impide la exclusión por integridad

La [propuesta previa de Aleznox](https://erdosproblemaday.com/submission/ztd629) comprueba la integridad de los tamaños de órbitas sin bloque prefijado en el caso k igual a 16. La congruencia siguiente da integridad para todo primo impar incluso antes de multiplicar las cuentas por el número de bloques de una clase.

29 de diciembre de 2026 UTC. Notación de [tres bloques](triples.md). En todo este argumento p es primo impar y $k=p-1$. No se supone la existencia de la coloración, ni siquiera de una clase de Steiner.

**Proposición.** Si v tiene suma k en cada cara y $H_j=\sum_{i=1}^j 1/i$, entonces
$$
           2 D_v \equiv M\left(2+p(H_s+H_t+H_u)\right) \pmod{p^2}.      \tag{1}
$$
La congruencia se interpreta en los enteros localizados en p. En particular **todas** las cuentas predichas por (1) de tres bloques son enteras. No se afirma que sean realizables.

## 1. Una prueba por dos cambios de base

Sea $F_s$ el polinomio de coeficientes $M h(s)$ en $X^v$, sumando sobre v admisibles. Definir $F_t,F_u$ análogamente y $P$ con coeficientes M. Equivale a fijar un bloque A y sumar, sobre todos B y C, los monomios de sus tablas con pesos respectivamente $h(|A\setminus B|)$, $h(|A\setminus C|)$, $h(|B\setminus C|)$ o uno. Nos interesa
$$
                  Y=P-F_s-F_t-F_u+2\Delta^{k/2}.
$$
Todos los coeficientes son enteros, pues M es divisible por cada uno de los tres cuadrados de binomiales. Para s se sigue de separar antes el par A,B, y para los otros dos también por simetría de la expresión factorial en los tres índices.

La restricción a matrices diagonales de Y es cero. En ella $u=0$ y $s=t=d$, por lo que P y $F_u$ se cancelan. Los coeficientes restantes son
$-2\binom kd^2 h(d)+2(-1)^d\binom kd=0$.

Mostramos que las cuatro derivadas de Y respecto de sumar una fila a otra o una columna a otra son cero módulo $p^2$. Para la derivada de filas los términos $F_s,F_u$ se anulan exactamente. En efecto, para un bloque fijo W, los valores $h(|W\setminus B|)$ suman cero al variar B sobre todas las extensiones de una base U de tamaño $k-1$. Si $d=|W\setminus U|$, hay d elecciones de distancia $d-1$ y $p-d$ de distancia d. Se aplica $d h(d-1)+(p-d)h(d)=0$. Por complemento vale también para los k-subconjuntos de una base de tamaño $k+1$. Basta ahora agrupar las derivadas como en la prueba de tres bloques. El discriminante es invariante para la suma de filas. En $P-F_t$ el peso $1-h(t)$ no depende de B, por lo que la agrupación produce $p(1-h(t))$ por cada base y cada C. Este valor se anula módulo $p^2$, pues $h(t)\equiv1\bmod p$. Para las columnas se intercambian B y C.

Falta justificar la inferencia con división por p. Si Y no es múltiplo de $p^2$, tomar $e=0$ o 1 máximo tal que todos sus coeficientes sean múltiplos de $p^e$. Reducir $Y/p^e$ sobre la clausura algebraica de $\mathbf F_p$. Se obtiene un polinomio no nulo con esas cuatro derivadas cero y de restricción diagonal nula. Como el grado en cada fila y cada columna es exactamente k para cada monomio, el grado en el parámetro de un cambio elemental es a lo sumo $p-1$. Si su derivada es idénticamente nula, el polinomio es constante en ese parámetro. Para ver la nulidad en todo valor basta sustituir las matrices ya transformadas en la derivada en cero. Las matrices diagonales dan el factor de determinante a la potencia k. Tenemos así la ley de cambio de base (3) de tres bloques sobre un cuerpo infinito. La prueba de unicidad por diagonalización funciona sin cambios en esa clausura algebraica. Contradicción.

Queda $Y\equiv0\bmod p^2$. Puesto que
$$
 h(d)=\prod_{i=1}^d(1-p/i)^{-1}\equiv1+pH_d\pmod{p^2},
$$
la lectura de coeficientes da (1).

## 2. Aplicación sin hipótesis sobre simetrías

Con $I=[a=b]$, $J=[a=c]$, $K=[b=c]$, el numerador predicho en tres bloques es
$$
 [X^v]Y + p\{I(Mh(s)-D_v)+J(Mh(t)-D_v)+K(Mh(u)-D_v)\}
            +p^2 IJ D_v .
$$
La primera parte es divisible por $p^2$. Por (1), $D_v\equiv M\bmod p$, y por tanto también la suma de los términos restantes es múltiplo de $p^2$. Esta cuenta usa la acción de los cambios de base **sobre los índices del polinomio**. No supone que una permutación no trivial de puntos o colores preserve el diseño.
