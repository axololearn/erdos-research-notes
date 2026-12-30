# Dónde empieza cada clase de sumas de recíprocos

30 de diciembre de 2026 UTC. [Notación y criterio local](local.md) · [Transición modular](entropia.md) · [Antecedentes](borde-fuentes.md) · [Recuento en el extremo](recuento.md).

## 1. Resultados

Fijado un entero $d\ge1$, sean $T_d(n)=\{\sum_{j\le n}c_j/j:0\le c_j\le d,\ c_j\in\mathbb Z\}$, $H_n=\sum_{j\le n}1/j$, $L_n=\mathrm{mcm}(1,\dots,n)$, $\Pi_n=\prod_{p\le n}p$ y $h=\Pi_n/L_n$. Llamamos clase a una progresión $G(r)=r/L_n+h\mathbb Z$ con $r\bmod\Pi_n$. Tomamos r uniforme entre las clases que se ocupan, dando igual peso a cada una. Escribimos
$$
 M=M(r)=\min(T_d(n)\cap G(r)),\quad \mu=\mathbb E M,\quad
 b=b_d(n)=\min\{j:|T_d(j)|\ge n\},\quad L=\log n.
$$
El umbral b responde al número de **valores distintos**. Definir
$$
 a=\frac{d\log b}{L},\quad
 N=\frac{n}{Lb},\quad
 c_n=\frac{d}{2L}\left(\frac{(\log b)^2}{2}+\gamma\log b\right),
 \qquad \sigma=\frac a{\sqrt{12N}},
$$
donde $\gamma$ es la constante de Euler. Entonces

1. $\mu=c_n+o(a)$, $\operatorname{Var}(M)\sim\sigma^2$ y $(M-\mu)/\sigma$ converge en distribución a la normal estándar.
2. Para $Z=(M-c_n)/a$ y cada v real se cumple
$$
 \lim_{n\to\infty}\frac1N\log\mathbb E e^{NvZ}
   = F(v):=\int_0^1\log\!\left(\frac{\sinh(vx/2)}{vx/2}\right)\frac{dx}{x^2}.       \tag{1}
$$
Usamos valor uno para el cociente en cero. Para $u>0$, tanto $N^{-1}\log\mathbb P(Z\ge u)$ como $N^{-1}\log\mathbb P(Z\le-u)$ tienden a $-I(u)$, con
$$
          I(u)=\sup_{v\in\mathbb R}\{uv-F(v)\}.
$$

El centro explícito $c_n$ sirve para la segunda afirmación. La primera requiere centrar en la media aritmética exacta que se calcula abajo. La integral se corta en 1 por la transición de cobertura modular. En el régimen de [Allen, teorema 1](https://hexagonmath.org/pdf/2612.10135v1), anterior a esa transición, la integral se prolonga a infinito con otra compensación y el resultado para la cola inferior es diferente.

## 2. Descomposición exacta y cotas de filas

Para cada primo $p\le n$, sean $P_p$ su máxima potencia hasta n, $k_p=\lfloor n/P_p\rfloor<p$ y $R_p=T_d(k_p)\bmod p$. Los $P_p$ son mayores que $\sqrt n$ y ningún denominador puede contener dos de ellos. En la fila de múltiplos de $P_p$ el coeficiente al reducir los numeradores sobre $L_n$ es $L_n/P_p$ e invertible módulo p. Únicamente esa fila influye módulo p. En particular alcanzamos cada combinación de las listas permitidas con sólo esas filas. Los restantes denominadores se pueden omitir y las contribuciones son no negativas. Luego, exactamente,
$$
 M=\sum_{p\le n}X_p/P_p,\qquad
 X_p=\min\{t\in T_d(k_p):t\bmod p=\xi_p\},                     \tag{2}
$$
donde $\xi_p$ son variables **independientes** uniformes en $R_p$, por el teorema chino del resto. En particular $\mu$ es la suma de las medias de las listas de mínimos divididas por $P_p$.

Usaremos que $b=L^{1+o(1)}$, $b\gg_d L$ y $b=o(L\log L)$, como se sigue de [entropia](entropia.md). Incluso para la última basta la variación regular allí demostrada y la recursión con factor creciente. Para todo p y cualquier elección de la clase se tiene
$$
             X_p/P_p\ll_d K\log(2K)/n,\qquad K=\lceil3L\rceil^2.       \tag{3}
$$
Si $k_p<K$ usar $P_p>n/(k_p+1)$ y $X_p\le d H_{k_p}$. En otro caso $p>K$. Por la malla de [local §2](local.md) todo residuo módulo p es una suma de recíprocos de peso a lo sumo uno sobre $[1,K]$. Multiplicar los denominadores por $\lfloor k_p/K\rfloor$ tras ajustar el residuo objetivo. El factor es menor que p y el coste dividido por $P_p$ es a lo sumo $2K/n$.

Pondremos $x_p=n/(pb)$ para $p>\sqrt n$. Entonces $k_p=\lfloor b x_p\rfloor$, $P_p=p$ y
$$
       Y_p=N X_p/(a p)= x_p X_p/(d\log b).
$$
Las medidas $N^{-1}\sum_{p>\sqrt n}\delta_{x_p}$ convergen sobre compactos de $(0,\infty)$ contra funciones continuas a $dx/x^2$, por el teorema de los números primos. Cada banda $z\le x_p<2z$ contiene $O(N/z)$ primos, pues para bandas no vacías $\log(n/(bz))\ge L/2$.

## 3. Las tres zonas

**Por debajo de 1.** Fijar $0<\delta<1$. Para los p con $x_p\le1-\delta$, la ley de $X_p$ se aproxima a la ley uniforme sobre los valores racionales de $T_d(k_p)$, con error de variación total $\epsilon_p$ que satisface
$$
                 \sum_{x_p\le1-\delta}\epsilon_p\le n^{1-\delta+o(1)}.           \tag{4}
$$
En efecto, para $k=k_p$ y $S=|T_d(k)|$ la distancia vale $(S-|R_p|)/S$, a lo sumo el número de pares distintos que colisionan dividido por S. Para cada par $t\ne t'$ sólo cuentan los divisores primos de $L_k(t-t')$, entero no nulo de logaritmo de tamaño $O_d(k+1)$. Así la suma en todos los primos de k fijo está acotada por $O_d((k+1)S)$. Sumar sobre k y aplicar $|T_d(\lfloor(1-\delta)b\rfloor)|=n^{1-\delta+o(1)}$ por [entropia](entropia.md) da (4). Para $x_p$ muy pequeño la reducción es directamente inyectiva.

