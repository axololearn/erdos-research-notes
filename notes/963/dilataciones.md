# Un obstáculo a las dilataciones en torno al máximo

30 de diciembre UTC. [Antecedentes](frontera.md). Para obtener $d+1$ disociados en un conjunto P de $2^d$ positivos, una idea es tomar como pivote su máximo p. Bastaría que para algún entero k y d términos distintos de los demás, los menores residuos absolutos de los productos por k módulo p, ordenados $v_1,\ldots,v_d$, cumplan
$$
                    v_i>\sum_{j<i}v_j .                              \tag{1}
$$
Su suma sería estrictamente menor que p, ya que el último es a lo sumo $p/2$. Por tanto los residuos serían disociados módulo p y se podría agregar p. Estudiamos la libertad de elegir k **después** de conocer el conjunto.

Para cada $0<\epsilon<1/4$ y todo primo p suficientemente grande, existe un conjunto simétrico A de al menos $(1-\epsilon)(p-1)$ residuos no nulos en el que para ninguna dilatación son posibles
$$
                 t=\lfloor\log_2 p\rfloor-
                        \lfloor(\epsilon/16)\log_2\log_2 p\rfloor        \tag{2}
$$
términos como en (1). En particular una pérdida constante en longitud tampoco asegura el criterio. La obstrucción se limita a esta forma de exigir disociación por tamaños.

## 1. Caracteres que aproximan una fase logarítmica

Poner $U=\log_2\log_2 p$, $J=\lfloor U/2\rfloor$, $L=\lfloor\epsilon U/16\rfloor$, $M=2^{J+L+3}$. Vamos a elegir un homomorfismo
$$
      \chi:\mathbf F_p^*/\{\pm1\}\to \mathbb R/\mathbb Z
$$
con
$$
           \|\chi(n)-(\log_2 n)/J\|<1/J,\qquad 1\le n\le M.             \tag{3}
$$

Para cada primo $q\le M$ basta aproximar $(\log_2 q)/J$ con error menor que $\eta=1/(2J\log_2 M)$, pues cada entero considerado tiene a lo sumo $\log_2 M$ factores con multiplicidad. Al elegir un carácter uniforme, los momentos trigonométricos conjuntos con frecuencias enteras $|b_q|\le B=\lceil U^7\rceil$ coinciden exactamente con los de fases uniformes independientes. En efecto, por ortogonalidad basta descartar $\prod q^{b_q}=\pm1$ en el cuerpo salvo para el vector nulo. Los dos productos enteros en numerador y denominador son a lo sumo $M^{BM}=p^{o(1)}$, luego la congruencia con signo positivo es igualdad entera y el signo negativo es imposible.

Para el error $u_q=\chi(q)-(\log_2 q)/J$ usar el peso $f_B(u_q)=\cos^{2B}(\pi u_q)$, de grado B en el círculo. La esperanza del producto de los pesos es $I_B^{\pi(M)}$ con $I_B=\int_0^1 f_B(u)\,du\ge 1/(2B+1)$, por el coeficiente binomial central. Si $\|u_q\|\ge\eta$, su peso es a lo sumo
$$
             e^{-cB\eta^2} f_{\lfloor B/2\rfloor}(u_q)
$$
con c absoluta positiva. Se deduce por ejemplo de $\log\cos v\le-v^2/2$ para $0\le v<\pi/2$. Así la proporción **ponderada** de caracteres con algún fallo es a lo sumo $M(2B+1)e^{-cB\eta^2}=o(1)$ por los mismos momentos y $B\eta^2\gg U^3$. Esto prueba (3).

## 2. Una franja que impide todas las dilataciones

Por promedio de su posición, un arco cerrado I de longitud $\epsilon$ en el círculo contiene los valores de $\chi$ de a lo sumo $\epsilon(p-1)$ residuos. Tomar A eliminando todos ellos. Para todo $x\ne0$ existe $0\le j<J$ tal que $\chi(x)+j/J$ está entre $2/J$ y $3/J$ después del comienzo de I, en la orientación creciente. En efecto estos puntos forman una malla de paso $1/J$.

