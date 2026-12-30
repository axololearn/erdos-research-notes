# Intento de separar las capas por los residuos de sus prefijos

30 de diciembre UTC. [Antecedentes](frontera.md). El intento consiste en usar muchas fases coprimas en una capa densa, de modo que las diferencias de los prefijos tengan un sesgo detectable en la capa de destino. Se quería concentrar las sumas en regiones raras sin gastar una proporción fija de términos por fase.

## 1. Una obstrucción cuantitativa

Sean $1\le a_1<\ldots<a_n\le N$, $n\ge\delta N$ para $0<\delta\le1$, $P_i=\sum_{t=1}^i a_t$. Los módulos $q_j\ge2$, $1\le j\le r$, son coprimos dos a dos, y $\chi_j$ es un carácter aditivo **primitivo** módulo $q_j$. Escribimos
$$
             B_j=\left|\frac1n\sum_{i=1}^n \chi_j(P_i)\right|.
$$

Si el producto de cualquier subfamilia de a lo sumo $4\lceil r^{2/3}\rceil$ módulos es $\le N$, se tiene
$$
           \sum_j B_j\ll_\delta r^{2/3},
        \qquad \sum_j B_j^4\ll_\delta 1.                       \tag{1}
$$
En particular se admite cualquier familia con producto total a lo sumo N y también, para N grande, todos los primos hasta $(\log N)^{4/3}$ tomando en cada primo el carácter no trivial que dé el máximo. En este último caso hay $r\ll (\log N)^{4/3}/\log\log N$ primos, de modo que el logaritmo de los productos permitidos es $O((\log N)^{8/9}(\log\log N)^{1/3})=o(\log N)$.

## 2. Un control válido para cualquier palabra de huecos

Sea $H=\lceil r^{2/3}\rceil$, $m=4H$. Descartar temporalmente los $q_j<H$, a lo sumo H. Dados $H-1$ enteros positivos $g=(g_1,\ldots,g_{H-1})$, sea $U(g)=\sum g_i$ y
$$
    G_h=\sum_{s=1}^{h-1}(h-s)g_s,
    \qquad X_{j,g}(a)=
        \frac1H\left|\sum_{h=1}^H\chi_j(h a+G_h)\right|,
    \qquad Z_g(a)=\sum_{j:q_j\ge H} X_{j,g}(a).
$$
Sobre a uniforme módulo $q_j$, por ortogonalidad $\mathbb E X_{j,g}^2=1/H$ pues los h son distintos módulo $q_j$ y el carácter es primitivo. En particular $0\le X_{j,g}\le1$ y la media es $\le1/\sqrt H$.

Sobre a uniforme en $[1,N]$ se obtiene
$$
              (\mathbb E Z_g^m)^{1/m}\ll r/\sqrt H +m .       \tag{2}
$$
En la expansión de la potencia cada producto es no negativo y usa no más de m módulos. Por el teorema chino del resto y la cota en los productos de módulos, la media del monomio es a lo sumo dos veces la de la versión con residuos independientes uniformes, conservando un mismo residuo para todas las apariciones de un j. Para la suma independiente Z y $0<t\le1$ tenemos
$$
       \mathbb E\exp(tZ)\le\exp(2tr/\sqrt H),
$$
por convexidad del exponencial en el intervalo unidad. Usar $Z^m\le m!t^{-m}\exp(tZ)$ y tomar $t=m/(m+r/\sqrt H)$ prueba (2).