La variable uniforme en $T_d(k)$ tiene media $dH_k/2$ por reflexión y, dividida por $dH_k$, converge en distribución a la uniforme en $[0,1]$. Para verlo, aplicar [local](local.md) a k. En cada clase admitida la malla de paso $\Pi_k/L_k\le1$ está completa entre $(\log k)^{-1/2}$ y $dH_k-(\log k)^{-1/2}$. Contar puntos hasta $u\,dH_k$ y en el total da cociente $u+O_d(1/H_k)$, uniforme en $u\in[0,1]$ y en la clase. Se puede promediar ponderando por el número de puntos de cada clase.

**Por encima de 1 en bandas fijas.** Si $1+\delta\le x_p\le A$ para A fijo, entonces, salvo $o(N)$ primos,
$$
          X_p/(d\log b)\longrightarrow 0 \quad\text{en probabilidad, uniformemente}.       \tag{5}
$$
En efecto, cubrir la banda por un número acotado de intervalos diádicos $[P,2P]$. Allí $b_d(P)\sim b$ por monotonía y $b_d(n^t)\sim tb$ para todo t fijo positivo, pues $\log P\sim L$. Con $t=1+\delta/2$ la primera cobertura de [entropia §1](entropia.md) alcanza todas salvo $o(p)$ clases con coste $o(1)$, y $\lfloor t b_d(P)\rfloor\le k_p$. También $|R_p|\ge(1-o(1))p$, lo que justifica el condicionamiento en los residuos permitidos. En tal banda Y está uniformemente acotada, por lo que (5) controla sus dos primeros momentos y las transformadas a parámetros fijos.

**Cola y potencias.** Los primos $p\le\sqrt n$ aportan $o(a)$ a la suma de los máximos de $X_p/P_p$ y $o(\sigma^2)$ a la suma de sus cuadrados, por (3). Para los primos mayores cubrir $(\sqrt n,n]$ por intervalos diádicos. Se pueden descartar en el mismo sentido los primos excepcionales de la segunda cobertura de [entropia §1](entropia.md) con $t=3/2$. Su número es $\ll n\exp(-c(\log L)^2)$ tras sumar una serie geométrica, y (3) basta.

Para los demás primos con $x_p\ge 8$ usar $m=\lfloor3 b_d(P)\rfloor\le3b$ tomando extremos inferiores $P\le n$. Todo residuo tiene un representante en $T_d(m)$ de peso a lo sumo uno. Multiplicar denominadores por $\lfloor k_p/m\rfloor$ como en (3) da $X_p/p\le 6b/n$, luego $Y_p=O_d(1/\log b)$. Hay $O(N)$ de tales primos. Por tanto tampoco afectan al límite de la media en escala a ni al de la varianza en escala $\sigma^2$. La suma de los máximos controla igualmente la contribución a (1) en valor absoluto después de multiplicar por $|v|/a$.

## 4. Media y fluctuaciones

Pongamos
$$
 C_n=\frac d2\sum_{\sqrt n<p\le n,\ x_p\le1} H_{\lfloor n/p\rfloor}/p .
