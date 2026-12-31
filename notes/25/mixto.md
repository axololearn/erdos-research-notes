# Una parte de rango acotado y otra de tamaño subexponencial

30 de diciembre UTC. [Antecedentes](frontera.md). Usamos la proyección ponderada de [espectro §§2–3,7](espectro.md) y la idea de agrupar por divisores de la prueba de [Plasma](https://erdosproblems.ai/wiki/research/erdos_25/bounded_prime_rank). Las proyecciones aquí no conservan signos. En vez de desechar parejas de clases incompatibles, se separan los caracteres por su denominador exacto antes de aplicar Parseval.

## 1. Resultado con activación original

Sea r un entero positivo fijo. Para cada módulo q de la familia, omitir los factores primos de exponente al menos dos y, entre los de exponente uno, omitir los r mayores o todos si no alcanzan. Llamar B(q) al producto de los restantes. Suponer, al tender q a infinito en la familia, que
$$
           (\log B(q))^2(\log\log q)^r=o(\log q).                  \tag{1}
$$
Entonces con **una clase arbitraria por módulo**, activada en $n\ge q$, el conjunto excluido tiene densidad **natural** igual a la medida de Haar de la unión periódica U. El complemento tiene densidad natural $1-\mu(U)$ y en particular la densidad logarítmica del 25. No se presupone dependencia de otros residuos o restricciones sobre la elección de las cifras.

Se admite por ejemplo $\log B(q)\le (\log q)^{0.49}$ para todo q grande. La hipótesis (1) incluye el caso de rango acotado tras retirar la parte poderosa del [antecedente](https://erdosproblems.ai/wiki/research/erdos_25/squarefull_kernel_truncation). Aquí incluso en familias libres de cuadrados puede crecer sin límite el número de primos entre los restantes. La prueba aún usa una separación en tamaño entre estos últimos y la escala total.

## 2. Estimación mixta finita

Sean $X\to\infty$ entero, $W\ge1$ y
$$
             D=C W\log\log X
$$
con C absoluto suficientemente grande. Dividir los primos en dos grupos, bajo y alto. Considerar módulos distintos $q_i=b_i d_i$ hasta X, con $b_i$ en el grupo bajo y $d_i$ en el alto. Se exige
$$
          b_i\le e^W,\qquad d_i\le X e^{-10D}.                    \tag{2}
$$
La clase de i tiene parte baja $A_i=[a_i]_{b_i}$ y alta $C_i=[a_i]_{d_i}$. Sea V un conjunto que depende sólo de las coordenadas bajas y es una intersección de complementos de clases de módulo a lo sumo $e^W$, también bajas. Supondremos que el producto de las potencias primas máximas de los módulos que definen V es a lo sumo $e^{D/4}$. Se admite el caso sin clases, con producto uno. Definir
$$
 f(x,y)=1_V(x)\,1_{\bigcup_i(A_i\times C_i)}(x,y),\qquad
                         \beta=\mathbb E f
$$
en el producto de Haar de las dos partes. Aquí y en lo que sigue bastan productos finitos de coordenadas primarias de exponentes acotados por los datos.

Tomar conjuntos **disjuntos** $E_i\subset[1,X]$ de enteros con $n\in V,\ n\equiv a_i\bmod q_i$. Poner $\rho_i=|E_i|/X$ y $\rho=\sum_i\rho_i$. Si $\Delta(d)$ es el número de divisores positivos de d, se tiene uniformemente
$$
             \rho\le\sqrt{(1+o(1))\beta
                      \sum_i\Delta(d_i)\rho_i}+o(1).              \tag{3}
$$
En particular si cada $d_i$ tiene a lo sumo r factores contados con multiplicidad, $\rho\le2^r\beta+o_r(1)$. No se requiere que cada entero tenga un único testigo inicial. La asignación a un solo $E_i$ se hace en la prueba de densidad.

## 3. La proyección coincide en media sobre los puntos asignados

Agrupar las cifras bajas como en espectro §7, con peso $2^{k+1}\log p$ en el bloque de posiciones $[2^k,2^{k+1})$ de p, comenzando en 1. Sea $P_D$ la proyección sobre los soportes de peso conjunto a lo sumo D y $g=P_D f$, sólo en x. Para cada y fijo, $f(\cdot,y)$ es la diferencia entre los indicadores de dos uniones de condiciones bajas de coste a lo sumo $4W$. En efecto se añade el complemento de V como un primer lote de clases y se resta este primer lote. Cada $A_i$ condiciona un conjunto $J_i$ de bloques de peso a lo sumo $4W$. Cuando $y\in C_i$ y $A_i$ está presente, $f=1_V$ en la clase. Para separar V dentro del promedio aritmético usamos la observación siguiente.

Sea $h_y$ el indicador de la unión de las $A_j$ con $y\in C_j$ y de las clases del complemento de V, y $k=1-1_V$. Entonces $g(\cdot,y)=P_D h_y-P_D k$. Para $y\in C_i$ el primer indicador vale uno en todo $A_i$. Por espectro (3) aplicado en cada fijación de $J_i$ compatible con la clase,
$$
              \mathbb E\big[(1-P_Dh_y)^2\mid A_i\big]
                    \ll 9^{|J_i|}e^{-cD/W}.                        \tag{4}
$$
La norma de suma de valores absolutos de los coeficientes de Fourier ordinarios de $P_D h_y$ es a lo sumo $2e^D$. De hecho los caracteres de las cifras en el sentido de soportes de variables son funciones de período a lo sumo $e^D$ para cada soporte. La expansión en caracteres aditivos del grupo bajo sólo usa fracciones de denominador a lo sumo $e^D$, a lo sumo $4e^{2D}$ modos, y se aplica Cauchy con la norma cuadrática a lo sumo uno. Esto no presupone que el grupo bajo tenga período pequeño.

Promediar el cuadrado en (4) en los n de $[1,X]$ de la clase completa i. En la progresión de paso $q_i$ los modos constantes son exactamente los que promedian a una constante al condicionar en $A_i$, por coprimalidad de $d_i$ con el grupo bajo. Cada otro modo tiene período a lo sumo $e^{2D}$ en la progresión y promedio de módulo $O(e^{2D}q_i/X)$. Por la norma de coeficientes al cuadrado, el error total en ese promedio es $O(e^{4D}q_i/X)\ll e^{-5D}$. Sumando con los pesos de las progresiones, a lo sumo $2/q_i$ cada una, se obtiene
$$
 \sum_i\frac1X\sum_{n\in E_i}
               \mathbb E_{y\mid C_i}|1-P_D h_y(n)|^2=o(1).
$$
En efecto $\sum_i 9^{|J_i|}/q_i\ll(\log X)^9$ por el producto de Euler de espectro §7 con un índice. Para un exponente $a\ge1$ el factor sobre los bloques es a lo sumo $9a^{\log_2 9}$, de modo que el factor local es a lo sumo $1+9/p+O(1/p^2)$. La elección de C absorbe este coste.

Por la hipótesis sobre el período de V, el coste de juntar sus bloques es a lo sumo D. Por ello $P_D k=k$, que se anula en cada $E_i$. Por Cauchy se concluye
$$
              \rho=\sum_i\frac1X\sum_{n\in E_i}
                         \mathbb E_{y\mid C_i}g(n,y)+o(1).          \tag{5}
$$

## 4. Caras de la parte alta con coeficientes complejos

Escribir el desarrollo de g en caracteres aditivos como
$$
                 g(x,y)=\sum_{\theta,\gamma}
                        c_{\theta,\gamma}\,e(\theta x+\gamma y),
              \qquad e(z)=\exp(2\pi i z).
$$
Sea $\Theta$ el conjunto de fracciones módulo uno con denominador bajo a lo sumo $e^D$ que aparecen, incluida si se quiere la frecuencia cero. Como $P_D$ es una proyección ortogonal,
$$
                     \sum |c_{\theta,\gamma}|^2\le\beta.
$$
Si $\gamma$ tiene denominador exacto l, su promedio condicionado en $C_i$ es cero salvo $l\mid d_i$, y en este caso vale $e(\gamma a_i)$. Por Cauchy, basta acotar la suma de cuadrados de las cantidades que multiplican los $c_{\theta,\gamma}$ en (5).

Para cada l divisor de algún $d_i$ y $0\le a<l$, definir
$$
    E_{l,a}=\bigcup_{i:\ l\mid d_i,\ a_i\equiv a\bmod l} E_i,
       \qquad u_{l,a}(\theta)=\frac1X\sum_{n\in E_{l,a}}e(\theta n).
$$
Estas son las caras usadas aquí. Para cada l y $\theta$, la suma de cuadrados de los factores de (5) sobre las $\gamma$ de denominador exacto l satisface
$$
  \sum_{\substack{0\le j<l\\(j,l)=1}}
       \left|\sum_{a<l}e(ja/l)u_{l,a}(\theta)\right|^2
               \le l\sum_{a<l}|u_{l,a}(\theta)|^2 .                \tag{6}
$$
Esto es Parseval tras completar a todos los residuos j, incluido el caso $l=1$. Es esencial que se complete la suma de cuadrados. Una cota que elimine parejas incompatibles antes de calcular los cuadrados podría cambiar el signo.

Para un l,a fijos, sobre la progresión $n\equiv a\bmod l$ en $[1,X]$ se cumple
$$
         \sum_{\theta\in\Theta}|u_{l,a}(\theta)|^2
                      \le(1+o(1))\frac{|E_{l,a}|}{Xl}.            \tag{7}
$$
En efecto, sea N la cantidad de términos de esa progresión. La matriz de Gram de las exponenciales con la norma del promedio en ella tiene diagonal uno. Dos frecuencias distintas siguen siendo distintas al multiplicarlas por l por la separación de los grupos primos. La diferencia tiene período a lo sumo $e^{2D}$ y el producto escalar es $O(e^{2D}/N)$. Al haber a lo sumo $4e^{2D}$ columnas, el error en norma respecto de la identidad es $O(e^{4D}/N)=o(1)$ por la suma de cada fila, pues $N=X/l+O(1)\ge e^{10D}-1$. Así la suma de cuadrados de los productos escalares de un vector con esas columnas es a lo sumo $1+o(1)$ veces la norma al cuadrado del vector, por dualidad. Aplicarlo al indicador de $E_{l,a}$ y multiplicar por $(N/X)^2$ da (7).

Sumando (6) y (7) se obtiene para la suma de cuadrados buscada
$$
             (1+o(1))\sum_{l,a}|E_{l,a}|/X
             =(1+o(1))\sum_i \Delta(d_i)\rho_i
$$
como cota superior, pues cada n asignado a i se cuenta una vez por divisor de $d_i$. Junto con (5) prueba (3).

## 5. Cortar los módulos de (1)

Escribir $L=\log X$, $J=\log L$. Tomar
$$
     W_0=\max\{10J,\ \max_{q\in\mathcal Q,\ q\le X}\log B(q)\},
            \qquad W=(r+2) W_0 .
$$
Usar cero si la familia está vacía. Por (1), $W^2 J^r=o(L)$, también tras tomar el máximo, ya que $t/(\log t)^r$ es eventualmente creciente.

Primero descartar todos los módulos cuya parte poderosa, producto de las potencias de exponente al menos dos, sea mayor que $L^8$. Su coste en la proporción de enteros excluidos hasta X es a lo sumo
$$
              (1+L)\sum_{s>L^8,\ s\ \mathrm{poderoso}}1/s=o(1).
$$
En efecto una clase activada cuesta como máximo $1/q$ y se usa la cola de los poderosos por su expresión como cuadrado por cubo. Poner en el grupo bajo los primos hasta $\exp W_0$. En los módulos restantes, la parte poderosa, el producto B(q) y las potencias primas entre los r factores retirados que sean bajas dan $b\le e^W$. La parte alta d es libre de cuadrados con a lo sumo r factores.

Descartar ahora los $d>Xe^{-10D}$ con $D=CWJ$ como en §2. Tienen suma de recíprocos
$$
                 \ll_r \frac{D J^{r-1}}{L}.                      \tag{8}
$$
En efecto $D=o(L)$, por lo que el mayor primo p de d supera $X^{1/(2r)}$. Sumando sobre $v=d/p$ se paga $O_r(J^{r-1})$ por sus recíprocos por Mertens. Para cada v el intervalo de p tiene razón a lo sumo $e^{10D}$ entre extremos, y se cubre con $O(D)$ intervalos diádicos. En cada uno, por la cota de Chebyshev para la cantidad de primos y el límite inferior para p, la suma de recíprocos es $O_r(1/L)$. Esto prueba (8). Al permitir los b hasta $e^W$ y cobrar por cada módulo $1/(bd)$, el coste total es
$$
                O_r(WD J^{r-1}/L)=O_r(W^2J^r/L)=o(1).
$$

## 6. Paso a densidad natural

Fijar un prefijo de la lista de módulos hasta un entero M. Para X suficientemente grande todos los primos del prefijo son bajos y el conjunto V que evita ese prefijo satisface los dos requisitos de §2. Entre los enteros hasta X en V eliminados por las clases activadas de módulos mayores que M, quitar los que sólo pueden eliminarse con los módulos descartados en §5. Asignar cada entero restante a un módulo testigo no descartado mayor que M. Para esos conjuntos $E_i$ la medida $\beta$ de §2 es a lo sumo $\mu(U\setminus U_M)$, donde $U_M$ es la unión de clases completas hasta M. El límite superior de la proporción en V eliminada es por (3) a lo sumo
$$
                          2^r\mu(U\setminus U_M).
$$
El prefijo por sí solo elimina asintóticamente proporción $\mu(U_M)$ y el resto fuera de V está ya en el prefijo periódico. Tomar $M\to\infty$ demuestra la igualdad de densidades anunciada.
