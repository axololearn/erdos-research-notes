# Búsqueda exacta por estados con masa acumulada

30 de diciembre de 2026 UTC. [Problema y bibliografía](frontera.md). Los logaritmos en las estimaciones asintóticas son naturales.

**Teorema.** Para cada entero fijo $t\ge2$ existe un algoritmo determinista que calcula $M_t(N)$ y devuelve un conjunto máximo en tiempo
$$
                       \exp\big(O_t((1+\log N)^2)\big).
$$
Se supone el teorema de estabilidad de [López Sanz](https://github.com/llopez-s/erdos-635-odd-neighborhoods/blob/930e1c5a66bd05f5890500f58fb80bdd2bece1bb/stability.tex), con sus dependencias, y las propiedades de los pesos de [Volokitin, §§3–7](https://github.com/jeckside/erdos-635/blob/102e7f237264d8af61888486222612282bebdc93/paper/main.tex). El corolario de López Sanz da tiempo $\exp(O_t((1+\log N)^3))$ por enumeración de subconjuntos. La mejora aquí evita listar todos los subconjuntos de un tamaño dado.

Como en aquel corolario, es una afirmación de existencia para t fijo. Se precisan dos constantes superiores dependientes de t. Damos un algoritmo con entradas para esas constantes, sin extraer valores numéricos que funcionen para todo N ni prometer un método práctico. No se determina la fórmula del máximo ni la constante del exceso.

## 1. Una dominación independiente del óptimo

En el grafo del problema escribamos $\Gamma(S)$ para el conjunto de vecinos impares de un conjunto de pares S. Se buscan pares independientes que maximicen
$$
                       \beta(S)=|S|-|\Gamma(S)|.
$$
Se añaden todos los impares disponibles. Sea S un óptimo con el menor número de pares, $s=|S|$, $b=|\Gamma(S)|\le s$ y $L=1+\lfloor\log_2 N\rfloor$, tomando $N\ge1$. Por minimalidad,
$$
       |\Gamma(S)\setminus\Gamma(T)| < |S\setminus T|
                  \qquad\text{para todo }T\subsetneq S.           \tag{1}
$$
Ningún impar es vecino privado de un par de S, y la estabilidad da $s\le S_0=C_tL^2$. De los pesos de Volokitin se deduce que hay una matriz no negativa $W=(w_{yz})_{S\times\Gamma(S)}$ soportada en las adyacencias, con sumas de filas y columnas a lo sumo uno y
$$
                   \sum_{y,z}w_{yz}\ge s-K,\qquad K=B_t L.         \tag{2}
$$
En efecto la capacidad de las columnas es la proposición de §6 y la suma de déficits positivos es $O_t(\log N)$ en §7. Reducir cada fila que exceda uno hasta uno. Las filas descartadas se cuentan con déficit uno. Para N por debajo del umbral de ese trabajo se puede usar la matriz cero aumentando $B_t$. Elegir $B_t,C_t$ enteros positivos.

Es esencial que exista un conjunto de pesos racionales $q_z(y)$ que se calcula **sin conocer S**, con $\sum_y q_z(y)\le1/2$ y $q_z(y)\ge w_{yz}/8192$. No hace falta que W sea racional. Construimos una lista aditiva de pesos para cada z impar. Omitimos siempre los y que no sean vecinos pares en rango y al final dividimos todo por 8192.

* Para cada potencia de primo $d=p^i\mid z$, $i\ge1$, asignar a cada $y=z\pm d,z\pm3d$ el peso
$$
                  2(1+\lfloor\log_2 p\rfloor)/\lfloor\log_2 z\rfloor.
$$
No se aplica a $z=1$. La suma es a lo sumo 32 porque $\sum_{p^i\mid z}\log_2 p=\log_2 z$. Cubre los pasos ordinarios, incluidos los sustitutos, pues su tasa no supera $\log p/\log(\min(N,4z))$. Si hay un primo grande $p>\sqrt N$ del tipo LP de Volokitin dividiendo z, el mismo peso es al menos uno, suficiente para sus contribuciones en $z=y\pm p,y-3p$. Ese primo no es usual en la distribución original y no se cuenta por duplicado para el mismo paso.
* Para todo $y=Du$ con D su parte diádica y u impar, si $z=(D-1)u$ e $y\le N<y+u$, asignar una unidad. Hay a lo sumo uno, por los intervalos $I_D$ de [puros §3](puros.md). Esto cubre las reservas de Volokitin, que sólo se retienen con $N-y<u$.
* Asignar una unidad por cada aparición $z=(D\pm1)u$ con $y=Du$, D parte diádica, $M=D\pm1$ y $M^5\ge z$. Toda marca de suplemento positivo de Volokitin satisface $\log M\ge(\log(6y))/5$ por su lema de recorte, y $z\le 3y/2$. Hay a lo sumo 2050 apariciones. Para verlo sea $\ell=\log_2 z$. Si $\ell\le120$ basta contar exponentes, ya que $D\le z+1$. En otro caso, para un mismo signo, separar los exponentes en intervalos de longitud $\ell/200$ en $[0,\ell+1]$. Si hubiera seis en uno de ellos, los seis coeficientes dividirían z, cada uno sería al menos $z^{1/5}$ y cada mcd de dos sería a lo sumo $2^{1+\ell/200}$ por resta tras multiplicar el menor por una potencia de dos. El mínimo común múltiplo es al menos el producto dividido por el producto de los quince mcd, pues la desigualdad vale en cada valuación prima. Esto da $\log_2\operatorname{mcm}\ge6\ell/5-15(1+\ell/200)>\ell$. Hay a lo sumo 205 intervalos y dos signos.

La suma antes de normalizar es menor que 4096. Los cuatro términos de la definición de Volokitin quedan dominados, independientemente de los empates y prohibiciones que puedan depender de S.

## 2. Un ensayo que recupera el óptimo

Usar $r=2K$ posiciones ficticias seguidas de los impares que se vayan descubriendo. En cada posición ficticia elegir un par y de $[1,N]$ con probabilidad $1/(2N)$ para cada y y no elegir nada con la probabilidad restante. Para cada impar z elegir y con probabilidad $q_z(y)$ y nada con el resto. Todas las elecciones son independientes y se pueden imaginar hechas por adelantado.

Empezar con $T=\varnothing$, e incorporar a T lo que salga de todas las posiciones ficticias. A partir de entonces tomar el menor impar de $\Gamma(T)$ que no se haya examinado, ejecutar su elección e incorporar a T el resultado, si lo hay. Terminar cuando se acaben esos impares. Se puede abandonar la rama si T pierde independencia o si $|T|$ o $|\Gamma(T)|$ excede $S_0$.

**Probabilidad de éxito.** Con probabilidad al menos
$$
                   P_0=2^{-16(S_0+2K)}N^{-2K}                    \tag{3}
$$
se termina con el S fijado antes. Para probarlo, extender W a una matriz doblemente estocástica de orden $h=b+2K$. Tiene $2K$ columnas nuevas y $h-s$ filas nuevas. El déficit total de las filas reales es $s-\sum w\le K$, y el de las columnas reales $b-\sum w\le K$. Además $s-b\le K$, luego $h-s\ge K$. Distribuir el primer déficit en las columnas nuevas, el segundo en las filas nuevas, respetando capacidad uno. Los márgenes restantes del rectángulo nuevo por nuevo son no negativos e iguales en masa. Rellenarlo por transporte, por ejemplo por el producto de márgenes dividido por la masa si ésta es positiva.

Por el [teorema de Egorychev y Falikman](https://arxiv.org/abs/math/0504397), el permanente es al menos $h!/h^h\ge e^{-h}$. Contraer todas las filas ficticias a una sola opción vacía. Cada permutación asigna a cada columna una fila real o el vacío y cubre S. Para una misma asignación contraída, la suma de los productos de las permutaciones que la realizan está acotada por el producto de las entradas correspondientes en las columnas, usando para el vacío la suma sobre filas nuevas. En la expansión de ese producto se admiten incluso repeticiones de filas nuevas.

En el ensayo, para las columnas reales cada una de esas entradas contraídas recibe al menos $1/8192$ de su peso, incluso el vacío. Para posiciones ficticias el factor es al menos $1/(2N)$. Las asignaciones contraídas distintas son sucesos disjuntos en las elecciones adelantadas. Se obtiene probabilidad al menos $e^{-h}8192^{-b}(2N)^{-2K}\ge P_0$.

En cada una de esas asignaciones se mantiene $T\subseteq S$. Si el procedimiento se parase con $T\subsetneq S$, cada par que falta estaría asignado a una columna distinta de $\Gamma(S)\setminus\Gamma(T)$. Esto contradice (1). En particular no se exige que el proceso visite los impares en un orden prefijado.

## 3. Eliminar el azar

Calcular la distribución del ensayo por niveles. Un estado consiste en T y el conjunto A de impares ya procesados, y la etapa se conoce por el nivel. Las primeras $2K$ transiciones son ficticias y después cada transición añade un elemento a A. Pasan a lo sumo $D_0=2K+S_0$ niveles. Cada estado reparte su masa según las reglas racionales anteriores. Sumar todas las llegadas al mismo estado antes de descartar. Si es terminal, registrar el valor de $\beta(T)$ y un testigo. Retener sólo los estados con masa al menos
$$
               \delta=\frac{P_0}{2(D_0+1)4^{S_0}}.                \tag{4}
$$
La probabilidad de alcanzar S que se pierde por la poda es a lo sumo $(D_0+1)4^{S_0}\delta$. En efecto, en cada nivel los ensayos que alcanzan S sólo pasan por pares $T\subseteq S,A\subseteq\Gamma(S)$, a lo sumo $4^{S_0}$ posibilidades. La masa que se descarta se cuenta en el primer descarte y ya incorpora las podas de niveles anteriores. Unir llegadas es lícito porque el futuro condicionado sólo depende del estado, y ninguna posición se consulta dos veces. Por (3) aún se alcanza S. Todos los estados registrados son factibles y se toma el mejor de sus valores, con el conjunto vacío como alternativa.

La masa total por nivel es a lo sumo uno. Por tanto se retienen a lo sumo $1/\delta$ estados y antes de agrupar se generan a lo sumo $(N+1)/\delta$ llegadas. El conjunto, sus vecinos y la distribución se calculan en tiempo polinómico en N. Un denominador común de las probabilidades de transición es
$$
              2N\cdot8192\cdot L!
$$
y a profundidad j sirve su potencia j. Esto da longitud de bits polinómica en N para t fijo, incluida la comparación con (4). La ordenación y suma se pueden hacer determinísticamente. En total el tiempo es
$$
             \exp\big(O(S_0+K\log(2N)+\log(2N))\big).
$$
Esto prueba el teorema. La misma lista de estados terminales contiene todos los óptimos con la menor cantidad de números pares, pues el argumento se aplica separadamente a cada uno. No da una cota semejante para el número de óptimos que permiten intercambios individuales reversibles.

## 4. Comprobaciones y alcance

El [programa](../../experiments/635/states.py) reproduce la búsqueda con fracciones exactas en ocho casos pequeños. Para las pruebas se calculan $S_0$ y K por enumeración independiente, usando emparejamientos sustentados por q. En estos ocho casos $K=S_0$ y se recuperan todos los máximos con la menor cantidad de números pares. Esto comprueba la implementación a pequeña escala, sin extraer constantes universales.

Para ver una transición que sí requiere las columnas reales, se toma además la terna de [wwwwwwwoooo](https://github.com/wwwwwwwoooo/lopez-61-lean/releases/tag/v1.0.0) en la [parametrización de Ibáñez Sánchez](https://doi.org/10.5281/zenodo.25507641) con $A=2^{67}$, $N=B$, $t=T$. El programa comprueba la pureza por cofactores, la independencia y (1) para los tres números. En el subproblema que sólo admite esos tres pares se pueden usar $S_0=3$, $K=1$, emparejando los dos superiores con sus marcas. Elegir el interior y el vacío en las dos posiciones ficticias, y luego en cada marca elegir el superior por la regla de reserva, tiene probabilidad al menos $1/(4N\cdot8192^2)>P_0$. Se comprueba este camino concreto sin enumerar todos los enteros hasta B. No se determina el óptimo irrestricto en B. [Salida](../../experiments/635/states.txt).

[Lean](../../lean/Erdos/P635States.lean) comprueba la conversión a una desigualdad de cardinales, la imposibilidad de detenerse antes de tiempo dada la inyección, los márgenes, la cuenta de seis coeficientes y dos desigualdades de probabilidad y presupuesto. El permanente, los resultados externos, la dominación de pesos y la corrección formal de todo el algoritmo quedan en papel. Dos [lecturas](../review-635-estados.md) [independientes](../review-635-dominacion.md) examinaron §§1–3. No son arbitraje humano ni certifican prioridad.
