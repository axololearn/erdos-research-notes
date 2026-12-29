# Qué libertad queda en dos fracciones grandes de una misma representación

29 de diciembre de 2026. [Problema 295](frontera.md). Cálculo para un único inicio N. Se usan dos resultados analíticos de terceros como hipótesis. La pregunta de Erdős trata de la existencia, y la cota siguiente no excluye que el número de representaciones sea positivo.

**Proposición condicional.** Sean $b,h$ el primer cruce y su longitud. Sea $M_N$ la cantidad de **conjuntos** de cardinal a lo sumo $h+2$ de enteros distintos al menos N, cuyos recíprocos sumen uno. Para N suficientemente grande,
$$
                    M_N\le \exp\left(0.994\, b/\log b\right).
$$
El apartado 3 demuestra primero la versión con 0.996 y el apartado 4 da 0.994. Además, si $M_N>0$, todos esos conjuntos tienen exactamente dos elementos mayores que $Y=\exp((\log b)^2)$. Esos dos elementos aportan una misma suma racional $P/Q$ en todas las representaciones, y cualquier elección del resto se combina con cualquier pareja admisible. La cantidad de parejas distintas está acotada por una constante dependiente sólo de $\delta$ si $P\ge Q^{1/2+\delta}$ para un $\delta>0$ fijo.

