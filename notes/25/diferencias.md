# Diferencias en los soportes de un testigo

30 de diciembre UTC. [Comparaciones](frontera.md). Esta versión no utiliza la concentración espectral de [espectro](espectro.md). Emplea el cálculo de caras de [mixto §4](mixto.md). Un conjunto puede tener muchos más testigos que puntos. La estimación que sigue escoge sólo un testigo por punto y descompone la función de la **unión**, en vez de sumar un coste por testigo posible.

## 1. Un lema para un producto finito

Sea $\Omega$ un producto finito de conjuntos finitos con leyes de soporte pleno y medida producto $\mu$. Asignar pesos $w_j>0$ a las coordenadas y escribir $w(T)=\sum_{j\in T}w_j$. Para $f:\Omega\to\mathbb C$ poner
$$
       f_T=\prod_{j\in T}(1-E_j)\prod_{j\notin T}E_j f
$$
donde $E_j$ promedia la coordenada j. Se tiene $f=\sum_T f_T$, con sumandos ortogonales. Sea $K\ge1$ entero,
$$
            H=\sum_{j=1}^K\frac1j,\qquad S=64H^2.
$$

Existirán funciones $F_R$ para $|R|\le K$, $w(R)\le1$, lineales en f y compuestas sólo de soportes de peso $\le S+1$. Cumplen lo siguiente.

* Si al fijar J en x la función f es constante sobre esa fibra, $|J|\le K$ y $w(J)\le1$, entonces
$$
                         f(x)=\sum_{R\subset J} F_R(x),             \tag{1}
$$
donde la suma incluye J.
* Para $0\le k\le K$ y $p_R=\prod_{j\in R}w_j$, se tiene
$$
    \sum_{|R|=k,\ w(R)\le1}\frac{\|F_R\|_2^2}{p_R}
       \le k!\left(\frac{2H\sqrt{S+1}}{S}\right)^{2k}\|f\|_2^2.    \tag{2}
$$

### Prueba

Sea $\psi(t)$ la probabilidad de que la suma de K variables uniformes independientes en $[0,S/(jH)]$, $j=1,\ldots,K$, sea al menos t. Entonces $\psi(0)=1$ y $\psi(t)=0$ para $t>S$. Usar $\Delta_u\psi(t)=\psi(t-u)-\psi(t)$. Para $u_i>0$ y $k\le K$,
$$
        |\Delta_{u_1}\cdots\Delta_{u_k}\psi(t)|
              \le k!(2H/S)^k\prod_{i=1}^k u_i.                    \tag{3}
$$
En efecto, $\psi$ es la convolución del indicador de $(-\infty,0]$ con las K densidades uniformes. Poner una diferencia en cada una de las k primeras densidades. Para un intervalo de longitud h, la norma de la diferencia en $L^1$ es a lo sumo $2u/h$ por la longitud de su diferencia simétrica con el trasladado. Integrando el valor absoluto se obtiene (3). Para $k=0$ basta la cota uno.

Definir
$$
           F_R=\sum_{T\supseteq R}
                  \left(\prod_{j\in R}\Delta_{w_j}\right)
                       \psi(w(T))\, f_T.
$$
En cada término se aplica el producto de operadores a la función $\psi$ y se evalúa después. La suma para $R\subseteq J$ reemplaza el coeficiente de $f_T$ por
$$
                \prod_{j\in J\cap T}(1+\Delta_{w_j})\psi(w(T))
                            =\psi(w(T\setminus J)).
$$
Fijando J, los sumandos con $T\setminus J=L$ se agrupan en la componente de soporte L de la sección de f en las restantes coordenadas. Esto se sigue de sumar las alternativas $E_j+(1-E_j)$ en J. Si la sección es constante, sólo queda $L=\varnothing$, con coeficiente uno. Se obtiene (1).

Un término de $F_R$ se anula si $w(T)>S+w(R)$, de donde sale el límite $S+1$. Por ortogonalidad y (3), la suma de (2) es a lo sumo
$$
 (k!)^2(2H/S)^{2k}
    \sum_{T:\ w(T)\le S+1}\|f_T\|_2^2
                    \sum_{R\subseteq T,\ |R|=k}p_R .
$$
La suma interior no supera $(S+1)^k/k!$, por desarrollo de la potencia de la suma de pesos. Esto da (2).

## 2. Consecuencia para independencia local

Llamar testigo de un punto de un conjunto A a una fijación de coordenadas en ese punto cuya fibra entera está en A. Si cada punto de A tiene un testigo J con $w(J)\le1$, $|J|\le K$, y otra ley $\nu$ coincide con $\mu$ en todas las familias de coordenadas de peso total $\le2(S+1)$, entonces
$$
           \nu(A)\le (1-\theta)^{-2}\mu(A),\qquad
                 \theta=2H\sqrt{S+1}/S<1/3 .                    \tag{4}
