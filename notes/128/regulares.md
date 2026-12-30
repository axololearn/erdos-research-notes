# Mitades regulares y dimensión del espacio de signos

30 de diciembre de 2026 UTC. [Fuentes](frontera-dual.md). Se estudia una rama del argumento dual de [cargas](cargas.md). No se presupone regularidad del grafo entero.

## 1. Resultado

En una plantilla finita sin triángulos maximizar el mínimo B sobre todos los pesos y, a igualdad, la suma de cuadrados de los pesos. Restringir a su soporte de n vértices con masas $w_i>0$ y suponer $B>0$. Poner
$$
  d_i=\sum_{j\sim i}w_j,\qquad a=4B,\qquad \gamma_i=d_i-2a.
$$
Suponer que **cada mitad básica óptima es internamente regular**, es decir que para la selección h todos los vértices usados tienen grado $a$ en h. Equivale a que cada $a_h$ de [cargas](cargas.md) valga a. Esta hipótesis no se deduce de la optimalidad.

Entonces hay una partición en dos mitades enteras óptimas y regulares, $0<\gamma_i$ y $d_i\le a+1/4$ para todo i. Sea K el operador sobre vectores dado por
$$
              (Kz)_i=d_i z_i+\sum_{j\sim i}w_jz_j .
$$
Sea q el número de activas cuyo complemento no es óptimo. En particular $q=0$ si el grafo ponderado es regular, por la fórmula de diferencia de costes de §2. El valor propio $2a$ tiene multiplicidad al menos $2an-1-q$. Para todo $t>0$, los vértices de $\gamma_i\le t$ cumplen simultáneamente
$$
 \begin{split}
 \#\{i:\gamma_i\le t\}
    &\ge 2an-1-q-\frac{a+1/4}{t^2},\\
 \sum_{\gamma_i\le t}w_i&\le\frac{t}{2a(a+t)}.                    \tag{1}
 \end{split}
$$
Así, si $B\ge.02$ y $q=o(n)$, en una sucesión de soportes crecientes se puede exigir al menos un .08 de los vértices de masa **conjunta** $O(n^{-1/2})$, tomando $t=3/\sqrt n$ para n grande. Bajo ese mismo control de q se acota el orden si los pesos positivos son todos al menos $c/n$ para una constante $c>0$. La conclusión no cubre mitades irregulares ni grafones arbitrarios.

## 2. Emparejar las mitades

Por [cargas §1](cargas.md), si $a_h=a$ entonces $b_h>a$. Directamente, una coordenada no llena de grado a recibe masa de algún vecino usado porque $a>0$. El movimiento de s entre ellos disminuye el coste en $s^2$. Así todas las activas son enteras, sin pivote ni empate. Identificarlas con sus conjuntos S de vértices llenos. Se puede elegir el mismo umbral $a+\epsilon$ para todas, por finitud. En la ley de cargas cada vértice se usa con probabilidad exactamente $1/2$, pues la carga es $\epsilon$ en S y cero fuera.

El coste medio de los complementos coincide con B. En efecto, la diferencia entre costes de S y su complemento es la suma de $w_i d_i$ sobre S menos la mitad de la suma total. Toda activa de probabilidad positiva tiene entonces complemento óptimo. Fijar una pareja así, U y V. Por hipótesis ambas son regulares de grado a. Cada vértice tiene grado al otro lado estrictamente mayor que a. Su vecindad allí es independiente y por regularidad de aquel lado tiene masa a lo sumo $1/4$, pues las aristas que salen de un independiente de masa s dentro de la mitad pesan $as\le a(1/2-s)$.

## 3. Las columnas de signos

Cada activa S con complemento óptimo da el vector de signos $z=2\mathbf1_S-1$ con $Kz=2az$, pues sumando el término diagonal se anulan los vecinos del signo opuesto y se cuentan dos veces los del mismo signo. La matriz de cargas de [cargas §2](cargas.md) no requiere filas adicionales y sus filas son proporcionales a las indicadoras de las activas. Por tanto su rango es a lo sumo $1+q$ más la multiplicidad de $2a$. El término q se mantiene porque la ley dual puede dar masa cero a algunas activas. No se ha probado que todas sean emparejables.

El rango es al menos el número de vértices de cualquier independiente, por la segunda variación de [cargas](cargas.md). Alguna vecindad tiene más de $2an$ vértices, pues el promedio ponderado de sus **cardinales** es $\sum_i d_i>2an$. Esto da la cota de multiplicidad.

Restringir el espacio propio a los vectores nulos en $L=\{i:\gamma_i\le t\}$ cuesta a lo sumo $|L|$ dimensiones. En las otras coordenadas se obtiene por el cambio $u_i=\sqrt{w_i\gamma_i}z_i$ un vector propio de valor $-1$ de la matriz simétrica con entradas
$$
       [i\sim j]\sqrt{w_iw_j/(\gamma_i\gamma_j)}\qquad (i,j\notin L).
$$
La suma de cuadrados de sus entradas es a lo sumo $(a+1/4)/t^2$ por la cota superior de grado. Esto prueba la primera parte de (1).

## 4. Intercambiar dos independientes

