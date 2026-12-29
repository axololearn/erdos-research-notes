# Extensiones de imágenes lineales de conjuntos de Sidon casi perfectos

Nota de investigación, 29 de diciembre de 2026 UTC. La [revisión adversarial por otra IA](../review-153-1.md) corresponde al borrador previo a las precisiones finales. Resultado parcial para [Erdős 153](https://erdosproblemaday.com/problem/153), sin revisión humana ni formalización. El antecedente directo es [Cinna Davis con OpenAI Codex, §5, ecuación (6)](https://itsdavis.com/solved-conjectures/results/erdos-153-sidon-gaps/exponential-patterns/), sobre un período en un grupo cíclico. Aquí se permite un número fijo de coordenadas y una forma lineal entera arbitraria. La parte adicional es contar diferencias cortas en una proyección unidimensional sin exigir que cada entero admita un desarrollo en esas bases. El [teorema de transferencia del mismo autor](https://itsdavis.com/solved-conjectures/results/erdos-153-sidon-gaps/transfer/) impone hipótesis sobre toda la imagen, mientras que aquí se añaden marcas arbitrarias.

## Enunciado

Fijar un entero d ≥ 1. Sea

$$
G=\prod_{i=1}^d \mathbb Z/m_i\mathbb Z,\qquad
M=|G|,\qquad \Omega=\prod_{i=1}^d \{0,\ldots,m_i-1\}.
$$

Las coordenadas de los elementos de G se toman siempre en Ω. Se permiten factores de orden acotado y se pueden suprimir los de orden uno. Sea B de tamaño k en G con las diferencias ordenadas no nulas distintas. Definir

$$r=M-1-k(k-1),\qquad E=(k+r)/M.$$

Sea L una forma lineal entera en las coordenadas ordinarias, inyectiva en B. Supóngase que un conjunto de Sidon A de n enteros, con n ≥ k, contiene un trasladado de L(B). Se incluyen los dobles en la convención de Sidon. Si k crece, E tiende a cero y $n=o(k\sqrt{\log(1/E)})$, entonces para las sumas distintas ordenadas de A, con t=n(n+1)/2,

$$Q(A)=t^{-1}\sum_{i<t}(s_{i+1}-s_i)^2\to\infty.$$

Más precisamente, para E suficientemente pequeño y sin hipótesis adicional sobre n,

$$Q(A)\gg_d (k/n)^2\log(1/E).$$

Los módulos, coeficientes, traslación y conjuntos pueden cambiar con k. No se supone que L descienda a un homomorfismo de G, ni que las marcas añadidas pertenezcan a una imagen de G. Una reflexión o permutación de coordenadas antes de tomar representantes se absorbe en la elección de B cuando procede de un automorfismo afín.

## Prueba

Trasladar A para que contenga L(B). Se tiene $k^2=M-1-r+k\asymp M$. Escribir $D=\operatorname{diam} A$ y $\rho=D/M$. La propiedad de Sidon da $D\ge n(n-1)/2$ y por ello $\rho\gg 1$. Todas las constantes implícitas a continuación dependen a lo sumo de d.

### 1. Cajas y coeficientes

Tomar $E^{1/(2d)}\le\delta\le 1/4$ y definir

$$
l_i=\lceil\delta m_i\rceil,\quad U=\prod_i[0,l_i-1]_{\mathbb Z},\quad
u=|U|,\quad v=u/M\ge\delta^d.
$$

Para $S(z)=|B\cap(z+U)|$ contando en G, por unicidad de diferencias fuera de cero,

$$
\sum_z S(z)=ku,\quad
\sum_z S(z)^2\le ku+u(u-1),\quad
\sum_z(S(z)-ku/M)^2\le (k+r)u .
$$

La última desigualdad se obtiene restando $k^2u^2/M$ y usando $M-k^2=1+r-k\le r$. Si H es una caja de lados a lo sumo $c l_i$, con c fijo, entonces $|H-U|\ll_c u$. Cada marca de H cuenta u veces entre los S de $H-U$. Cauchy da

$$
|B\cap H|\le u^{-1}\sum_{z\in H-U} S(z)
\ll_c vk+\sqrt{k+r}\ll_c vk.
\tag{1}
$$

Aquí $v\ge\sqrt E$. Para cajas de lados proporcionales a $m_i$ también hay una cota inferior de orden k. En efecto, si $|H|\ge\eta M$ y H es una caja con proporciones laterales fijas de al menos η, tomar U con $\delta=\eta/4$ y los z para los que $z+U\subset H$ sin cruzar cortes. Son $\gg_\eta M$ porque en cada coordenada hay al menos $|H_i|-l_i+1\ge 3\eta m_i/4$ elecciones. La media de S en ellos es $ku/M+O_\eta(\sqrt{k+r})\gg_\eta k$.

Escribir $L(x)=\sum_i a_i x_i$ y $W=\sum_i |a_i|(m_i-1)$. En las esquinas de máximo y mínimo de L tomar las cajas de longitud $\lfloor(m_i-1)/4\rfloor+1$ en cada coordenada. Para aplicar lo anterior basta fijar $\eta=4^{-d}$ y tomar E suficientemente pequeño. Las dos contienen puntos de B y sus valores difieren al menos en $W/2$. Se deduce $W\le 2D$. En particular

$$\operatorname{diam}L(U)\le \sum_i |a_i|(l_i-1)\le 4\delta D.$$

### 2. Inyectividad local

Para $\delta\le\delta_0(d)$ suficientemente pequeño, L es inyectiva en U. En caso contrario hay un vector entero no nulo h en su núcleo con $|h_i|<\delta m_i$. En la caja $T=\Omega-\Omega$ cada valor de L tiene un representante x tal que $x-h\notin T$, al tomar el primer punto en una cadena de paso h. Hay a lo sumo

$$
\sum_i |h_i|\prod_{j\ne i}(2m_j-1)\le 2^{d-1}d\delta M
$$

tales puntos. Por otra parte $L(T)$ contiene las $k(k-1)$ diferencias distintas entre marcas de L(B), lo cual contradice esa cota para E pequeño y, por ejemplo, $\delta_0=1/(2^{d+2}d)$.

### 3. Diferencias cortas y acarreos

Fijar cualquier intervalo I de longitud $\delta D$, y sea $P=I\cap (A\setminus L(B))$, $m=|P|$. Contar las diferencias enteras no nulas de P que pertenecen a $L(U-U)$. Por cada una elegir un representante $h\in U-U$ y reducirlo en G. Como $|h_i|<\delta m_i$, diferentes representantes elegidos tienen residuos distintos y ninguno da cero. A lo sumo r carecen de representación como $b-b'$ en B módulo G. Para el resto, si $b-b'=h$ en las coordenadas ordinarias, la igualdad en L contradice la unicidad de diferencias de A al ser P disjunto de L(B).

Por tanto en alguna coordenada i hubo acarreo. Allí $l_i>1$, luego $1/m_i<\delta$ y $l_i/m_i\le 2\delta$. El primer punto b está en una franja extrema de anchura $l_i$ y el segundo está a distancia circular menor que $l_j$ en cada coordenada j. Se cubre la franja con $O(\delta/v)$ cajas de lados $l_j$, subdividiendo las restantes coordenadas en a lo sumo $2m_j/l_j$ intervalos. Cada caja contiene $O(vk)$ puntos b por (1). Sus vecinos b' pertenecen a la caja ampliada de lados a lo sumo $3l_j$, también con $O(vk)$ puntos. Al sumar las d posibilidades se obtiene una cota para el número F de diferencias que se cuentan,

$$F\ll r+\delta v k^2\ll \delta v M .\tag{2}$$

Se usó $r/M\le E\le\delta^{2d}\le\delta v$. Los factores de orden acotado con $l_j=1$ no pueden producir un acarreo.

### 4. Regreso a los enteros

Para $T_0=L(U)$ hay u elementos por la inyectividad local. Las $mu$ sumas de P y $T_0$ se encuentran en un intervalo de longitud a lo sumo $5\delta D$. Por Cauchy, el número de igualdades entre esas sumas es al menos $(mu)^2/(5\delta D+1)$. En el otro sentido, hay $mu$ igualdades diagonales y a lo sumo $Fu$ más, ya que cada diferencia de P tiene una sola representación ordenada y cada diferencia de $T_0$ tiene a lo sumo u. Con (2),

$$
m^2\ll (\delta D/u)(m+\delta v M)
\ll (\delta\rho/v)m+\delta^2 D.
$$

Aquí $\delta D\gg1$ y $v\ge\sqrt E\ge\sqrt{k/M}\gg 1/k$. Resolver la cuadrática da $m\ll\delta\rho k$, pues $\rho\gg1$.

Faltan las marcas de L(B) en I. Al subdividir Ω a escala fija $\delta_0$ se ve que cada valor de L tiene multiplicidad $O_d(1)$ en Ω. En efecto bastan $O_d(1)$ traslaciones de la caja del paso 2 para cubrirla. Ahora se divide cada $[0,m_i-1]$ en intervalos de longitud $l_i$, salvo posiblemente el último, que se prolonga hacia atrás hasta esa longitud si es más corto. El producto de estos recubrimientos tiene multiplicidad a lo sumo $2^d$. Cada caja que toca $L^{-1}(I)$ tiene u puntos, todos con imágenes en I ampliado por $4\delta D$ a cada lado. Por la multiplicidad acotada de L y del recubrimiento, hay $O(\delta D/u)$ de estas cajas. Por (1) contienen en conjunto $O(\delta Dvk/u)=O(\delta\rho k)$ puntos de B.

Se concluye la desigualdad uniforme

$$
|A\cap I|\ll \delta\rho k
\quad(E^{1/(2d)}\le\delta\le\delta_0).
\tag{3}
$$

### 5. Coste de los huecos

Una vez obtenida (3), trasladar todo A al origen y aplicar la localización de [Liu](https://erdosproblems.ai/wiki/problems/additive_bases/E0153/claims/2026_05_19_liu). El intervalo $[\delta D/2,\delta D]$ contiene a lo sumo $O(\delta^2\rho^2 k^2)$ sumas porque los sumandos se encuentran en $[0,\delta D]$. Los tramos de huecos recortados por ese intervalo tienen longitud total $\delta D/2$ y son en número a lo sumo el de sumas más uno. El coste cuadrático de esos tramos es por tanto

$$
\gg \frac{\delta^2 D^2}{1+\delta^2\rho^2 k^2}\gg M.
$$

Hay $\gg_d\log(1/E)$ escalas diádicas en (3) para E suficientemente pequeño. Los intervalos tienen interiores disjuntos y el coste de fragmentar un hueco no supera su cuadrado. Dividir el coste total por $t\le n^2$ y usar $M\asymp k^2$ prueba la afirmación.

## Ejemplos y límites

* Si p es primo impar, el gráfico $(x,ax^2+bx+c)$ en $\mathbb F_p^2$ con $a\ne0$ tiene diferencias no nulas únicas, pues la primera coordenada d no nula y la segunda determinan x linealmente. Se tiene $M=p^2$, $k=p$, $r=p-1$. El resultado cubre su lectura entera $Rx+[ax^2+bx+c]_p$ con $R\ge 2p$ y cualquier extensión de Sidon de tamaño $O(p)$. También cubre $o(p)$ omisiones con la cota en función del nuevo E. En este ejemplo R puede crecer sin límite.
* Una restricción a una fracción fija de un arco parabólico no satisface la condición $E\to0$. Una transformación arbitraria de las alturas por acarreos elegidos punto a punto tampoco tiene por qué provenir de una forma lineal de los representantes.
* Para aplicar la misma prueba a otros patrones basta la cota local (1), la inyectividad en B, un tamaño $k\asymp\sqrt M$, $W\ll D$ y que falten $O(\delta v M)$ residuos de $U-U$ entre las diferencias modulares para cada escala elegida. La unicidad de diferencias en el grupo deja de ser necesaria bajo estas condiciones. La unicidad en A sigue siendo esencial. Tampoco es necesaria una tasa en todas las escalas. Basta un número creciente de escalas diádicas con $v\gg1/k$ que cumplan estas hipótesis con las mismas constantes.

En la variante final hay que disminuir $\delta_0$ en función de la cota inferior $k^2/M\ge c>0$. Por ejemplo $\delta_0=\min(1/8,c/(2^{d+2}d))$ hace que la cota del paso 2 sea menor que $k(k-1)$. Para que $v\gg 1/k$ debe existir algún $l_i>1$ cuando k es grande, pues de otro modo $v=1/M$. Como $v\le l_i/m_i\le2\delta$, se tiene $\delta k\gg1$. Esto absorbe el término adicional uno del recuento de recortes. Si se eligen J escalas diádicas de esta manera, el argumento da $Q(A)\gg (k/n)^2 J$ con constantes dependientes de las comparaciones uniformes que se impongan.

## Comprobación finita

El [verificador en Python](../../experiments/153/check_boxes.py) usa sólo aritmética entera y la biblioteca estándar. Desde la raíz de esta investigación se ejecuta con `python3 -I -B experiments/153/check_boxes.py`. Comprueba desigualdades previas a la absorción asintótica para muestras pequeñas, incluidas una proyección no inyectiva en Ω y extensiones arbitrarias de parábolas y de gráficos exponenciales con el índice descompuesto por el teorema chino del resto. En una ejecución se controlaron 91 patrones, 273 escalas, 26 779 cajas y 2 050 intervalos. Hubo 132 incidencias de acarreo y 288 de residuo ausente, contando por intervalo y desplazamiento orientado. No son conteos de desplazamientos globalmente distintos. El programa no comprueba por sí solo el paso al límite.