$$
En efecto, tomar $f=1_A$ y escoger un testigo por punto de A. Por la hipótesis sobre los soportes, $\|F_R\|_{L^2(\nu)}=\|F_R\|_2$, expandiendo el cuadrado. Para cada k, por Cauchy dos veces o en el espacio de pares punto y R,
$$
 \left|\int_A\sum_{\substack{R\subseteq J(x)\\ |R|=k}}F_R(x)\,d\nu\right|
       \le \left(\int_A\sum_{\substack{R\subseteq J(x)\\ |R|=k}}p_R\,d\nu\right)^{1/2}
            \left(\sum_{|R|=k,\ w(R)\le1}\|F_R\|_2^2/p_R\right)^{1/2}
       \le \sqrt{\nu(A)\mu(A)}\,\theta^k .
$$
Usamos $w(J(x))\le1$ en el primer factor y (2) en el segundo. Sumar en k y usar (1) demuestra (4). Por ejemplo, en variables independientes de referencia, para una disyunción de condiciones de anchura K con todos los pesos $1/K$, basta independencia en $O(K(1+\log K)^2)$ coordenadas para esta mayoración relativa. Se puede aumentar el 64 para acercar el factor a uno. No se ha demostrado una cota en la dirección opuesta.

## 3. Estimación con dos grupos de primos

Tomar un intervalo I de X enteros consecutivos, sin restricción sobre el inicio. Para cada clase i del conjunto de interés escribir
$$
              q_i=b_i d_i,\qquad \log b_i\le W,\quad W\ge 1
$$
con la parte b en el grupo bajo de primos y la parte d en el alto. Los grupos son comunes y disjuntos. Se permiten tantas clases por módulo como se quiera. Sea $A_i\times C_i$ la clase en las coordenadas baja y alta. En la baja usar bloques de posiciones p-ádicas $[2^j,2^{j+1})$ empezando con la posición 1 y truncando al máximo necesario. El peso ahora es
$$
                    w_{p,j}=2^{j+1}\log p/(4W).
$$
Cada $A_i$ está decidido por fijar bloques $J_i$ de peso total a lo sumo uno, ya que hasta el exponente a se paga menos de $4a\log p$ antes de normalizar. Suponer que $|J_i|\le K$ para todos los i. Sea
$$
                 D=4W(S+1),\qquad d_i\le X e^{-10D}.               \tag{5}
$$
Admitir un conjunto V en las variables bajas que viene prescrito por coordenadas de peso total a lo sumo uno, por ejemplo el espacio entero o un conjunto de período fijo cuando W crece y los primos de ese período son bajos. Definir
$$
            f=1_V 1_{\cup_i (A_i\times C_i)},\quad
                          \beta=\mathbb E f .
$$
Asignar disjuntamente puntos $E_i$ del intervalo a las clases correspondientes, siempre en V. Sea $\rho_i=|E_i|/X$ y $\rho=\sum_i\rho_i$. Entonces
$$
      \rho\le \frac{\sqrt{(1+O(e^{-5D}))\beta
                           \sum_i\Delta(d_i)\rho_i}}{1-\theta}.    \tag{6}
$$
Aquí $\Delta(d)$ sigue denotando el número de divisores y la constante es absoluta.

### Un ajuste por el conjunto V

Sea $J_0$ el conjunto de coordenadas que deciden V. Tratar sus valores como parámetros adicionales, igual que y, descomponiendo f sólo en las coordenadas bajas restantes. En (1) basta entonces $J_i\setminus J_0$ para cada $x\in A_i\cap V$ y $y\in C_i$. Al integrar (2) se obtiene el coste $\beta$. En las frecuencias bajas puede aparecer en principio un peso adicional de uno por $J_0$. En detalle, el denominador de cada frecuencia baja es a lo sumo
$$
                   \exp(4W(S+2))\le e^{(1+1/65)D}.
$$
La demostración que sigue deja margen para este incremento sin variar (5).

### Estimación por denominador exacto

Para cada R aplicar el cálculo de [mixto §4](mixto.md) a la función $F_R(x,y)$ de §1 así obtenida y a las subfamilias de índices con $R\subseteq J_i\setminus J_0$. El cálculo da
$$
 \left|\sum_{i:R\subseteq J_i\setminus J_0}\frac1X\sum_{n\in E_i}
                              \mathbb E_{y\mid C_i}F_R(n,y)\right|
    \le \|F_R\|_2\left((1+O(e^{-5D}))
              \sum_{i:R\subseteq J_i\setminus J_0}
                              \Delta(d_i)\rho_i\right)^{1/2}.      \tag{7}
$$
En efecto se agrupan las frecuencias altas de denominador exacto l y se completa su suma de cuadrados por Parseval. Por cada residuo módulo l quedan a lo sumo $4e^{2(1+1/65)D}$ frecuencias bajas. En la progresión correspondiente en I, de longitud $N=X/l+O(1)$, la matriz de Gram de éstas tiene error en norma $O(e^{4(1+1/65)D}/N)=O(e^{-5D})$. La concurrencia en una cara cuesta una vez por divisor l y por punto asignado. La prueba admite frecuencias bajas arbitrarias de los denominadores indicados, sin condición de positividad ni de procedencia de una proyección ortogonal.