Si $v_1,\ldots,v_t$ son enteros positivos que cumplen (1) y de suma menor que p, se tiene
$$
                2^j\le v_{j+1}\le p/2^{t-j-1}<2^{j+L+2}\le M .
$$
La inferior resulta por duplicar y añadir al menos uno en la suma parcial, la superior por las duplicaciones restantes. Se usa $J<t$. Aplicando (3), $\chi(xv_{j+1})$ está dentro del arco I, ya que $(L+6)/J<\epsilon$ para p grande con $\epsilon$ fija. Si todos los $v_i$ estuvieran en $k A$ para $k\ne0$, la elección $x=k^{-1}$ daría una contradicción. A es simétrico, de modo que se permiten signos individuales. El multiplicador cero es trivial.

## 3. Cardinal exacto y pivote

Dados $0<\delta<1$ y d grande tomar por el teorema del número primo
$$
           (1+\delta/2)2^d<p<(1+\delta)2^d
$$
y aplicar la proposición con $\epsilon=\delta/8$. Tomar p y $2^d-1$ representantes positivos distintos de A menores que p. Queda un conjunto P de $2^d$ positivos, con máximo p menor que $(1+\delta)2^d$. Ninguna multiplicación módulo ese máximo obtiene los $d-L$ términos indicados, aunque se permitan signos y la elección de los términos dependa del multiplicador.

Esto no descarta pivotar en otro miembro, permitir un módulo diferente, utilizar varios caracteres a la vez o probar disociación módulo p sin la condición (1). El resultado tampoco contradice el teorema asintótico sobre disociación en los enteros.

## 4. Prohibir también la extracción por valoraciones

Se puede eliminar a la vez el siguiente segundo criterio. Pedir t representantes de elementos de $kA$ por enteros no nulos de valores absolutos menores que p y de valoraciones de dos todas distintas. Esta condición daría disociación en los enteros y, imponiendo además suma de módulos menor que p, también en el grupo. La veremos fallar incluso sin exigir esta última suma.

Conservar $t,J,L$ de §1. Para el primer criterio formar la franja de §2 con longitud $\epsilon/2$ (todavía $L+6<J\epsilon/2$). Para el segundo usar un nuevo carácter $\psi$ en el mismo grupo que cumpla
$$
              \|\psi(q)-v_2(q)/J\|<\eta
$$
para cada primo $q\le M$. El argumento de §1 vale literalmente con cualquiera de las fases prescritas. Eliminar otra franja cerrada de longitud $\epsilon/2$ en este segundo círculo, de nuevo con pérdida de a lo sumo $(p-1)\epsilon/2$ residuos. La densidad final es al menos $1-\epsilon$.

Poner $D=\lfloor\log_2 p\rfloor$. Un entero no nulo menor que p en módulo tiene valoración entre cero y D. En las últimas J valoraciones $a=D-J+1,\ldots,D$, el impar absoluto w en $2^aw$ satisface $w<2^J$. Para $x=k^{-1}$ todas las fases
$$
            \psi(x)+\psi(2^aw)
$$
distan menos de $1/J$ de $\psi(x)+a\psi(2)$, por aproximación de los primos impares. Estas J posiciones centrales están a su vez a distancia menor que $J\eta<1/J$ de una malla de paso $1/J$, anclada en la primera de las posiciones. Se compara sólo el incremento desde esa primera, sin estimar el error de multiplicar $\psi(2)$ por D.

En la segunda franja hay por tanto al menos $J\epsilon/2-5$ valoraciones enteras para las que todos los enteros de esa valoración son imposibles. Basta contar las posiciones de la malla que distan al menos $2/J$ de la frontera dentro del arco. Para p grande son más de $L+1$. Así se obtienen menos de $D-L=t$ valoraciones. La misma elección de A sigue válida para §3 con los dos criterios a la vez.