$$
La media en $x_p\le1-\delta$ coincide con la contribución correspondiente a $C_n$ salvo $o(a)$ por (4) y $Y_p=O_d(1)$. La banda $1-\delta<x_p<1+\delta$ cuesta $O_d(\delta a)+o(a)$ para ambas cantidades por recuento de primos y la misma cota, si $\delta<1/2$. Las restantes aportan $o(a)$ por (5) y la cola. Haciendo $\delta\downarrow0$ se obtiene $\mu=C_n+o(a)$.

La suma armónica se evalúa intercambiando el orden como en [Allen, §6](https://hexagonmath.org/pdf/2612.10135v1#page=7). Salvo la inclusión de un extremo de coste despreciable,
$$
 \frac{2C_n}{d}=\sum_{j\le b}\frac1j\sum_{n/b<p\le n/j}\frac1p
 =\frac1L\sum_{j\le b}\frac{\log(b/j)}j
   +O\left(\frac{(1+\log b)^3}{L^2}\right).
$$
Usamos $\sum_{p\le y}p^{-1}=\log\log y+C+O(1/\log^2 y)$ por sumación parcial del teorema de los números primos con resto clásico. De $H_b=\log b+\gamma+O(1/b)$ y $\sum_{j\le b}(\log j)/j=(\log b)^2/2+O(1)$ resulta $C_n=c_n+O_d(1/L)$.

Por las tres zonas y la independencia,
$$
 \frac{N}{a^2}\operatorname{Var} M\longrightarrow
                 \int_0^1\frac{x^2}{12}\frac{dx}{x^2}=\frac1{12}.
$$
En efecto, en $[\delta,1-\delta]$ se usan (4) y la convergencia a la uniforme, con $H_{\lfloor b x_p\rfloor}/\log b\to1$ uniformemente. Por debajo de $\delta$, $0\le Y_p\ll x_p$ y el recuento diádico da una contribución normalizada $O(\delta)$. En la banda de transición se usa de nuevo $O(\delta)+o(1)$. El resto se trató en (5) y en la cola. Por (3) el máximo de cada sumando centrado es $o(\sigma)$, lo que verifica la condición de Lindeberg. Esto prueba el límite normal.

## 5. Transformada y probabilidades

Se puede centrar en $\mu$ en (1) con error $o(1)$. La independencia permite sumar los logaritmos de las transformadas de los términos centrados y dividir por N. Sobre $[\delta,1-\delta]$ las funciones exponenciales están uniformemente acotadas y separadas de cero para v fijo. De (4), de la convergencia a la uniforme y de la convergencia de las medidas de primos resulta la integral de (1) restringida a ese intervalo. La transformada de una uniforme en $[-x/2,x/2]$ es precisamente el cociente del integrando. Por debajo de $\delta$, la expansión de Taylor y el centrado dan $O_v(x_p^2)$ por término. Se procede como con la varianza en esa banda, en la zona de transición y con (5). La cola fue estimada en §3. Hacer $\delta\downarrow0$ prueba (1).

La función F es par, finita, suave y estrictamente convexa. En efecto la segunda derivada de cada logaritmo es la varianza de la uniforme bajo inclinación exponencial, positiva y a lo sumo $x^2$. Ello justifica también las dos primeras derivadas bajo la integral y las superiores se controlan análogamente por momentos acotados. Además $F'(v)\to+\infty$ cuando $v\to+\infty$. Para $vx\ge4$ la derivada del logaritmo vale $(x/2)\coth(vx/2)-1/v\ge x/4$, y para x menor sigue siendo no negativa. Así para $u>0$ el supremo en $I(u)$ se alcanza en el único $v>0$ con $F'(v)=u$.

La cota superior para la probabilidad derecha se sigue de Markov con ese v. Para la inferior tomar $w>u$ e inclinar por $e^{Nv_w Z}/\mathbb E e^{Nv_w Z}$, donde $F'(v_w)=w$. Bajo la nueva ley se cumple $|Z-w|<\epsilon$ con probabilidad tendiente a uno para cualquier $\epsilon>0$. Basta Markov con parámetros $\pm h'$ para $h'>0$ pequeño, pues
$$
 F(v_w\pm h')-F(v_w)\mp h'w-h'\epsilon<0 .
$$
Deshacer la inclinación con $\epsilon<w-u$ da límite inferior de $N^{-1}\log\mathbb P(Z\ge u)$ al menos $F(v_w)-v_w(w+\epsilon)$. Hacer $\epsilon\downarrow0$ y $w\downarrow u$. El mismo argumento para $-Z$ tiene la misma F. Por monotonía y continuidad de I las conclusiones admiten umbrales convergentes al u indicado.

## 6. Alcance

El recuento fino de [la nota siguiente](recuento.md) requiere además llenar el interior de las clases hasta un error $o(\sigma)$. Para $d=2$, trasladando por $-H_n$, se obtienen las leyes para el extremo izquierdo de las sumas con signos libres. Una clase uniforme entre las admitidas y el entero positivo más pequeño admitido son objetos diferentes. Estos resultados no producen el primer entero del [problema 317](frontera.md), ni excluyen que valga uno.