Ahora sumar (7) en R de tamaño k con Cauchy y pesos $p_R$. Por (2), y porque la suma de $p_R$ sobre los R de ese tamaño en $J_i\setminus J_0$ es a lo sumo $1/k!$, el resultado queda acotado por
$$
                  \theta^k\sqrt{(1+O(e^{-5D}))\beta
                                          \sum_i\Delta(d_i)\rho_i}.
$$
El lado izquierdo antes de tomar valores absolutos, sumado sobre todos los tamaños, es $\rho$ por (1) en la sección que contiene al punto asignado. Esto prueba (6).

## 4. Una activación casi de potencia fija

Hay una constante absoluta C con las dos consecuencias siguientes.

1. Para a lo sumo una clase por módulo q, si cada q se activa a partir de
$$
                           q^{C(1+\log\log\log q)^2}
$$
o a cualquier umbral finito mayor, la unión activada tiene densidad natural igual a la medida de la unión profinita.
2. Si se admiten cualesquiera conjuntos de residuos por módulo q, se obtiene la misma conclusión con
$$
                           q^{C(1+\log\log q)^2}.
$$

Las hipótesis sólo se necesitan desde cierto q en adelante. Comparar con la activación [obtenida por errores absolutos](espectro.md), que permite precisión mayor a costa de alargar el intervalo.

Para probarlo tomar Q el máximo q entre los enteros grandes cuyo umbral de la fórmula no excede X, sea o no módulo de la familia. Basta controlar todas las clases hasta Q fuera del conjunto ya cubierto por el prefijo fijo hasta M. Usar todos los primos como bajos y $d_i=1$, $W=\log Q$. La evitación V de ese prefijo es admisible para Q grande. En el segundo caso el número K de bloques por clase se puede acotar por $\log Q/\log2$ pues basta pagar una vez por cifra. Por tanto $H=O(1+\log\log Q)$ y (5) se cumple al tomar C suficientemente grande.

En el primer caso descartar sólo para la cota superior los módulos con más de $K=\lceil10\log\log Q\rceil$ cifras. En un intervalo de X enteros su proporción cuesta a lo sumo
$$
      Q/X+\sum_{q\le Q,\ \Omega(q)>K}1/q
                 \ll Q/X+(3/2)^{-K}(\log Q)^{3/2}=o(1).
$$
Se usa el producto de Euler de los pesos $(3/2)^{\Omega(q)}/q$ con factores primos hasta Q. Ahora $H=O(1+\log\log\log Q)$, suficiente para (5) con el primer umbral.

En ambos casos se obtiene por (6) la cota superior $O(\mu(U\setminus U_M))+o(1)$ para la proporción de los borrados que caen en V. Como los prefijos fijos tienen las densidades correspondientes, la conclusión sigue al pasar primero X y después M a infinito. No se requiere que los instantes reales de activación sean monótonos.

## 5. Mejora de la condición para la activación en el propio q

En [mixto §1](mixto.md) se puede debilitar (1) a
$$
    (\log B(q))^2(\log\log q)^{r-1}(1+\log\log\log q)^2=o(\log q). \tag{8}
$$
En efecto, con la notación allí usada, $W^2J^{r-1}(1+\log J)^2=o(L)$ para $L=\log X$, $J=\log L$. Tomar los dos grupos bajos y altos del mismo modo y desechar además los módulos con más de $\lceil10 J\rceil$ cifras totales, por la estimación de §4 con Q igual a X. La activación original evita el término $Q/X$, ya que hay a lo sumo $X/q$ posiciones elegibles por cada q. Ahora $D=O(W(1+\log J)^2)$ en (5), por lo que el coste de desechar los $d>Xe^{-10D}$ es $O_r(WD J^{r-1}/L)=o(1)$ por [mixto (8)](mixto.md). Aplicar (6) con prefijo fijo M. La constante multiplicativa adicional respecto a la prueba anterior no afecta al límite al pasar M a infinito.

Cuando $r=1$ basta $\log B(q)=o(\sqrt{\log q}/\log\log\log q)$. Se puede realizar con familias de suma recíproca divergente, donde además ninguna cota fija sobre el rango elimina todos los términos de suma infinita. Por ejemplo sea $b_j$ el producto de los j primeros primos. Elegir sucesivamente intervalos disjuntos de primos p mayores que esos j y tan grandes que $\log b_j\le(\log p)^{1/3}$ en el j-ésimo intervalo y que la suma de $1/p$ en él exceda $b_j$. Basta usar los módulos $b_jp$. La existencia de los intervalos sigue de la divergencia de la suma de recíprocos de los primos.
