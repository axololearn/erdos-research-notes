# Lecturas con acarreos en escalas geométricas

30 de diciembre de 2026 UTC. Segunda vuelta del [1192](frontera.md). Aun si los dígitos se intercalan, una construcción de energía lineal tiene que desordenar mucho las etapas. Las particiones de esta nota pueden elegirse independientemente en cada escala, incluso después de ver el conjunto.

## 1. Desigualdad para observaciones

Sea G un grupo abeliano finito de orden N. Sea $\mu$ una ley de probabilidad en G y $r\ge2$. Usar
$$
       F=N\sum_y(\mu^{*r}(y))^2=\sum_{\xi\in\widehat G}u_\xi^r,
       \qquad u_\xi=|\widehat\mu(\xi)|^2,
$$
con transformada de medidas sin normalizar. Para la ley uniforme en A se tiene $F=NE_r(A)/|A|^{2r}$.

Para cada j elegir un número $1\le M_j\le N$ con $M_{j+1}\ge2M_j$, una partición $\mathcal P_j$ de G en celdas de tamaño a lo sumo $N/M_j$ y una colección de submedidas positivas $\mu_{ja}$ de suma a lo sumo $\mu$. Escribir $T_{ja}$ para sus soportes no vacíos y
$$
        L_{ja}=\mathbb E_z \#\{P\in\mathcal P_j:P\cap(T_{ja}+z)\ne\varnothing\},
        \quad
        D_j=\sum_a\frac{\|\mu_{ja}\|_1^2}{L_{ja}}
$$
con z uniforme en G. Basta trabajar con familias finitas. No se exige que las submedidas sean uniformes ni tengan soportes disjuntos.

**Teorema.** Se cumple
$$
                 \sum_j M_j D_j^r\le C_r F,\qquad
                 C_r=(1-2^{-(1-1/r)})^{-r}.                  \tag{1}
$$

En efecto, en cada submedida trasladada, Cauchy acota la suma de cuadrados de sus masas por celdas inferiormente por la masa total al cuadrado dividida por el número de celdas tocadas. Las demás contribuciones al cuadrado son no negativas. Promediar y aplicar Jensen da
$$
       D_j\le \mathbb E_z\sum_{P\in\mathcal P_j}\mu(P-z)^2
            =\sum_\xi u_\xi\, w_j(\xi),\qquad
       w_j(\xi)=N^{-2}\sum_{P\in\mathcal P_j}
                    \left|\sum_{x\in P}\xi(x)\right|^2 .
$$
La identidad es Parseval al variar z. Se tiene $\sum_\xi w_j(\xi)=1$ y $0\le w_j(\xi)\le1/M_j$ por el tamaño máximo de celda. Ordenar los u en forma decreciente y denotar por u(s) su función escalonada en $0<s\le N$, con intervalos de longitud uno. Llenando primero en ese orden,
$$
                   D_j\le M_j^{-1}\int_0^{M_j}u(s)\,ds .
$$
Poner $M_0=0$ y $a_i=(\int_{M_{i-1}}^{M_i}u(s)^r ds)^{1/r}$. Por Hölder
$$
        M_j^{1/r}D_j\le\sum_{i\le j} (M_i/M_j)^{1-1/r}a_i
                  \le\sum_{i\le j}2^{-(j-i)(1-1/r)}a_i.
$$
La desigualdad triangular en la norma de orden r da (1), ya que $\sum a_i^r\le F$. En particular vale simultáneamente para los supremos de $D_j$ tomados por separado.

## 2. Dígitos mezclados

Representar $\mathbb Z/N$ en un sistema de bases enteras cuyo producto es N, de menor a mayor peso. En la escala j observar un conjunto cualquiera de dígitos de producto de bases $M_j$, repartidos en $b_j$ intervalos contiguos. Al trasladar todos los elementos de una celda por una constante, cada intervalo observado tiene a lo sumo dos resultados posibles debido al acarreo que entra. El primer intervalo tiene sólo uno si contiene la unidad. En (1) usar las celdas de observación y como submedidas las restricciones de $\mu$ a esas celdas. Si se observan $s_j$ valores en el soporte,
$$
       \sum_j M_j(2^{b_j}s_j)^{-r}\le C_r F.                    \tag{2}
$$
La misma conclusión vale en los enteros para A en $[0,N)$, sustituyendo F por $rNE_r^{\mathbb Z}(A)/|A|^{2r}$, pues una suma módulo N admite a lo sumo r sumas enteras. Se pueden usar órdenes de dígitos y bases diferentes en cada escala. Tampoco es preciso observar el mismo conjunto de posiciones en dos escalas sucesivas.