Pongamos $Z_*(a)=\sup_g Z_g(a)/(1+U(g)/H)^{1/2}$. Se sigue cumpliendo (2) para $Z_*$. Para verlo, mayorar la potencia m del supremo por la suma de las potencias. La suma de pesos $\sum_g(1+U(g)/H)^{-2H}$ es $\le C^H$ para una constante absoluta C. En efecto, en cada banda $2^l\le1+U(g)/H<2^{l+1}$, $l\ge0$, el número de palabras no supera $\binom{2^{l+1}H}{H-1}\le(C'2^l)^H$ por contar sus sumas parciales estrictamente crecientes.

## 3. Usar la densidad de los saltos una sola vez

Si $n<H$, tenemos $r\le N$ por distinción de los módulos y $N<H/\delta$, de modo que basta la cota trivial en (1) para la suma primera. Supongamos $n\ge H$. Para $1\le i\le n-H+1$ la palabra $g(i)$ de huecos internos de la ventana de H términos desde $a_i$ da
$$
              P_{i+h-1}=P_{i-1}+h a_i+G_h\quad(1\le h\le H)
$$
con $P_0=0$. Por tanto el módulo de la media de las H fases es $X_{j,g(i)}(a_i)$. Al sumar estas medias sobre los comienzos se cuentan los prefijos internos con peso uno y se pierde peso total $H-1$ en los bordes. Usar la desigualdad triangular y Cauchy da
$$
 \sum_j B_j\le H+\frac{rH}n+
 \left(\frac1n\sum_i(1+U(g(i))/H)\right)^{1/2}
 \left(\frac1n\sum_i Z_*(a_i)^2\right)^{1/2}.
$$

Cada hueco se cobra a lo sumo H veces, así que el primer factor es $\le(1+1/\delta)^{1/2}$. Los $a_i$ son distintos, luego el segundo es $\ll\delta^{-1/2}(r/\sqrt H+m)$ por (2) y monotonía de las normas sobre una probabilidad. El coste total es $O(\delta^{-1}r^{2/3})$. Aplicado a las l frecuencias con los mayores valores, esto da el límite $O(\delta^{-1}l^{-1/3})$ para el l-ésimo en orden decreciente, y al sumar las cuartas potencias se obtiene (1).

La segunda cota de (1) sigue valiendo sobre todos los primos hasta $Y=(\log N)^2/\log\log N$ para N grande. Tomar los $l=\lfloor(\log N/(8\log Y))^{3/2}\rfloor$ mayores, o todos si hay menos. Cumplen el supuesto sobre productos y la suma restante cuesta $O_\delta(\pi(Y)l^{-4/3})=O_\delta(1)$ por Chebyshev.

## 4. Qué excluye el cálculo

Dados coeficientes reales $c_j$, poner $F(z)=\sum_j c_j\operatorname{Re}\chi_j(z)$. Si elegimos uniformemente una suma consecutiva de longitud al menos dos, bajo los supuestos de (1) y $n\ge2$ tenemos
$$
                     |\mathbb E F(\text{suma})|
                       \ll_\delta (\sum_j c_j^2)^{1/2}.      \tag{3}
$$
En efecto al elegir dos prefijos independientes entre $P_1,\ldots,P_n$ y restarlos, cada esperanza de carácter es $B_j^2$. Por Cauchy y (1) esto basta para esa elección. Tomar partes reales permite invertir el signo. La diagonal, las parejas consecutivas y la inclusión de $P_0$ afectan a la media en $O(\sum_j |c_j|/n)$, absorbible pues $r\le N$.

## 5. Un umbral distinto en cada tamaño de ventana

Para controlar fluctuaciones del detector hace falta incluir productos de caracteres. Sea $\psi$ un carácter común módulo d, admitiendo $d=1$. Supongamos ahora
$$
     (d,\prod_j q_j)=1,\qquad d\prod_j q_j\le N.
$$
Poniendo $\rho_j=\psi\chi_j$,
$$
 A_j=\left|\frac1n\sum_{i=1}^n\rho_j(P_i)\right|,
 \qquad
 \sum_j A_j\ll_\delta\sqrt r\log(2r),\qquad
 \sum_j A_j^2\ll_\delta\log^3(2r).                              \tag{4}
$$

Extender periódicamente de período n la **lista de fases** $\rho_j(P_i)$ para $1\le i\le n$, y escribir $M_{H,j}(i)$ para el módulo de su media sobre H posiciones desde i. Si i es uniforme entre 1 y n, se tiene, para $0<t\le1$,
$$
 \sum_j \Pr_i(M_{H,j}(i)>t)
    \ll_\delta H+t^{-2}(r/H+\log(2r)).                          \tag{5}
$$

En efecto, modificar $X_{j,g}(a)$ de §2 usando $\rho_j$ en vez de $\chi_j$. Los H índices h ya pueden repetirse módulo $q_j$. En la distribución CRT uniforme, condicionado en el residuo de a módulo d, se tiene
$\mathbb E X_{j,g}^2\le 1/H+1/q_j$
porque por cada h sobreviven como máximo $1+H/q_j$ índices de la misma clase. Las variables de distintos j son condicionalmente independientes.

Para $W_g(a)=\#\{j:X_{j,g}(a)>t\}$, multiplicando las esperanzas de los exponenciales de las indicadoras y usando Markov se obtiene
$$
  \mathbb E e^{W_g}\le
   \exp\big(2t^{-2}(r/H+\log(2r))\big)
$$
por $\sum_j 1/q_j\le\log(2r)$ al ser distintos. Se puede descondicionar y pasar a a uniforme en $[1,N]$ pagando un único factor dos. Como $\sum_g 2^{-U(g)}=1$, para
$$
 W_*=\max(0,\sup_g(W_g-(\log 2)U(g)))
$$
la esperanza de su exponencial cuesta a lo sumo la cota anterior con ese factor más uno, por suma sobre todas las palabras. Por Jensen, $\mathbb E W_*\ll1+t^{-2}(r/H+\log(2r))$. Para ventanas sin vuelta por el final de la lista se aplica la fórmula de §3. La media de los $U(g(i))$ correspondientes con divisor n es a lo sumo $H/\delta$, y la de los $W_*(a_i)$ a lo sumo $\mathbb E W_*/\delta$ por distinción de los $a_i$. Las demás ventanas cuestan en total en la media a lo sumo $rH/n\le H/\delta$, incluso si $H>n$. Esto prueba (5).

Sea $T_H(t)=\sum_j\mathbb E_i(M_{H,j}(i)-t)_+$. Al dividir una ventana en dos mitades, la convexidad y la invariancia de i por desplazamientos cíclicos dan $T_{2H}(t)\le T_H(t)$. Tomar $R=2^{\lceil\log_2\sqrt r\rceil}$,
$t_l=2^l/R$, $H_l=R^2/2^l$ para $0\le l\le\log_2 R$.
Se empieza con $\sum A_j\le r/R+T_{H_0}(t_0)$ por Jensen, y hasta el último nivel, que da cero, se usa
$$
 T_{H_l}(t_l)\le
 t_l\sum_j\Pr_i(M_{H_l,j}(i)>t_l)+T_{H_{l+1}}(t_{l+1}).
$$
En (5) multiplicada por $t_l$, los términos $t_lH_l=R$ y $r/(t_l H_l)\le R$ cuestan $O(R\log(2r))$ entre todos los niveles. El último término cuesta lo mismo por $\sum_l1/t_l\le2R$. Da la primera estimación de (4). Aplicarla a las j fases de mayor sesgo acota el j-ésimo en orden decreciente por $O_\delta(j^{-1/2}\log(2j))$, que da la segunda.

## 6. Dispersión de las sumas en el detector

En la notación de §4, con $\prod q_j\le N$, también
$$
           \mathbb E F(\text{suma})^2
              \ll_\delta \log^3(2r)\sum_j c_j^2 .              \tag{6}
$$
Considerar primero la diferencia de dos prefijos uniformes independientes, incluido $P_0=0$. El producto de dos partes reales se descompone en semisuma de las partes reales del producto y del producto conjugando el segundo carácter. De este modo la fila j de la matriz de segundos momentos consta de términos no negativos. La diagonal cuesta a lo sumo uno. En las restantes columnas se aplica (4) dos veces tomando $\psi=\chi_j$ y las frecuencias de los otros módulos o sus conjugadas. Cada momento es la semisuma de **cuadrados** de sesgos de prefijos, pues se han tomado diferencias independientes. Añadir $P_0$ cambia cada sesgo en $O(1/n)$, con coste total absorbible.

Por tanto la suma de cada fila está acotada por $O_\delta(\log^3(2r))$. Aplicar $2|c_jc_l|\le c_j^2+c_l^2$. Finalmente $F^2$ es par y no negativa, de modo que restringir a diferencias de prefijos con dos o más términos y ordenar los extremos cuesta a lo sumo $(n+1)^2/(n(n-1))$.

En particular una fracción fija de las sumas no puede quedar en $|F|\ge L\log^{3/2}(2r)\|c\|_2$ con $L\to\infty$. Esto cubre incluso la posibilidad de que haya dos grupos con sesgos opuestos. Queda abierta la compresión de las sumas de una fracción decreciente de longitudes, así como el uso de regiones de separación no descritas por este detector. Aquí las sumas se cuentan por parejas de extremos y no por el número de valores distintos.