Usamos [Davis y Codex sobre intervalos armónicos](https://itsdavis.com/solved-conjectures/results/erdos-288-harmonic-intervals/proof/) y el corolario 1.2(a) de [Gao y Yuan v0.5.0](https://doi.org/10.5281/zenodo.25630013). El antecedente directo de la primera reducción es [Soriano y Codex](https://github.com/juankysoriano/erdos-295-crossing), que ya fuerza dos términos grandes. La parametrización ordinaria por divisores del cuadrado del denominador para dos fracciones es clásica, véase [Browning y Elsholtz, sección sobre dos fracciones](https://www.math.tugraz.at/~elsholtz/WWW/papers/papers33FINAL2013.pdf). El límite trivial de esta parametrización en nuestro régimen tiene constante $\log3$. La cuestión específica es cómo aprovechar una cota inferior exponencial del numerador. La última afirmación de la proposición corresponde al umbral clásico de divisores en una progresión. Se da una prueba por promedio para explicar el recuento.

## 1. Un solo resto

Sea S una representación contada, $B=S\cap[N,Y]$ y $I=[N,b]$ entero. Las omisiones y adiciones respecto de I son $O(\sqrt b)$ por la identidad (1) de [cortes](cortes.md). Si hubiera tres elementos por encima de Y, al retirarlos quedarían a lo sumo $h-1$ términos y
$$
  0<1-(H_{b-1}-H_{N-1})<3/Y.
$$
Es imposible por Davis y Codex con extremo $b-1$, $m=1$, $\theta=0.9$ y $\sigma=0.12$, pues $2(\log\log b)^{0.12}\log b=o((\log b)^2)$. Así quedan a lo sumo dos.

Escribamos $s(A)=\sum_{a\in A}1/a$ y $P/Q=1-s(B)$ en forma reducida. La altura logarítmica del denominador de $s(B)-s(I)$ es $O(\sqrt b\log^2 b)$. Como en [excepciones §2](excepciones.md), con un corte $b/L$ para todo L fijo suficientemente grande, $\log Q\ge(1-o(1))b$. Para la otra desigualdad, Q divide el mínimo común múltiplo de $1,\ldots,b$ multiplicado por el producto de los añadidos de B. Así $\log Q=(1+o(1))b$ por el teorema de los números primos. En particular $P>0$.

La misma demostración de [excepciones §2](excepciones.md) con $\log z$ el mayor logaritmo de la cola da que la suma de los restantes logaritmos supera $0.017b$. En efecto, si no, se tendría $\log z\ge0.982b$ y al quitar el resto quedaría una aproximación de $s(I)$ de denominador a lo sumo $\exp(0.01705b)$ con error $\exp(-0.982b)$ o menor, contraria al corolario. Por tanto son exactamente dos elementos y ambos superan $\exp(0.017b)$. Dos elecciones distintas de B darían una diferencia de sumas de valor absoluto a lo sumo $2\exp(-0.017b)$ y denominador a lo sumo $\exp(O(\sqrt b\log^2 b))$. Debe ser cero. Toda pareja válida del mismo resto se puede empalmar con cualquier B por la separación en Y.

Aplicar el mismo corolario a $1-(s(B)-s(I))$ con $\kappa=0.97999$ da $P/Q>\exp(-0.97999b)$. Luego, para todo b suficientemente grande,
$$
                              \log P>0.020005b.                       \tag{1}
$$
Hay a lo sumo $\exp(O(\sqrt b\log^2 b))$ elecciones de B, eligiendo los cambios entre los enteros hasta Y. Sus logaritmos son $o(b/\log b)$.

## 2. Separación de parejas

Para $1/u+1/v=P/Q$, $u<v$, escribir $u=g a$, $v=g c$ con $a<c$ coprimos. Al simplificar $(a+c)/(gac)$ se ve que $ac\mid Q$ y $P\mid a+c$. Recíprocamente, estos datos determinan $g=Q(a+c)/(Pac)$ entero. En particular una pareja queda especificada por los exponentes con signo de $c/a$.

Sean $w_p=v_p(c/a)$ y $e_p=v_p(Q)$. Así $-e_p\le w_p\le e_p$. Para dos palabras distintas w y w' el cociente de los racionales correspondientes es congruente a uno módulo P porque ambos son menos uno y sus denominadores son unidades. En forma reducida $r/s$ por tanto $P\mid r-s$ y $r\ne s$. Separar las palabras en clases según la parte entera de $\log(c/a)$, a lo sumo $1+\log Q$ clases. En una clase $|\log(r/s)|<1$, y de $\max(r,s)>P$ resulta
$$
        \sum_{p\mid Q}|w_p-w'_p|\log p=\log(rs)>2\log P-1.             \tag{2}
$$

Si $P\ge Q^{1/2+\delta}$ usar en lugar de uno amplitud $\delta\log Q$, con un número acotado de clases. El miembro izquierdo de (2) supera $(1+\delta)\log Q$. Para dos elecciones uniformes independientes en una misma clase, la esperanza de $|w_p-w'_p|$ es a lo sumo $e_p$. En efecto, para cada uno de los $2e_p$ cortes entre enteros consecutivos la probabilidad de quedar en lados distintos es a lo sumo un medio. Si hay m palabras se deduce $(1-1/m)(1+\delta)\le1$, como se quería.

## 3. Recuento a composición fija

Fijar una representación B y marcar como excepcionales los primos hasta $\sqrt b$ y todos los que dividen un denominador en $B\setminus I$. El logaritmo de su parte en Q es $O(\sqrt b\log^2 b)$, pues el mínimo común múltiplo aporta a lo sumo $\log b$ por primo y los añadidos sólo tienen ese coste total. Clasificar por todos sus exponentes con signo cuesta $\exp(o(b/\log b))$ posibilidades, ya que $2e+1\le3^e$. Para todo primo no marcado de Q el exponente es uno y el primo no excede b. Hay $n\sim b/\log b$ de ellos, por la cota inferior para $\log Q$ y el teorema de los números primos.

Tenemos palabras ternarias de longitud n con distancia $\sum|w_i-w'_i|>0.04n$ para b grande, por (1), (2) y $\log p\le\log b$. Clasificar también por el número Z de posiciones nulas. Poner $z=Z/n$, $l=\lfloor n/100\rfloor$. Cada palabra da lugar a
$$
                2^l\binom{Z}{l}\binom{n-Z}{l}                        \tag{3}
$$
palabras con Z ceros poniendo l símbolos no nulos a cero y sustituyendo l ceros por signos arbitrarios. Están a distancia $2l$ del original. Los conjuntos producidos por dos palabras distintas son disjuntos, por la desigualdad triangular. El universo de composición fija tiene tamaño $2^{n-Z}\binom nZ$.

Definir $H(t)=-t\log t-(1-t)\log(1-t)$ con $H(0)=H(1)=0$. Con $k=1/100$, escribir
$$
  U(z)=H(z)+(1-z)\log2,\qquad
  V(z)=zH(k/z)+(1-z)H(k/(1-z))+k\log2.
$$
La tasa logarítmica por posición queda acotada por $U(z)+o(1)$ y en $[0.10,0.60]$ por $U(z)-V(z)+o(1)$ uniformemente, por (3) y Stirling. U crece hasta $1/3$ y después decrece, con máximo $\log 3$. V es simétrica alrededor de $1/2$ y creciente hasta allí, pues la derivada de $xH(k/x)$ es $\log(x/(x-k))$, decreciente en x. Basta por tanto el máximo de
$$
 U(0.10),\quad U(0.60),\quad U(0.25)-V(0.10),\quad
 U(0.30)-V(0.25),\quad \log3-V(0.30).
$$
Los cinco son estrictamente menores que $0.996$, como verifica el [certificado racional](../../experiments/295/ternario.py). El margen fijo absorbe los términos de orden menor, las clases de razón y composición, las coordenadas excepcionales y las elecciones de B. Esto demuestra la primera versión, con constante 0.996.

Queda abierto excluir incluso una sola pareja. El argumento de distancia entre dos palabras no puede por sí solo resolver ese caso.

## 4. Mejora a 0.994 por solapamiento acotado

La [primera revisión](../review-295-multiplicidad.md) propuso el siguiente refinamiento. Usamos $\kappa=0.979938>0.97993744\ldots$ en §1. De ahí $\log P>0.020061b$ para b suficientemente grande. Por (2) y $n\sim b/\log b$, la distancia de dos palabras diferentes en una misma clase supera $0.04012n$. Tomamos ahora $k=509/50000$ y $l=\lfloor kn\rfloor$ en §3. Para $0.10\le z\le0.60$ mantenemos el tamaño de vecindad (3), permitiendo solapamiento.

Fijar una salida de (3) y elegir independientemente dos centros uniformes entre los m que la producen, si hay alguno. Cada centro se obtiene también de esa salida por el mismo tipo de sustitución. En una coordenada nula de la salida, sea t la probabilidad de obtener un signo en el centro. La distancia media entre ambos símbolos es a lo sumo $2t(1-t)+t^2=2t-t^2$, ya que si ambos son signos la probabilidad condicional de que sean opuestos es a lo sumo un medio. Para una coordenada no nula sólo se puede conservar el signo o pasar a cero, por lo que la distancia media es $2t-2t^2$ si t es la probabilidad de cero. En cada grupo la suma de t es l. Cauchy–Schwarz da la cota superior
$$
 4l-\frac{l^2}Z-\frac{2l^2}{n-Z}
 \ \le\ 4l-(1+\sqrt2)^2 l^2/n
 \ <\ 0.040116 n.
$$
Para la última desigualdad la función $4x-(1+\sqrt2)^2x^2$ es creciente hasta k. Se usó $\sqrt2>1.4142$. Por otro lado la distancia media es al menos $0.04012 n(1-1/m)$. Se deduce $m\le10030$. El factor extra de 10030 no afecta a la tasa. Con el nuevo k, las cinco tasas del final de §3 son menores que 0.994. El [cálculo con fracciones](../../experiments/295/ternario.py) evalúa los logaritmos en intervalos racionales mediante la serie de dos veces la tangente hiperbólica inversa y una cota geométrica del resto. La [salida](../../experiments/295/ternario.txt) incluye las dos versiones.