Ejemplo. Hay t etapas con bases $p_1,\ldots,p_t\ge2$, quizá repetidas. Cada etapa produce r dígitos en su base. En una clase de cardinal $n=\prod_i p_i$ los dígitos de las primeras j etapas sólo tienen a lo sumo $\prod_{i\le j}p_i$ patrones. Reordenar arbitrariamente las $rt$ posiciones y codificar cada palabra como un entero de $[0,n^r)$. Si no se pierde cardinal y la energía es a lo sumo $K n^r$, (2) implica
$$
         \sum_{j=1}^t 2^{-rb_j}\le r C_r K,\qquad
         \frac1t\sum_{j=1}^t b_j\ge
                    \frac1r\log_2\frac{t}{r C_r K}.
$$
En particular hay a lo sumo $r C_r K\,2^{rb}$ prefijos ocupando b o menos intervalos en la nueva codificación. El resultado sólo es necesario. Una permutación complicada podría destruir la cobertura.

## 3. Aplicación a los bloques proyectados

Considerar los parámetros de [MacKenzie, versión 2](https://doi.org/10.5281/zenodo.25510616), lema 10 y proposición 13. Sea $m\le n^r\le(2r+2)^r m$ y $Q_0=2r+2$, $Q_i=p_i Q_{i-1}$, $p_i\le 2Q_{i-1}$ primos con $Q_t=n$. Cada clase $A_i$ de la elevación tiene n puntos en $(\mathbb Z/n)^r$ y a lo sumo $Q_j$ patrones distintos al reducir las r coordenadas módulo $Q_j$. Al escribir las coordenadas consecutivamente en base n por $\varphi$, cada observación de $M_j=Q_j^r$ valores posibles ocupa a lo sumo r intervalos en la base mixta, con $Q_0$ como primer dígito de cada coordenada. Así, **todo subconjunto** $U\subseteq\varphi(A_i)$ satisface
$$
         E_r^\mathbb Z(U)\ \ge\
         \frac{(t+1)|U|^{2r}}{r C_r\, 2^{r^2}n^r}.             \tag{3}
$$
En (1) las observaciones se numeran desde 1, aquí desde 0. Para el vacío es inmediato. Se tiene $t+1\gg_r\log\log(10m)$ pues $\log(2Q_j)\le2\log(2Q_{j-1})$.

El conjunto $B_m$ de la proposición 13 es la unión módulo m de a lo sumo $r^2$ traslaciones de tales clases codificadas. Para $V\subseteq B_m$, escoger al menos $|V|/r^2$ elementos de una de ellas y levantarlos inyectivamente a U. La igualdad de sumas enteras antes de trasladar implica igualdad de sumas módulo m después de trasladar. Por tanto
$$
       E_r^{\mathbb Z/m}(V)\gg_r
                 \frac{|V|^{2r}}m\,\log\log(10m).              \tag{4}
$$
Para representantes mínimos no negativos o su traslación, la energía entera es al menos la cíclica dividida por r. Esto da la cota inferior de orden $m\log\log(10m)$ para la proyección completa por su tamaño mínimo $m^{1/r}$, y también para cualquier porción que conserve una fracción fija de ese tamaño.

Sea A la base de §5 de MacKenzie o cualquier construcción de la misma forma con a lo sumo una cantidad fija de traslaciones positivas enteras por múltiplos de m de los representantes de $B_m$ para cada m diádico. Si $A'\subseteq A$ sigue siendo base asintótica de orden r, se tiene para todo X suficientemente grande
$$
                   \sum_{u\le X} f_{r,A'}(u)^2\gg_r X\log\log X
$$
con dependencia adicional del número permitido de traslaciones. En efecto, $A'\cap[0,X/r]$ tiene tamaño al menos $c_r X^{1/r}$ por cobertura hasta $X/r$. Los bloques con $m<\delta X$ contienen en total $O_r((\delta X)^{1/r})$ elementos por la cota de tamaño y la serie geométrica. Para $\delta>0$ fijo suficientemente pequeño, al menos una de las acotadas porciones restantes con $\delta X\le m\le X/r$ debe contener $\gg_r X^{1/r}$ elementos. Aplicar (4) ahí. Todas las sumas de la porción restringida son a lo sumo X. Más generalmente, para un número fijo de traslaciones por bloque, si un conjunto E de enteros no negativos satisface la cota de momento lineal, (4) en cada bloque y suma geométrica implican
$$
               |E\cap A\cap[0,X]|\ll_{r,E}
                        X^{1/r}(\log\log(10X))^{-1/(2r)} .
$$
Para esta última suma separar $m\le\sqrt X$, donde basta la cota de tamaño. Para los demás m los valores de log log son comparables. En cada traslación, tras restringir a $[0,X]$, todas las sumas son a lo sumo $rX$. Por (4) su contribución a la intersección es $O_{r,E}((Xm/\log\log(10X))^{1/(2r)})$. La serie geométrica en m hasta X da la afirmación incluso con múltiplos positivos arbitrarios, con la constante dependiendo también del número máximo permitido de traslaciones.

La cota inferior para el modelo completo no se presenta como inédita. Hay antecedentes de particiones y umbrales para elevaciones concretas. La aportación que se compara en [frontera](frontera.md) es el criterio de observaciones con traslaciones y escalas geométricas, con las extensiones a intercalados y subconjuntos.
