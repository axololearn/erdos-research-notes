# Concentración máxima de las incidencias sobre una curva arbitraria

29 de diciembre de 2026 UTC. Resultado parcial para [Erdős 711](fuentes.md). A diferencia de la [reconstrucción de pesos](curvas.md), aquí se usan los pasos primos, la ventana común y la condición de Hall. No se supone que los inicios dependan de una fórmula dada. Se aplica un resultado uniforme de Binyamini, Cluckers y Novikov.

## Resultado

Fijar $\epsilon>0$. Tomar M primos distintos $p\in(n/2,n]$, con M positivo, y progresiones enteras $S_p$ de longitud $n^\epsilon\le L<n/4$ y paso p, contenidas en una misma ventana de diámetro a lo sumo $nL$. Suponer que su unión U tiene a lo sumo M puntos. Tras una traslación entera común tomar $U\subset[0,nL]$. Escribir
$$
                 \mathcal I=\{(p,x):x\in S_p\}.
$$
Sea F un polinomio complejo no nulo en dos variables de grado total D positivo. Llamar R al grado máximo de un factor irreducible de F sobre $\mathbb C$, y $\operatorname{ord}_z F$ al menor grado de un término no nulo de Taylor en z. Para una constante absoluta $\kappa$ y uniformemente en todos los polinomios, se tiene
$$
       \sum_{z\in\mathcal I}\operatorname{ord}_z F
          \ll_\epsilon D\left(\frac ML+R(\log n)^\kappa\right).         \tag{1}
$$
En particular cada una de las siguientes afirmaciones vale incluso para curvas elegidas a la vista de todas las incidencias.

1. Si $D\le L^{2-\delta}$ para $\delta>0$ fijo, hay $O_\epsilon(D M/L)$ incidencias en la curva para n suficientemente grande según $\epsilon,\delta$. Es una fracción $O_\epsilon(D/L^2)$ de la tabla.
2. Para contener una fracción positiva fija de las incidencias hace falta $D\ge L^{2-o(1)}$. Si $M=L^{3+o(1)}$ este exponente es óptimo, pues por álgebra lineal hay un polinomio no nulo de grado $O(\sqrt{ML})$ que se anula en toda la tabla.
3. Si una curva de grado D contiene los puntos $(p,a_p)$ de los inicios de una fracción positiva fija de las filas, se necesita $D\gg_\epsilon L$, con dependencia adicional en esa fracción. Vale también para cualquier elección de un punto por fila, simultáneamente.

