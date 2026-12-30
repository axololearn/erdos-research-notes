# Altura máxima efectiva para cada longitud por los valores críticos

30 de diciembre de 2026 UTC. [Erdős 677](frontera.md). Damos una **cota superior computable** para la altura de cualquier coincidencia a longitud dada, mediante sólo abc sobre los enteros como entrada profunda. El algoritmo utiliza polinomios en una variable y aritmética racional. Para cada k decide en principio una búsqueda finita. Su tamaño hace que esto diste mucho de descartar el intervalo que hoy queda entre las cotas inferiores y superiores. No se da una decisión simultánea para todas las longitudes.

## 1. Alcance y antecedentes

Sea $P(X)=\prod_{i=1}^k(X+i)$, con $k\ge3$. Para **cualquier** racional $R>1$ se construye abajo un entero $U_0(k,R)$ tal que
$$
       n,m\ge0,\quad n,m\in\mathbb Z,\quad P(m)=R P(n)
       \quad\Longrightarrow\quad P(n)<U_0(k,R).
$$
Por [la reducción del mcm](frontera.md) basta recorrer los cocientes admisibles para obtener una cota dependiente sólo de k. Ni siquiera necesitamos la separación de los dos bloques en esta estimación.

Como entrada externa usamos [EffectiveABC, enunciado exacto](https://math.mit.edu/~drew/abc/logs/EffectiveABC.lean) de OpenAI, con [verificación de Andrew V. Sutherland](https://math.mit.edu/~drew/abc/index.html). No recompilamos esa biblioteca. En el rango $0<\eta<1/2$ que usamos, escribir
$$
 W=2^{\lceil64000/\eta\rceil},\quad Z=2^{W^{50}},\qquad H(\eta)=2^{Z^3}.
$$
Para $A+B=C$ enteros positivos coprimos, si $\log C\ge H(\eta)$ se tiene
$$
                 (1-\eta)\log C<\log\operatorname{rad}(ABC).          \tag{1}
$$
Los logaritmos son naturales. El radical de un entero no nulo es el producto de sus divisores primos sin multiplicidades.

El mecanismo general de pasar de abc a desigualdades de radicales mediante Belyi y a Mordell efectivo procede de Elkies. Véanse [van Frankenhuysen](https://swc-math.github.io/notes/files/98Frankenhuysen.pdf), [Khadjavi](https://www.sciencedirect.com/science/article/pii/S0022314X01927489) para la efectividad de Belyi, [Pasten](https://people.math.harvard.edu/~hpasten/preprints/SqfErrIJNT.pdf) sobre valores de polinomios y [la formulación de 2026](https://hexagonmath.org/pdf/2612.00908v1). En particular no se pretende que el principio de efectividad sea nuevo. La especialización aquí utiliza dos divisores cuadrados en un solo valor y aísla la pérdida estricta por una pareja extrema de puntos críticos. No requiere determinar irreducibilidad, género, ramas singulares ni puntos racionales de la curva de dos variables.

## 2. Dónde se gana una potencia entera

Escribir $\mathcal V=\{P(c):P'(c)=0\}$ y tomar el polinomio primitivo $V(T)\in\mathbb Z[T]$ de coeficiente principal positivo con raíces simples exactamente en $\mathcal V$. Se calcula quitando multiplicidades al resultante de $P'(X)$ y $T-P(X)$ en X. Los $k-1$ puntos críticos son reales, simples y estrictamente entre raíces consecutivas de P, por Rolle. Hay dos distintos donde $|P(c)|$ alcanza su máximo entre ellos. En efecto, se reflejan respecto de $s=-(k+1)/2$. Para k impar el propio centro es raíz simple de P. Para k par, $k\ge4$, $s+1\in[-k,-1]$ y
$$
              |P(s+1)|=\frac{k+1}{k-1}|P(s)|>|P(s)|.
$$
El máximo en ese intervalo se alcanza en un punto crítico, así que el centro tampoco da el máximo en este caso.

Tomar como B el asociado primitivo entero, de coeficiente principal positivo, del mcd en $\mathbb Q[X]$ de $P'(X)$ y $V(RP(X))$. Los dos puntos anteriores no pueden anular el segundo polinomio puesto que $R>1$. Así
$$
                 \deg B\le k-3.                                     \tag{2}
$$
Por Euclides extendido y eliminación de denominadores se calculan enteros positivos E y G y polinomios enteros $D_1,D_2,D_3$ tales que
$$
 E V(P(X))=D_1(X)P'(X),\qquad
 G B(X)=D_2(X)P'(X)+D_3(X)V(RP(X)).
$$
La primera identidad usa que todas las raíces de $P'$ son simples. Para una solución, $P'(n)$ y $P'(m)$ son positivos y su máximo común divisor divide $E G B(n)$. Este último no es cero porque B divide a $P'$ sobre los racionales.

Si $\|B\|$ suma los valores absolutos de sus coeficientes y $u=P(n)$, entonces
$$
 L=\operatorname{mcm}(P'(n),P'(m))
     \ \ge\ \frac{(n+1)^{k+1}}{E G\|B\|}
     \ \ge\ \frac{u^{1+1/k}}{k^{k+1}E G\|B\|}.                    \tag{3}
$$
Usamos $m>n$, $P'(x)\ge(x+1)^{k-1}$ para $x\ge0$, (2) y $u\le k^k(n+1)^k$. La ganancia de $1/k$ en el exponente de u será lo que haga finita la búsqueda.

## 3. Un polinomio para todas las ramificaciones que necesitamos

Construir $F/D$ de grado $d\ge1$, con $F\in\mathbb Z[T]$, $D\in\mathbb Z_{>0}$, que envíe a $\{0,1\}$ los elementos de $\mathcal V\cup R^{-1}\mathcal V$ y cuyos valores críticos finitos estén también en $\{0,1\}$. Recordamos el procedimiento para que la cota sólo requiera operaciones explícitas.

* Partir de la identidad con ese conjunto marcado. Si hay h elementos no racionales en el conjunto, el producto de los $T-\alpha$ para esos elementos es racional por invariancia de Galois. Componer por la izquierda con ese polinomio y reemplazar el conjunto por sus imágenes junto con los valores críticos de ese paso. Los nuevos elementos no racionales son a lo sumo $h-1$. Se pueden representar estos conjuntos mediante polinomios sin multiplicidades y obtener imágenes y valores críticos mediante resultantes. La regla de la cadena conserva todas las imágenes críticas anteriores.
* Con el conjunto ya racional, enviar sus extremos a cero y uno por una transformación afín. Para un solo punto basta enviarlo a cero. Si queda un elemento $t=a/(a+b)$ interior con a y b enteros positivos, componer por la izquierda con $X^a(1-X)^b/(t^a(1-t)^b)$. El intervalo se aplica en sí mismo, los dos extremos se identifican y el punto t va a uno. No hay otros puntos críticos aparte de posibles extremos y t. El número de marcados baja estrictamente. Iterar, actualizando las imágenes.

Poner $Q=F(D-F)$ y sea J la parte sin multiplicidades de Q, primitiva entera de coeficiente principal positivo. Como todas las raíces de $F'$ van a los valores indicados, en cada raíz de Q de multiplicidad e la multiplicidad en $F'$ es $e-1$ y no hay otras raíces de $F'$. Por tanto $\deg J=2d-(d-1)=d+1$. Elegir un entero positivo M tal que
$$
       \frac{M J^{2d}}{Q}\in\mathbb Z[T].
$$
Para cualquier u con $Q(u)\ne0$ se sigue que $\operatorname{rad}(Q(u))\le M\operatorname{rad}(J(u))$.

En cada punto crítico c de P hay ceros de orden al menos dos tanto de $J(P(X))$ como de $J(P(X)/R)$, por las imágenes marcadas del primer paso. Calcular un entero positivo N tal que ambos cocientes
$$
 \frac{N J(P(X))}{P'(X)^2},\qquad
 \frac{N J(P(X)/R)}{P'(X)^2}
$$
sean polinomios enteros. Evaluar el primero en n y el segundo en m. Se obtiene $L^2\mid N J(u)$. Si $L^2\mid w$ y $w\ne0$, entonces $\operatorname{rad}(w)\le |w|/L$ por comparación en cada primo. Así, para $Q(u)\ne0$, por (3)
$$
 \begin{aligned}
 \operatorname{rad}(D Q(u))
    &\le DM\operatorname{rad}(N J(u))
       \le DMN\|J\|u^{d+1}/L\\
    &\le C_0 u^{d-1/k},\qquad
       C_0=DMN\|J\| k^{k+1}E G\|B\|.                             \tag{4}
 \end{aligned}
$$

## 4. Extremo explícito

Tomar
$$
 \eta=\frac1{2kd},\qquad
 U_0(k,R)=\max\left\{4(\|F\|+D+1),\
                  2D\cdot 3^{H(\eta)},\ (2D C_0)^{2k}\right\}.      \tag{5}
$$
Si $u\ge U_0$, el término principal de F da $|F(u)|\ge u^d/2>D$ y $Q(u)\ne0$. En la relación de tres enteros $F(u)+(D-F(u))=D$ tomar valores absolutos, pasando el mayor al miembro derecho y dividiendo por el mcd común, a lo sumo D. Resulta una suma de coprimos positivos $A+B'=C$ con
$$
       C\ge u^d/(2D)\ge 3^{H(\eta)},\qquad
       \operatorname{rad}(AB'C)\le\operatorname{rad}(D Q(u)).
$$
Podemos aplicar (1). Se deduce de (4)
$$
              (1-\eta)(d\log u-\log(2D))
                 <\log C_0+(d-1/k)\log u .
$$
Queda $\log u<2k\log(2D C_0)$, contradicción con (5).

Para acotar las dos entradas basta entonces $n^k<U_0$ y $m^k<R U_0$. Una vez fijado n, el único candidato m se obtiene por búsqueda monótona exacta de $P(m)=R P(n)$. Además se comprueban la separación y el mcm. La existencia del procedimiento no es evidencia de que el intervalo restante esté vacío.

## 5. Comprobaciones reproducibles

En el caso $k=3$, $R=2$ puede tomarse $V=27T^2-4$, $B=1$, $F=T^2(4-27T^2)^3$, $D=1$. La operación es elevar al cuadrado, llevar el conjunto a $0,1/4,1$ y aplicar el paso con $(a,b)=(1,3)$. Sirven $E=1,G=12,M=1,N=512$. El [programa](../../experiments/677/criticos.py) verifica las divisiones de polinomios, la identidad de Bézout y $JF'=8Q$ para
$$
       J=T(27T^2-4)(27T^2-1)(27T^4-10T^2+1).
$$
Se obtiene $C_0=16414949376$. Es una ilustración de la fórmula en un caso resuelto antes por otros métodos.

El mismo programa comprueba que para $3\le k\le20$ y las 12864 parejas $(k,R)$ admisibles, el grado g de B es cero. En efecto, en el álgebra de dimensión $k-1$ de los polinomios módulo $P'$ se considera el endomorfismo de multiplicar por P. Su característico $W(T)$ tiene por raíces sobre los complejos precisamente los valores críticos con repeticiones, por evaluación en las raíces distintas de $P'$. Un punto común que contribuya al grado de B daría una raíz común de $W(T)$ y $W(RT)$. El programa calcula el característico por trazas de potencias e identidades de Newton módulo el primo $1000003>k$, lo cual es compatible con reducir el cálculo racional porque el coeficiente principal de $P'$ es k y los denominadores son unidades. También $R$ es una unidad, de modo que los grados no bajan. Por el resultante, mcd constante tras reducir implica mcd constante sobre los racionales. En la [salida](../../experiments/677/criticos.txt) cada fila da k, número de razones, supervivientes tras el primer primo y supervivientes tras la segunda comprobación, que ya no fue necesaria. Este cálculo no prueba la afirmación para k arbitrario. En [extremos](extremos.md) se da una cota asintótica para g.

[P677Critical](../../lean/Erdos/P677Critical.lean) formaliza la pérdida de dos grados en (2) a partir de dos puntos críticos que no se comparten, el divisor doble de las composiciones a partir de los ceros marcados, el ahorro por dos divisores cuadrados de un entero, la inclusión de radicales bajo divisibilidad por una potencia y la última comparación de exponentes. La elección de los extremos, la construcción de Belyi, la eliminación de denominadores, la auditoría externa de (1), el cálculo modular y el análisis de las gráficas continúan fuera de esta formalización.
