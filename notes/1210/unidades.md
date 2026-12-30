# Equidistribución exacta entre unidades y una obstrucción en todas las clases

30 de diciembre UTC. [Antecedentes](frontera.md), [modelo previo](paridad.md). En el 1210 se tiene una sucesión concreta $n-d$ cuya distribución por intervalo de índices difiere de la uniforme en menos de una unidad por clase de **todo** módulo. Construiremos una sucesión aleatoria en un intervalo corto antes de n con esa misma propiedad en esperanza. Se pueden seleccionar en cada realización términos coprimos por parejas con un peso esperado de orden $(2-o(1))\log\log n$. El denominador del peso es el índice d. **No es** la verdadera distancia del término a n. No da un contraejemplo a la cuestión de Erdős.

## 1. Lema de las unidades

Hay una constante absoluta B con la propiedad siguiente. Dados T entero suficientemente grande e intervalos I y J de enteros positivos cualesquiera de longitudes al menos $T^B$, en cada uno restringir a números sin divisor primo hasta T inclusive. Existe una ley para el par $(u,v)$ en los dos conjuntos restringidos, de densidad entre $1/2$ y 2 respecto al producto de sus leyes uniformes, tal que para **todo** $q\le T$ el producto uv se distribuye exactamente como un elemento uniforme de las unidades módulo q.

Sea $G=(\mathbb Z/L)^\times$ para $L=\operatorname{mcm}(1,\ldots,T)$. Considerar como caracteres de G todos los inducidos de módulos $q\le T$, sin repeticiones. Sea S ese conjunto, con el carácter trivial 1. Usaremos también $R=\{\chi\overline\psi:\chi,\psi\in S\}$. Se tiene $|S|\le T^2$, $|R|\le T^4$ y cada carácter de R se puede evaluar por un módulo que divide L y no excede $T^2$.

Para la ley uniforme en I restringida, denotada por $\nu_I$, afirmamos
$$
          \sum_{\chi\in R,\ \chi\ne1}|\mathbb E_{\nu_I}\chi(u)|^2
                 \le1/10 .                                           \tag{1}
$$
Sea $f=\sum_{\chi\in R}c_\chi\chi$, con $\sum|c_\chi|^2=1$. Entonces la media de $|f|^2$ en G es uno. Para n cualquiera formar una unidad aleatoria $g_n$ del modo siguiente. En cada componente de L de potencia de p, si $p\nmid n$ tomar la clase de n. Si $p\mid n$, elegir una unidad uniforme en esa componente, independientemente de las demás. Poner $a_n=\mathbb E|f(g_n)|^2$.

Para r libre de cuadrados, incluso con factores mayores que T, se tiene
$$
                   \sum_{n\in I,\ r\mid n}a_n=|I|/r+O(T^8).
$$
En efecto, expandir cuadráticamente y considerar un término $\chi\overline\psi$ con $\chi,\psi\in R$, evaluable por un módulo $h\mid L$ de tamaño a lo sumo $T^4$. A lo largo de $n=rt$ el valor esperado es periódico de período h en t. Sobre un período, $g_{rt}$ reducido módulo h es una unidad uniforme. Para los p que dividen r se usa siempre la reposición aleatoria. En los demás, el entero uniforme módulo la potencia de p produce una unidad uniforme tanto si ya lo era como tras la reposición. Las componentes siguen siendo independientes por el teorema chino. Por ello cada término tiene coste de borde $O(T^4)$, y $\sum_{\chi,\psi}|c_\chi c_\psi|\le |R|$.