Tomar cualquier independiente X en U, de masa $s\le a$. Escoger un vértice aleatorio de V con ley $2w_i$ y retirar la proporción $s/a$ de su vecindad interna en V. Se retira exactamente masa s de un independiente Y. Sustituir Y por X no puede mejorar el óptimo V. Las aristas perdidas pesan as. La ganancia consiste en las aristas entre X y la parte restante de V. Por regularidad cada vértice de V pierde en promedio una proporción $2s$ de su masa. Luego
$$
       as\le(1-2s)\sum_{i\in X}w_i(a+\gamma_i).
$$
Si $X\subseteq L$, resulta $s\le t/(2(a+t))$, también con s nulo. Tomar como X la intersección de L con la vecindad en U de un vértice aleatorio de U de ley $2w_i$. En media $s=2a\, w(L\cap U)$. Repetir al otro lado y sumar da la segunda cota de (1).

Si el grafo entero es regular de grado d, puede tomarse X de masa a en el intercambio, luego $d\ge a+a/(1-2a)$. Con $q=0$ y $t$ acercándose a $2a^2/(1-2a)$ por debajo en la primera parte de (1) se obtiene directamente
$$
      n\le\frac{1+(a+1/4)(1-2a)^2/(4a^4)}{2a}.
$$
Es una reducción finita de esta rama regular de los máximos secundarios. No se afirma que al reoptimizar sobre todos los pesos de un grafo regular vaya a conservarse la regularidad.

## 5. Reducir más el caso regular

Mantener $d_i=d$ y escribir $b=d-a$, grado de cada vértice en el grafo bipartito H de las aristas cruzadas entre U y V. En el intercambio anterior usar $X=N_H(y)$ en U e $Y=N_H(x)$ en V, con $x\in U,y\in V$. Son independientes de masa b. No hace falta $b\le a$ para un intercambio de este tipo, pues no se recorta la vecindad. El precio de retirar Y es ab y las aristas ganadas pesan $b^2-e(X,Y)$. Por tanto
$$
                    e(X,Y)\le b(b-a).
$$
Multiplicar por el indicador de $xy\in H$ y promediar por los pesos originales en $U\times V$. A la izquierda aparece la integral del cuadrado del codegrado en H entre dos vértices de U. Para cada $x\in U$ ese codegrado tiene integral $b^2$ sobre el segundo vértice de U y se anula en toda la vecindad interna de x por ausencia de triángulos. Por Cauchy resulta
$$
          \frac{b^4}{2(1/2-a)}\le\frac{b^2(b-a)}{2},\qquad
                b-a\ge\frac{b^2}{1/2-a}.                            \tag{2}
$$
En particular si $B\ge.02$ se tiene $a\ge.08$ y $b\ge(.42-\sqrt{.042})/2>.1075$ al resolver $b-.08\ge b^2/.42$. Así $d>.1875$ y $d-2a>.1075^2/.42>.0275$.

Ahora la vecindad media por cardinales tiene tamaño dn. El operador de adyacencia ponderado tiene el valor propio $-(d-2a)$ con multiplicidad al menos $dn-1$ y el valor propio d para las constantes. Su conjugada simétrica tiene suma de cuadrados de entradas igual a d. Por tanto
$$
       n\le\frac1d+\frac{1-d}{(d-2a)^2}<1080.
$$
La misma prueba de (2) funciona para cualquier partición en dos mitades enteras óptimas internamente regulares de un grafo regular. Sólo el paso al orden requiere el máximo secundario y la regularidad de todas las activas.

## 6. Tres momentos bajan el límite a 768

Tras la [lectura de §5](../review-128-regulares.md), incorporar la traza y la traza cúbica. Poner $g=d-2a$ y $u=31/5000$. Se tiene $d-g\ge4/25$ y $(d+g)^2\le(42/25)g$ por (2). La matriz simétrica de adyacencia ponderada tiene suma de valores propios cero por falta de lazos, suma de cuadrados d y suma de cubos cero por ausencia de triángulos. Todas sus raíces están en $[-d,d]$, por similitud con la matriz no negativa de suma d por filas.

Aplicar el polinomio $(d+x)(x-u)^2\ge0$ en todas estas raíces. Su suma se determina por los tres momentos. Considerando a la izquierda sólo $dn-1$ copias de $-g$ y una de d queda
$$
       (nd-1)(d-g)(u+g)^2+2d(d-u)^2\le d(d-2u)+ndu^2.             \tag{3}
$$
Por la tangente en $d+g=.215$ se tiene $1.25 g\ge .43 d-.215^2$. Así $d\ge3/16$ y $g\ge.02752+(d-3/16)/4$. Para $A=(d-g)(u+g)^2$ se obtiene por tangente
$$
       A\ge .16(u+.02752)^2+.002(d-3/16)>u^2.
$$
Dividir (3) por d y usar $1/d\le16/3$. Si $n\ge769$,
$$
     769(A-u^2)\le d-2u-2(d-u)^2+16A/3.
$$
La cota inferior de A y la tangente superior de la cuadrática de d en $3/16$ contradicen esta desigualdad ya en $d=3/16$, con diferencia creciente a la derecha de ese punto al pasar todos los términos al lado izquierdo. Luego $n\le768$. La cuenta y el uso de los momentos se verifican en [P128Regular](../../lean/Erdos/P128Regular.lean).