Usamos el límite $M\gg L^3$ de [Chen y Korsky, lema 2.1](https://arxiv.org/pdf/2607.26450v2#page=3), pues una diferencia positiva en la ventana es menor que el producto de dos primos de la banda. Si L es impar, para aplicar ese lema se truncan las filas a $L-1$ puntos únicamente en este paso. La unión no crece y aun $nL+1$ es menor que el producto de dos de esos primos para n grande. Se recuperan después las filas originales. Así $M/L\gg L^2$. La primera consecuencia se sigue de $R\le D$ y $L^\delta\gg(\log n)^\kappa$. La segunda se deduce de la primera para todo $\delta>0$. Para la tercera, si $D<L$ la primera ya exige la cota, y en otro caso es inmediata.

## 1. Componentes de grado acotado

Fijar $b=\lceil 8/\epsilon\rceil+1$. Sea G un factor irreducible de grado $1\le r\le b$. Demostraremos que toca sólo $O_\epsilon(M/L)$ filas. Si tiene a lo sumo $r^2$ puntos de la tabla es inmediato. En caso contrario está definido, salvo escalar, por un polinomio entero con altura a lo sumo $n^{O_\epsilon(1)}$, donde altura significa el máximo valor absoluto de un coeficiente.

En efecto la matriz de evaluación en esos puntos de los monomios de grado a lo sumo r tiene núcleo de dimensión uno. Si hubiera dos relaciones independientes, alguna sería un polinomio no múltiplo de G de grado a lo sumo r con más de $r^2$ ceros comunes, imposible por Bézout. Las entradas de la matriz son enteras de tamaño a lo sumo $n^{2r}$. Elegir tantas filas independientes como el rango y tomar los menores máximos con signos alternos da un vector de coeficientes con la cota anunciada, pues su dimensión depende sólo de b. Sustituir G por ese múltiplo entero.

La componente vertical $p=c$ toca una sola fila como máximo y aporta a lo sumo L incidencias. Para toda otra componente $G(0,X)$ no es el polinomio cero, pues en caso contrario G sería divisible por la primera variable. Si $G(p,x)=0$ en una incidencia, entonces
$$
                   p\mid G(0,y)\qquad\text{para cada } y\in S_p
$$
por $x\equiv y\bmod p$. Omitir las a lo sumo r posiciones y que son raíces de $G(0,X)$. En cada otra posición $|G(0,y)|\le n^{O_\epsilon(1)}$ y sólo $O_\epsilon(1)$ de los primos de la banda pueden dividirlo. Si J es el número de filas tocadas, por tanto
$$
                         J(L-r)\ll_\epsilon |U|\le M .
$$
Cada fila aporta a lo sumo r incidencias en la componente no vertical y cada multiplicidad es a lo sumo r. Incluyendo las componentes verticales y el caso de pocos puntos, la suma de órdenes de G es $O_\epsilon(M/L)$.

## 2. Componentes de grado creciente

Sea ahora G irreducible sobre $\mathbb C$ de grado $r>b$ y H el número de sus puntos en la tabla. De nuevo si $H>r^2$, necesariamente G es proporcional a un polinomio real, por la misma prueba de rango, sin necesitar cotas para sus coeficientes. Se puede aplicar el [teorema 1 de Binyamini, Cluckers y Novikov](https://arxiv.org/pdf/2302.04209#page=2) a esa forma real irreducible en el plano. Cada coordenada es entera de altura a lo sumo $n^2$. Se obtiene, con constantes absolutas,
$$
                         H\ll r^2 n^{4/r}(\log n)^\kappa .
$$
También cubre $H\le r^2$. Para las multiplicidades adicionales elegir una derivada parcial no nula de G. Tiene grado menor que r y no comparte componente con G. En cada punto de orden m mayor que uno su orden es al menos $m-1$, y la multiplicidad de intersección local es al menos $m(m-1)$. Por Bézout la suma de las contribuciones adicionales $m-1$ no supera $r(r-1)$.

Para $b<r<\log n$ se cumple
$$
             r n^{4/r}(\log n)^\kappa\le
               (\log n)^{\kappa+1}L^{1/2}\ll M/L.
$$
Para $r\ge\log n$ se tiene $n^{4/r}\le e^4$. Por tanto la contribución de G es
$$
              \ll_\epsilon r\big(M/L+r(\log n)^\kappa\big).
$$
Los órdenes de anulación se suman al multiplicar factores, incluidos los repetidos. Al sumar sus grados con repetición se obtiene D y cada r es a lo sumo R. Esto prueba (1).

## Otras elecciones de representantes

El argumento sigue siendo válido para una tabla que sustituya cada $S_p$ en las **coordenadas observadas** por hasta L enteros distintos congruentes módulo p con el inicio y de valor absoluto a lo sumo $n^C$ para C fijo, aunque no estén en U. Para los primos que dividen $G(0,y)$ se siguen contando los y de las progresiones originales. En los menores y en la altura del teorema de puntos se reemplaza el exponente 2 por $\max(2,C)$ y en b se usa $\lceil 4\max(2,C)/\epsilon\rceil+1$. La constante implícita puede depender de C. Así el resultado permite cortes que dependan de la fila y desplazamientos enteros de la ventana, dentro de esa cota de tamaño.

El obstáculo pendiente es forzar una concentración de esta magnitud en alguna curva de grado bajo. Ni la compresión de cada proyección $x+tp$ en [ciclotomía](ciclotomia.md), ni la reconstrucción de pesos sobre subconjuntos de [curvas](curvas.md), proporcionan esa concentración.


## Control finito

El [programa de curvas](../../experiments/711/curvas.py) lee directamente los datos numéricos de la [obstrucción ternaria](ternaria.md). En las 46 parejas de paso e inicio, el primer grado de una ecuación algebraica no trivial es nueve. En las 138 incidencias es dieciséis. En efecto el rango de los monomios en el grado anterior es máximo en columnas incluso módulo el primo 1000003, y en los grados indicados ya hay más monomios que puntos. Es una comprobación de tamaño pequeño, ajena a las hipótesis asintóticas.

[Revisión de IA](../review-711-40.md) sin objeción invalidante. Se añadió la precisión sobre la longitud par para aplicar Chen y Korsky.

    python3 -I -B experiments/711/curvas.py