Aplicar el [corolario 19 de Tao](https://terrytao.wordpress.com/2015/01/21/254a-notes-4-some-sieve-theory/) a estos pesos en I y también con peso uno, suprimiendo los múltiplos de los primos hasta T. Se puede usar $z=T+1/2$ para evitar extremos. Tomar dimensión uno, $g(r)=1/r$ y nivel $z^s$, con s fijo grande y $B>s+10$. La hipótesis de producto se sigue de Mertens. La suma de los errores anteriores es $o(|I|/\log T)$ y el error relativo del lema fundamental es $O(e^{-s})$. En los enteros que sobreviven no hay reposición. El cociente de las dos estimaciones da
$$
            \mathbb E_{\nu_I}|f(u)|^2\le1.1 .
$$
Por Cauchy, la norma cuadrada del funcional de media en los coeficientes de f es a lo sumo 1.1. Su coordenada trivial vale uno, lo que prueba (1). Se obtiene lo mismo en J.

## 2. Producto y corrección

Bajo la ley producto $\nu_I\otimes\nu_J$, por (1) y Cauchy,
$$
   \sum_{\chi\in R,\ \chi\ne1}|\mathbb E\chi(uv)|\le1/10 .
$$
Para $\chi,\psi\in S$ sea $H_{\chi,\psi}=\mathbb E\chi(uv)\overline{\psi(uv)}$. Su diagonal es uno y la suma de módulos de las entradas restantes de cada columna es a lo sumo $1/10$, pues los cocientes de caracteres de una columna son distintos. Así $b=H^{-1}e_1$ cumple $\|b-e_1\|_1\le1/9$ por la serie de Neumann. La función
$$
            w(u,v)=\sum_{\psi\in S} b_\psi\overline{\psi(uv)}
$$
es real, pues por unicidad conjugando y reemplazando los caracteres por sus conjugados se conserva el sistema. Está entre $8/9$ y $10/9$ y satisface $\mathbb E[w\chi(uv)]=\mathbf1_{\chi=1}$ en S. Es la densidad buscada por inversión de Fourier en las unidades de cada q, ya que G se proyecta sobre todas ellas.

## 3. Cambio de clase

Como consecuencia se puede imponer **toda** la distribución de clases en el modelo de paridad sin cambiar su coeficiente. Más precisamente, para algún entero absoluto C y todo Y entero grande, poner $n=Y^C$. Hay variables enteras $X_d$ para $d_0\le d\le Y$, con $d_0$ fijo, y un subconjunto aleatorio S de esos índices, tales que

* en cada realización $n(1-1/Y)<X_d<n$, los $X_d$ son distintos y los $X_d$ para $d\in S$ son coprimos por parejas, todos sus factores primos mayores que d,
* para cualquier subconjunto I de los índices, cualquier módulo positivo q y cualquier clase a, se tiene
$$
       \left|\sum_{d\in I}\Pr(X_d\equiv a\bmod q)-|I|/q\right|<1 ,
$$
* se tiene $\mathbb E\sum_{d\in S}1/d\ge (2-o(1))\log\log n$.

Tomar las variables de [paridad §5](paridad.md) y llamarlas $m_d$. Usar el acoplamiento por inyecciones. Para $d_0$ suficientemente grande, $m_d\le d^2$ y
$$
    \sup_{q\ge1}|\Pr(q\mid m_d)-1/q|\le
          \epsilon_d=d^{-1}\exp(-\log d/\log\log d),\qquad
                 \sum_{d\ge d_0}\epsilon_d<1/10 .
$$
Tomar $S=\{d:m_d\text{ primo mayor que }d\}$. Entonces ya se tiene la cota en esperanza, puesto que $\log\log n=\log\log Y+O_C(1)$, y los primos correspondientes son distintos.

Sea $T=Y^{12}$. Condicionado a los m, para cada d aplicar §§1–2 con los dos intervalos iguales de extremos
$$
     (1-1/(3Y))\sqrt{n/m_d},\qquad(1-1/(4Y))\sqrt{n/m_d}.
$$
Por ejemplo tomar $C=24\lceil B+1\rceil+20$. La longitud es al menos $T^B$ para Y grande aun cuando $m_d=Y^2$. Las parejas $(u_d,v_d)$ se eligen independientemente entre índices, con la corrección de §2 dentro de cada pareja. Poner $X_d=m_du_dv_d$. Queda dentro del intervalo requerido. Su parte soportada en primos hasta T es exactamente $m_d$, lo que asegura distinción de los términos y el umbral de sus factores para $d\in S$.

Para $q\le T$ y $g=(a,q)$ se tiene
$$
         \Pr(X_d\equiv a\bmod q)
                =\frac{\Pr((m_d,q)=g)}{\phi(q/g)}.
$$
En efecto las unidades actúan transitivamente en las clases de un mismo máximo común divisor. Por inclusión-exclusión sobre los divisores de $q/g$, la diferencia con $1/q$ es a lo sumo
$$
            \epsilon_d\frac{2^{\omega(q/g)}}{\phi(q/g)}
                    \le 2\epsilon_d ,
$$
pues sólo el dos puede dar un factor mayor que uno.

## 4. Módulos grandes y coprimalidad

Si $q>T$ carece de factor primo mayor que $Y^6$, tiene un divisor en $[Y^4,Y^{10}]$, multiplicando sus factores uno tras otro con multiplicidad. Para ese divisor h la fórmula anterior se puede aplicar condicionada a m. En una clase posible $g=(m_d,h)\le Y^2$, luego la probabilidad de la clase módulo h es $1/\phi(h/g)\ll(\log Y)/Y^2$, por Mertens. Esto también acota la probabilidad de la clase módulo q.

Si hay un primo $P>Y^6$ en q, el factor $m_d$ es invertible módulo P. La ley marginal de un solo factor uniforme en el intervalo restringido de §1 antes de la corrección da a cada clase módulo P probabilidad
$$
             \ll(\log T)(1/P+T^{-B})\ll (\log Y)/Y^6 ,
$$
pues el intervalo no restringido tiene longitud al menos $T^B$ y sobrevive una proporción $\gg1/\log T$. Para la ley producto, en la clase cero del producto basta sumar las probabilidades de que se anule alguno de los dos factores. En cualquier otra clase se fija el primero y se exige al segundo un valor determinado o imposible. La corrección a la ley sólo cuesta un factor dos. Estas dos cotas para $q>T$ dan un error total $o(1)$ sobre todos los índices juntos para cada clase.

Finalmente, condicionado a los m, cada producto $u_dv_d$ tiene $O_C(1)$ factores primos, todos mayores que T. Una vez elegida la pareja de un índice, la probabilidad de que una pareja en otro índice comparta alguno de esos primos es $O_C((\log Y)/Y^6)$ por la misma cuenta, usando independencia entre parejas y la clase cero. Por unión sobre las parejas de índices, la probabilidad de algún conflicto es $O_C((\log Y)/Y^4)$. Condicionar, para cada lista de m, a la ausencia de tales conflictos. Esto no cambia la ley de los m ni S y altera la probabilidad de cada suceso en $O_C((\log Y)/Y^4)$. Tras sumar sobre los índices aún hay margen en el error uno. Se obtiene la coprimalidad pedida y termina la prueba.

Los restos se controlan en las marginales de la ley, no en cada realización. Para una sucesión de enteros consecutivos existe además un único residuo de d por módulo que describe exactamente la divisibilidad de $n-d$. El modelo no conserva ese dato.
