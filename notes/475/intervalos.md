# Sumas prohibidas por intervalo y diferencias prohibidas por pareja

29 de diciembre de 2026 UTC. Primer cambio del 475. [Frontera](frontera.md). Se usa el polinomio de [Hicks, Ollis y Schmitt](https://arxiv.org/pdf/1809.02684) con una evaluación por dos subconjuntos de exponentes. El alcance original sin restricciones de lista o de sumas prescritas ya está cubierto para estos tamaños por [Costa y colaboradores](https://arxiv.org/pdf/2603.20961).

## 1. Afirmación

Sea K un cuerpo de característica cero o mayor que tres. Para $3\le n\le17$, sean $A_1,\ldots,A_n\subseteq K$ listas de n valores cada una. Para cada $1\le i<j\le n$ prescribir un escalar $b_{ij}$. Para cada intervalo I de posiciones de longitud de 2 a $n-1$, prescribir un escalar $c_I$. Se puede elegir $x_i\in A_i$ de modo que simultáneamente
$$
 x_j-x_i\ne b_{ij}\quad(i<j),\qquad
 \sum_{i\in I} x_i\ne c_I\quad(2\le |I|\le n-1).
$$

Así al usar una misma lista y poner $b_{ij}=0$ se obtiene una permutación que evita una suma arbitraria por intervalo propio no unitario. Si la lista omite cero y ponemos también $c_I=0$ obtenemos sumas no nulas de todos los intervalos propios y por tanto las sumas de los prefijos **positivos** son distintas. No hay condición sobre la suma final.

La formulación por listas hasta 12 se obtiene por el mismo argumento con los coeficientes previamente estudiados en la medida en que su máximo común divisor lo permite. El [trabajo sobre 11 y 12](https://arxiv.org/pdf/2203.16658) comprueba la condición para cada primo pertinente. Aquí interesan la evaluación general y los tamaños siguientes.

## 2. Criterio de enteros

Trabajar primero sobre los enteros. Escribir $N=\binom n2$,
$$
 F=\prod_{2\le |I|\le n-1}\sum_{i\in I}x_i,\qquad
 \Delta(x)=\prod_{i<j}(x_j-x_i),\qquad
 \operatorname{Alt}(P)=\sum_{\pi\in S_n}\operatorname{sgn}(\pi)P(x_{\pi(1)},\ldots,x_{\pi(n)}).
$$
Los I son siempre intervalos lineales, no circulares. Como F tiene grado $N-1$, existe un entero $C_j$ tal que
$$
 \operatorname{Alt}(x_j F)=C_j\Delta(x).
$$
En efecto cada diferencia divide el polinomio alternante y el coeficiente del monomio con exponentes $0,1,\ldots,n-1$ en $\Delta$ es uno. En $x_j F\Delta$ el coeficiente del monomio con todos los exponentes $n-1$ es $(-1)^N C_j$. Al expandir el determinante de $\Delta$, los exponentes que deben emparejarse para sumar $n-1$ se relacionan por inversión del orden de los valores, de signo $(-1)^N$.

Si la imagen de $C_j$ en K es no nula, tomar el producto de las diferencias y las sumas tras restar a cada una su término prohibido. En grado $2N-1$ conserva exactamente $F\Delta$. Por tanto el monomio con exponente $n-2$ en j y $n-1$ en las demás variables tiene coeficiente no nulo. En particular se puede quitar de antemano un elemento arbitrario de $A_j$. Reducir en cada variable por el polinomio mónico de raíces en su lista restante. El monomio anterior se conserva, porque toda reducción disminuye el grado total y él mismo ya tiene grado parcial estrictamente menor que cada tamaño correspondiente. El resto no puede anularse en todo el producto de listas por interpolación univariante sucesiva. Esto prueba el criterio.

## 3. Una variable menos

Poner $m=n-1$ y $s_i=x_1+\dots+x_i$, con $s_0=0$. Sobre el hiperplano $s_n=0$ podemos usar
$$
 F=(-1)^{m-1}
 \frac{\Delta(s_0,\dots,s_m)}{\prod_{i=1}^m x_i}\prod_{i=1}^{m-1}s_i .
 \tag{1}
$$
El cociente es un polinomio porque las diferencias consecutivas están en el numerador. Quedan todos los intervalos no unitarios que terminan antes de n. Los que terminan en n son $s_n-s_i=-s_i$ con $1\le i<m$. Se puede alternar usando el representante de (1) en las n variables. El resultado sigue siendo un múltiplo constante de $\Delta$ y coincide en el hiperplano, donde existen n valores distintos de suma cero sobre los racionales. Por tanto la constante es la misma.

Basta tomar $1\le j\le m$. Para calcular $C_j$ expandir el determinante de los prefijos en (1) por su fila de cero. Quedan los exponentes $r_1,\ldots,r_m$, una permutación de $1,\ldots,m$. Al extraer el coeficiente alternante los exponentes asignados a las variables $x_1,\ldots,x_m$ deben ser igualmente una permutación $u_1,\ldots,u_m$ de $1,\ldots,m$, ya que $x_n$ está ausente. Mover su exponente cero al final da signo $(-1)^m$, que con el de (1) da un único signo menos. En suma,
$$
 C_j=-\sum_{r,u}\operatorname{sgn}(r)\operatorname{sgn}(u)
 [x_1^{t_1}\cdots x_m^{t_m}]\prod_{h=1}^m s_h^{a_h},
 \quad a_h=r_h+[h<m],\quad t_h=u_h+1-[h=j].
 \tag{2}
$$
Aquí $[P]$ vale uno si P se cumple y cero en otro caso. Se ha eliminado el denominador de (1) desplazando los exponentes de la extracción en una unidad antes de corregir por el factor $x_j$.

## 4. Recurrencia

Extraer los coeficientes de derecha a izquierda. Si faltan las primeras i posiciones, llamar R y U a los subconjuntos restantes de exponentes r y u. Se trae una potencia adicional $s_i^D$ de los pasos de la derecha. Como las sumas de todos los $a_h$ y de todos los $t_h$ son iguales, su exponente es
$$
 D=D_i(R,U)=\sum U-\sum R-[j\le i<m].
$$
En efecto es lo que falta para que los $a_h$ de la izquierda alcancen los $t_h$ de la izquierda. Las potencias negativas no aparecen. Dar peso cero a todo estado con $D<0$. Inicializar la capa m con peso uno en el par de conjuntos completos.

Para calcular el peso en la capa i a partir de la siguiente, se añaden $r\notin R$, $u\notin U$ en la posición $i+1$. Escribir $\epsilon(R,r)=(-1)^{|\{b\in R:b<r\}|}$. Con $t=u+1-[j=i+1]$ se obtiene
$$
 W_i(R,U)=\sum_{u\notin U}\epsilon(U,u)\binom{D+t}{t}
 \sum_{r\notin R}\epsilon(R,r)\,W_{i+1}(R\cup\{r\},U\cup\{u\}).
 \tag{3}
$$
En la capa $i+1$ el exponente total de $s_{i+1}=s_i+x_{i+1}$ es el allí traído más $a_{i+1}$, exactamente $D+t$. La extracción de $x_{i+1}^t$ deja $s_i^D$. Los dos signos recogen las inversiones con el elemento quitado. Contar los menores en lugar de los mayores cambia cada signo en $(-1)^i$, lo que se cancela en el producto. Al llegar a la capa cero se tiene $D=0$ y $C_j=-W_0(\varnothing,\varnothing)$.

El binomial en (3) no depende de r. Para cada R fijo se puede formar toda la suma interior como un vector de índice $U\cup\{u\}$. Hay $\binom mi^2$ estados posibles por capa. Ignorando el coste de los enteros y las tablas de índices, el número total de operaciones para un j es $O(m\binom{2m}m)$ al factorizar las dos sumas y usar $\sum_i\binom mi^2=\binom{2m}m$.

## 5. Comprobación entera

Se usaron [C++](../../experiments/475/intervalos.cpp) para (3) y [Python](../../experiments/475/intervalos.py) para el teorema chino del resto.

~~~sh
mkdir -p work/475
c++ -O3 -std=c++17 -Wall -Wextra experiments/475/intervalos.cpp -o work/475/intervalos
python3 experiments/475/intervalos.py work/475/intervalos 3 17
~~~

Se prueban $j=1,\ldots,\min(4,m)$. Las capas con $i\ge\min(4,m)$ se calculan una sola vez por módulo porque las posiciones de la derecha no contienen j. En cada capa se ordenan los subconjuntos por suma decreciente y, a igualdad, por máscara creciente. En cada fila R sólo se guardan las columnas U de $D\ge0$, un segmento inicial. Al formar la suma interior de (3), se completa con ceros.

El módulo de cada pasada es a lo sumo $2^{56}$. Los residuos con signo de la suma interior, antes de reducir, tienen valor absoluto menor que $16\cdot2^{56}$ porque son a lo sumo 16 términos. Se tiene $D\le i(m-i)\le64$ al comparar las i mayores entradas con las i menores. Además $t\le17$, por lo que el binomial está acotado por $\binom{81}{17}<2^{57}$. La suma exterior ocupa menos de $2^{121}$ en valor absoluto, dentro de los enteros con signo de 128 bits utilizados.

Una cota absoluta para cada entero de (2) es
$$
 B=n!\prod_{\ell=2}^{n-1}\ell^{n-\ell+1}.
$$
Se obtiene antes de restringir al hiperplano al mayorar cada coeficiente de F por la suma de sus coeficientes y contar las permutaciones. Se eligen módulos coprimos dos a dos hasta que su producto supere $2B$. Al recuperar el representante centrado se obtiene el entero exacto. El 29 de diciembre de 2026 la ejecución dio estos máximos comunes divisores de las entradas ensayadas.

| n | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 | 13 | 14 | 15 | 16 | 17 |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| mcd | 1 | 1 | 2 | 4 | 6 | 12 | 6 | 1 | 4 | 8 | 4 | 8 | 16 | 48 | 24 |

En particular, todo cuerpo de característica cero o mayor que tres satisface el criterio de §2. También se aplica en las otras características cuando no dividen la entrada correspondiente. La verificación de esta tabla se hace fuera de Lean.

## 6. Una condición lineal más

Sea $C=(C_1,\dots,C_n)$ del §2, y sea S el conjunto de todas las elecciones válidas para las mismas listas y restricciones. Tiene una dirección prescrita
$$
 C\ \in\ \operatorname{span}_K\{x-y:x,y\in S\}.
$$
En efecto, si $\lambda\cdot C\ne0$ y $b\in K$, se puede exigir a la vez $\lambda\cdot x\ne b$. Basta multiplicar el polinomio desplazado del §2 por $\lambda\cdot x-b$. Queda de grado $2N$ con coeficiente $(-1)^N\lambda\cdot C$ en el monomio de exponentes constantes $n-1$. Por interpolación hay una solución. Si C no estuviese en el subespacio indicado, existiría una forma lineal nula allí y no nula en C. Sería constante en S, contradicción. Es necesario conservar la condición sobre la forma lineal porque para listas iguales y diferencias prohibidas cero, la suma total es constante. De hecho $\sum_j C_j=0$ al alternar $(\sum_j x_j)F$ y observar que $\operatorname{Alt}(F)=0$ por su grado.

[Revisión algebraica de §§1–4](../review-475-intervalos.md) y [revisión del cómputo de §§4–5](../review-475-intervalos-code.md). Incluyen controles con expansión directa en los primeros tamaños y una repetición de la tabla modular completa.
